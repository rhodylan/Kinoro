import {useEffect, useState} from 'react';
import {useNavigate} from 'react-router-dom';

import {Navbar as BootstrapNavbar, Nav, NavDropdown, Button, Image} from 'react-bootstrap';
import Kinoro from '../../assets/KINORO.png';

const GeneralMenu = () => (
  <Nav className="me-auto">
    <Nav.Link href="/">Home</Nav.Link>
    <Nav.Link href="#wkinoro">What is kinoro?</Nav.Link>
    <Nav.Link href="/customer/place-order">Place Order</Nav.Link>
    <Nav.Link href="/gemini-kinoro">Kinoro-Gemini (Beta)</Nav.Link>
    <Nav.Link href="/customer/refund-order">Refund Order</Nav.Link>
    <Nav.Link href="/customer/track-order">Track Order</Nav.Link>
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
        <Image src={Kinoro} alt='Kinoro' className='logo-image' style={{ width: '150px' }} />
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