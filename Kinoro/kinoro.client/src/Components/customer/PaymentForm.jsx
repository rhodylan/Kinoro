import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import axios from "axios";
import { CardElement, useStripe, useElements } from "@stripe/react-stripe-js";
import { Form, Button, Alert, Spinner } from "react-bootstrap";
import { FaCreditCard } from "react-icons/fa";

const PaymentForm = ({ amount, custName, custEmail, onSuccess }) => {
  const stripe = useStripe();
  const elements = useElements();
  const [error, setError] = useState(null);
  const [processing, setProcessing] = useState(false);

  const navigate = useNavigate();

  const handleSubmit = async (event) => {
    event.preventDefault();
    setProcessing(true);
    setError(null);

    try {
      const { data } = await axios.post("https://localhost:7027/api/StripePayment/create-payment-intent", {
        amount,
      });

      const clientSecret = data.clientSecret;
      const paymentIntentId = data.paymentIntentId;
      const cardElement = elements.getElement(CardElement);

      const paymentResult = await stripe.confirmCardPayment(clientSecret, {
        payment_method: {
          card: cardElement,
          billing_details: {
            name: custName,
            email: custEmail,
          },
        },
      });

      setProcessing(false);

      if (paymentResult.error) {
        setError(paymentResult.error.message);
      } else {
        if (paymentResult.paymentIntent.status === "succeeded") {
          onSuccess(paymentIntentId);
          alert("Payment successful! Please check your email for the receipt.");
          navigate("/");
        }
      }
    } catch (error) {
      setProcessing(false);
      setError("An unexpected error occurred. Please try again.");
    }
  };

  return (
    <Form onSubmit={handleSubmit} className="p-4 border rounded">
      <h4 className="mb-3">Payment Details</h4>
      <p className="mb-3">
        Amount: RM {amount / 100}.{amount % 100}
      </p>
      <Form.Group controlId="cardElement">
        <Form.Label>Credit or Debit Card</Form.Label>
        <div className="p-2 border rounded">
          <CardElement />
        </div>
      </Form.Group>
      {error && (
        <Alert variant="danger" className="mt-3">
          {error}
        </Alert>
      )}
      <Button
        variant="primary"
        type="submit"
        disabled={!stripe || processing}
        className="mt-3"
      >
        {processing ? (
          <>
            <Spinner animation="border" size="sm" /> Processing Payment
          </>
        ) : (
          <>
            <FaCreditCard className="me-2" />
            Pay RM {amount / 100}.{amount % 100}
          </>
        )}
      </Button>
    </Form>
  );
};

export default PaymentForm;
