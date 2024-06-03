import React, { useState, useEffect } from "react";
import axios from "axios";
import { BrowserRouter as Router, Route, useNavigate } from "react-router-dom";
import { Container, Card, Button, Form, Row, Col, Spinner } from "react-bootstrap";
import { Elements } from "@stripe/react-stripe-js";
import { loadStripe } from "@stripe/stripe-js";
import PaymentForm from "./PaymentForm";

const stripePromise = loadStripe("pk_test_51NLliJKcN8oaO6fxKacATRUX84piqNEOukc9B7X7oTtlAuyJDsKpQrgBKigzKut2rYFWX4bkCsEgEw8mWfK91Sn900DxNdjzIG");

const Checkout = ({ cart, setCart }) => {
  const [customerName, setCustomerName] = useState("");
  const [customerEmail, setCustomerEmail] = useState("");
  const [customerDesc, setCustomerDesc] = useState("");
  const [isOrderPlaced, setIsOrderPlaced] = useState(false);
  const [paymentIntent, setPaymentIntent] = useState(null);
  const [orderInfo, setOrderInfo] = useState({});
  const [isSubmitting, setIsSubmitting] = useState(false);

  const navigate = useNavigate();

  const handleAddNewPackage = () => {
    navigate("/customer/place-order", { state: { cart } });
  };  
  
  const totalPrice = Object.values(cart).reduce((acc, item) => acc + (item.packPrice * item.quantity), 0);
  const totalNumTree = Object.values(cart).reduce((acc, item) => acc + (item.numOfTree * item.quantity), 0);

  const handlePlaceOrder = async (e) => {
    e.preventDefault();
    setIsSubmitting(true);

    const orders = {
      packageDetails: Object.values(cart).map((item) => {
        return {
          package: {
            packId: item.packId,
            orgId: item.orgId,
            packName: item.packName,
            packDesc: item.packDesc,
            packPrice: item.packPrice,
            numOfTree: item.numOfTree,
          },
          quantity: item.quantity,
        };
      }),
      orderStatus: "pending",
      quantity: Object.values(cart).reduce(
        (acc, item) => acc + item.quantity,
        0
      ), // total quantity of from both packages
      totalPrice: totalPrice,
      totalTree: totalNumTree,
      orderDesc: customerDesc,
      customer: {
        custName: customerName,
        custEmail: customerEmail,
      },
    };

    setPaymentIntent(totalPrice * 100); // convert to cents (stripe requirement

    try {
      const response = await fetch(`https://localhost:7027/api/Order`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(orders),
      });
      
      const data = await response.json();

      if(response.ok) {
        alert("Order is placed! Proceeding to payment...");
        setIsOrderPlaced(true);
        setOrderInfo(data);
        setCart({}); //empty the cart
      } else {
        alert(data.message);
      }
      
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    } finally {
      setIsSubmitting(false);
    }
  };

  const handlePaymentSuccess = async (paymentIntentId) => {
    const billing = {
      billStatus: "paid",
      paymentIntentId: paymentIntentId,
      order: orderInfo,
    }

    const stripeInvoice = {
      custName: customerName,
      custEmail: customerEmail,
      amount: paymentIntent, // convert to cents (stripe requirement)
      description: `Invoice for order ${orderInfo.orderId}`
    }

    try {
      const response = await fetch(`https://localhost:7027/api/Billing`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(billing),
      });

      if (response.ok) {
        alert("Order is paid successfully!");

        // call to send invoice to customer
        const invoiceResponse = await fetch(`https://localhost:7027/api/StripePayment/send-invoice`, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify(stripeInvoice),
        });

        if (invoiceResponse.ok) {
          alert("Invoice has been sent to your email.");
        } else {
          alert("An error occurred while sending invoice.");
        }

        navigate("/");
      } else {
        alert("An error occurred. Please try again.");
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again.");
    }
  }

  return (
    <Container className="mt-5">
      <h3>Checkout</h3>

      {!isOrderPlaced ? (
        <>
          <Button
            variant="success"
            onClick={handleAddNewPackage}
            className="mb-3"
          >
            Add New Package
          </Button>

          <Row>
            {Object.values(cart).map((item, index) => (
              <Col key={index} xs={12} md={6} lg={4}>
                <Card style={{ width: "18rem" }} className="mb-4">
                  <Card.Body>
                    <Card.Title>{item.packName}</Card.Title>
                    <Card.Text>Price: RM {item.packPrice}</Card.Text>
                    <Card.Text>Quantity: {item.quantity}</Card.Text>
                    <Card.Text>Number of Trees: {item.numOfTree}</Card.Text>
                    <Card.Text>
                      Total: RM {item.packPrice * item.quantity}
                    </Card.Text>
                  </Card.Body>
                </Card>
              </Col>
            ))}
          </Row>

          <div className=" mb-5">
            <b>Total Price:</b> RM {totalPrice} | <b>Total Number of Trees</b>:{" "}
            {totalNumTree}
          </div>

          <Form onSubmit={handlePlaceOrder}>
            <h5>Certification Details</h5>
            <Form.Group controlId="customerName">
              <Form.Label>Name</Form.Label>
              <Form.Control
                type="text"
                placeholder="Full Name"
                value={customerName}
                onChange={(e) => setCustomerName(e.target.value)}
              />
            </Form.Group>
            <Form.Group controlId="customerEmail" className="my-3">
              <Form.Label>Email</Form.Label>
              <Form.Control
                type="email"
                placeholder="Email"
                value={customerEmail}
                onChange={(e) => setCustomerEmail(e.target.value)}
              />
            </Form.Group>
            <Form.Group controlId="customerDesc" className="my-3">
              <Form.Label>Description</Form.Label>
              <Form.Control
                as="textarea"
                placeholder="I hope this tree will witness the future as I grow older..."
                value={customerDesc}
                onChange={(e) => setCustomerDesc(e.target.value)}
              />
            </Form.Group>
            <Button
              type="submit"
              variant="success"
              className="my-2"
              disabled={isSubmitting}
            >
              {isSubmitting ? (
                <>
                  <Spinner
                    animation="border"
                    size="sm"
                    className="me-2"
                  />
                  Submitting...
                </>
              ) : (
                "Submit and proceed to payment"
              )}
            </Button>
          </Form>
        </>
      ) : (
        <div className="my-4">
          <Elements stripe={stripePromise}>
            <PaymentForm
              amount={paymentIntent} // convert to cents
              custName={customerName}
              custEmail={customerEmail}
              onSuccess={handlePaymentSuccess}
            />
          </Elements>
        </div>
      )}
    </Container>
  );
};

export default Checkout;