import React, {useState, useEffect} from 'react'

import { Container, Button, Form, Card, Tab, Tabs} from 'react-bootstrap';
import { BsPencilSquare } from 'react-icons/bs';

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

        console.log(data);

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
        <Card className="p-4 mt-4">
          {!isEditing ? (
            <div class>
              {userRole === "organization" ? (
                <>
                  <div className="d-flex justify-content-between align-items-center">
                    <h3>Organization Detail</h3>
                    <p>Last updated: {orgInfo.orgDateUpdated}</p>
                  </div>
                  <p>Name: {orgInfo.orgName}</p>
                  <p>Email: {orgInfo.orgEmail}</p>
                  <p>Referral Code: {orgInfo.orgReferral}</p>
                  <p>Description: {orgInfo.orgDesc}</p>
                  <p>Contact Number: {orgInfo.orgContact}</p>
                </>
              ) : null}

              <h3 className="mt-4">User Detail</h3>
              <p>Full Name: {orgInfo.user.fullname}</p>
              <p>Username: {orgInfo.user.username}</p>
              <p>Email: {orgInfo.user.email}</p>
              <p>Contact Number: {orgInfo.user.contactNum}</p>

              <Button variant="primary" onClick={handleEditClick}>
                <BsPencilSquare /> Edit Profile
              </Button>
            </div>
          ) : (
            <div>
              <Tabs
                id="controlled-tab-example"
                activeKey={key}
                onSelect={(k) => setKey(k)}
                className="mb-3"
              >
                {userRole == "organization" ? (
                  <Tab eventKey="organization" title="Organization Detail">
                    <Form.Group controlId="formOrgname" className="my-2">
                      <Form.Label>Name</Form.Label>
                      <Form.Control
                        type="text"
                        value={updatedOrgname}
                        onChange={(e) => setUpdatedOrgname(e.target.value)}
                      />
                    </Form.Group>
                    <Form.Group controlId="formOrgemail" className="my-2">
                      <Form.Label>Email</Form.Label>
                      <Form.Control
                        type="text"
                        value={updatedOrgemail}
                        onChange={(e) => setUpdatedOrgemail(e.target.value)}
                      />
                    </Form.Group>
                    <Form.Group controlId="formOrgdescription" className="my-2">
                      <Form.Label>Description</Form.Label>
                      <Form.Control
                        as="textarea"
                        rows={3}
                        value={updatedOrgdesc}
                        onChange={(e) => setUpdatedOrgdesc(e.target.value)}
                      />
                    </Form.Group>
                    <Form.Group controlId="formOrgcontact" className="my-2">
                      <Form.Label>Contact number</Form.Label>
                      <Form.Control
                        type="text"
                        value={updatedOrgcontact}
                        onChange={(e) => setUpdatedOrgcontact(e.target.value)}
                      />
                    </Form.Group>
                  </Tab>
                ) : null}
                <Tab eventKey="user" title="User Detail">
                  <Form.Group controlId="formFullname" className="my-2">
                    <Form.Label>Full Name</Form.Label>
                    <Form.Control
                      type="text"
                      placeholder="Enter Full Name"
                      value={updatedFullname}
                      onChange={(e) => setUpdatedFullname(e.target.value)}
                    />
                  </Form.Group>
                  <Form.Group controlId="formUsername" className="my-2">
                    <Form.Label>Username</Form.Label>
                    <Form.Control
                      type="text"
                      placeholder="Enter Username"
                      value={updatedUsername}
                      onChange={(e) => setUpdatedUsername(e.target.value)}
                    />
                  </Form.Group>
                  <Form.Group controlId="formEmail" className="my-2">
                    <Form.Label>Email</Form.Label>
                    <Form.Control
                      type="email"
                      placeholder="Enter Email"
                      value={updatedEmail}
                      onChange={(e) => setUpdatedEmail(e.target.value)}
                    />
                  </Form.Group>
                  <Form.Group controlId="formContactNum" className="my-2">
                    <Form.Label>Contact Number</Form.Label>
                    <Form.Control
                      type="text"
                      placeholder="Enter Contact Number"
                      value={updatedContactNum}
                      onChange={(e) => setUpdatedContactNum(e.target.value)}
                    />
                  </Form.Group>
                </Tab>
              </Tabs>

              <Button
                variant="primary"
                className="my-2"
                onClick={handleUpdateProfile}
              >
                Update Profile
              </Button>
              <Button
                variant="danger"
                className="my-2 mx-2"
                onClick={handleEditReset}
              >
                Cancel Editing
              </Button>
            </div>
          )}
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
        <Card className="p-4 mt-4">
          {!isEditing ? (
            <div>
              <p>Full Name: {plantInfo.user.fullname}</p>
              <p>Username: {plantInfo.user.username}</p>
              <p>Email: {plantInfo.user.email}</p>
              <p>Contact Number: {plantInfo.user.contactNum}</p>
              <Button variant="primary" onClick={handleEditClick}>
                <BsPencilSquare /> Edit Profile
              </Button>
            </div>
          ) : (
            <div>
              <Form.Group controlId="formFullname" className="my-2">
                <Form.Label>Full Name</Form.Label>
                <Form.Control
                  type="text"
                  placeholder="Enter Full Name"
                  value={updatedFullname}
                  onChange={(e) => setUpdatedFullname(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="formUsername" className="my-2">
                <Form.Label>Username</Form.Label>
                <Form.Control
                  type="text"
                  placeholder="Enter Username"
                  value={updatedUsername}
                  onChange={(e) => setUpdatedUsername(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="formEmail" className="my-2">
                <Form.Label>Email</Form.Label>
                <Form.Control
                  type="email"
                  placeholder="Enter Email"
                  value={updatedEmail}
                  onChange={(e) => setUpdatedEmail(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="formContactNum" className="my-2">
                <Form.Label>Contact Number</Form.Label>
                <Form.Control
                  type="text"
                  placeholder="Enter Contact Number"
                  value={updatedContactNum}
                  onChange={(e) => setUpdatedContactNum(e.target.value)}
                />
              </Form.Group>
              <Button
                variant="primary"
                className="my-2"
                onClick={handleUpdateProfile}
              >
                Update Profile
              </Button>
              <Button
                variant="danger"
                className="my-2 mx-2"
                onClick={handleEditReset}
              >
                Cancel Editing
              </Button>
            </div>
          )}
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