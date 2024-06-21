import React, { useEffect } from 'react';
import { Nav, Accordion, NavItem, NavLink } from 'react-bootstrap';

const OrgMenu = () => (
  <Nav
    defaultActiveKey="/dashboard/organization"
    className="flex-column bg-light rounded"
  >
    <NavItem>
      <NavLink href="/dashboard/organization" className="text-dark">
        Dashboard
      </NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/organization/referral" className="text-dark">
        Referral Code
      </NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/organization/configure-team" className="text-dark">
        Planting Team
      </NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/organization/manage-package" className="text-dark">
        Manage Packages
      </NavLink>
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
              <NavLink
                href="/organization/unassigned-volunteer"
                className="text-dark"
              >
                Manage Unassigned Volunteer
              </NavLink>
            </NavItem>
            <NavItem>
              <NavLink
                href="/organization/assigned-volunteer"
                className="text-dark"
              >
                Manage Assigned Volunteer
              </NavLink>
            </NavItem>
          </Nav>
        </Accordion.Body>
      </Accordion.Item>
    </Accordion>
    <Accordion defaultActiveKey="manage-order">
      <Accordion.Item>
        <Accordion.Header>Manage Order</Accordion.Header>
        <Accordion.Body eventkey="manage-order">
          <Nav
            defaultActiveKey="/organization/review-order"
            className="flex-column pl-3"
          >
            <NavItem>
              <NavLink
                href="/organization/review-order"
                className="text-dark"
              >
                Review Order
              </NavLink>
            </NavItem>
            <NavItem>
              <NavLink
                href="/organization/refund-order"
                className="text-dark"
              >
                Refund Order
              </NavLink>
            </NavItem>
          </Nav>
        </Accordion.Body>
      </Accordion.Item>
    </Accordion>
  </Nav>
);

const PlantMenu = () => (
  <Nav
    defaultActiveKey="/dashboard/plant"
    className="flex-column bg-light rounded text-dark"
  >
    <NavItem>
      <NavLink href="/dashboard/plant" className='text-dark'>Dashboard</NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/plant/view-member" className='text-dark'>View Planting Member</NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/plant/order-assignment" className='text-dark'>Assigned Order List</NavLink>
    </NavItem>
    <NavItem>
      <NavLink href="/plant/upload-order" className='text-dark'>Upload Tree Order</NavLink>
    </NavItem>
  </Nav>
);

const AdminMenu = () => (
  <Nav
    defaultActiveKey="/dashboard/admin"
    className="flex-column bg-light rounded text-dark"
  >
    {/* <NavItem>
      <Nav.Link href="#profile">User Management</Nav.Link>
    </NavItem> */}
    <NavItem>
      <Nav.Link href="/admin/manage-organization" className='text-dark'>Organization Management</Nav.Link>
    </NavItem>
    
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
        height: "calc(200vh)",
        overflowY: "auto",
      }}
    >
      {userRole === 'planting' ? <PlantMenu /> : null}
      {userRole === 'organization' ? <OrgMenu /> : null}
      {userRole === 'admin' ? <AdminMenu /> : null}
    </div>
  );
};

export default Sidebar;
