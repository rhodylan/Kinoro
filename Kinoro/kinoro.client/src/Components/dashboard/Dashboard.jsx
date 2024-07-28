import React, { useContext, useState, useEffect} from 'react'
import { Navigate } from 'react-router-dom'
import Farmer from '../../assets/farmer.png'
import Organization from '../../assets/org.png'

import { Link } from 'react-router-dom';
import { Container, Row, Col, Button } from 'react-bootstrap';

const DashboardContent = ({ userInfo }) => {
  return (
    <Container className="mt-5">
     {userInfo ? ( // Check if userInfo is not null
        <>
          <h1>Welcome to your dashboard, {userInfo.username}</h1>
          <p>
            You are welcome to register your organization or become a planting member.
            Please click on the button below to get started! Only one selection is allowed.
            An account can't be both an organization and a planting member.
          </p>
        </>
      ) : (
        <p>Loading...</p> // Show a loading message while userInfo is being fetched
      )}
      <Row className="mt-4">
        <Col md={6} className="mb-3">
          <div className="p-4 border rounded bg-light">
            <h3>Register as an Organization</h3>
            <img src={Organization} alt="organization" className="img-fluid" style={{ maxWidth: '150px', display: 'block', margin: '0 auto' }}/>
            <p>Join as an organization to support our cause.</p>
            <Link to="/register-organization">
              <Button variant="primary">Register as Organization</Button>
            </Link>
          </div>
        </Col>
        <Col md={6} className="mb-3">
          <div className="p-4 border rounded bg-light">
            <h3>Register as a Planting Member</h3>
            <img src={Farmer} alt="farmer" className="img-fluid" style={{ maxWidth: '150px', display: 'block', margin: '0 auto' }}/>
            <p>Join as a planting member to contribute directly to our projects.</p>
            <Link to="/register-plant">
              <Button variant="primary">Register as Planting Member</Button>
            </Link>
          </div>
        </Col>
      </Row>
    </Container>
  );
};

const Dashboard = ({isAuthenticated, setIsAuthenticated, user}) => {
  const [userInfo, setUserInfo] = useState(null);
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    //fetch user info based on the userId
    const fetchUserInfo = async () => {
      try {
        const response = await fetch(`https://localhost:8080/api/Auth/${userId}`, {
          method: "GET",
          headers: {
            "Content-Type": "application/json",
          },
        });

        const data = await response.json();
        if(response.ok){
          setUserInfo(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    }

    if(userData){
      setIsAuthenticated(true);
    }

    fetchUserInfo();

  }, [isAuthenticated, setIsAuthenticated, user]);

  return (
    //add user role here
    <div>
      {isAuthenticated && userRole === 'organization' ? <Navigate to="/dashboard/organization" /> : null}
      {isAuthenticated && userRole === 'planting' ? <Navigate to="/dashboard/plant" /> : null}
      {isAuthenticated && userRole === 'admin' ? <Navigate to="/dashboard/admin" /> : null}
      {isAuthenticated && userRole === 'user' ? <DashboardContent userInfo={userInfo} /> : null}
    </div>
  );
}

export default Dashboard