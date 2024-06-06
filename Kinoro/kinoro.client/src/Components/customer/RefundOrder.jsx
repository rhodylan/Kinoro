import React, { useState } from 'react'

import { Container, Form, Button, Spinner } from 'react-bootstrap'

const RefundOrder = () => {
  const [orderId, setOrderId] = useState("");
  const [refundReasons, setRefundReasons] = useState("");
  const [orderDetails, setOrderDetails] = useState({});
  const [isSubmitting, setIsSubmitting] = useState(false);

  const handleSubmitRefund = async (e) => {
    e.preventDefault();
    setIsSubmitting(true);

    try {
      //check the order details and if the orderStatus is completed, then return
      //if the orderStatus is pending, then proceed to refund
      const orderResponse = await fetch(
        `https://localhost:7027/api/Order/${orderId}`
      );
      const orderData = await orderResponse.json();

      if (orderData.orderStatus === "completed") {
        alert("This order has been completed. Refund is not allowed.");
        return;
      }

      setOrderDetails(orderData);      
      
      const refundData = {
        order: orderDetails,
        refundReasons: refundReasons,
      };

      const response = await fetch(`https://localhost:7027/api/Refund`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(refundData),
      });

      const data = await response.json();

      if (response.ok) {
        alert("Refund request submitted successfully.");
        //clear the form
        setOrderId("");
        setRefundReasons("");
      } else {
        alert(data.message);
      }
    } catch (error) {
      console.error("An unexpected error occurred. Please try again.");
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <Container className="mt-5">
      <h3>Refund Order</h3>
      <p>
        You can request refund before the organization assigned your order to
        the planting team. The refund process may take up to 3-5 business days.
      </p>

      <Form onSubmit={handleSubmitRefund}>
        <Form.Group controlId="orderId">
          <Form.Label>Order ID</Form.Label>
          <Form.Control
            type="text"
            placeholder="Enter order ID: For example, OD013"
            value={orderId}
            onChange={(e) => setOrderId(e.target.value)}
          />
        </Form.Group>
        <Form.Group controlId="refundDesc" className="my-2">
          <Form.Label>Refund Description</Form.Label>
          <Form.Control
            as="textarea"
            rows={3}
            placeholder="Enter refund description"
            value={refundReasons}
            onChange={(e) => setRefundReasons(e.target.value)}
          />
        </Form.Group>
        <Button variant="primary" type="submit" disabled={isSubmitting}>
          {isSubmitting ? (
            <>
              <Spinner animation="border" size="sm" className="me-2" />
              Submitting...
            </>
          ) : (
            "Submit"
          )}
        </Button>
      </Form>
    </Container>
  );
}

export default RefundOrder