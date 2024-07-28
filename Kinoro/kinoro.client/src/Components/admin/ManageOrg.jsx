import React, { useEffect, useState } from 'react'

import { Container, Table, Modal, Form, Button } from 'react-bootstrap';
import { FaEdit, FaTrash } from 'react-icons/fa';

const ManageOrg = () => {
  const [orgList, setOrgList] = useState([{}]);
  const [selectedOrg, setSelectedOrg] = useState(null);
  const [showEditModal, setEditShowModal] = useState(false);
  const [showDeleteModal, setDeleteShowModal] = useState(false);
  const [loading, setLoading] = useState(true);

  const [updatedOrgname, setUpdatedOrgname] = useState("");
  const [updatedOrgemail, setUpdatedOrgemail] = useState("");
  const [updatedOrgcontact, setUpdatedOrgcontact] = useState("");
  const [updatedOrgdesc, setUpdatedOrgdesc] = useState("");

  useEffect(() => {
    const fetchAllOrg = async () => {
      setLoading(true)
      try {
        const response = await fetch(
          `https://localhost:8080/api/Organization`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setOrgList(data);
        } else {
          alert(data.message);
        }
      } catch (err) {
        console.error("Error:", err);
        alert("Fail to get the page. Please try again");
      }
      setLoading(false)
    };

    if (loading) {
      fetchAllOrg();
    }

  });

  const handleEditOrg = (org) => {
    setSelectedOrg(org);
    setEditShowModal(true);

    setUpdatedOrgname(org.orgName);
    setUpdatedOrgemail(org.orgEmail);
    setUpdatedOrgcontact(org.orgContact);
    setUpdatedOrgdesc(org.orgDesc);
  };

  const handleEditCloseModal = () => {
    setEditShowModal(false);
  };

  const handleDeleteOrg = (org) => {
    setSelectedOrg(org);
    setDeleteShowModal(true);
  };
  
  const handleDeleteCloseModal = () => {
    setDeleteShowModal(false);
  }

  const DeleteOrganization = (e) => {
    e.preventDefault();

    fetch(`https://localhost:8080/api/Organization/${selectedOrg.orgId}`, {
      method: "DELETE",
      headers: {
        "Content-Type": "application/json",
      },
    })
      .then((response) => {
        if (response.ok) {
          alert("Organization deleted successfully");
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

  const EditOrganization = (e) => {
    e.preventDefault();

    fetch(`https://localhost:8080/api/Organization/${selectedOrg.orgId}`, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        orgName: updatedOrgname,
        orgEmail: updatedOrgemail,
        orgContact: updatedOrgcontact,
        orgDesc: updatedOrgdesc,
      }),
    })
      .then((response) => response.json())
      .then((data) => {
        if (data) {
          alert("Organization updated successfully");
          window.location.reload();
        } else {
          alert("Failed to update organization");
        }
      })
      .catch((error) => {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      });
  };

  return (
    <Container className="mt-5">
      <h3 className="text-center mb-4">Manage Organization</h3>
      
      {orgList.length > 0 ? (
        <Table striped bordered hover responsive className="shadow-sm">
          <thead className="thead-dark">
            <tr>
              <th>No</th>
              <th>Organization Name</th>
              <th>Email</th>
              <th>Contact</th>
              <th>Description</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {orgList.map((org, index) => (
              <tr key={org.orgId || index}>
                <td>{index + 1}</td>
                <td>{org.orgName}</td>
                <td>{org.orgEmail}</td>
                <td>{org.orgContact}</td>
                <td>{org.orgDesc}</td>
                <td>
                  <Button
                    variant="primary"
                    className="mx-1 my-2"
                    onClick={() => handleEditOrg(org)}
                  >
                    <FaEdit /> Modify
                  </Button>
                  <Button 
                    variant="danger" 
                    className="mx-1"
                    onClick={() => handleDeleteOrg(org)}
                  >
                    <FaTrash /> Delete
                  </Button>
                </td>
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p className="text-center text-muted">No organizations available in the system.</p>
      )}

      <Modal show={showDeleteModal} onHide={handleDeleteCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Delete Organization</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          <p>Are you sure you want to delete this organization? Deleting this organization will remove  all associated data (planting team, planting members, package, order, etc.). All orders will be terminated and directly refunded based on the <a href='#'>terms and condition</a></p>
        </Modal.Body>
        <Modal.Footer>
          <Button variant="danger" onClick={DeleteOrganization}>
            Delete organization
          </Button>
        </Modal.Footer>
      </Modal>

      <Modal show={showEditModal} onHide={handleEditCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Edit Organization</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedOrg ? (
            <Form onSubmit={EditOrganization}>
              <Form.Group controlId="orgName" className="my-2">
                <Form.Label>Organization Name</Form.Label>
                <Form.Control
                  type="text"
                  value={updatedOrgname}
                  onChange={(e) => setUpdatedOrgname(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="orgEmail" className="my-2">
                <Form.Label>Organization Email</Form.Label>
                <Form.Control
                  type="email"
                  value={updatedOrgemail}
                  onChange={(e) => setUpdatedOrgemail(e.target.value)}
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
              <Form.Group controlId="formOrgdescription" className="my-2">
                <Form.Label>Description</Form.Label>
                <Form.Control
                  as="textarea"
                  rows={3}
                  value={updatedOrgdesc}
                  onChange={(e) => setUpdatedOrgdesc(e.target.value)}
                />
              </Form.Group>

              <Button variant="primary" className="my-2" type="submit">
                Update Organization
              </Button>
            </Form>
          ) : (
            <p>Fail to load organization information. Please try again.</p>
          )}
        </Modal.Body>
      </Modal>
    </Container>
  );
};

export default ManageOrg;