import React, { useEffect, useState } from "react";

import { Container, Table, Button, Modal, Spinner } from "react-bootstrap";

import { GrRevert } from "react-icons/gr";

const AssignedVolunteerContent = ({ orgInfo }) => {
  const [teamInfoList, setTeamInfoList] = useState([]);
  const [selectedTeam, setSelectedTeam] = useState(null);
  const [selectedVolunteer, setSelectedVolunteer] = useState(null);
  const [isViewPlantingMember, setIsViewPlantingMember] = useState(false);
  const [showModal, setShowModal] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isRemove, setIsRemove] = useState(false);

  useEffect(() => {
    const fetchTeamInfo = async () => {
      try {
        const response = await fetch(
          `https://localhost:8080/api/PlantingTeam?orgId=${orgInfo.orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setTeamInfoList(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("Fail to get the page. Please try again");
      }
    };

    if (orgInfo) {
      fetchTeamInfo();
    }
  }, [orgInfo]);

  const assignedVolunteerList = (team) => {
    setSelectedTeam(team);
    setIsViewPlantingMember(true);
  };

  const revertToTeamList = () => {
    setSelectedTeam(null);
    setIsViewPlantingMember(false);
  };

  const handleModifyClick = (volunteer) => {
    setSelectedVolunteer(volunteer);
    setShowModal(true);
  }

  const setAsLeaderOrMember = (volunteer) => {
    const newIsLeaderValue = !volunteer.isLeader; // Toggle isLeader value
  
    // Check if there is already a leader in the team
    const existingLeader = selectedTeam.plantingMember.find(
      (member) => member.isLeader && member.memberId !== volunteer.memberId
    );
  
    if (existingLeader && newIsLeaderValue) {
      alert("Only one leader is allowed per team.");
      return;
    }

    setIsSubmitting(true);
  
    fetch(
      `https://localhost:8080/api/PlantingMember/leader/${volunteer.memberId}`,
      {
        method: "PATCH",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          memberId: volunteer.memberId,
          isLeader: newIsLeaderValue,
        }),
      }
    )
      .then((response) => {
        if (response.ok) {
          alert(`Volunteer role has been set to ${newIsLeaderValue ? "leader" : "member"}`);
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
      }).finally(() => {
        setIsSubmitting(false);
      });
  };

  const removeVolunteer = (volunteer) => {
    // Check if the volunteer is the leader in the team. If leader, cant remove
    if (volunteer.isLeader) {
      alert("Leader cannot be removed from the team.");
      return;
    }

    setIsRemove(true);

    fetch(`https://localhost:8080/api/PlantingMember/remove/${volunteer.memberId}`, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
      },
    })
      .then((response) => {
        if (response.ok) {
          alert("Volunteer has been removed from the team");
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
      }). finally(() => {
        setIsRemove(false);
      });
  };

  return (
    <Container className="mt-5">
      {teamInfoList.length > 0 ? (
        !isViewPlantingMember ? (
          <div>
            <h3>List of assigned volunteers</h3>
            <Table striped bordered hover responsive>
              <thead>
                <tr>
                  <th>No</th>
                  <th>Team name</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
                {teamInfoList.map((team, index) => (
                  <tr key={team.teamId}>
                    <td>{index + 1}</td>
                    <td>{team.teamName}</td>
                    <td>
                      <Button
                        variant="primary"
                        onClick={() => assignedVolunteerList(team)}
                      >
                        View members
                      </Button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </Table>
          </div>
        ) : (
          <div>
            <div>
              <h3>Planting member list for {selectedTeam.teamName}</h3>
              {selectedTeam.plantingMember.length > 0 ? (
                <div>
                  <Table striped bordered hover responsive>
                    <thead>
                      <tr>
                        <th>#</th>
                        <th>Full name</th>
                        <th>Email</th>
                        <th>Phone number</th>
                        <th>Role</th>
                        <th>Action</th>
                      </tr>
                    </thead>
                    <tbody>
                      {selectedTeam.plantingMember.map((member, index) => (
                        <tr key={member.memberId || index}>
                          <td>{index + 1}</td>
                          <td>{member.user.fullname}</td>
                          <td>{member.user.email}</td>
                          <td>{member.user.contactNum}</td>
                          <td>{member.isLeader ? "Leader" : "Member"}</td>
                          <td>
                            <Button
                              variant="primary"
                              onClick={() => handleModifyClick(member)}
                            >
                              Modify
                            </Button>
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </Table>

                  <Button
                    variant="danger"
                    className="my-2"
                    onClick={revertToTeamList}
                  >
                    <GrRevert /> Back to team list
                  </Button>
                </div>
              ) : (
                <div>
                  <p>No planting member available for this team.</p>
                  <Button
                    variant="danger"
                    className="my-2"
                    onClick={revertToTeamList}
                  >
                    <GrRevert /> Back to team list
                  </Button>
                </div>
              )}
            </div>
          </div>
        )
      ) : (
        <p>No planting team available. Please create a team first.</p>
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
              {selectedVolunteer.isLeader ? (
                <Button
                  variant="primary"
                  className="mx-2"
                  onClick={() => setAsLeaderOrMember(selectedVolunteer)}
                  disabled={isSubmitting}
                >
                  {isSubmitting ? (
                    <>
                      <Spinner animation="border" size="sm" className="me-2" />
                      Set to member...
                    </>
                  ) : (
                    "Set as member"
                  )}
                </Button>
              ) : (
                <Button
                  variant="primary"
                  className="mx-2"
                  onClick={() => setAsLeaderOrMember(selectedVolunteer)}
                  disabled={isSubmitting}
                >
                  {isSubmitting ? (
                    <>
                      <Spinner animation="border" size="sm" className="me-2" />
                      Set to leader...
                    </>
                  ) : (
                    "Set as leader"
                  )}
                </Button>
              )}
              <Button
                variant="danger"
                className="mx-2"
                onClick={() => removeVolunteer(selectedVolunteer)}
                disabled={isRemove}
              >
                {isRemove ? (
                  <>
                    <Spinner animation="border" size="sm" className="me-2" />
                    Removing volunteer...
                  </>
                ) : (
                  "Remove volunteer"
                )}
              </Button>
            </>
          ) : null}
        </Modal.Body>
      </Modal>
    </Container>
  );
};

const AssignedVolunteer = ({ isAuthenticated, user }) => {
  const [orgInfo, setOrgInfo] = useState({});

  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    // fetch orgInfo
    const fetchOrgInfo = async () => {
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
          setOrgInfo(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    if (isAuthenticated) {
      fetchOrgInfo();
    }
  }, [isAuthenticated, userId]);

  return (
    <div>
      {isAuthenticated && userRole === "organization" ? (
        <AssignedVolunteerContent orgInfo={orgInfo} />
      ) : null}
    </div>
  );
};

export default AssignedVolunteer;
