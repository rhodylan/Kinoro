import React from 'react';
import { Nav, Accordion, NavItem, NavLink } from 'react-bootstrap';

const OrgMenu = () => (
  <Nav defaultActiveKey="/dashboard/organization" className="flex-column bg-light rounded text-dark">
    <NavItem>
      <NavLink href="/dashboard/organization">Dashboard</NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/organization/referral">Referral Code</NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/organization/configure-team">Planting Team</NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/organization/manage-package">Manage Packages</NavLink>
    </NavItem>
    <Accordion defaultActiveKey="manage-volunteer">
      <Accordion.Item>
        <Accordion.Header>Manage Volunteer</Accordion.Header>
        <Accordion.Body eventkey="manage-volunteer">
          <Nav
            defaultActiveKey="/organization/unassigned-volunteer"
            className="flex-column pl-3"
          >
            <NavItem>
              <NavLink href="/organization/unassigned-volunteer">
                Manage Unassigned Volunteer
              </NavLink>
            </NavItem>
            <NavItem>
              <NavLink href="#">Manage Assigned Volunteer</NavLink>
            </NavItem>
          </Nav>
        </Accordion.Body>
      </Accordion.Item>
    </Accordion>
  </Nav>
);

const Sidebar = ({ isAuthenticated, setIsAuthenticated, user }) => {
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  return (
    <div
      className="p-3 bg-dark"
      style={{
        left: 0,
        width: "300px",
        height: "calc(100vh - 56px)",
        overflowY: "auto",
      }}
    >
      <OrgMenu />
    </div>
  );
};

export default Sidebar;
