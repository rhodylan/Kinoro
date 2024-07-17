import React, { useState, useEffect } from 'react'
import ReCAPTCHA from "react-google-recaptcha";

import { Container, Form, Button, Spinner, Modal, Row, Col } from 'react-bootstrap'

const RefundOrder = () => {
  const [orderId, setOrderId] = useState("");
  const [refundReasons, setRefundReasons] = useState("");
  const [isSubmitting, setIsSubmitting] = useState(false);

  //captcha and OTP
  const [captcha, setCaptcha] = useState(null);
  const [otpModal, setOtpModal] = useState(false);
  const [otpCode, setOtpCode] = useState("");
  const [custEmail, setCustEmail] = useState("");

  const [resendTimer, setResendTimer] = useState(60);
  const [lockTimer, setLockTimer] = useState(null);
  const [canResend, setCanResend] = useState(false);
  const [attempts, setAttempts] = useState(0);
  const [isLocked, setIsLocked] = useState(false);

  const handleSubmitRefund = async (e) => {
    setIsSubmitting(true);

    var orderData = null;

    try {
      //check the order details and if the orderStatus is completed, then return
      //if the orderStatus is pending, then proceed to refund
      //fetch the order response in loop until orderResponse is available
      while ((orderData == null)) {
        const orderResponse = await fetch(
          `https://localhost:7027/api/Order/${orderId}`
        );
        orderData = await orderResponse.json();
        }

      if (orderData.orderStatus === "completed") {
        alert("This order has been completed. Refund is not allowed.");
        return;
      }

      if (orderData.orderStatus === "refunded") {
        alert("This order has already been refunded. Please check your email for further notice");
        return;
      }

      //FIXED -- issue when the customer submit refund request for the first time.
      const refundData = {
        order: orderData,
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
      alert("Unable to send refund request. Please try again");
    } finally {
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
      handleSubmitRefund();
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
      <h3>Refund Order</h3>
      <p>
        You can request refund before the organization assigned your order to
        the planting team. The refund process may take up to 3-5 business days.
      </p>

      <Form onSubmit={verifyEmail}>
        <Form.Group controlId="orderId">
          <Form.Label>Order ID</Form.Label>
          <Form.Control
            type="text"
            placeholder="Enter order ID: For example, OD013"
            value={orderId}
            onChange={(e) => setOrderId(e.target.value)}
            required
          />
        </Form.Group>
        <Form.Group controlId="refundDesc" className="my-3">
          <Form.Label>Refund Description</Form.Label>
          <Form.Control
            as="textarea"
            rows={3}
            placeholder="Enter refund description"
            value={refundReasons}
            onChange={(e) => setRefundReasons(e.target.value)}
            required
          />
        </Form.Group>
        <ReCAPTCHA
          sitekey="6LerdREqAAAAAKgAnfAesHwQr5-PeKO4NR8JHDns"
          onChange={(captcha) => setCaptcha(captcha)}
        />
        <Button
          variant="primary"
          type="submit"
          disabled={isSubmitting || !captcha}
          className="my-3"
        >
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
    </Container>
  );
}

export default RefundOrder