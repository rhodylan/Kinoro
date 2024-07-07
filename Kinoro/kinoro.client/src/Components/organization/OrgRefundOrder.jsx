import React, { useState, useEffect } from "react";
import { Container, Table, Button, Spinner, Pagination } from "react-bootstrap";
import { FaCheckCircle } from "react-icons/fa";
import { MdOutlinePending, MdCancel } from "react-icons/md";

const OrgRefundOrder = ({ isAuthenticated, user }) => {
  const [orgInfo, setOrgInfo] = useState({});
  const [refundList, setRefundList] = useState([]);
  const [filterType, setFilterType] = useState("all");
  const [loadingStates, setLoadingStates] = useState({});
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 10;

  const userData = JSON.parse(user);
  const userId = userData?.userId;

  useEffect(() => {
    if (!isAuthenticated) return;
    const fetchOrgInfo = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Organization/${userId}`,
          {
            method: "GET",
            headers: { "Content-Type": "application/json" },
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
    if (!orgInfo.orgId) return;
    const fetchRefund = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Refund?orgId=${orgInfo.orgId}`,
          {
            method: "GET",
            headers: { "Content-Type": "application/json" },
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
    if (orgInfo.orgId) {
      fetchRefund();
    }
  }, [orgInfo.orgId]);

  const updateLoadingState = (refundId, key, value) => {
    setLoadingStates((prev) => ({
      ...prev,
      [refundId]: {
        ...prev[refundId],
        [key]: value,
      },
    }));
  };

  const handleCancelRefund = async (refundId) => {
    updateLoadingState(refundId, "isCancelSubmitting", true);
    const cancelRefundData = { refundId, refundStatus: "cancelled" };
    try {
      const response = await fetch(
        `https://localhost:7027/api/Refund/${refundId}`,
        {
          method: "PUT",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(cancelRefundData),
        }
      );

      const responseText = await response.text();
      const data = responseText ? JSON.parse(responseText) : null;

      if (response.ok) {
        alert(data?.message || "Refund cancelled successfully.");
        setRefundList((prev) =>
          prev.map((refund) =>
            refund.refundId === refundId
              ? { ...refund, refundStatus: "cancelled" }
              : refund
          )
        );
      } else {
        alert(
          data?.message || "Failed to cancel the refund. Please try again."
        );
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    } finally {
      updateLoadingState(refundId, "isCancelSubmitting", false);
    }
  };

  const handleRefundOrder = async (refundId) => {
    updateLoadingState(refundId, "isSubmitting", true);
    try {
      const refund = refundList.find((refund) => refund.refundId === refundId);
      const proceedRefundData = {
        refundId,
        order: refund.order,
        refundStatus: "completed",
      };

      const billResponse = await fetch(
        `https://localhost:7027/api/Billing/${proceedRefundData.order.orderId}`,
        {
          method: "GET",
          headers: { "Content-Type": "application/json" },
        }
      );

      if (!billResponse.ok) {
        const billData = await billResponse.json();
        throw new Error(billData.message);
      }

      const billInfo = await billResponse.json();

      const stripeRefundData = {
        paymentIntentId: billInfo.paymentIntentId,
        amount: proceedRefundData.order.totalPrice * 100,
      };

      const stripeResponse = await fetch(
        `https://localhost:7027/api/StripePayment/refund-payment`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(stripeRefundData),
        }
      );

      if (!stripeResponse.ok) {
        const stripeData = await stripeResponse.json();
        throw new Error(stripeData.message);
      }

      alert("Successfully refunded on Stripe.");

      const response = await fetch(
        `https://localhost:7027/api/Refund/${refundId}`,
        {
          method: "PUT",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(proceedRefundData),
        }
      );

      if (!response.ok) {
        const data = await response.json();
        throw new Error(data.message);
      }

      alert("Refund completed.");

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
    } finally {
      updateLoadingState(refundId, "isSubmitting", false);
    }
  };

  const handleDeleteRefund = async (refundId) => {
    updateLoadingState(refundId, "isDeleteSubmitting", true);
    try {
      const response = await fetch(
        `https://localhost:7027/api/Refund/${refundId}`,
        {
          method: "DELETE",
          headers: { "Content-Type": "application/json" },
        }
      );

      const responseText = await response.text();
      const data = responseText ? JSON.parse(responseText) : null;

      if (response.ok) {
        alert(data?.message || "Refund deleted successfully.");
        setRefundList((prev) =>
          prev.filter((refund) => refund.refundId !== refundId)
        );
      } else {
        alert(
          data?.message || "Failed to delete the refund. Please try again."
        );
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    } finally {
      updateLoadingState(refundId, "isDeleteSubmitting", false);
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

  const totalPages = Math.ceil(filteredRefund.length / itemsPerPage);
  const displayedRefund = filteredRefund.slice((currentPage - 1) * itemsPerPage, currentPage * itemsPerPage);

  const handlePageChange = (pageNumber) => {
    setCurrentPage(pageNumber);
  };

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

      {displayedRefund.length > 0 ? (
        <>
          <Table striped bordered hover>
            <thead>
              <tr>
                <th>No</th>
                <th>Refund ID</th>
                <th>Order ID</th>
                <th>Customer Name</th>
                <th>Amount</th>
                <th>Refund Status</th>
                {displayedRefund.some(
                  (refund) =>
                    refund.refundStatus === "pending" ||
                    refund.refundStatus === "cancelled"
                ) && <th>Action</th>}
              </tr>
            </thead>
            <tbody>
              {displayedRefund.map((refund, index) => (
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
                        disabled={
                          loadingStates[refund.refundId]?.isCancelSubmitting
                        }
                      >
                        {loadingStates[refund.refundId]?.isCancelSubmitting ? (
                          <>
                            <Spinner
                              animation="border"
                              size="sm"
                              className="me-2"
                            />
                            Cancelling refund...
                          </>
                        ) : (
                          "Cancel refund"
                        )}
                      </Button>
                      <Button
                        variant="primary"
                        className="mx-2"
                        onClick={() => handleRefundOrder(refund.refundId)}
                        disabled={loadingStates[refund.refundId]?.isSubmitting}
                      >
                        {loadingStates[refund.refundId]?.isSubmitting ? (
                          <>
                            <Spinner
                              animation="border"
                              size="sm"
                              className="me-2"
                            />
                            Refunding order...
                          </>
                        ) : (
                          "Refund Order"
                        )}
                      </Button>
                    </td>
                  ) : refund.refundStatus === "cancelled" ? (
                    <td>
                      <Button
                        variant="danger"
                        onClick={() => handleDeleteRefund(refund.refundId)}
                        disabled={
                          loadingStates[refund.refundId]?.isDeleteSubmitting
                        }
                      >
                        {loadingStates[refund.refundId]?.isDeleteSubmitting ? (
                          <>
                            <Spinner
                              animation="border"
                              size="sm"
                              className="me-2"
                            />
                            Deleting refund...
                          </>
                        ) : (
                          "Delete Refund"
                        )}
                      </Button>
                    </td>
                  ) : null}
                </tr>
              ))}
            </tbody>
          </Table>
          <Pagination className="justify-content-center">
            {Array.from({ length: totalPages }, (_, index) => (
              <Pagination.Item
                key={index + 1}
                active={index + 1 === currentPage}
                onClick={() => handlePageChange(index + 1)}
              >
                {index + 1}
              </Pagination.Item>
            ))}
          </Pagination>
        </>
      ) : (
        <p>No refund request found</p>
      )}
    </Container>
  );
};

export default OrgRefundOrder;
