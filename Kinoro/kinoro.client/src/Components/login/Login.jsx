import React , {useEffect, useState} from 'react'
import { useNavigate } from 'react-router-dom'
import Cookies from 'js-cookie';

import { Container, Row, Col, Form, FloatingLabel, Button, InputGroup, FormControl } from 'react-bootstrap'
import { FaEyeSlash, FaEye } from 'react-icons/fa'

const Login = ({setIsAuthenticated}) => {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showpassword, setShowpassword] = useState(false);
  const [rememberMe, setRememberMe] = useState(false);
  const usenavigate = useNavigate();

  const submitLogin = async (e) => {
    e.preventDefault();

    if (validateAuth()) {
      try {
        const response = await fetch("https://localhost:7027/api/Auth/login", {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({ email, password }),
        });

        const data = await response.json();

        if (response.ok) {
          //check cookie
          if (rememberMe) {
            Cookies.set("rememberedEmail", email, { expires: 7 });
          } else {
            Cookies.remove("rememberedEmail");
          }
          //store userId in localStorage
          localStorage.setItem("user", JSON.stringify(data.response));
          setIsAuthenticated(true);
          authSuccess();
        } else {
          authFail(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    }
  }

  const rememberedEmail = Cookies.get('rememberedEmail');
  useEffect(() => {
    if (rememberedEmail) {
      setEmail(rememberedEmail);
      setRememberMe(true);
    }
  }, [rememberedEmail]);

  const handleRememberChange = (e) => {
    setRememberMe(e.target.checked);
  };

  const handleTogglePassword = () => {
    setShowpassword(!showpassword);
  }
  
  const validateAuth = () => {
    let result = true;
    if (email === '' || email === null) {
        result = false;
        alert('Please Enter Username');
    }
    if (password === '' || password === null) {
        result = false;
        alert('Please Enter Password');
    }
    return result;
  }

  const authSuccess = () => {
    usenavigate("/dashboard");
  }

  const authFail = (message) => {
    alert(message);
  }

  return (
    <div className="login-container">
      <Container className="py-3 py-md-5 py-xl-8">
        <Row>
          <Col>
            <div className="mb-5 text-center">
              <h2 className="display-5 fw-bold">Sign In</h2>
              <p className="m-0">
                Don't have an account? <a href="/register">Sign up</a>
              </p>
            </div>
          </Col>
        </Row>
        <Row className="justify-content-center">
          <Col xs={12} lg={10} xl={8}>
            <Row className="gy-5 justify-content-center">
              <Col xs={12} lg={5}>
                <Form onSubmit={submitLogin}>
                  <Row className="gy-3 overflow-hidden">
                    <Col xs={12}>
                      <FloatingLabel controlId="email" label="Email">
                        <FormControl
                          type="email"
                          value={email}
                          onChange={(e) => setEmail(e.target.value)}
                          placeholder="Email"
                          required
                        />
                      </FloatingLabel>
                    </Col>
                    <Col xs={12}>
                      <InputGroup>
                        <FloatingLabel controlId="password" label="Password">
                          <FormControl
                            type={showpassword ? "text" : "password"}
                            value={password}
                            onChange={(e) => setPassword(e.target.value)}
                            placeholder="Password"
                            required
                          />
                        </FloatingLabel>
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
                    </Col>
                    <Col xs={12}>
                      <Row className="justify-content-between">
                        <Col xs={6}>
                          <Form.Check
                            type="checkbox"
                            id="remember"
                            label="Remember me"
                            checked={rememberMe}
                            onChange={handleRememberChange}
                          />
                        </Col>
                        <Col xs={6} className="text-end">
                          <a
                            href="/recovery"
                            className="link-secondary text-decoration-none"
                          >
                            Forgot password?
                          </a>
                        </Col>
                      </Row>
                    </Col>
                    <Col xs={12}>
                      <div className="d-grid">
                        <Button variant="dark" size="lg" type="submit">
                          Log In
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
    </div>
  );
}

export default Login