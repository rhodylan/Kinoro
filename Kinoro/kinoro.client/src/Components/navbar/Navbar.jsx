import {useEffect, useState} from 'react';
import {useNavigate} from 'react-router-dom';

import {Navbar as BootstrapNavbar, Nav, NavDropdown, Button} from 'react-bootstrap';

const GeneralMenu = () => (
  <Nav className="me-auto">
    <Nav.Link href="/">Home</Nav.Link>
    <Nav.Link href="#wkinoro">What is kinoro?</Nav.Link>
    <Nav.Link href="#possibility">Let's plant tree</Nav.Link>
    <Nav.Link href="#features">Case Studies</Nav.Link>
    <Nav.Link href="#blog">Library</Nav.Link>
  </Nav>
);

const UserMenu = ({ onLogout }) => (
  <Nav>
    <Nav.Link href="/profile">Profile</Nav.Link>
    <Nav.Link href="#settings">Settings</Nav.Link>
    <Nav.Link onClick={onLogout}>Logout</Nav.Link>
  </Nav>
);

const LogReg = () => (
  <Nav>
    <Nav.Link href="/login">Sign in</Nav.Link>
    <Button variant="primary" href="/register">Sign up</Button>
  </Nav>
);

const AdminMenu = () => (
  <Nav>
    <Nav.Link href="#profile">User Management</Nav.Link>
    <Nav.Link href="#settings">Organization Management</Nav.Link>
  </Nav>
);

const Navbar = ({ isAuthenticated, setIsAuthenticated, user }) => {
  const [toggleMenu, setToggleMenu] = useState(false);
  const usenavigate = useNavigate();
  const userData = JSON.parse(user);
  const userId = userData?.userId;
  const userRole = userData?.role;

  useEffect(() => {
    if (userData) {
      setIsAuthenticated(true);
    }
  }, [setIsAuthenticated]);

  // Logout logic
  const handleLogout = () => {
    localStorage.removeItem('user');
    setIsAuthenticated(false);
    usenavigate('/');
  };

  return (
    <BootstrapNavbar bg="dark" variant="dark" expand="lg">
      <BootstrapNavbar.Brand href="/" className="mx-4">
        Kinoro
      </BootstrapNavbar.Brand>
      <BootstrapNavbar.Toggle
        aria-controls="basic-navbar-nav"
        className="mx-4"
      />
      <BootstrapNavbar.Collapse id="basic-navbar-nav" className="mx-4">
        {isAuthenticated ? null : <GeneralMenu />}
        <Nav className="ml-auto">
          {isAuthenticated ? <UserMenu onLogout={handleLogout} /> : <LogReg />}
        </Nav>
      </BootstrapNavbar.Collapse>
    </BootstrapNavbar>
  );
};

export default Navbar;