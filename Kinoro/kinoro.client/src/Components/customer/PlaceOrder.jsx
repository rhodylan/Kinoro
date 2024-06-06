import React, { useState, useEffect } from 'react'
import { BrowserRouter as Router, Route, useNavigate} from 'react-router-dom'

import {Container, Row, Card, Col, Button, Form, InputGroup, Modal, ButtonGroup} from 'react-bootstrap'
import {FaSearch, FaShoppingCart, FaEdit, FaTrash} from 'react-icons/fa'

const PlaceOrder = ({cart, setCart}) => {
  const [orgList, setOrgList] = useState([{}]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState("");
  const [filteredOrgs, setFilteredOrgs] = useState([]);
  const [showDetailsModal, setDetailsShowModal] = useState(false);
  const [showOfferModal, setOfferShowModal] = useState(false);
  const [selectedOrg, setSelectedOrg] = useState(null);
  const [packages, setPackages] = useState([]);
  const [selectedOrgId, setSelectedOrgId] = useState(null);

  const [quantities, setQuantities] = useState({});
  const [showCartModal, setCartShowModal] = useState(false);

  const navigate = useNavigate();

  useEffect(() => {
    const fetchAllOrg = async () => {
      setLoading(true);
      try {
        const response = await fetch(
          `https://localhost:7027/api/Organization`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setOrgList(data);
          setFilteredOrgs(data);
        } else {
          alert(data.message);
        }
      } catch (err) {
        console.log("Error:", err);
        alert("An error occurred, please try again");
      }
      setLoading(false);
    };

    if (loading) {
      fetchAllOrg();
    }
  });

  const handleSearchSubmit = (e) => {
    e.preventDefault();
    const results = orgList.filter(
      (org) =>
        org.orgName &&
        org.orgName.toLowerCase().includes(searchTerm.toLowerCase())
    );
    setFilteredOrgs(results);
  };

  const handleViewOffer = async (orgId) => {
    try {
      const response = await fetch(`https://localhost:7027/api/Package?orgId=${orgId}`, {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json'
        }
      });
  
      const data = await response.json();
  
      if (response.ok) {
        setPackages(data);
        setQuantities(data.reduce((acc, pkg) => ({
          ...acc,
          [pkg.packageId]: 1 // Initialize each package quantity to 1
        }), {}));
        setOfferShowModal(true);
        setSelectedOrgId(orgId);
      } else {
        alert(data.message);
      }
  
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred, please try again");
    }
  }

  const handleQuantityChange = (pkgId, delta) => {
    setQuantities((prev) => ({
      ...prev,
      [pkgId]: Math.max(1, (prev[pkgId] || 0) + delta),
    }));
  };

  const handleAddToCart = (pkg) => {
    setCart((prevCart) => {
      // Check if the cart is empty or if the selected package's organization matches the cart's organization
      if (
        Object.keys(prevCart).length === 0 ||
        Object.values(prevCart).some(item => item.orgId === pkg.orgId)
      ) {
        const updatedCart = { ...prevCart };
        const pkgId = pkg.packId;
  
        if (updatedCart[pkgId]) {
          updatedCart[pkgId].quantity += quantities[pkgId];
        } else {
          updatedCart[pkgId] = { ...pkg, quantity: quantities[pkgId] };
        }
  
        alert(`${quantities[pkg.packId]} ${pkg.packName}(s) added to cart.`);
        return updatedCart;
      } else {
        alert("You can only select packages from one organization.");
        return prevCart; // No change to the cart
      }
    });
  };

  const handleUpdateCart = (pkgId) => {
    setCart((prevCart) => {
      const updatedCart = { ...prevCart };
      if (updatedCart[pkgId]) {
        updatedCart[pkgId].quantity = quantities[pkgId];
      }
      return updatedCart;
    });
  };

  const handleRemoveFromCart = (pkgId) => {
    setCart((prevCart) => {
      const updatedCart = { ...prevCart };
      delete updatedCart[pkgId];
      return updatedCart;
    });
  };

  const cartItemCount = Object.values(cart).reduce((acc, item) => acc + item.quantity, 0);
  const totalPrice = Object.values(cart).reduce((acc, item) => acc + (item.packPrice * item.quantity), 0);

  const handleDetailOrg = (org) => {
    setSelectedOrg(org);
    setDetailsShowModal(true);
  }

  const handleDetailsCloseModal = () => {
    setDetailsShowModal(false);
  }

  const handleOfferCloseModal = () => {
    setOfferShowModal(false);
  }

  const handleShowCart = () => setCartShowModal(true);
  const handleCloseCart = () => setCartShowModal(false);

  const handleProceedToCheckout = () => {
    // if the cart is empty, send alert
    if (Object.keys(cart).length === 0) {
      alert("Your cart is empty. Please add some items to proceed.");
      return;
    }
  
    navigate('/customer/checkout', {state: {cart}});
  }

  return (
    <Container className="mt-5">
      <h3>Place Order</h3>
      <p className="mb-3">
        Feel free to look into the organization available and place your order.
      </p>
      <Button variant="outline-primary" onClick={handleShowCart}>
        <FaShoppingCart /> Cart ({cartItemCount})
      </Button>
      <Form className="my-4" onSubmit={handleSearchSubmit}>
        <Form.Group controlId="orgSearch">
          <Form.Label>Search for organization</Form.Label>
          <InputGroup>
            <Form.Control
              type="text"
              value={searchTerm}
              placeholder="Enter organization name"
              onChange={(e) => setSearchTerm(e.target.value)}
            />
            <Button variant="primary" type="submit">
              <FaSearch />
            </Button>
          </InputGroup>
        </Form.Group>
      </Form>

      {filteredOrgs.length > 0 ? (
        <Row>
          {filteredOrgs.map((org, index) => (
            <Col key={org.orgId || index} sm={12} md={6} lg={4}>
              <Card style={{ width: "18rem" }} className="mb-4">
                <Card.Body>
                  <Card.Title>{org.orgName}</Card.Title>
                  <Card.Text>{org.orgDesc}</Card.Text>
                  <Button
                    variant="success"
                    onClick={() => handleDetailOrg(org)}
                  >
                    More Details
                  </Button>
                  <Button
                    variant="primary"
                    className="mx-2"
                    onClick={() => handleViewOffer(org.orgId)}
                  >
                    View Offer
                  </Button>
                </Card.Body>
              </Card>
            </Col>
          ))}
        </Row>
      ) : (
        <p>No organization found</p>
      )}

      {/* Modal to show organization details */}
      <Modal show={showDetailsModal} onHide={handleDetailsCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Organization Details</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedOrg ? (
            <>
              <p>Organization Name: {selectedOrg.orgName}</p>
              <p>Email: {selectedOrg.orgEmail}</p>
              <p>Contact: {selectedOrg.orgContact}</p>
              <p>Description: {selectedOrg.orgDesc}</p>
            </>
          ) : (
            <p>Fail to load organization detail</p>
          )}
        </Modal.Body>
      </Modal>

      {/* Modal to show organization packages */}
      <Modal show={showOfferModal} onHide={handleOfferCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Packages</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {packages.length > 0 ? (
            packages.map((pkg, index) => (
              <Card key={pkg.packageId || index} className="mb-3">
                <Card.Body>
                  <Card.Title>{pkg.packName}</Card.Title>
                  <Card.Text>{pkg.packDesc}</Card.Text>
                  <Card.Text>Price: RM {pkg.packPrice}</Card.Text>
                  <Card.Text>Number of Trees: {pkg.numOfTree}</Card.Text>
                  <div className="d-flex align-items-center">
                    <ButtonGroup>
                      <Button
                        variant="outline-secondary"
                        onClick={() => handleQuantityChange(pkg.packId, -1)}
                      >
                        -
                      </Button>
                      <Button variant="outlined-primary" disabled>
                        {quantities[pkg.packId] || 0}
                      </Button>
                      <Button
                        variant="outline-secondary"
                        onClick={() => handleQuantityChange(pkg.packId, 1)}
                      >
                        +
                      </Button>
                    </ButtonGroup>
                  </div>
                  <Button
                    variant="primary"
                    className="mt-3"
                    onClick={() => handleAddToCart(pkg)}
                  >
                    Add to Cart
                  </Button>
                </Card.Body>
              </Card>
            ))
          ) : (
            <p>No packages found for this organization.</p>
          )}
        </Modal.Body>
      </Modal>

      {/* Modal to display cart items */}
      <Modal show={showCartModal} onHide={handleCloseCart}>
        <Modal.Header closeButton>
          <Modal.Title>Cart</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {cartItemCount > 0 ? (
            Object.values(cart).map((item, index) => (
              <Card key={item._id || index} className="mb-3">
                <Card.Body>
                  <Card.Title>{item.packName}</Card.Title>
                  <Card.Text>{item.packDesc}</Card.Text>
                  <Card.Text>Price: RM {item.packPrice}</Card.Text>
                  <Card.Text>Quantity: {item.quantity}</Card.Text>
                  <Card.Text>
                    Total: RM {item.packPrice * item.quantity}
                  </Card.Text>
                  <div className="d-flex align-items-center">
                    <ButtonGroup>
                      <Button
                        variant="outline-secondary"
                        onClick={() => handleQuantityChange(item.packId, -1)}
                      >
                        -
                      </Button>
                      <Button variant="outlined-primary" disabled>
                        {quantities[item.packId] || 0}
                      </Button>
                      <Button
                        variant="outline-secondary"
                        onClick={() => handleQuantityChange(item.packId, 1)}
                      >
                        +
                      </Button>
                    </ButtonGroup>
                  </div>
                </Card.Body>
                <div
                  style={{
                    position: "absolute",
                    top: "10px",
                    right: "10px",
                    display: "flex",
                    gap: "10px",
                  }}
                >
                  <FaEdit
                    size={20}
                    style={{ cursor: "pointer", color: "blue" }}
                    onClick={() => handleUpdateCart(item.packId)}
                  />
                  <FaTrash
                    size={20}
                    style={{ cursor: "pointer", color: "red" }}
                    onClick={() => handleRemoveFromCart(item.packId)}
                  />
                </div>
              </Card>
            ))
          ) : (
            <p>Your cart is empty.</p>
          )}
          <div className="mt-3">
            <h5>Total Price: RM {totalPrice}</h5>
          </div>
        </Modal.Body>
        <Modal.Footer>
          <Button variant="success" onClick={handleProceedToCheckout}>
            Proceed to checkout
          </Button>
        </Modal.Footer>
      </Modal>
    </Container>
  );
};

export default PlaceOrder;