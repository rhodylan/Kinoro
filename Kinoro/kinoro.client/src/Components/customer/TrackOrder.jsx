import React, { useState } from 'react'

import { Container, Form, Button, ListGroup } from 'react-bootstrap'
import LoadingSpinner from '../../containers/loadingSpinner/LoadingSpinner';

const TrackOrder = () => {
  const [orderInfo, setOrderInfo] = useState({});
  const [certInfo, setCertInfo] = useState({});
  const [orderId, setOrderId] = useState("");
  const [loading, setLoading] = useState(false);

  const handleSubmitTrackOrder = async (e) => {
    e.preventDefault();
    setLoading(true);

    try {
      //get order details based on the orderId
      const orderResponse = await fetch(
        `https://localhost:7027/api/Order/${orderId}`,
        {
          method: "GET",
          headers: {
            "Content-Type": "application/json",
          },
        }
      );

      const orderData = await orderResponse.json();

      console.log(orderData);

      if (orderResponse.ok) {
        setOrderInfo(orderData);
      } else {
        alert(orderData.message);
      }

      //get cert details based on the orderId (if order is completed)
      if (orderData.orderStatus === "completed") {
        const certResponse = await fetch(
          `https://localhost:7027/api/Certificate/${orderId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const certData = await certResponse.json();

        if (certResponse.ok) {
          setCertInfo(certData);
        } else {
          alert(certData.message);
        }
      }
    } catch (error) {
      console.log("Error: ", error);
      alert("An unexpected error occurred. Please try again.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <Container className="mt-5">
      <h3>Track Order</h3>
      <p>
        Track your order here. You may also download the certificate and image
        once the order completed.
      </p>

      <Form onSubmit={handleSubmitTrackOrder}>
        <Form.Group controlId="orderId" className="my-2">
          <Form.Label>Order ID</Form.Label>
          <Form.Control
            type="text"
            placeholder="Enter order ID: For example, OD013"
            value={orderId}
            onChange={(e) => setOrderId(e.target.value)}
          />
        </Form.Group>
        <Button variant="primary" type="submit">
          Submit
        </Button>
      </Form>

      {loading && <LoadingSpinner />}

      {/* Show orderTracking in the form of timeline */}
      {orderInfo && orderInfo.orderTracking && (
        <>
          <h3 className='my-3'>Order Timeline</h3>
          <ListGroup>
            {orderInfo.orderTracking.map((track, index) => (
              <ListGroup.Item key={index}>
                <strong>{track.trackDate}</strong> - {track.trackDescription}
              </ListGroup.Item>
            ))}
          </ListGroup>
        </>
      )}

      {/* Show certificate and image download links */}
      {orderInfo && orderInfo.orderStatus === "completed" && (
        <>
          <h3 className='my-3'>Download Certificate and Image</h3>
          <Button variant="primary" href={certInfo.certImage} target='_blank'>
            Download Certificate
          </Button>
          <Button variant="success" className='mx-2' href={orderInfo.orderImage} target='_blank'>
            Download Image
          </Button>
        </>
      )}
    </Container>
  );
}

export default TrackOrder