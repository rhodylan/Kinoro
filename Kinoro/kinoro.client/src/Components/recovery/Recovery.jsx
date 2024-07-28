import React, {useState} from 'react'
import { useNavigate } from 'react-router-dom'

import { Container, Row, Col, Form, Button} from 'react-bootstrap';

const Recovery = () => {
  const [email, setEmail] = useState("");
  const usenavigate = useNavigate();

  const recovery = async (e) => {
    e.preventDefault();

    try{
        const response = await fetch("https://localhost:8080/api/Auth/recovery", {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({ email }),
        });

        const data = await response.json();

        if (response.ok) {
          alert("Recovery email sent successfully");
        } else {
          alert(data.message);
        }

    }catch(error){
        console.error("Error:", error);
        alert("An error occurred. Please try again");
    }
  };

  return (
    <Container className="recovery-container py-3 py-md-5 py-xl-8">
      <h2 className="display-5 fw-bold text-center">Recover Your Account</h2>
      <p className="text-center mx-2">
        Enter your email address below to recover your account.
      </p>
      <Row className="justify-content-center">
        <Col xs={12} lg={10} xl={8}>
          <Row className="gy-5 justify-content-center">
            <Col xs={12} lg={5}>
              <Form onSubmit={recovery}>
                <Row className="gy-3 overflow-hidden">
                  <Col xs={12}>
                    <Form.Floating>
                      <Form.Control
                        type="email"
                        value={email}
                        onChange={(e) => setEmail(e.target.value)}
                        id="email"
                        placeholder="Email"
                        required
                      />
                      <Form.Label htmlFor="email">Email</Form.Label>
                    </Form.Floating>
                  </Col>
                  <Col xs={12}>
                    <div className="d-grid">
                      <Button
                        variant="dark"
                        className="btn-lg rounded-0 fs-6"
                        type="submit"
                      >
                        Reset Password
                      </Button>
                    </div>
                  </Col>
                </Row>
              </Form>
            </Col>
          </Row>
        </Col>
      </Row>
    </Container>
  );
}

export default Recovery