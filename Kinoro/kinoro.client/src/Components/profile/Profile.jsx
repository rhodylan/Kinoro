import React, {useState, useEffect} from 'react'

import { Container, Button, Form, Card, Tab, Tabs, Row, Col, Badge} from 'react-bootstrap';
import { BsPencilSquare, BsBuilding, BsPerson, BsCalendar, BsEnvelope, BsPhone, BsCheck, BsX } from 'react-icons/bs';

const OrgProfile = ({ userId, userRole }) => {
  const [key, setKey] = useState("organization");

  const [orgInfo, setOrgInfo] = useState(null);
  const [isEditing, setIsEditing] = useState(false);
  const [updatedFullname, setUpdatedFullname] = useState("");
  const [updatedUsername, setUpdatedUsername] = useState("");
  const [updatedContactNum, setUpdatedContactNum] = useState("");
  const [updatedEmail, setUpdatedEmail] = useState("");
  const [updatedOrgname, setUpdatedOrgname] = useState("");
  const [updatedOrgemail, setUpdatedOrgemail] = useState("");
  const [updatedOrgcontact, setUpdatedOrgcontact] = useState("");
  const [updatedOrgdesc, setUpdatedOrgdesc] = useState("");

  useEffect(() => {
    const fetchOrgData = async () => {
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
          setOrgInfo(data);
        } else {
          alert(data.message);
        }
      } catch (err) {
        console.log("Error:", err);
        alert("An error occured, please try again");
      }
    };

    fetchOrgData();
  }, [userId]);

  const handleUpdateProfile = (e) => {
    e.preventDefault();

    fetch(`https://localhost:7027/api/Organization/${orgInfo.orgId}`, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        orgName: updatedOrgname,
        orgEmail: updatedOrgemail,
        orgContact: updatedOrgcontact,
        orgDesc: updatedOrgdesc,
        user: {
          fullname: updatedFullname,
          username: updatedUsername,
          email: updatedEmail,
          contactNum: updatedContactNum,
          role: "organization",
        },
      }),
    })
      .then((response) => {
        if (response.ok) {
          alert("Profile has been updated");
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

  const handleEditReset = () => {
    setIsEditing(false);
  }

  const handleEditClick = () => {
    setIsEditing(true);

    setUpdatedOrgname(orgInfo.orgName);
    setUpdatedOrgemail(orgInfo.orgEmail);
    setUpdatedOrgcontact(orgInfo.orgContact);
    setUpdatedOrgdesc(orgInfo.orgDesc);

    setUpdatedFullname(orgInfo.user.fullname);
    setUpdatedUsername(orgInfo.user.username);
    setUpdatedEmail(orgInfo.user.email);
    setUpdatedContactNum(orgInfo.user.contactNum);
  };

  return (
    <>
      {orgInfo && (
        <Card className="shadow-sm border-0 mt-4">
          <Card.Body className="p-4">
            {!isEditing ? (
              <div>
                <Row className="align-items-center mb-4">
                  <Col>
                    <h2 className="mb-0">
                      <BsBuilding className="me-2" />
                      {orgInfo.orgName}
                    </h2>
                  </Col>
                  <Col xs="auto">
                    <Badge bg="success" className="p-2">
                      <BsCalendar className="me-1" />
                      Last updated:{" "}
                      {new Date(orgInfo.orgDateUpdated).toLocaleDateString()}
                    </Badge>
                  </Col>
                </Row>

                {userRole === "organization" && (
                  <Card className="mb-4 bg-light">
                    <Card.Body>
                      <h4 className="mb-3">Organization Details</h4>
                      <Row>
                        <Col md={6}>
                          <p>
                            <strong>Email:</strong> {orgInfo.orgEmail}
                          </p>
                          <p>
                            <strong>Referral Code:</strong>{" "}
                            {orgInfo.orgReferral}
                          </p>
                        </Col>
                        <Col md={6}>
                          <p>
                            <strong>Contact Number:</strong>{" "}
                            {orgInfo.orgContact}
                          </p>
                          <p>
                            <strong>Description:</strong> {orgInfo.orgDesc}
                          </p>
                        </Col>
                      </Row>
                    </Card.Body>
                  </Card>
                )}

                <Card className="bg-light">
                  <Card.Body>
                    <h4 className="mb-3">
                      <BsPerson className="me-2" />
                      User Details
                    </h4>
                    <Row>
                      <Col md={6}>
                        <p>
                          <strong>Full Name:</strong> {orgInfo.user.fullname}
                        </p>
                        <p>
                          <strong>Username:</strong> {orgInfo.user.username}
                        </p>
                      </Col>
                      <Col md={6}>
                        <p>
                          <strong>Email:</strong> {orgInfo.user.email}
                        </p>
                        <p>
                          <strong>Contact Number:</strong>{" "}
                          {orgInfo.user.contactNum}
                        </p>
                      </Col>
                    </Row>
                  </Card.Body>
                </Card>

                <Button
                  variant="primary"
                  className="mt-4"
                  onClick={handleEditClick}
                >
                  <BsPencilSquare className="me-2" /> Edit Profile
                </Button>
              </div>
            ) : (
              <div>
                <h3 className="mb-4">Edit Profile</h3>
                <Tabs
                  id="profile-edit-tabs"
                  activeKey={key}
                  onSelect={(key) => setKey(key)}
                  className="mb-4"
                >
                  {userRole === "organization" && (
                    <Tab eventKey="organization" title="Organization Detail">
                      <Form>
                        <Form.Group controlId="formOrgname" className="mb-3">
                          <Form.Label>Name</Form.Label>
                          <Form.Control
                            type="text"
                            value={updatedOrgname}
                            onChange={(e) =>
                              setUpdatedOrgname(e.target.value)
                            }
                          />
                        </Form.Group>
                        <Form.Group controlId="formOrgemail" className="mb-3">
                          <Form.Label>Email</Form.Label>
                          <Form.Control
                            type="email"
                            value={updatedOrgemail}
                            onChange={(e) =>
                              setUpdatedOrgemail(e.target.value)
                            }
                          />
                        </Form.Group>
                        <Form.Group
                          controlId="formOrgdescription"
                          className="mb-3"
                        >
                          <Form.Label>Description</Form.Label>
                          <Form.Control
                            as="textarea"
                            rows={3}
                            value={updatedOrgdesc}
                            onChange={(e) =>
                              setUpdatedOrgdesc(e.target.value)
                            }
                          />
                        </Form.Group>
                        <Form.Group controlId="formOrgcontact" className="mb-3">
                          <Form.Label>Contact number</Form.Label>
                          <Form.Control
                            type="text"
                            value={updatedOrgcontact}
                            onChange={(e) =>
                              setUpdatedOrgcontact(e.target.value)
                            }
                          />
                        </Form.Group>
                      </Form>
                    </Tab>
                  )}
                  <Tab eventKey="user" title="User Detail">
                    <Form>
                      <Form.Group controlId="formFullname" className="mb-3">
                        <Form.Label>Full Name</Form.Label>
                        <Form.Control
                          type="text"
                          value={updatedFullname}
                          onChange={(e) =>
                            setUpdatedFullname(e.target.value)
                          }
                        />
                      </Form.Group>
                      <Form.Group controlId="formUsername" className="mb-3">
                        <Form.Label>Username</Form.Label>
                        <Form.Control
                          type="text"
                          value={updatedUsername}
                          onChange={(e) =>
                            setUpdatedUsername(e.target.value)
                          }
                        />
                      </Form.Group>
                      <Form.Group controlId="formEmail" className="mb-3">
                        <Form.Label>Email</Form.Label>
                        <Form.Control
                          type="email"
                          value={updatedEmail}
                          onChange={(e) =>
                            setUpdatedEmail(e.target.value)
                          }
                        />
                      </Form.Group>
                      <Form.Group controlId="formContactNum" className="mb-3">
                        <Form.Label>Contact Number</Form.Label>
                        <Form.Control
                          type="text"
                          value={updatedContactNum}
                          onChange={(e) =>
                            setUpdatedContactNum(e.target.value)
                          }
                        />
                      </Form.Group>
                    </Form>
                  </Tab>
                </Tabs>

                <Button
                  variant="success"
                  className="me-2"
                  onClick={handleUpdateProfile}
                >
                  Update Profile
                </Button>
                <Button variant="danger" onClick={handleEditReset}>
                  Cancel Editing
                </Button>
              </div>
            )}
          </Card.Body>
        </Card>
      )}
    </>
  );
};

const PlantProfile = ({ userId }) => {
  const [plantInfo, setPlantInfo] = useState(null);
  const [isEditing, setIsEditing] = useState(false);
  const [updatedFullname, setUpdatedFullname] = useState("");
  const [updatedUsername, setUpdatedUsername] = useState("");
  const [updatedContactNum, setUpdatedContactNum] = useState("");
  const [updatedEmail, setUpdatedEmail] = useState("");

  useEffect(() => {
    const fetchPlantData = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/PlantingMember/${userId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setPlantInfo(data);
        } else {
          alert(data.message);
        }
      } catch (err) {
        console.log("Error:", err);
        alert("An error occured, please try again");
      }
    };

    fetchPlantData();
  }, [userId]);

  const handleUpdateProfile = (e) => {
    e.preventDefault();

    fetch(
      `https://localhost:7027/api/Auth/${userId}?memberId=${plantInfo.memberId}&teamId=${plantInfo.teamId}`,
      {
        method: "PATCH",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          fullname: updatedFullname,
          username: updatedUsername,
          email: updatedEmail,
          contactNum: updatedContactNum,
          role: "planting",
        }),
      }
    )
      .then((response) => {
        if (response.ok) {
          alert("Profile has been updated");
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

  const handleEditClick = () => {
    setIsEditing(true);
    setUpdatedFullname(plantInfo.user.fullname);
    setUpdatedUsername(plantInfo.user.username);
    setUpdatedEmail(plantInfo.user.email);
    setUpdatedContactNum(plantInfo.user.contactNum);
  };

  const handleEditReset = () => {
    setIsEditing(false);
  }

  return (
    <>
      {plantInfo && (
        <Card className="shadow-sm border-0 mt-4">
          <Card.Body className="p-4">
            {!isEditing ? (
              <div>
                <h3 className="mb-4">
                  <BsPerson className="me-2" />
                  Plant User Profile
                </h3>
                <Row>
                  <Col md={6}>
                    <p>
                      <strong>Full Name:</strong> {plantInfo.user.fullname}
                    </p>
                    <p>
                      <strong>Username:</strong> {plantInfo.user.username}
                    </p>
                  </Col>
                  <Col md={6}>
                    <p>
                      <strong>Email:</strong> {plantInfo.user.email}
                    </p>
                    <p>
                      <strong>Contact Number:</strong>{" "}
                      {plantInfo.user.contactNum}
                    </p>
                  </Col>
                </Row>
                <Button
                  variant="primary"
                  onClick={handleEditClick}
                  className="mt-3"
                >
                  <BsPencilSquare className="me-2" /> Edit Profile
                </Button>
              </div>
            ) : (
              <div>
                <h3 className="mb-4">Edit Plant User Profile</h3>
                <Form>
                  <Row>
                    <Col md={6}>
                      <Form.Group controlId="formFullname" className="mb-3">
                        <Form.Label>Full Name</Form.Label>
                        <Form.Control
                          type="text"
                          placeholder="Enter Full Name"
                          value={updatedFullname}
                          onChange={(e) => setUpdatedFullname(e.target.value)}
                        />
                      </Form.Group>
                      <Form.Group controlId="formUsername" className="mb-3">
                        <Form.Label>Username</Form.Label>
                        <Form.Control
                          type="text"
                          placeholder="Enter Username"
                          value={updatedUsername}
                          onChange={(e) => setUpdatedUsername(e.target.value)}
                        />
                      </Form.Group>
                    </Col>
                    <Col md={6}>
                      <Form.Group controlId="formEmail" className="mb-3">
                        <Form.Label>Email</Form.Label>
                        <Form.Control
                          type="email"
                          placeholder="Enter Email"
                          value={updatedEmail}
                          onChange={(e) => setUpdatedEmail(e.target.value)}
                        />
                      </Form.Group>
                      <Form.Group controlId="formContactNum" className="mb-3">
                        <Form.Label>Contact Number</Form.Label>
                        <Form.Control
                          type="text"
                          placeholder="Enter Contact Number"
                          value={updatedContactNum}
                          onChange={(e) => setUpdatedContactNum(e.target.value)}
                        />
                      </Form.Group>
                    </Col>
                  </Row>
                  <div className="mt-3">
                    <Button
                      variant="success"
                      onClick={handleUpdateProfile}
                      className="me-2"
                    >
                      Update Profile
                    </Button>
                    <Button variant="danger" onClick={handleEditReset}>
                      Cancel Editing
                    </Button>
                  </div>
                </Form>
              </div>
            )}
          </Card.Body>
        </Card>
      )}
    </>
  );
};

const UserProfile = () => {
  
}

const Profile = ({ isAuthenticated, user }) => {
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  return (
    <Container className="mt-5">
      <h1>Profile Information</h1>
      {isAuthenticated && userRole === "organization" ? <OrgProfile userId={userId} userRole={userRole} /> : null}
      {isAuthenticated && userRole === "planting" ? <PlantProfile userId={userId} /> : null}
      {/* {isAuthenticated && userRole === "user" ? <UserProfile userI} */}
    </Container>
  );
};

export default Profile;