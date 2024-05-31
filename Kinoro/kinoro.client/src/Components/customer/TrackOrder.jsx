import React, { useState } from 'react'

import { Container, Form, Button, ListGroup } from 'react-bootstrap'

const TrackOrder = () => {
  const [orderInfo, setOrderInfo] = useState({});
  const [orderId, setOrderId] = useState("");

  const handleSubmitTrackOrder = async (e) => {
    e.preventDefault();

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

      if (orderResponse.ok) {
        setOrderInfo(orderData);
      } else {
        alert(orderData.message);
      }
    } catch (error) {
      console.log("Error: ", error);
      alert("An unexpected error occurred. Please try again.");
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
    </Container>
  );
}

export default TrackOrder