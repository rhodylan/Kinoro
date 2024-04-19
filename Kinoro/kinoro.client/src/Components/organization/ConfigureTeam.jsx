import React, {useEffect, useState} from 'react'

import { Container, Button, Table, Modal, Form } from 'react-bootstrap'
import { BsPlus } from 'react-icons/bs'

//NOTE PLS CHANGE THE USER AUTH TO RECEIVE ONLY THE ID

const ConfigureTeamContent = ({listPlantingTeam, orgInfo}) => {
  const [showAddModal, setAddShowModal] = useState(false);
  const [showEditModal, setEditShowModal] = useState(false);
  const [selectedTeam, setSelectedTeam] = useState(null);
  const [teamname, setTeamName] = useState('');
  const [teamdesc, setTeamDesc] = useState('');

  useEffect(() => {
    if (selectedTeam) {
      setTeamName(selectedTeam.teamName);
      setTeamDesc(selectedTeam.teamDesc);
    }
  }, [selectedTeam]);

  const handleAddTeam = () => {
    setAddShowModal(true);
  }

  const handleEditTeam = (plantingteam) => {
    setSelectedTeam(plantingteam);
    setEditShowModal(true);
  }

  const handleDeleteTeam = (plantingteam) => {
    fetch(`https://localhost:7027/api/PlantingTeam?teamId=${plantingteam.teamId}`, {
      method: "DELETE",
      headers: {
        "Content-Type": "application/json",
      },
    })
      .then((response) => {
        if (response.ok) {
          alert("Planting team deleted successfully");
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

  const handleAddCloseModal = () => {
    setAddShowModal(false);
  }

  const handleEditCloseModal = () => {
    setEditShowModal(false);
  }

  const handleReset = () => {
    // Reset form fields without adding team
    setTeamName('');
    setTeamDesc('');
  };

  const AddPlantingTeam = (e) => {
    e.preventDefault();

    fetch(`https://localhost:7027/api/PlantingTeam?orgId=${orgInfo.orgId}`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        teamname: teamname,
        teamdesc: teamdesc,
        orgId: orgInfo.orgId
      }),
    })
      .then((response) => {
        if (response.ok) {
          alert("Planting team added successfully");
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
  };

  const EditPlantingTeam = (e) => {
    e.preventDefault();

    fetch(`https://localhost:7027/api/PlantingTeam/${selectedTeam.teamId}`, {
      method: "PUT",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        teamname: teamname,
        teamdesc: teamdesc,
      }),
    })
      .then((response) => {
        if (response.ok) {
          alert("Planting team updated successfully");
          window.location.reload();
        } else {
          response.json().then((data) => {
            alert("The inputs you wish to change is incomplete or incorrectly filled. Please try again.");
          });
        }
      })
      .catch((error) => {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      });
  }

  return (
    <Container className="mt-5">
      <h2>Configure Planting Team</h2>
      <div className="my-3">
        <Button variant="primary" onClick={handleAddTeam}>
          <BsPlus /> Add Planting Team
        </Button>
      </div>

      {listPlantingTeam.length > 0 ? (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>#</th>
              <th>Team Name</th>
              <th>Team Description</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {listPlantingTeam.map((plantingteam, index) => (
              <tr key={plantingteam.teamId || index}>
                <td>{index + 1}</td>
                <td>{plantingteam.teamName}</td>
                <td>{plantingteam.teamDesc}</td>
                <td>
                  <Button
                    variant="primary"
                    className='mx-2'
                    onClick={() => handleEditTeam(plantingteam)}
                  >
                    Edit
                  </Button>
                  <Button 
                    variant="danger"
                    onClick={() => handleDeleteTeam(plantingteam)}
                  
                  >Delete</Button>
                </td>
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p>No planting team created yet.</p>
      )}

      <Modal show={showAddModal} onHide={handleAddCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Add Planting Team</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          <Form onSubmit={AddPlantingTeam}>
            <Form.Group controlId="teamName" className="my-2">
              <Form.Label>Team Name</Form.Label>
              <Form.Control
                type="text"
                value={teamname}
                onChange={(e) => setTeamName(e.target.value)}
                placeholder="Enter team name"
              />
            </Form.Group>
            <Form.Group controlId="teamLeader" className="my-2">
              <Form.Label>Team Description</Form.Label>
              <Form.Control
                as="textarea"
                rows={3}
                value={teamdesc}
                onChange={(e) => setTeamDesc(e.target.value)}
                placeholder="Enter team description"
              />
            </Form.Group>
            <Button variant="primary" type="submit">
              Add Team
            </Button>
          </Form>
        </Modal.Body>
        <Modal.Footer>
          <Button variant="danger" onClick={handleReset}>
            Reset
          </Button>
        </Modal.Footer>
      </Modal>

      <Modal show={showEditModal} onHide={handleEditCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Edit Planting Team</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedTeam ? (
            <Form onSubmit={EditPlantingTeam}>
              <Form.Group controlId="teamName" className="my-2">
                <Form.Label>Team Name</Form.Label>
                <Form.Control
                  type="text"
                  value={teamname}
                  onChange={(e) => setTeamName(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="teamLeader" className="my-2">
                <Form.Label>Team Description</Form.Label>
                <Form.Control
                  as="textarea"
                  rows={3}
                  value={teamdesc}
                  onChange={(e) => setTeamDesc(e.target.value)}
                />
              </Form.Group>
              <Button variant="primary" type="submit">
                Update Team
              </Button>
            </Form>
          ) : <p>Fail to load planting team information. Please try again.</p>}
        </Modal.Body>
      </Modal>
    </Container>
  );
}

const ConfigureTeam = ({ isAuthenticated, user}) => {
  const [listPlantingTeam, setListPlantingTeam] = useState([{}]);
  const [orgInfo, setOrgInfo] = useState(null);

  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    //fetch organization info based on the userId
    const fetchOrgInfo = async () => {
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
          //set organization info
          setOrgInfo(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    fetchOrgInfo();
  }, [isAuthenticated, user]);


  useEffect(() => {
    const fetchListPlantingTeam = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/PlantingTeam?orgId=${orgInfo.orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );
  
        const data = await response.json();

        if (response.ok) {
          setListPlantingTeam(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.log(error);
      }
    };
  
    if (orgInfo) {
      fetchListPlantingTeam();
    }
  }, [orgInfo]);

  return (
    <div>
      {isAuthenticated && userRole == "organization"? <ConfigureTeamContent listPlantingTeam={listPlantingTeam} orgInfo={orgInfo}/> : null}
    </div>
  )
}

export default ConfigureTeam