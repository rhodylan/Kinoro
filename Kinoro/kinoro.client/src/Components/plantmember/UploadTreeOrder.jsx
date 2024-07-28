import React, { useEffect, useState } from "react";
import axios from 'axios';
import { Container, Table, Button, Modal, Form, Spinner } from "react-bootstrap";
import { pdf } from "@react-pdf/renderer";
import CertTemplate from "./CertTemplate";
import { FaCheckCircle, FaTimesCircle } from "react-icons/fa";
import LoadingSpinner from "../../containers/loadingSpinner/LoadingSpinner";

const UploadTreeOrderContent = ({ plantInfo, loading }) => {
  const [orderInfoList, setOrderInfoList] = useState([]);
  const [selectedOrder, setSelectedOrder] = useState(null);
  const [showProofModal, setProofModal] = useState(false);
  const [coordinates, setCoordinates] = useState("");
  const [image, setImage] = useState(null);
  const [filterType, setFilterType] = useState("all");
  const [submitting, setSubmitting] = useState(false);

  useEffect(() => {
    if (loading) return;

    const fetchOrderInfoByTeamId = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/Order/plantingTeam?teamId=${plantInfo.teamId}`,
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

    if (plantInfo) {
      fetchOrderInfoByTeamId();
    }
  }, [plantInfo, loading]);

  const handleProofForm = (order) => {
    if (order.orderStatus === "pending") {
      setSelectedOrder(order);
      setProofModal(true);
    }
  };

  const getCurrentCoordinates = () => {
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          const { latitude, longitude } = position.coords;
          setCoordinates(`${latitude}, ${longitude}`);
        },
        (error) => {
          alert("Error getting coordinates: " + error.message);
        }
      );
    } else {
      alert("Geolocation is not supported by this browser.");
    }
  };

  const handleImageUpload = (event) => {
    const file = event.target.files[0];
    setImage(file);

    // Get the current coordinates
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          const { latitude, longitude } = position.coords;
          setCoordinates(`${latitude}, ${longitude}`);
        },
        (error) => {
          alert("Error getting coordinates: " + error.message);
        }
      );
    }
  };

  const completeTreeOrder = async (e) => {
    e.preventDefault();
    setSubmitting(true);

    const orderCoords = {
      latitude: coordinates.split(",")[0].trim(),
      longitude: coordinates.split(",")[1].trim(),
    };

    // get certificate template
    const certBlob = await pdf(<CertTemplate order={selectedOrder} />).toBlob();

    const formData = new FormData();
    formData.append('imageFile', image);
    formData.append('certFile', certBlob);
    formData.append('orderId', selectedOrder.orderId);
    formData.append('customerEmail', selectedOrder.customer.custEmail);
    formData.append('customerName', selectedOrder.customer.custName);
    formData.append('latitude', orderCoords.latitude);
    formData.append('longitude', orderCoords.longitude);

    try {
      const response = await axios.patch(
        `https://localhost:8080/api/Order/completeOrder`,
        formData,
        {
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        }
      );

      if (response.status === 200) {
        alert(
          "Thank you for completing the order! Customer will be notified through email with picture and certificate attachments."
        );
        window.location.reload();
      } else {
        alert(response.data.message);
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again.");
    } finally {
      setSubmitting(false);
      setProofModal(false);
    }
  };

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
      <h3>Upload Tree Order</h3>
      <p>Choose any order to fill in the proof of completion form.</p>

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
          <FaTimesCircle /> Pending orders
        </Button>
        <Button
          variant={filterType === "completed" ? "success" : "outline-success"}
          onClick={() => setFilterType("completed")}
          className="mx-2"
        >
          <FaCheckCircle /> Completed orders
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
            </tr>
          </thead>
          <tbody>
            {filteredOrders.map((order, index) => (
              <tr
                key={order.orderId || index}
                onClick={() => handleProofForm(order)}
              >
                <td>{index + 1}</td>
                <td>{order.orderId}</td>
                <td>{order.customer.custName}</td>
                <td>{order.customer.custEmail}</td>
                <td>{order.totalTree} trees</td>
                <td>RM {order.totalPrice}</td>
                <td>{order.orderDateCreated}</td>
                <td>{order.orderStatus}</td>
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p>No order assigned yet.</p>
      )}

      <Modal show={showProofModal} onHide={() => setProofModal(false)}>
        <Modal.Header closeButton>
          <Modal.Title>Order completion form</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          <Form onSubmit={completeTreeOrder}>
            <Form.Group controlId="orderPic" className="my-2">
              <Form.Label>Upload Picture</Form.Label>
              <Form.Control type="file" onChange={handleImageUpload} required/>
            </Form.Group>
            <Form.Group controlId="orderCoordinate" className="my-2">
              <Form.Label>Order Coordinate</Form.Label>
              <Form.Control
                type="text"
                value={coordinates}
                onChange={(e) => setCoordinates(e.target.value)}
                placeholder="Enter coordinates exp: 1.5638886, 103.6471363"
                required
              />
            </Form.Group>
            <div className="my-3">
              <Button variant="secondary" onClick={getCurrentCoordinates}>
                Get Current Coordinates
              </Button>
              <Button
                variant="primary"
                type="submit"
                className="mx-2"
                disabled={submitting}
              >
                {submitting ? (
                  <>
                    <Spinner animation="border" size="sm" className="me-2" />
                    Uploading...
                  </>
                ) : (
                  "Submit"
                )}
              </Button>
            </div>
          </Form>
        </Modal.Body>
      </Modal>
    </Container>
  );
};

const UploadTreeOrder = ({ user }) => {
  const [plantInfo, setPlantInfo] = useState(null);
  const [loading, setLoading] = useState(true);

  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    const fetchPlantData = async () => {
      setLoading(true);
      try {
        const response = await fetch(
          `https://localhost:8080/api/PlantingMember/${userId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setPlantInfo(data);
        } else {
          alert(data.message);
        }
      } catch (err) {
        console.log("Error:", err);
        alert("An error occured, please try again");
      }
      setLoading(false);
    };

    if (loading) {
      fetchPlantData();
    }
  }, [userId, loading]);

  return (
    <div>
      {loading ? (
        <LoadingSpinner />
      ) : (
        <UploadTreeOrderContent plantInfo={plantInfo} loading={loading} />
      )}
    </div>
  );
};

export default UploadTreeOrder;
