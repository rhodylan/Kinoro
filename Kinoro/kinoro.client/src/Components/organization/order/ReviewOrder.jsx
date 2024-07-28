import React, { useEffect, useState } from 'react';

import { Container, Table, Button, Modal, DropdownButton, Dropdown, OverlayTrigger, Tooltip, Form, Spinner, Pagination } from "react-bootstrap";
import { FaCheckCircle, FaTimesCircle, FaInfoCircle } from "react-icons/fa";
import { RiRefund2Line } from "react-icons/ri";

const ReviewOrderContent = ({ orgInfo }) => {
  const [orderInfoList, setOrderInfoList] = useState([]);
  const [plantingTeamList, setPlantingTeamList] = useState([]);
  const [refundList, setRefundList] = useState([]);
  const [selectedOrder, setSelectedOrder] = useState(null);
  const [selectedPlantingTeam, setSelectedPlantingTeam] = useState(null);
  const [tempPlantingTeam, setTempPlantingTeam] = useState(null);
  const [showOrderModal, setOrderShowModal] = useState(false);
  const [showRefundForm, setShowRefundForm] = useState(false);
  const [refundReason, setRefundReason] = useState("");
  const [orderImageUrl, setOrderImageUrl] = useState(null);
  const [filterType, setFilterType] = useState("all");
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isSubmittingRefund, setIsSubmittingRefund] = useState(false);
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 10;

  useEffect(() => {
    if (!orgInfo) return;

    var data = null;

    const fetchOrderInfo = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/Order?orgId=${orgInfo.orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        data = await response.json();

        if (response.ok) {
          setOrderInfoList(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("Fail to get the page. Please try again");
      }
    };

    if (orgInfo && data == null) {
      fetchOrderInfo();
    }
  }, [orgInfo]);

  //UC011 Assign Planting Team
  useEffect(() => {
    // fetch all planting team
    if(!orgInfo) return;
    const fetchPlantingTeam = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/PlantingTeam?orgId=${orgInfo.orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setPlantingTeamList(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    if (orgInfo) {
      fetchPlantingTeam();
    }
  }, [orgInfo])

  //UC010 Refund order
  useEffect(() => {
    // get all refund based on orgId
    if(!orgInfo) return;
    const fetchRefund = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/Refund?orgId=${orgInfo.orgId}`,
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

  const handleOrderDetails = async (order) => {
    setSelectedOrder(order);

    //based on the setSelectedOrder.teamId, fetch the teamName
    if (order.teamId) {
      const team = plantingTeamList.find((team) => team.teamId === order.teamId);
      setSelectedPlantingTeam(team);
      setTempPlantingTeam(team);
    }

    setOrderShowModal(true);

    if (order.orderImage) {
      try {
        const response = await fetch(`https://localhost:8080/api/Order/image?orderImage=${order.orderImage}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );
        if (response.ok) {
          const blob = await response.blob();
          const imageUrl = URL.createObjectURL(blob);
          setOrderImageUrl(imageUrl);
        } else {
          setOrderImageUrl(null);
          alert("Order image are not yet available.");
        }
      } catch (error) {
        console.error("Error:", error);
        setOrderImageUrl(null);
        alert("Request failed.");
      }
    } else {
      setOrderImageUrl(null);
    }
  };

  const handleTeamSelect = (eventKey) => {
    const team = JSON.parse(eventKey);
    setSelectedPlantingTeam(team);
  };

  const assignTeam = async (team) => {
    if (team && selectedOrder) {
      setIsSubmitting(true);
      try {
        const response = await fetch(
          `https://localhost:8080/api/Order/assignOrder?orderId=${selectedOrder.orderId}&teamId=${team.teamId}`,
          {
            method: "PATCH",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          alert("Order is successfully assigned to the planting team.");
          window.location.reload();
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      } finally {
        setIsSubmitting(false);
      }
    }
  }

  const handleSubmitRefund = async (e) => {
    e.preventDefault();
    setIsSubmittingRefund(true);

    try {
      const refundData = {
        order: selectedOrder,
        refundReasons: refundReason,
      };

      const response = await fetch(`https://localhost:8080/api/Refund`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(refundData),
      });

      const data = await response.json();

      if (response.ok) {
        alert("Refund request submitted successfully.");
        setRefundReason("");
        setShowRefundForm(false);
        window.location.reload();
      } else {
        alert(data.message);
      }
    } catch (error) {
      console.error("An unexpected error occurred. Please try again.");
    } finally {
      setIsSubmittingRefund(false);
    }
  }

  const filteredOrders = orderInfoList.filter((order) => {
    if (filterType === "all") {
      return true;
    } else if (filterType === "pending") {
      return order.orderStatus === "pending";
    } else if (filterType === "completed") {
      return order.orderStatus === "completed";
    } else if (filterType === "refunded") {
      return order.orderStatus === "refunded";
    }
  });

  const totalPages = Math.ceil(filteredOrders.length / itemsPerPage);
  const displayedOrders = filteredOrders.slice((currentPage - 1) * itemsPerPage, currentPage * itemsPerPage);

  const handlePageChange = (pageNumber) => {
    setCurrentPage(pageNumber);
  }

  return (
    <Container className="mt-5">
      <h3> Order List</h3>
      <div className="my-3">
        <Button
          variant={filterType === 'all' ? 'primary' : 'outline-primary'}
          onClick={() => setFilterType('all')}
          className="me-2"
        >
          All orders
        </Button>
        <Button
          variant={filterType === 'pending' ? 'danger' : 'outline-danger'}
          onClick={() => setFilterType('pending')}
          className="mx-2"
        >
          <FaTimesCircle /> Pending orders
        </Button>
        <Button
          variant={filterType === 'completed' ? 'success' : 'outline-success'}
          onClick={() => setFilterType('completed')}
          className="mx-2"
        >
          <FaCheckCircle /> Completed orders
        </Button>
        <Button
          variant={filterType === 'refunded' ? 'warning' : 'outline-warning'}
          onClick={() => setFilterType('refunded')}
          className="mx-2"
        >
          <RiRefund2Line /> Refunded Orders
        </Button>
      </div>
      {displayedOrders.length > 0 ? (
        <>
          <Table striped bordered hover responsive>
            <thead>
              <tr>
                <th>No</th>
                <th>Order ID</th>
                <th>Customer Name</th>
                <th>Customer Email</th>
                <th>Total Number of Trees</th>
                <th>Total Price</th>
                <th>Order Date</th>
                <th>Order Status</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {displayedOrders.map((order, index) => (
                <tr key={order.orderId || index}>
                  <td>{(currentPage - 1) * itemsPerPage + index + 1}</td>
                  <td>{order.orderId}</td>
                  <td>{order.customer.custName}</td>
                  <td>{order.customer.custEmail}</td>
                  <td>{order.totalTree} trees</td>
                  <td>RM {order.totalPrice}</td>
                  <td>{order.orderDateCreated}</td>
                  <td>{order.orderStatus}</td>
                  <td>
                    <Button
                      variant="info"
                      onClick={() => handleOrderDetails(order)}
                    >
                      <FaInfoCircle /> Details
                    </Button>
                  </td>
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
        <p>No orders available yet.</p>
      )}

      <Modal show={showOrderModal} onHide={() => setOrderShowModal(false)} size="lg">
        <Modal.Header closeButton>
          <Modal.Title>Order Details</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedOrder ? (
            <>
              <div>
                <h5>Order Descriptions</h5>
                <p>{selectedOrder.orderDesc}</p>
              </div>
              <h5 className="mt-3 mb-2">Package Details</h5>
              <Table striped bordered hover>
                <thead>
                  <tr>
                    <th>No</th>
                    <th>Package Name</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Total Price</th>
                  </tr>
                </thead>
                <tbody>
                  {selectedOrder.packageDetails.map((detail, index) => (
                    <tr key={detail.packId || index}>
                      <td>{index + 1}</td>
                      <td>{detail.package.packName}</td>
                      <td>{detail.quantity}</td>
                      <td>RM {detail.package.packPrice}</td>
                      <td>RM {detail.package.packPrice * detail.quantity}</td>
                    </tr>
                  ))}
                </tbody>
              </Table>

              <h5>Planting Team Assigned</h5>
              <p>
                {selectedOrder.teamId
                  ? selectedOrder.teamId + " - " + tempPlantingTeam.teamName
                  : "No planting team assigned yet."}
              </p>

              <h5>Order Image and Coordinate</h5>
              <div>
                {orderImageUrl ? (
                  <img
                    src={orderImageUrl}
                    alt="Order"
                    style={{ maxWidth: "100%" }}
                  />
                ) : (
                  "No image available yet."
                )}
              </div>
              <p>
                {selectedOrder.orderCoords
                  ? `(${selectedOrder.orderCoords.latitude},  ${selectedOrder.orderCoords.longitude})`
                  : "No coordinates available yet."}
              </p>

              {(selectedOrder.orderStatus === 'completed' || selectedOrder.orderStatus === 'refunded') ? null : (
                <div className="d-flex align-items-center">
                  <DropdownButton
                    title={selectedPlantingTeam ? selectedPlantingTeam.teamId + " - " + selectedPlantingTeam.teamName : "Select Planting Team"}
                    onSelect={handleTeamSelect}
                  >
                    {plantingTeamList.length > 0 ? (
                      <>
                        {plantingTeamList.map((team) => (
                          <Dropdown.Item
                            key={team.teamId}
                            eventKey={JSON.stringify(team)}
                          >
                            {team.teamId} - {team.teamName}
                          </Dropdown.Item>
                        ))}
                      </>
                    ) : (
                      <Dropdown.Item>No planting team available.</Dropdown.Item>
                    )}
                  </DropdownButton>
                  <Button
                    variant="success"
                    onClick={() => assignTeam(selectedPlantingTeam)}
                    className="mx-3"
                    disabled={isSubmitting}
                  >
                    {isSubmitting ? (
                      <>
                        <Spinner
                          animation="border"
                          size="sm"
                          className="me-2"
                        />
                        Assigning...
                      </>
                    ) : (
                      "Assign Planting Team"
                    )}
                  </Button>

                  {refundList.some(
                    (refund) =>
                      refund.order.orderId === selectedOrder.orderId &&
                      refund.refundStatus === 'pending'
                  ) ? (
                    <OverlayTrigger
                      overlay={
                        <Tooltip>
                          Refund request already submitted. Check refund order page.
                        </Tooltip>
                      }
                    >
                      <span className="d-inline-block">
                        <Button
                          variant="danger"
                          disabled
                          style={{ pointerEvents: 'none' }}
                        >
                          Refund Order
                        </Button>
                      </span>
                    </OverlayTrigger>
                  ) : (
                    <Button
                      variant="warning"
                      onClick={() => setShowRefundForm(true)}
                      disabled={isSubmittingRefund}
                    >
                      Refund Order
                    </Button>
                  )}
                </div>
              )}

              {showRefundForm ? (
                <div className="mt-3">
                  <h5>Refund Order</h5>
                  <Form>
                    <Form.Group controlId="refundReason">
                      <Form.Label>Refund Reason</Form.Label>
                      <Form.Control
                        as="textarea"
                        rows={3}
                        placeholder="Enter refund reason"
                        value={refundReason}
                        onChange={(e) => setRefundReason(e.target.value)}
                      />
                    </Form.Group>
                    <Button
                      variant="primary"
                      className="mt-2"
                      onClick={handleSubmitRefund}
                      disabled={isSubmittingRefund}
                    >
                      {isSubmittingRefund ? (
                        <>
                          <Spinner
                            animation="border"
                            size="sm"
                            className="me-2"
                          />
                          Submitting refund request...
                        </>
                      ) : (
                        "Submit Refund"
                      )}
                    </Button>
                    <Button
                      variant="danger"
                      onClick={() => setShowRefundForm(false)}
                      className="mt-2 mx-2"
                    >
                      Cancel
                    </Button>
                  </Form>
                </div>
              ) : null}
            </>
          ) : (
            <p>Order details are not available. Please try again.</p>
          )}
        </Modal.Body>
      </Modal>
    </Container>
  );
};

const ReviewOrder = ({ isAuthenticated, user }) => {
  const [orgInfo, setOrgInfo] = useState({});

  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    // fetch orgInfo
    const fetchOrgInfo = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/Organization/${userId}`,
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

  return (
    <div>
      {isAuthenticated && userRole === "organization" ? (
        <ReviewOrderContent orgInfo={orgInfo} />
      ) : null}
    </div>
  );
};

export default ReviewOrder;