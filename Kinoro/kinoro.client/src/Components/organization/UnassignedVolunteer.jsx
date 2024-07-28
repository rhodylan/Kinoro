import React, { useState, useEffect } from 'react'

import {Table, Container, Button, Modal, Dropdown, DropdownButton, Spinner} from 'react-bootstrap'

const UnassignedVolunteerContent = ({ unassignedList, listPlantingTeam }) => {
  const [showModal, setShowModal] = useState(false);
  const [selectedVolunteer, setSelectedVolunteer] = useState(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [selectedTeam, setSelectedTeam] = useState(null);

  const handleModifyClick = (volunteer) => {
    setSelectedVolunteer(volunteer);
    setShowModal(true);
  }

  const handleTeamSelect = (team) => {
    setSelectedTeam(team);
  };

  const assignTeam = () => {
    setIsSubmitting(true);
    fetch(
      `https://localhost:8080/api/PlantingMember/${selectedVolunteer.memberId}`,
      {
        method: "PUT",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          status: "approved",
          teamId: selectedTeam,
        }),
      }
    )
      .then((response) => {
        if (response.ok) {
          alert("Volunteer has been assigned to the team");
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
      })
      .finally(() => {
        setIsSubmitting(false);
      });
  };

  const rejectMember = (e) => {
    e.preventDefault();
    
    fetch(`https://localhost:8080/api/PlantingMember?memberId=${selectedVolunteer.memberId}`, {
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
      <h3>List of unassigned volunteers</h3>

      {unassignedList.length > 0 ? (
        <Table striped bordered hover responsive>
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
      ) : (
        <p>No unassigned or pending planting member for this organization.</p>
      )}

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
                  {listPlantingTeam.map((team) => (
                    <Dropdown.Item key={team.teamId} eventKey={team.teamId}>
                      {team.teamName}
                    </Dropdown.Item>
                  ))}
                </DropdownButton>
                <Button
                  variant="success"
                  onClick={() => assignTeam(selectedTeam)}
                  className="mx-3"
                  disabled={isSubmitting}
                >
                  {isSubmitting ? (
                    <>
                      <Spinner animation="border" size="sm" className="me-2" />{" "}
                      Assigning...
                    </>
                  ) : (
                    "Assign Planting Team"
                  )}
                </Button>
                <Button variant="danger" onClick={rejectMember}>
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
  const [listPlantingTeam, setListPlantingTeam] = useState([]); //state to store planting team list
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    const fetchOrganization = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/Organization/${userId}`,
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
            `https://localhost:8080/api/PlantingMember/unassigned?orgId=${orgId}`,
            {
              method: "GET",
              headers: {
                "Content-Type": "application/json",
              },
            }
          );

          const data = await response.json();

          if (response.ok) {
            setUnassignedList(data);
          } else {
            alert(data.message);
          }
        } catch (error) {
          console.error("Error:", error);
          alert("Fail to get the page. Please try again");
        }
      };

      fetchPendingVolunteer();
    }
  }, [orgId]);

  useEffect(() => {
    //fetch related planting team based on the orgId
    const fetchPlantingTeam = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/PlantingTeam?orgId=${orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();
        if (response.ok) {
          //set organization info
          setListPlantingTeam(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    if (orgId) {
      fetchPlantingTeam();
    }
  }, [orgId]);

  return (
    <div>
      {isAuthenticated && userRole === "organization" ? (
        <UnassignedVolunteerContent unassignedList={unassignedList} listPlantingTeam={listPlantingTeam}/>
      ) : null}
    </div>
  );
};

export default UnassignedVolunteer;