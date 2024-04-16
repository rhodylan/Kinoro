import React, { useState, useEffect } from 'react'
import { Navigate } from 'react-router-dom'

import {Table, Container, Button, Modal, Dropdown, DropdownButton} from 'react-bootstrap'

const UnassignedVolunteerContent = ({ unassignedList }) => {
  const [showModal, setShowModal] = useState(false);
  const [selectedVolunteer, setSelectedVolunteer] = useState(null);
  const [selectedTeam, setSelectedTeam] = useState(null);

  const handleModifyClick = (volunteer) => {
    setSelectedVolunteer(volunteer);
    setShowModal(true);
  }

  const handleTeamSelect = (team) => {
    setSelectedTeam(team);
  };

  const assignTeam = (e) => {}

  const rejectMember = (e) => {
    e.preventDefault();
    
    fetch(`https://localhost:7027/api/PlantingMember?memberId=${selectedVolunteer.memberId}`, {
      method: "DELETE",
      headers: {
        "Content-Type": "application/json",
      },
    }).then((response) => {
      if (response.ok) {
        alert("Volunteer has been rejected");
        window.location.reload();
      } else {
        response.json().then((data) => {
          alert(data.message);
        });
      }
    }).catch((error) => {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    });
  }

  return (
    <Container className="mt-5">
      <h1>List of unassigned volunteers</h1>
      <Table>
        <thead>
          <tr>
            <th>No.</th>
            <th>Full name</th>
            <th>Email</th>
            <th>Phone number</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          {unassignedList.map((volunteer, index) => (
            <tr key={volunteer.memberId}>
              <td>{index + 1}</td>
              <td>{volunteer.user.fullname}</td>
              <td>{volunteer.user.email}</td>
              <td>{volunteer.user.contactNum}</td>
              <td>
                <Button
                  variant="primary"
                  onClick={() => handleModifyClick(volunteer)}
                >
                  Modify
                </Button>
              </td>
            </tr>
          ))}
        </tbody>
      </Table>

      <Modal show={showModal} onHide={() => setShowModal(false)}>
        <Modal.Header closeButton>
          <Modal.Title>Volunteer Detail</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedVolunteer ? (
            <>
              <p>UserID: {selectedVolunteer.user.userId}</p>
              <p>Name: {selectedVolunteer.user.fullname}</p>
              <p>Email: {selectedVolunteer.user.email}</p>
              <p>Phone: {selectedVolunteer.user.contactNum}</p>
              <div className="d-flex align-items-center">
                <DropdownButton
                  title="Select Planting Team"
                  onSelect={handleTeamSelect}
                >
                  {/* Populate dropdown options with planting teams */}
                  <Dropdown.Item eventKey="team1">Team 1</Dropdown.Item>
                  <Dropdown.Item eventKey="team2">Team 2</Dropdown.Item>
                  {/* Add more teams as needed */}
                </DropdownButton>
                <Button variant="danger" onClick={rejectMember} className='mx-3'>
                  Reject
                </Button>
              </div>
            </>
          ) : null}
        </Modal.Body>
      </Modal>
    </Container>
  );
};

const UnassignedVolunteer = ({ isAuthenticated, user }) => {
  const [unassignedList, setUnassignedList] = useState([]);
  const [orgId, setOrgId] = useState(null); //state to store orgId
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    const fetchOrganization = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Organization/${userId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setOrgId(data.orgId);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    if (isAuthenticated && userRole === "organization") {
      fetchOrganization();
    }
  }, [isAuthenticated, userRole, userId]);

  useEffect(() => {
    //fetch all unassigned volunteers (plantingMember) from the organization
    if (orgId) {
      const fetchPendingVolunteer = async () => {
        try {
          const response = await fetch(
            `https://localhost:7027/api/PlantingMember/unassigned?orgId=${orgId}`,
            {
              method: "GET",
              headers: {
                "Content-Type": "application/json",
              },
            }
          );

          const data = await response.json();

          console.log(data);

          if (response.ok) {
            setUnassignedList(data);
          } else {
            alert(data.message);
          }

        } catch (error) {
          console.error("Error:", error);
          alert("An error occurred. Please try again");
        }
      };

      fetchPendingVolunteer();
    }
  }, [orgId]);

  return (
    <div>
      {isAuthenticated && userRole === "organization" ? (
        <UnassignedVolunteerContent unassignedList={unassignedList}/>
      ) : null}
    </div>
  );
};

export default UnassignedVolunteer;