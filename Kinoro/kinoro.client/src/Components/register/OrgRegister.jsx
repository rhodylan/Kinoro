import React, {useState, useEffect} from 'react'
import { Navigate, useNavigate } from 'react-router-dom'

import {Container, Form, Button} from 'react-bootstrap'

const OrgRegisterContent = ({userId}) => {
    const [orgname, setOrgname] = useState('');
    const [orgemail, setOrgemail] = useState('');
    const [orgcontact, setOrgphone] = useState('');
    const [orgdesc, setOrgdescription] = useState('');
    const usenavigate = useNavigate();

    const orgRegister = (e) => {
        e.preventDefault();

        fetch(`https://localhost:8080/api/Organization?userId=${userId}`, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
            orgname,
            orgemail,
            orgcontact,
            orgdesc,
          }),
        })
          .then((response) => {
            if (response.ok) {
              alert("Organization registration successful. Please relogin to access feature!");
              usenavigate('/login');
              window.location.reload();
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
    }

    return (
        //pictures will be KIV. might be featured once everything is set up.
        <Container className="mt-5">
        <h1 className="mb-4">Register Organization</h1>
        <Form onSubmit={orgRegister}>
          <Form.Group controlId="orgName" className='mb-3'>
            <Form.Label>Organization Name</Form.Label>
            <Form.Control
              type="text"
              value={orgname}
              onChange={(e) => setOrgname(e.target.value)}
              placeholder="Enter organization name"
              required
            />
          </Form.Group>
          <Form.Group controlId="orgEmail" className='mb-3'>
            <Form.Label>Organization Email</Form.Label>
            <Form.Control
              type="email"
              value={orgemail}
              onChange={(e) => setOrgemail(e.target.value)}
              placeholder="Enter organization email"
              required
            />
          </Form.Group>
          <Form.Group controlId="orgPhone" className='mb-3'>
            <Form.Label>Organization Phone</Form.Label>
            <Form.Control
              type="tel"
              value={orgcontact}
              onChange={(e) => setOrgphone(e.target.value)}
              placeholder="Enter organization phone number"
              required
            />
          </Form.Group>
          <Form.Group controlId="orgDescription" className='mb-3'>
            <Form.Label>Organization Description</Form.Label>
            <Form.Control
              as="textarea"
              rows={3}
              value={orgdesc}
              onChange={(e) => setOrgdescription(e.target.value)}
              placeholder="Enter organization description. The description must include the organization's mission and vision. Keep it clear and concise."
              required
            />
          </Form.Group>
          <Button variant="primary" type="submit" className="mt-3 btn-success">
            Register Organization
          </Button>
        </Form>
      </Container>
    );
}

const OrgRegister = ({isAuthenticated, user}) => {
  var userData = JSON.parse(user);
  var userId = userData.userId;

  return (
    <div>
      {isAuthenticated ? (
        <OrgRegisterContent userId={userId} />
      ) : (
        <Navigate to="/login" />
      )}
    </div>
  );
}

export default OrgRegister