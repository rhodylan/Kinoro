import React, { useEffect, useState } from 'react';

import { Container, Table, Button, Modal, DropdownButton, Dropdown } from "react-bootstrap";
import { FaCheckCircle, FaTimesCircle } from "react-icons/fa";

const ReviewOrderContent = ({ orgInfo }) => {
  const [orderInfoList, setOrderInfoList] = useState([]);
  const [plantingTeamList, setPlantingTeamList] = useState([]);
  const [selectedOrder, setSelectedOrder] = useState(null);
  const [selectedPlantingTeam, setSelectedPlantingTeam] = useState(null);
  const [showOrderModal, setOrderShowModal] = useState(false);
  const [orderImageUrl, setOrderImageUrl] = useState(null);
  const [filterType, setFilterType] = useState("all");

  useEffect(() => {
    const fetchOrderInfo = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Order?orgId=${orgInfo.orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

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

    if (orgInfo) {
      fetchOrderInfo();
    }
  }, [orgInfo]);

  useEffect(() => {
    // fetch all planting team
    const fetchPlantingTeam = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/PlantingTeam?orgId=${orgInfo.orgId}`,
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

  const handleOrderDetails = async (order) => {
    setSelectedOrder(order);
    setOrderShowModal(true);

    if (order.orderImage) {
      try {
        const response = await fetch(`https://localhost:7027/api/Order/image?orderImage=${order.orderImage}`,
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
          alert("Failed to load order image.");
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

  const handleTeamSelect = (teamId) => {
    setSelectedPlantingTeam(teamId);
  };

  const assignTeam = async (teamId) => {
    if (teamId && selectedOrder) {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Order/assignOrder?orderId=${selectedOrder.orderId}&teamId=${teamId}`,
          {
            method: "PATCH",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          alert("Order is assigned to the planting team successfully.");
          window.location.reload();
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    }
  }

  const filteredOrders = orderInfoList.filter((order) => {
    if (filterType === "all") {
      return true;
    } else if (filterType === "pending") {
      return order.orderStatus !== "completed";
    } else if (filterType === "completed") {
      return order.orderStatus === "completed";
    }
  });

  return (
    <Container className="mt-5">
      <h3>Order List</h3>
      <div className="my-3">
        <Button
          variant={filterType === "all" ? "primary" : "outline-primary"}
          onClick={() => setFilterType("all")}
          className="me-2"
        >
          All orders
        </Button>
        <Button
          variant={filterType === "pending" ? "danger" : "outline-danger"}
          onClick={() => setFilterType("pending")}
          className="mx-2"
        >
          <FaTimesCircle/> Pending orders
        </Button>
        <Button
          variant={filterType === "completed" ? "success" : "outline-success"}
          onClick={() => setFilterType("completed")}
          className="mx-2"
        >
          <FaCheckCircle/> Completed orders
        </Button>
      </div>
      {filteredOrders.length > 0 ? (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>No</th>
              <th>Order ID</th>
              <th>Customer Name</th>
              <th>Customer Email</th>
              <th>Total Number of Tree</th>
              <th>Total Price</th>
              <th>Order Date</th>
              <th>Order Status</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            {filteredOrders.map((order, index) => (
              <tr key={order.orderId || index}>
                <td>{index + 1}</td>
                <td>{order.orderId}</td>
                <td>{order.customer.custName}</td>
                <td>{order.customer.custEmail}</td>
                <td>{order.totalTree}</td>
                <td>{order.totalPrice}</td>
                <td>{order.orderDateCreated}</td>
                <td>{order.orderStatus}</td>
                <td>
                  <Button
                    variant="primary"
                    onClick={() => handleOrderDetails(order)}
                  >
                    Details on package
                  </Button>
                </td>
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p>No order available yet.</p>
      )}

      <Modal show={showOrderModal} onHide={() => setOrderShowModal(false)}>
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
                  ? selectedOrder.teamId
                  : "No planting team assigned yet."}
              </p>

              <h5>Order Image and Coordinate</h5>
              <p>
                {orderImageUrl ? (
                  <img
                    src={orderImageUrl}
                    alt="Order"
                    style={{ maxWidth: "100%" }}
                  />
                ) : (
                  "No image available yet"
                )}
              </p>
              <p>
                {selectedOrder.orderCoords
                  ? `(${selectedOrder.orderCoords.latitude},  ${selectedOrder.orderCoords.longitude})`
                  : "No coordinate available yet."}
              </p>

              {selectedOrder.orderStatus === "completed" ? null : (
                <div className="d-flex align-items-center">
                  <DropdownButton
                    title="Select Planting Team"
                    onSelect={handleTeamSelect}
                  >
                    {plantingTeamList.length > 0 ? (
                      <>
                        {plantingTeamList.map((team) => (
                          <Dropdown.Item
                            key={team.teamId}
                            eventKey={team.teamId}
                          >
                            {team.teamName}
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
                  >
                    Assign Planting Team
                  </Button>
                  <Button variant="danger">Refund Order</Button>
                </div>
              )}
            </>
          ) : (
            <p>Order details is not available. Please try again.</p>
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

  return (
    <div>
      {isAuthenticated && userRole === "organization" ? (
        <ReviewOrderContent orgInfo={orgInfo} />
      ) : null}
    </div>
  );
};

export default ReviewOrder;