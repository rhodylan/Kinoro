import React, {useState} from 'react'
import { Navigate, useNavigate } from 'react-router-dom'

import {Container, Form, Button} from 'react-bootstrap'

const PlantRegisterContent = ({ userId }) => {
  const [orgReferral, setRefferalCode] = useState("");
  const usenavigate = useNavigate();

  const plantRegister = (e) => {
    e.preventDefault();

    fetch(`https://localhost:7027/api/PlantingMember?userId=${userId}`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        orgReferral,
      }),
    })
      .then((response) => {
        if (response.ok) {
          alert("Volunteer request successfully submitted. Please wait for organization approval in the coming days.");
          usenavigate("/dashboard");
        } else {
          response.json().then((data) => {
            alert(data.message);
          });
        }
      })
      .catch((error) => {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      });
  };

  return (
    <Container className="mt-5">
      <h1>Register As A Planting Member</h1>
      <p className="mb-4">
        Only key-in the referral code that the organization provide to you and
        you're in!
      </p>
      <Form onSubmit={plantRegister}>
        <Form.Group controlId="referralCode" className="mb-3">
          <Form.Label>Refferal Code</Form.Label>
          <Form.Control
            type="text"
            value={orgReferral}
            onChange={(e) => setRefferalCode(e.target.value)}
            placeholder="Enter the referral code here"
            required
          />
        </Form.Group>
        <div className="form-text">
          *Please be noted that the apply request may take up several days to be
          approved or rejected according to respective organization.
        </div>

        <Button variant="primary" type="submit" className="mt-3 btn-success">
            Register Planting Member
          </Button>
      </Form>
    </Container>
  );
};

const PlantRegister = ({isAuthenticated, user}) => {
  var userData = JSON.parse(user);
  var userId = userData?.userId;

  return (
    <div>
        {
            isAuthenticated ?
            <PlantRegisterContent userId={userId}/>
            : <Navigate to='/login'/>
        }
    </div>
  )
}

export default PlantRegister