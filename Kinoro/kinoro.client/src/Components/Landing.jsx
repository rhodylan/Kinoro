import React from 'react';
import { Container, Row, Col, Card, Button } from 'react-bootstrap';
import { useNavigate } from 'react-router-dom';
import { FaTree, FaInfoCircle, FaProjectDiagram, FaBullseye, FaSeedling } from 'react-icons/fa';

const Landing = () => {
  const navigate = useNavigate();
  
  return (
    <Container className="my-5">
      <Row className="text-center mb-4">
        <Col>
          <h1>Welcome to Kinoro</h1>
          <p className="lead">Your centralized platform for managing tree planting services</p>
        </Col>
      </Row>
      <Row className="mb-4">
        <Col md={6}>
          <Card>
            <Card.Body>
              <Card.Title><FaInfoCircle /> Problem Background</Card.Title>
              <Card.Text>
                Tree planting initiatives are becoming increasingly popular as part of global efforts to improve the ecological environment and human well-being. However, the order process can be very time-consuming and complex, especially for first-timers. Many tree planting organizations still rely on manual order processing, which is inefficient and prone to errors. These errors can lead to legal issues, especially in large-scale planting programs. Without a centralized system, customers may lose interest despite understanding the benefits of tree planting.
              </Card.Text>
            </Card.Body>
          </Card>
        </Col>
        <Col md={6}>
          <Card>
            <Card.Body>
              <Card.Title><FaTree /> Introduction</Card.Title>
              <Card.Text>
                The demand for natural resources has greatly increased, but the awareness for replenishing them has not kept pace. Trees are crucial for protecting ecosystems, reducing water mitigation, combating climate change, and providing habitats for fauna. Tree planting programs play a vital role in helping communities, especially in rural areas, to depend on sustainable resources. The Kinoro project aims to provide a digital platform for managing these programs centrally, improving user experience, and keeping regular customers informed.
              </Card.Text>
            </Card.Body>
          </Card>
        </Col>
      </Row>
      <Row className="mb-4">
        <Col md={6}>
          <Card>
            <Card.Body>
              <Card.Title><FaProjectDiagram /> Project Aim</Card.Title>
              <Card.Text>
                The system aims to centralize the order process for greater efficiency and faster response times. Customers can track order progress through an order ID and receive a digital certificate once the order is completed. Kinoro encourages more participation in tree planting services by providing a convenient and accessible platform. The project is scalable for any tree planting programs and events, allowing easy order management and status tracking.
              </Card.Text>
            </Card.Body>
          </Card>
        </Col>
        <Col md={6}>
          <Card>
            <Card.Body>
              <Card.Title><FaBullseye /> Project Objectives</Card.Title>
              <div>
                <ul>
                  <li>To analyze and elicit requirements for the developed system.</li>
                  <li>To design and develop a centralized tree service system for managing orders and eliminating manual processes.</li>
                  <li>To test and evaluate the system thoroughly for each module based on requirements to ensure a defect-free system.</li>
                </ul>
              </div>
            </Card.Body>
          </Card>
        </Col>
      </Row>
      <Row className="mb-4">
        <Col>
          <Card>
            <Card.Body>
              <Card.Title><FaSeedling /> Project Importance</Card.Title>
              <Card.Text>
                The Kinoro project holds significant importance in the realm of tree planting and ecosystem restoration. With the increasing need for natural resources and the damaging effects of deforestation, there is a massive demand for effective tree planting services. The project aims to offer an accessible platform for communities, companies, and organizations to contribute to environmental sustainability. It promotes sustainable practices, mitigates climate change impacts, and empowers communities, especially in rural areas, to participate and benefit from tree planting programs.
              </Card.Text>
            </Card.Body>
          </Card>
        </Col>
      </Row>
      <Row className="text-center">
        <Col>
        <Button variant="primary" size="lg" onClick={() => navigate('/customer/place-order')}>Get Started</Button>
        </Col>
      </Row>
    </Container>
  );
};

export default Landing;
