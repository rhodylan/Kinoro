import React, { useEffect, useState } from 'react'

import { Container, Row, Col, Card } from 'react-bootstrap';
import { FaHourglassHalf, FaCheckCircle, FaUndo, FaDollarSign } from 'react-icons/fa';
import { Pie, Line } from 'react-chartjs-2';
import 'chart.js/auto';

const OrgDashboard = ({user}) => {
  const [orgInfo, setOrgInfo] = useState(null);
  const [orders, setOrders] = useState([]);

  var userData = JSON.parse(user);
  var userId = userData?.userId;

  useEffect(() => {
    if(!userData) return;
    //fetch org info based on the userId
    const fetchOrgInfo = async () => {
      try {
        const response = await fetch(`https://localhost:8080/api/Organization/${userId}`, {
          method: "GET",
          headers: {
            "Content-Type": "application/json",
          },
        });

        const data = await response.json();
        if(response.ok){
          setOrgInfo(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    }

    fetchOrgInfo();
  }, [userId]);

  useEffect(() => {
    //fetch all orders based on the orgId
    if(!orgInfo) return;

    const fetchOrders = async () => {
      try {
        const response = await fetch(`https://localhost:8080/api/Order?orgId=${orgInfo?.orgId}`, {
          method: "GET",
          headers: {
            "Content-Type": "application/json",
          },
        });

        const data = await response.json();
        if(response.ok){
          setOrders(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    }

    fetchOrders();
  }, [orgInfo]);

  const orderStatusCounts = orders.reduce((acc, order) => {
    // Count the number of orders for each status
    acc[order.orderStatus] = (acc[order.orderStatus] || 0) + 1;

    // Calculate the total amount, excluding orders with a pending status
    if (order.orderStatus !== "pending") {
      acc.totalAmount =
        (acc.totalAmount || 0) +
        (order.orderStatus === "refunded"
          ? -order.totalPrice
          : order.totalPrice || 0);
    }
    return acc;
  }, {});

  const {
    pending = 0,
    completed = 0,
    refunded = 0,
    totalAmount = 0,
  } = orderStatusCounts;

  // Aggregate sales data by month, excluding pending orders
  const monthlySales = orders.reduce((acc, order) => {
    if (order.orderStatus !== "pending") {
      const [day, month, year] = order.orderDateCreated.split("-");
      const monthName = new Date(year, month - 1).toLocaleString("default", {
        month: "short",
      });
      const amount =
        order.orderStatus === "refunded" ? -order.totalPrice : order.totalPrice;
      acc[monthName] = (acc[monthName] || 0) + (amount || 0);
    }
    return acc;
  }, {});

  const months = Object.keys(monthlySales);
  const salesData = Object.values(monthlySales);

  return (
    <Container className="mt-5">
      <h1>Organization Dashboard</h1>

      {/* Show number of pending order, completed order */}
      <Row className='my-4'>
        <Col md={3}>
          <Card bg="warning" text="black" className="mb-3">
            <Card.Body>
              <Card.Title>
                <FaHourglassHalf /> Pending Orders
              </Card.Title>
              <Card.Text>{pending}</Card.Text>
            </Card.Body>
          </Card>
        </Col>
        <Col md={3}>
          <Card bg="success" text="white" className="mb-3">
            <Card.Body>
              <Card.Title>
                <FaCheckCircle /> Completed Orders
              </Card.Title>
              <Card.Text>{completed}</Card.Text>
            </Card.Body>
          </Card>
        </Col>
        <Col md={3}>
          <Card bg="danger" text="white" className="mb-3">
            <Card.Body>
              <Card.Title>
                <FaUndo /> Refunded Orders
              </Card.Title>
              <Card.Text>{refunded}</Card.Text>
            </Card.Body>
          </Card>
        </Col>
        <Col md={3}>
          <Card bg="info" text="black" className="mb-3">
            <Card.Body>
              <Card.Title>
                <FaDollarSign /> Total Revenue
              </Card.Title>
              <Card.Text>RM {totalAmount.toFixed(2)}</Card.Text>
            </Card.Body>
          </Card>
        </Col>
      </Row>
      <Row>
        <Col className='my-3'>
          <h3 className='my-3'>Order Distribution</h3>
          <div style={{ width: "400px", height: "400px", margin: "0 auto", border: '2px solid #ccc', borderRadius: '10px', padding: '10px', boxShadow: '0 4px 8px rgba(0, 0, 0, 0.1)' }}>
            <Pie
              data={{
                labels: ["Pending", "Completed", "Refunded"],
                datasets: [
                  {
                    data: [pending, completed, refunded],
                    backgroundColor: ["#FF6384", "#36A2EB", "#FFCE56"],
                  },
                ],
              }}
            />
          </div>
        </Col>
        <Col className='my-3'>
          <h3 className='my-3'>Revenue (Monthly Sales)</h3>
          <Line
            data={{
              labels: months,
              datasets: [
                {
                  label: "Monthly Sales (RM)",
                  data: salesData,
                  fill: false,
                  backgroundColor: "#36A2EB",
                  borderColor: "#36A2EB",
                },
              ],
            }}
            options={{
              scales: {
                y: {
                  beginAtZero: true,
                  title: {
                    display: true,
                    text: 'Revenue (RM)',
                  },
                },
                x: {
                  title: {
                    display: true,
                    text: 'Months',
                  },
                },
              },
            }}
          />
        </Col>
      </Row>
    </Container>
  );
}

export default OrgDashboard