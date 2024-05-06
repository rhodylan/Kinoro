import React, {useState} from 'react'
import { useNavigate } from 'react-router-dom'
import Plant from '../../assets/plant.jpg'

import { Container, Row, Col, Form, Button, InputGroup, Card} from 'react-bootstrap'
import { FaEyeSlash, FaEye } from 'react-icons/fa'

const Register = () => {
  const [fullname, setFullname] = useState('');
  const [username, setUsername] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showpassword, setShowpassword] = useState(false);
  const [contactnum, setContactnum] = useState('');
  const [role, setRole] = useState('user');
  const usenavigate = useNavigate();

  const register = async (e) => {
    e.preventDefault();

    try{
      const response = await fetch("https://localhost:7027/api/Auth", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ fullname, username, email, password, role, contactnum }),
      });

      const data = await response.json();

      if (response.ok) {
        alert("Registration successful");
        usenavigate("/login");
      } else {
        alert(data.message);
      }

    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  }

  const handleTogglePassword = () => {
    setShowpassword(!showpassword);
  }

  return (
    <Container className="register-container my-2">
      <Row className="justify-content-center align-items-center vh-100 mb-2">
        {/* <Col md={6}>
          <img
            src={Plant}
            alt="People plant tree"
            className="img-fluid rounded"
          />
        </Col> */}
        <Col md={8} py={3} px={5} xs={12}>
          <Card className='rounded shadow-sm'>
            <Card.Body>
              <header className="display-5 fw-bold text-center">
            <h2>Sign Up</h2>
          </header>
          <p className="text-center mb-4">
            Already have an account? <a href="/login">Sign in</a>
          </p>
          <Form onSubmit={register}>
            <Row>
              <Col md={6} className="mb-3">
                <Form.Group controlId="fullname">
                  <Form.Label>Full Name</Form.Label>
                  <Form.Control
                    type="text"
                    value={fullname}
                    onChange={(e) => setFullname(e.target.value)}
                    placeholder="John Doe"
                    required
                  />
                  <Form.Text>Full name as per identification.</Form.Text>
                </Form.Group>
              </Col>
              <Col md={6}>
                <Form.Group controlId="username" className="mb-3">
                  <Form.Label>Username</Form.Label>
                  <Form.Control
                    type="text"
                    value={username}
                    onChange={(e) => setUsername(e.target.value)}
                    placeholder="johndoe23"
                    required
                  />
                  <Form.Text>Username must be unique.</Form.Text>
                </Form.Group>
              </Col>
              <Col md={12}>
                <Form.Group controlId="email">
                  <Form.Label>Email Address</Form.Label>
                  <Form.Control
                    type="email"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    placeholder="johndoe@example.com"
                    required
                  />
                </Form.Group>
              </Col>
              <Col md={12} className="my-3">
                <Form.Group controlId="password" className="position-relative">
                  <Form.Label>Password</Form.Label>
                  <InputGroup>
                    <Form.Control
                      type={showpassword ? "text" : "password"}
                      value={password}
                      onChange={(e) => setPassword(e.target.value)}
                      placeholder="*********"
                      required
                    />
                    <Button
                      variant="outline-light"
                      onClick={handleTogglePassword}
                      aria-label={
                        showpassword ? "Hide password" : "Show password"
                      }
                      className="bg-dark border-0"
                      style={{ color: "white" }}
                    >
                      {showpassword ? <FaEyeSlash /> : <FaEye />}
                    </Button>
                  </InputGroup>
                  <Form.Text>
                    Your password must be at least 8 characters long.
                  </Form.Text>
                </Form.Group>
              </Col>
              <Col md={12} className="mb-3">
                <Form.Group controlId="contactnum">
                  <Form.Label>Contact number</Form.Label>
                  <Form.Control
                    type="number"
                    value={contactnum}
                    onChange={(e) => setContactnum(e.target.value)}
                    placeholder="012122234"
                    required
                  />
                </Form.Group>
              </Col>
              <Col md={12} className="mb-2">
                <Form.Group controlId="agreeTerms">
                  <Form.Check
                    type="checkbox"
                    label={
                      <span>
                        I agree to the{" "}
                        <a href="/terms" target="_blank">
                          terms and conditions
                        </a>
                        .
                      </span>
                    }
                    required
                  />
                </Form.Group>
              </Col>
              <Col md={12}>
                <Button
                  variant="dark"
                  type="submit"
                  className="btn-lg rounded fs-6 w-100"
                >
                  Register
                </Button>
              </Col>
            </Row>
          </Form>
            </Card.Body>
          </Card>
          
        </Col>
      </Row>
    </Container>
  );
}

export default Register