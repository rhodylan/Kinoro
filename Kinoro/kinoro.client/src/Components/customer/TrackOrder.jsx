import React, { useState, useEffect } from 'react'
import ReCAPTCHA from "react-google-recaptcha";

import { Container, Form, Button, ListGroup, Card, Row, Col, Modal, Spinner } from 'react-bootstrap'
import { FaDownload } from 'react-icons/fa';
import LoadingSpinner from '../../containers/loadingSpinner/LoadingSpinner';

const TrackOrder = () => {
  const [orderInfo, setOrderInfo] = useState({});
  const [certInfo, setCertInfo] = useState({});
  const [orderId, setOrderId] = useState("");
  const [loading, setLoading] = useState(false);
  const [captcha, setCaptcha] = useState(null);
  const [otpCode, setOtpCode] = useState("");
  const [otpModal, setOtpModal] = useState(false);
  const [custEmail, setCustEmail] = useState("");
  const [isSubmitting, setIsSubmitting] = useState(false);

  //timeout and resendOtp
  const [resendTimer, setResendTimer] = useState(60);
  const [lockTimer, setLockTimer] = useState(null);
  const [canResend, setCanResend] = useState(false);
  const [attempts, setAttempts] = useState(0);
  const [isLocked, setIsLocked] = useState(false);

  const handleSubmitTrackOrder = async (e) => {
    setLoading(true);
    setIsSubmitting(true);

    try {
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
          }
        }
      } else {
        alert("No related information found. Please recheck your Order ID or contact us.");
      }
    } catch (error) {
      console.error("Error: ", error);
      alert("Failed to fetch order details. Please try again.");
    } finally {
      setLoading(false);
      setIsSubmitting(false);
    }
  };

  const verifyEmail = async (e) => {
    e.preventDefault();

    try {
      const response = await fetch(
        `https://localhost:7027/api/Order/verifyOrder?orderId=${orderId}`,
        {
          method: "GET",
          headers: {
            "Content-Type": "application/json",
          },
        }
      );

      const data = await response.json();

      //don't forget to remove this line
      console.log(data);

      if (response.ok) {
        setOtpCode(data.code.toString());
        setCustEmail(data.custEmail);
        setOtpModal(true);
        alert("Email verification sent successfully.");
      } else {
        alert(data.message || "Failed to send email verification.");
      }
    } catch (error) {
      console.error("Error: ", error);
      alert("Failed to send email verification. Please try again.");
    }
  };

  const verifyOtp = (enteredOtp) => {

    const now = new Date().getTime();
    
    if (lockTimer && now < lockTimer) {
      const remainingTime = Math.ceil((lockUntil - now) / 1000 / 60);
      alert(`Too many invalid attempts. Please try again in ${remainingTime} minutes.`);
      return;
    }

    if (enteredOtp === otpCode) {
      setOtpModal(false);
      alert("OTP code verified successfully.");
      handleSubmitTrackOrder();
      setAttempts(0);
      setLockTimer(null);
    } else {
      const newAttempts = attempts + 1;
      setAttempts(newAttempts);
      if (newAttempts >= 3) {
        const threemin = new Date().getTime() + 3 * 60 * 1000;
        setLockTimer(threemin);
        setIsLocked(true);
        alert("Too many invalid attempts. Please try again later.");
      } else {
        alert(`Invalid OTP code. You have ${3 - newAttempts} attempts remaining.`);
        //reset the input fields
        [0, 1, 2, 3, 4, 5].forEach(index => {
          document.getElementById(`otp-${index}`).value = '';
        });
        document.getElementById('otp-0').focus();
      }
    }
  };

  const handleChange = (e, index) => {
    const { value } = e.target;
    
    if (/^\d*$/.test(value)) {
      // Update the input field
      e.target.value = value;
  
      // Collect OTP from all input fields
      const otpArray = Array.from({ length: 6 }, (_, i) => 
        document.getElementById(`otp-${i}`).value
      );
  
      // Move focus to the next input field if value is entered and not the last input
      if (value !== '' && index < 5) {
        document.getElementById(`otp-${index + 1}`).focus();
      }
  
      // Verify OTP immediately when all 6 digits are entered
      if (otpArray.every(digit => digit !== '')) {
        const enteredOtp = otpArray.join("");
        setTimeout(() => {
          verifyOtp(enteredOtp);
        }, 500);
      }
    }
  };

  const handleResendOtp = () => {
    setResendTimer(60);
    setCanResend(false);
    setAttempts(0);
    setIsLocked(false);
    setLockTimer(null);
  }

  // Mask the customer email
  const maskEmail = (email) => {
    if (!email) return '';
    const [name, domain] = email.split('@');
    const maskedName = name[0] + '*'.repeat(name.length - 2) + name[name.length - 1];
    return maskedName + '@' + domain;
  }

  const maskedEmail = maskEmail(custEmail);

  useEffect(() => {
    if (otpModal) {
      // Clear all input fields
      [0, 1, 2, 3, 4, 5].forEach(index => {
        document.getElementById(`otp-${index}`).value = '';
      });
      document.getElementById('otp-0').focus();
      setResendTimer(60);
      setCanResend(false);
      setAttempts(0);
      setIsLocked(false);
      setLockTimer(null);
    }
  }, [otpModal]);

  useEffect(() => {
    let interval;
    const checkLockAndTimer = () => {
      const now = new Date().getTime();
      if (lockTimer && now >= lockTimer) {
        setIsLocked(false);
        setLockTimer(null);
        setAttempts(0);
      }
      if (resendTimer > 0 && !canResend) {
        setResendTimer((prevTimer) => prevTimer - 1);
      } else if (resendTimer === 0 && !canResend) {
        setCanResend(true);
      }
    };
  
    if (!isLocked || resendTimer > 0) {
      interval = setInterval(checkLockAndTimer, 1000);
    }
  
    return () => clearInterval(interval);
  }, [resendTimer, canResend, isLocked, lockTimer]);

  return (
    <Container className="mt-5">
      <Card className="p-4">
        <h3 className="mb-3">Track Order</h3>
        <p>
          Track your order here. You may also download the certificate and image
          once the order is completed.
        </p>

        <Form onSubmit={verifyEmail}>
          <Form.Group controlId="orderId" className="my-3">
            <Form.Label>Order ID</Form.Label>
            <Form.Control
              type="text"
              placeholder="Enter order ID: For example, OD013"
              value={orderId}
              onChange={(e) => setOrderId(e.target.value)}
              required
            />
          </Form.Group>
          <ReCAPTCHA
            sitekey="6LerdREqAAAAAKgAnfAesHwQr5-PeKO4NR8JHDns"
            onChange={(captcha) => {
              setCaptcha(captcha);
            }}
          />
          <Button
            variant="primary"
            type="submit"
            disabled={!captcha}
            className="my-3"
          >
            {isSubmitting ? (
              <>
                <Spinner animation="border" size="sm" className="me-2" />
                Verifying...
              </>
            ) : (
              "Submit"
            )}
          </Button>
        </Form>

        {loading && <LoadingSpinner />}

        <Modal
          show={otpModal}
          onHide={() => setOtpModal(false)}
          backdrop="static"
          keyboard={false}
        >
          <Modal.Header closeButton={false}>
            <Modal.Title>Enter OTP Code</Modal.Title>
          </Modal.Header>
          <Modal.Body>
            <p>Please check the OTP code send to the email {maskedEmail}</p>
            <Form>
              <Form.Group>
                <Form.Label>OTP Code</Form.Label>
                <Row>
                  {[0, 1, 2, 3, 4, 5].map((index) => (
                    <Col key={index}>
                      <Form.Control
                        type="text"
                        id={`otp-${index}`}
                        maxLength="1"
                        onChange={(e) => handleChange(e, index)}
                        style={{
                          textAlign: "center",
                          fontSize: "2rem",
                          padding: "0.5rem",
                        }}
                        autoFocus={index === 0}
                        disabled={isLocked}
                      />
                    </Col>
                  ))}
                </Row>
              </Form.Group>
              <div style={{ marginTop: "10px" }}>
                {canResend ? (
                  <Button onClick={handleResendOtp}>Resend OTP</Button>
                ) : (
                  <p>Resend OTP in {resendTimer} seconds</p>
                )}
              </div>
              {isLocked && !lockTimer && (
                <p style={{ color: "red" }}>
                  Too many invalid attempts. Please try again later.
                </p>
              )}
              {isLocked && lockTimer && (
                <p style={{ color: "red" }}>
                  Too many invalid attempts. Please try again in{" "}
                  {Math.ceil((lockTimer - new Date().getTime()) / 1000 / 60)}{" "}
                  minutes.
                </p>
              )}
            </Form>
          </Modal.Body>
        </Modal>

        {orderInfo && orderInfo.orderTracking && (
          <>
            <h4 className="my-4">Order Timeline</h4>
            <ListGroup>
              {orderInfo.orderTracking.map((track, index) => (
                <ListGroup.Item
                  key={index}
                  className="d-flex align-items-start"
                >
                  <strong className="me-3">{track.trackDate}</strong>
                  <span>{track.trackDescription}</span>
                </ListGroup.Item>
              ))}
            </ListGroup>
          </>
        )}

        {orderInfo && orderInfo.orderStatus === "completed" && (
          <Card className="mt-4 p-3">
            <Row>
              <Col md={6} className="d-flex flex-column align-items-center">
                <h4>Download Certificate</h4>
                <Button
                  variant="primary"
                  href={certInfo.certImage}
                  target="_blank"
                >
                  <FaDownload className="me-2" /> Certificate
                </Button>
              </Col>
              <Col md={6} className="d-flex flex-column align-items-center">
                <h4>Download Image</h4>
                <Button
                  variant="success"
                  href={orderInfo.orderImage}
                  target="_blank"
                >
                  <FaDownload className="me-2" /> Image
                </Button>
              </Col>
            </Row>
          </Card>
        )}
      </Card>
    </Container>
  );
};

export default TrackOrder;