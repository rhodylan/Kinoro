import React, { useState, useEffect } from 'react'

import {Container, Row, Card, Col} from 'react-bootstrap'

const PlaceOrder = () => {
  const [orgList, setOrgList] = useState([{}]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchAllOrg = async () => {
      setLoading(true);
      try {
        const response = await fetch(`https://localhost:7027/api/Organization`, {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
        });

        const data = await response.json();

        if (response.ok) {
          setOrgList(data);
        } else {
          alert(data.message);
        }
      } catch (err) {
        console.log('Error:', err);
        alert('An error occurred, please try again');
      }
      setLoading(false);
    };

    fetchAllOrg();
  }, []); // Empty dependency array ensures it runs only once

  if (loading) {
    return (
      <Container className="mt-5">
        <div>Loading...</div>
      </Container>
    );
  }

  return (
    <Container className="mt-5">
      <div>PlaceOrder</div>
      <Row>
        {orgList.map((org, index) => {
            <Col key={org.orgId} sm={12} md={6} lg={4} className='mb-4'>
              <Card>
                <Card.Body>
                  <Card.Title>{org.orgName}</Card.Title>
                  <Card.Text>{org.orgDescription}</Card.Text>
                </Card.Body>
              </Card>
            </Col>
        })}
      </Row>
    </Container>
  );
}

export default PlaceOrder