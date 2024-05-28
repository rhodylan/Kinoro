import React, { useEffect, useState } from "react";

import { Container, Table } from "react-bootstrap";

const ViewPlantMember = ({ user }) => {
  const [memberList, setMemberList] = useState([]);
  const [plantInfo, setPlantInfo] = useState([]);
  const [loading, setLoading] = useState(true);
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    const fetchPlantData = async () => {
      setLoading(true);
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
      setLoading(false);
    };

    if (loading) {
      fetchPlantData();
    }
  }, [userId]);

  useEffect(() => {
    //check if teamId is not null, if null, return
    if (loading)
      return;

    if (!plantInfo.teamId) {
      alert("You are not assigned to any planting team yet.");
      return;
    }
    
    const fetchPlantingMemberInPlantingTeam = async () => {
      try {
        const response = await fetch(
          `https://localhost:7027/api/PlantingMember/team/${plantInfo.teamId}`,
          {
            method: "GET",
            headers: {
              "Content-Type": "application/json",
            },
          }
        );
        
        const data = await response.json();

        if (response.ok) {
          setMemberList(data);
        } else {
          alert(data.message);
        }
      } catch (error) {
        console.error(error);
        alert("Failed to fetch planting member in planting team");
      }
    };

    if (plantInfo) {
      fetchPlantingMemberInPlantingTeam();
    }
  }, [plantInfo, loading]);

  return (
    <Container className="mt-5">
      <h2>Planting Member</h2>
      <p>
        This page previews your team member. You may reach them out to know each
        other.
      </p>

      {memberList.length > 0 ? (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>#</th>
              <th>Name</th>
              <th>Email</th>
              <th>Contact number</th>
              <th>Role</th>
            </tr>
          </thead>
          <tbody>
            {memberList.map((member, index) => (
              <tr key={member.memberId}>
                <td>{index + 1}</td>
                <td>{member.user.fullname}</td>
                <td>{member.user.email}</td>
                <td>{member.user.contactNum}</td>
                <td>{member.isLeader ? "Leader" : "Member"}</td>
              </tr>
            ))}
          </tbody>
        </Table>
      ) : (
        <p>No member found.</p>
      )}
    </Container>
  );
};

export default ViewPlantMember;
