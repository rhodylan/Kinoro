import React, { useEffect, useState } from "react";
import { Container, Button, Modal, Form, Table } from "react-bootstrap";
import { BsPlus } from "react-icons/bs";

const ManagePackage = ({ isAuthenticated, user }) => {
  const [listPackage, setListPackage] = useState([{}]);
  const [orgInfo, setOrgInfo] = useState(null);
  const [showAddPackageModal, setShowAddModal] = useState(false);
  const [showEditPackageModal, setShowEditModal] = useState(false);
  const [selectedPackage, setSelectedPackage] = useState(null);
  const [packname, setPackName] = useState("");
  const [packdesc, setPackDesc] = useState("");
  const [packprice, setPackPrice] = useState("");
  const [numoftree, setNumOfTree] = useState("");

  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    if(selectedPackage){
      setPackName(selectedPackage.packName);
      setPackDesc(selectedPackage.packDesc);
      setPackPrice(selectedPackage.packPrice);
      setNumOfTree(selectedPackage.numOfTree);
    }
  }, [selectedPackage]);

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

    if (isAuthenticated && userId) {
      fetchOrgInfo();
    }
  }, [isAuthenticated, userId]);

  useEffect(() => {
    //fetch packages based on orgId
    const fetchPackages = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/Package?orgId=${orgInfo?.orgId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );

        const data = await response.json();

        if (response.ok) {
          setListPackage(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error("Error:", error);
        alert("An error occurred. Please try again");
      }
    };

    fetchPackages();
  }, [orgInfo]);

  const AddPackage = async (e) => {
    e.preventDefault();

    try {
      const response = await fetch(`https://localhost:7027/api/Package`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          orgId: orgInfo.orgId,
          packName: packname,
          packDesc: packdesc,
          packPrice: packprice,
          numOfTree: numoftree,
        }),
      });

      const data = await response.json();
      if (response.ok) {
        alert("Package added successfully");
        window.location.reload();
      } else {
        alert(data.message);
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  };

  const EditPackage = async (e) => {
    e.preventDefault();

    try {
      const response = await fetch(
        `https://localhost:7027/api/Package/${selectedPackage.packId}`,
        {
          method: "PUT",
          headers: {
            "Content-Type": "application/json",
          },
          body: JSON.stringify({
            packName: packname,
            packDesc: packdesc,
            packPrice: packprice,
            numOfTree: numoftree,
          }),
        }
      );

      const data = await response.json();

      if (response.ok) {
        alert("Package updated successfully");
        window.location.reload();
      } else {
        alert(data.message);
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  };

  const handleAddPackage = () => {
    setShowAddModal(true);
  };

  const handleAddPackageCloseModal = () => {
    setShowAddModal(false);
  };

  const handleReset = () => {
    setPackName("");
    setPackDesc("");
    setPackPrice("");
    setNumOfTree("");
  }

  const handleEditReset = () => {
    if(selectedPackage){
      setPackName(selectedPackage.packName);
      setPackDesc(selectedPackage.packDesc);
      setPackPrice(selectedPackage.packPrice);
      setNumOfTree(selectedPackage.numOfTree);
    }
  }

  const handleEditPackage = (pack) => {
    setSelectedPackage(pack);
    setShowEditModal(true);
  }

  const handleEditPackageCloseModal = () => {
    setShowEditModal(false);
  }

  const handleDeletePackage = async (pack) => {
    try{
      const response = await fetch(`https://localhost:7027/api/Package/${pack.packId}`, {
        method: "DELETE",
        headers: {
          "Content-Type": "application/json",
        }
      });

      const data = await response.json();

      if (response.ok) {
        alert("Package deleted successfully");
        window.location.reload();
      } else {
        alert(data.message);
      }
    } catch (error) {
      console.error("Error:", error);
      alert("An error occurred. Please try again");
    }
  }

  return (
    <Container className="mt-5">
      <h2>Package</h2>
      <div className="my-3">
        <Button variant="primary" onClick={handleAddPackage}>
          <BsPlus /> Add Package
        </Button>
      </div>

      {listPackage.length > 0 ? (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>No.</th>
              <th>Package Name</th>
              <th>Package Description</th>
              <th>Package Price</th>
              <th>Number of Tree</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {listPackage.map((pack, index) => (
              <tr key={pack.packId || index}>
                <td>{index + 1}</td>
                <td>{pack.packName}</td>
                <td>{pack.packDesc}</td>
                <td>RM {pack.packPrice}</td>
                <td>{pack.numOfTree} trees</td>
                <td>
                  <Button
                    variant="primary"
                    className="mx-2 my-2"
                    onClick={() => handleEditPackage(pack)}
                  >
                    Edit
                  </Button>
                  <Button
                    variant="danger"
                    onClick={() => handleDeletePackage(pack)}
                  >
                    Delete
                  </Button>
                </td>
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p>Package list is not available</p>
      )}

      <Modal show={showAddPackageModal} onHide={handleAddPackageCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Edit Package</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          <Form onSubmit={AddPackage}>
            <Form.Group controlId="packName" className="my-2">
              <Form.Label>Package Name</Form.Label>
              <Form.Control
                type="text"
                value={packname}
                onChange={(e) => setPackName(e.target.value)}
                placeholder="Enter package name"
              />
            </Form.Group>
            <Form.Group controlId="packDesc" className="my-2">
              <Form.Label>Package Description</Form.Label>
              <Form.Control
                as="textarea"
                rows={3}
                value={packdesc}
                onChange={(e) => setPackDesc(e.target.value)}
                placeholder="Enter package description"
              />
            </Form.Group>
            <Form.Group controlId="packPrice" className="my-2">
              <Form.Label>Package Price</Form.Label>
              <Form.Control
                type="number"
                value={packprice}
                onChange={(e) => setPackPrice(e.target.value)}
                placeholder="Enter package price"
              />
            </Form.Group>
            <Form.Group controlId="numOfTree" className="my-2">
              <Form.Label>Number of Tree</Form.Label>
              <Form.Control
                type="number"
                value={numoftree}
                onChange={(e) => setNumOfTree(e.target.value)}
                placeholder="Enter number of tree"
              />
            </Form.Group>
            <Button variant="primary" type="submit">
              Add Package
            </Button>
          </Form>
        </Modal.Body>
        <Modal.Footer>
          <Button variant="danger" onClick={handleReset}>
            Reset
          </Button>
        </Modal.Footer>
      </Modal>

      <Modal show={showEditPackageModal} onHide={handleEditPackageCloseModal}>
        <Modal.Header closeButton>
          <Modal.Title>Edit Package</Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedPackage ? (
            <Form onSubmit={EditPackage}>
              <Form.Group controlId="packName" className="my-2">
                <Form.Label>Package Name</Form.Label>
                <Form.Control
                  type="text"
                  value={packname}
                  onChange={(e) => setPackName(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="packDesc" className="my-2">
                <Form.Label>Package Description</Form.Label>
                <Form.Control
                  as="textarea"
                  rows={3}
                  value={packdesc}
                  onChange={(e) => setPackDesc(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="packPrice" className="my-2">
                <Form.Label>Package Price</Form.Label>
                <Form.Control
                  type="number"
                  value={packprice}
                  onChange={(e) => setPackPrice(e.target.value)}
                />
              </Form.Group>
              <Form.Group controlId="numOfTree" className="my-2">
                <Form.Label>Number of Tree</Form.Label>
                <Form.Control
                  type="number"
                  value={numoftree}
                  onChange={(e) => setNumOfTree(e.target.value)}
                />
              </Form.Group>
              <Button variant="primary" type="submit">
                Edit Package
              </Button>
            </Form>
          ) : (
            <p>Fail to load package information. Please try again. </p>
          )}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="danger" onClick={handleEditReset}>
            Reset
          </Button>
        </Modal.Footer>
      </Modal>
    </Container>
  );
};

export default ManagePackage;
