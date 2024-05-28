import React, { useState, useEffect } from "react";
import { Container, Table, Button, Modal } from "react-bootstrap";
import { pdf } from '@react-pdf/renderer';
import PDFTemplate from "./PDFTemplate";
import CertTemplate from "./CertTemplate";

const OrderAssignment = ({ user }) => {
  const [plantInfo, setPlantInfo] = useState(null);
  const [orderInfoList, setOrderInfoList] = useState([]);
  const [selectedOrder, setSelectedOrder] = useState(null);
  const [showOrderModal, setOrderShowModal] = useState(false);
  const [loading, setLoading] = useState(true);

  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    const fetchPlantData = async () => {
      setLoading(true);
      try {
        const response = await fetch(
          `https://localhost:7027/api/PlantingMember/${userId}`,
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
  }, [userId]);

  useEffect(() => {
    //check if teamId is not null, if null, return
    if (loading) return;
    const fetchOrderInfoByTeamId = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Order/plantingTeam?teamId=${plantInfo.teamId}`,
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
  });

  const handleOrderDetails = (order) => {
    setSelectedOrder(order);
    setOrderShowModal(true);
  };

  const handlePDFGenerate = async (order) => {
    // Generate the PDF document as a blob
    const blob = await pdf(<PDFTemplate order={order} />).toBlob();

    // Create a URL for the blob and open in the new tab
    const url = URL.createObjectURL(blob);
    window.open(url, '_blank');
  }

  return (
    <Container className="mt-5">
      <h3>Order Assignment</h3>

      {orderInfoList.length > 0 ? (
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
            {orderInfoList.map((order, index) => (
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
                  <div className="d-inline-flex">
                    <Button
                      variant="primary"
                      onClick={() => handleOrderDetails(order)}
                      className="me-4"
                    >
                      Details on package
                    </Button>
                    <Button variant="success" onClick={() => handlePDFGenerate(order)}>Generate Thank You Note PDF</Button>
                  </div>
                </td>
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p>No order assigned yet.</p>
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
            </>
          ) : (
            <p>Order details is not available. Please try again.</p>
          )}
        </Modal.Body>
      </Modal>
    </Container>
  );
};

export default OrderAssignment;
