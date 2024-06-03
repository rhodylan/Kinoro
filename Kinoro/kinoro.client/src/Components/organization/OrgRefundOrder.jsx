import React, { useState, useEffect } from 'react'

import { Container, Table, Button } from 'react-bootstrap'
import { FaCheckCircle } from "react-icons/fa"
import { MdOutlinePending, MdCancel } from "react-icons/md"

const OrgRefundOrder = ({ isAuthenticated, user }) => {
  const [orgInfo, setOrgInfo] = useState({});
  const [billInfo, setBillInfo] = useState({});
  const [refundList, setRefundList] = useState([]);
  const [filterType, setFilterType] = useState("all");

  var userData = JSON.parse(user);
  var userId = userData?.userId;

  useEffect(() => {
    // fetch orgInfo
    const fetchOrgInfo = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Organization/${userId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setOrgInfo(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    if (isAuthenticated) {
      fetchOrgInfo();
    }
  }, [isAuthenticated, userId]);

  useEffect(() => {
    // get all refund based on orgId
    const fetchRefund = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Refund?orgId=${orgInfo.orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setRefundList(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    if (orgInfo) {
      fetchRefund();
    }
  }, [orgInfo]);

  //get

  const handleCancelRefund = async (refundId) => {
    const cancelRefundData = {
      refundId: refundId,
      refundStatus: "cancelled",
    };

    try {
      const response = await fetch(
        `https://localhost:7027/api/Refund/${refundId}`,
        {
          method: "PUT",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify(cancelRefundData),
        }
      );

      // Check if the response body is empty or not
      const responseText = await response.text();
      let data;
      try {
        data = responseText ? JSON.parse(responseText) : null;
      } catch (e) {
        data = null; // Handle invalid JSON response
      }

      if (response.ok) {
        if (data && data.message) {
          alert(data.message);
        } else {
          alert("Refund cancelled successfully.");
        }
        setRefundList((prev) =>
          prev.map((refund) =>
            refund.refundId === refundId
              ? { ...refund, refundStatus: "cancelled" }
              : refund
          )
        );
      } else {
        if (data && data.message) {
          alert(data.message);
        } else {
          alert("Failed to cancel the refund. Please try again.");
        }
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  };

  // implement stripe to refund order
  const handleRefundOrder = async (refundId) => {
    try {
      const proceedRefundData = {
        refundId: refundId,
        order: refundList.find((refund) => refund.refundId === refundId).order,
        refundStatus: "completed",
      };

      // Fetch the associated bill based on the orderId
      const billResponse = await fetch(
        `https://localhost:7027/api/Billing/${proceedRefundData.order.orderId}`,
        {
          method: "GET",
          headers: {
            "Content-Type": "application/json",
          },
        }
      );

      if (!billResponse.ok) {
        const billData = await billResponse.json();
        throw new Error(billData.message);
      }

      const billInfo = await billResponse.json();

      // Prepare data for Stripe refund
      const stripeRefundData = {
        paymentIntentId: billInfo.paymentIntentId,
        amount: proceedRefundData.order.totalPrice * 100,
      };

      // Call Stripe refund endpoint
      const stripeResponse = await fetch(
        `https://localhost:7027/api/StripePayment/refund-payment`,
        {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify(stripeRefundData),
        }
      );

      if (!stripeResponse.ok) {
        const stripeData = await stripeResponse.json();
        throw new Error(stripeData.message);
      }

      alert("Successfully refunded on Stripe.");

      // Update refund status in your backend
      const response = await fetch(
        `https://localhost:7027/api/Refund/${refundId}`,
        {
          method: "PUT",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify(proceedRefundData),
        }
      );

      if (!response.ok) {
        const data = await response.json();
        throw new Error(data.message);
      }

      alert("Refund completed.");

      // Update refund status in your UI
      setRefundList((prev) =>
        prev.map((refund) =>
          refund.refundId === refundId
            ? { ...refund, refundStatus: "completed" }
            : refund
        )
      );
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  };

  const handleDeleteRefund = async (refundId) => {
    try {
      const response = await fetch(
        `https://localhost:7027/api/Refund/${refundId}`,
        {
          method: "DELETE",
          headers: {
            "Content-Type": "application/json",
          },
        }
      );

      // Check if the response body is empty
      const responseText = await response.text();
      let data;
      try {
        data = responseText ? JSON.parse(responseText) : null;
      } catch (e) {
        data = null; // Handle invalid JSON response
      }

      if (response.ok) {
        if (data && data.message) {
          alert(data.message);
        } else {
          alert("Refund deleted successfully.");
        }
        setRefundList((prev) =>
          prev.filter((refund) => refund.refundId !== refundId)
        );
      } else {
        if (data && data.message) {
          alert(data.message);
        } else {
          alert("Failed to delete the refund. Please try again.");
        }
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  };

  const filteredRefund = refundList.filter((refund) => {
    if (filterType === "all") {
      return true;
    } else if (filterType === "pending") {
      return refund.refundStatus === "pending";
    } else if (filterType === "completed") {
      return refund.refundStatus === "completed";
    } else if (filterType === "cancelled") {
      return refund.refundStatus === "cancelled";
    }
  });

  return (
    <Container className="mt-5">
      <h3>Refund Order</h3>
      <p>
        Check the refund request here and proceed to refund the order through
        Stripe.
      </p>
      <div className="my-3">
        <Button
          variant={filterType === "all" ? "primary" : "outline-primary"}
          onClick={() => setFilterType("all")}
          className="me-2"
        >
          All refund
        </Button>
        <Button
          variant={filterType === "pending" ? "danger" : "outline-danger"}
          onClick={() => setFilterType("pending")}
          className="mx-2"
        >
          <MdOutlinePending /> Pending refund
        </Button>
        <Button
          variant={filterType === "completed" ? "success" : "outline-success"}
          onClick={() => setFilterType("completed")}
          className="mx-2"
        >
          <FaCheckCircle /> Completed refund
        </Button>
        <Button
          variant={filterType === "cancelled" ? "warning" : "outline-warning"}
          onClick={() => setFilterType("cancelled")}
          className="mx-2"
        >
          <MdCancel /> Cancelled refund
        </Button>
      </div>

      {filteredRefund.length > 0 ? (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>No</th>
              <th>Refund ID</th>
              <th>Order ID</th>
              <th>Customer Name</th>
              <th>Amount</th>
              <th>Refund Status</th>
              {filteredRefund.some(
                (refund) =>
                  refund.refundStatus === "pending" ||
                  refund.refundStatus === "cancelled"
              ) && <th>Action</th>}
            </tr>
          </thead>
          <tbody>
            {filteredRefund.map((refund, index) => (
              <tr key={refund.refundId || index}>
                <td>{index + 1}</td>
                <td>{refund.refundId}</td>
                <td>{refund.order.orderId}</td>
                <td>{refund.order.customer.custName}</td>
                <td>RM {refund.order.totalPrice}</td>
                <td>{refund.refundStatus}</td>
                {refund.refundStatus === "pending" ? (
                  <td>
                    <Button
                      variant="danger"
                      onClick={() => handleCancelRefund(refund.refundId)}
                    >
                      Cancel Refund
                    </Button>
                    <Button
                      variant="primary"
                      className="mx-2"
                      onClick={() => handleRefundOrder(refund.refundId)}
                    >
                      Refund Order
                    </Button>
                  </td>
                ) : refund.refundStatus === "cancelled" ? (
                  <td>
                    <Button
                      variant="danger"
                      onClick={() => handleDeleteRefund(refund.refundId)}
                    >
                      Delete Refund
                    </Button>
                  </td>
                ) : null}
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p>No refund request found</p>
      )}
    </Container>
  );
}

export default OrgRefundOrder