import React, { useState, useEffect } from 'react'
import { BrowserRouter as Router, Route, useNavigate} from 'react-router-dom'

import {Container, Row, Card, Col, Button, Form, InputGroup, Modal, ButtonGroup, Badge} from 'react-bootstrap'
import {FaSearch, FaShoppingCart, FaEdit, FaEnvelope, FaPhone, FaInfoCircle, FaPlus, FaMinus, FaTrashAlt, FaArrowRight} from 'react-icons/fa'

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

      const updatedCart = { ...prevCart };
      const pkgId = pkg.packId;

      if (updatedCart[pkgId]) {
        updatedCart[pkgId].quantity += quantities[pkgId];
      } else {
        updatedCart[pkgId] = { ...pkg, quantity: quantities[pkgId] };
      }

      alert(`${quantities[pkg.packId]} ${pkg.packName}(s) added to cart.`);
      return updatedCart;

      // if (
      //   Object.keys(prevCart).length === 0 ||
      //   Object.values(prevCart).some(item => item.orgId === pkg.orgId)
      // ) {
      //   const updatedCart = { ...prevCart };
      //   const pkgId = pkg.packId;

      //   if (updatedCart[pkgId]) {
      //     updatedCart[pkgId].quantity += quantities[pkgId];
      //   } else {
      //     updatedCart[pkgId] = { ...pkg, quantity: quantities[pkgId] };
      //   }

      //   alert(`${quantities[pkg.packId]} ${pkg.packName}(s) added to cart.`);
      //   return updatedCart;
      // } else {
      //   alert("You can only select packages from one organization.");
      //   return prevCart; // No change to the cart
      // }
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
      <Row className="mb-4 text-center">
        <Col>
          <h3>Place Order</h3>
          <p>
            Feel free to look into the available organizations and place your
            order.
          </p>
        </Col>
      </Row>

      <Row className="mb-4">
        <Col className="d-flex justify-content-end">
          <Button variant="outline-primary" onClick={handleShowCart}>
            <FaShoppingCart /> Cart ({cartItemCount})
          </Button>
        </Col>
      </Row>

      <Row className="mb-4">
        <Col>
          <Form onSubmit={handleSearchSubmit}>
            <Form.Group controlId="orgSearch">
              <Form.Label>Search for an organization</Form.Label>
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
        </Col>
      </Row>

      {filteredOrgs.length > 0 ? (
        <Row>
          {filteredOrgs.map((org, index) => (
            <Col
              key={org.orgId || index}
              sm={12}
              md={6}
              lg={4}
              className="mb-4"
            >
              <Card className="h-100 shadow-sm">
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
        <Row className="text-center">
          <Col>
            <p>No organization found</p>
          </Col>
        </Row>
      )}

      {/* Modal to show organization details */}
      <Modal show={showDetailsModal} onHide={handleDetailsCloseModal} centered>
        <Modal.Header closeButton>
          <Modal.Title>Organization Details</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedOrg ? (
            <Card className="shadow-sm">
              <Card.Body>
                <Card.Title>{selectedOrg.orgName}</Card.Title>
                <Card.Text>
                  <FaEnvelope /> <strong>Email:</strong> {selectedOrg.orgEmail}
                </Card.Text>
                <Card.Text>
                  <FaPhone /> <strong>Contact:</strong> {selectedOrg.orgContact}
                </Card.Text>
                <Card.Text>
                  <FaInfoCircle /> <strong>Description:</strong>{" "}
                  {selectedOrg.orgDesc}
                </Card.Text>
              </Card.Body>
            </Card>
          ) : (
            <p className="text-danger">Failed to load organization details</p>
          )}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="secondary" onClick={handleDetailsCloseModal}>
            Close
          </Button>
        </Modal.Footer>
      </Modal>

      {/* Modal to show organization packages */}
      <Modal show={showOfferModal} onHide={handleOfferCloseModal} size="lg">
        <Modal.Header closeButton>
          <Modal.Title>Packages</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {packages.length > 0 ? (
            packages.map((pkg, index) => (
              <Card key={pkg.packageId || index} className="mb-4 shadow-sm">
                <Card.Body>
                  <Card.Title>{pkg.packName}</Card.Title>
                  <Card.Text className="text-muted">{pkg.packDesc}</Card.Text>
                  <Card.Text>
                    <strong>Price:</strong> RM {pkg.packPrice}
                  </Card.Text>
                  <Card.Text>
                    <strong>Number of Trees:</strong> {pkg.numOfTree}
                  </Card.Text>
                  <div className="d-flex align-items-center justify-content-between">
                    <ButtonGroup>
                      <Button
                        variant="outline-secondary"
                        onClick={() => handleQuantityChange(pkg.packId, -1)}
                      >
                        <FaMinus />
                      </Button>
                      <Button variant="light" disabled>
                        {quantities[pkg.packId] || 0}
                      </Button>
                      <Button
                        variant="outline-secondary"
                        onClick={() => handleQuantityChange(pkg.packId, 1)}
                      >
                        <FaPlus />
                      </Button>
                    </ButtonGroup>
                    <Button
                      variant="primary"
                      onClick={() => handleAddToCart(pkg)}
                    >
                      Add to Cart
                    </Button>
                  </div>
                </Card.Body>
              </Card>
            ))
          ) : (
            <p className="text-center text-muted">
              No packages found for this organization.
            </p>
          )}
        </Modal.Body>
      </Modal>

      {/* Modal to display cart items */}
      <Modal show={showCartModal}>
        <Modal.Header className="bg-dark text-white">
          <Modal.Title>
            <FaShoppingCart className="me-2" />
            Your cart
          </Modal.Title>
          <Button onClick={handleCloseCart} className="btn-close bg-light" />
        </Modal.Header>
        <Modal.Body className="bg-light">
          {Object.values(cart).length > 0 ? (
            <>
              {Object.values(cart).map((item, index) => (
                <Card
                  key={item._id || index}
                  className="mb-3 border-0 shadow-sm"
                >
                  <Card.Body>
                    <Row>
                      <Col md={8}>
                        <div className="d-flex flex-wrap align-items-center">
                          <Card.Title className="text-primary mb-0 me-2">
                            {item.packName}
                          </Card.Title>
                          <p className="text-muted mb-0">from {orgList.find(org => org.orgId === item.orgId)?.orgName || item.orgId}</p>
                        </div>
                        <Card.Text className="text-muted my-4">
                          {item.packDesc}
                        </Card.Text>
                      </Col>
                      <Col md={4} className="text-end">
                        <h5>RM {item.packPrice * item.quantity}</h5>
                        <Badge bg="info" className="mb-2">
                          RM {item.packPrice} each
                        </Badge>
                      </Col>
                    </Row>
                    <Row className="mt-3 align-items-center">
                      <Col xs={6} md={4}>
                        <div className="d-flex align-items-center">
                          <Button
                            variant="outline-secondary"
                            size="sm"
                            onClick={() =>
                              handleQuantityChange(item.packId, -1)
                            }
                          >
                            <FaMinus />
                          </Button>
                          <span className="mx-2 fw-bold">
                            {quantities[item.packId] || 0}
                          </span>
                          <Button
                            variant="outline-secondary"
                            size="sm"
                            onClick={() => handleQuantityChange(item.packId, 1)}
                          >
                            <FaPlus />
                          </Button>
                        </div>
                      </Col>
                      <Col xs={6} md={8} className="text-end">
                        <Button
                          variant="outline-primary"
                          size="sm"
                          className="me-2"
                          onClick={() => handleUpdateCart(item.packId)}
                        >
                          <FaEdit /> Edit
                        </Button>
                        <Button
                          variant="outline-danger"
                          size="sm"
                          onClick={() => handleRemoveFromCart(item.packId)}
                        >
                          <FaTrashAlt /> Remove
                        </Button>
                      </Col>
                    </Row>
                  </Card.Body>
                </Card>
              ))}
              <Card className="border-0 bg-white shadow">
                <Card.Body>
                  <Row className="align-items-center">
                    <Col>
                      <h4 className="mb-0">Total</h4>
                    </Col>
                    <Col className="text-end">
                      <h3 className="text-primary mb-0">RM {totalPrice}</h3>
                    </Col>
                  </Row>
                </Card.Body>
              </Card>
            </>
          ) : (
            <div className="text-center py-5">
              <FaShoppingCart size={50} className="text-muted mb-3" />
              <h4 className="text-muted">Your cart is empty</h4>
              <p className="text-muted">Add some items to get started!</p>
            </div>
          )}
        </Modal.Body>
        <Modal.Footer className="justify-content-between">
          <Button variant="outline-danger" onClick={handleCloseCart}>
            Continue Shopping
          </Button>
          <Button
            variant="success"
            onClick={handleProceedToCheckout}
            disabled={Object.values(cart).length === 0}
          >
            Proceed to Checkout <FaArrowRight className="ms-2" />
          </Button>
        </Modal.Footer>
      </Modal>
    </Container>
  );
};

export default PlaceOrder;