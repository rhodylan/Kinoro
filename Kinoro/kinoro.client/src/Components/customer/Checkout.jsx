import React, { useState, useEffect } from "react";
import { BrowserRouter as Router, Route, useNavigate } from "react-router-dom";
import { Container, Card, Button, Form, Row, Col } from "react-bootstrap";

const Checkout = ({ cart, setCart }) => {
  
  const [customerName, setCustomerName] = useState("");
  const [customerEmail, setCustomerEmail] = useState("");
  const [customerDesc, setCustomerDesc] = useState("");

  const navigate = useNavigate();

  const handleAddNewPackage = () => {
    navigate("/customer/place-order", { state: { cart } });
  };  
  
  const totalPrice = Object.values(cart).reduce((acc, item) => acc + (item.packPrice * item.quantity), 0);
  const totalNumTree = Object.values(cart).reduce((acc, item) => acc + (item.numOfTree * item.quantity), 0);

  const handlePlaceOrder = async (e) => {
    e.preventDefault();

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
        alert("Order is placed! Keep your track of your order at Track Order section.");
        setCart({}); //empty the cart
      } else {
        alert(data.message);
      }
      
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  };

  return (
    <Container className="mt-5">
      <h3>Checkout</h3>
      <Button variant="success" onClick={handleAddNewPackage} className="mb-3">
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
        <Button type="submit" variant="success" className="my-2">
          Submit and proceed to payment
        </Button>
      </Form>
    </Container>
  );
};

export default Checkout;