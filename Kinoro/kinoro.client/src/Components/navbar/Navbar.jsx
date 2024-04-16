import {useEffect, useState} from 'react';
import {RiMenu3Line, RiCloseLine} from 'react-icons/ri';
import {useNavigate} from 'react-router-dom';
import logo from '../../assets/logo.svg';
import './navbar.css';

const GeneralMenu = () => (
  <>
    <p><a href="/">Home</a></p>
    <p><a href="#wkinoro">What is kinoro?</a></p>
    <p><a href="#possibility">Let's plant tree</a></p>
    <p><a href="#features">Case Studies</a></p>
    <p><a href="#blog">Library</a></p>
  </>
)

const UserMenu = ({onLogout}) => (
  <>
    <p><a href="#profile">Profile</a></p>
    <p><a href="#settings">Settings</a></p>
    <p onClick={onLogout}>Logout</p>
  </>
)

const LogReg = () => (
  <> 
    <p><a href='/login'>Sign in</a></p>
    <button type="button"><a href='/register'>Sign up</a></button>
  </>
)

const OrgMenu = ({}) => (
  <>
    <p><a href="/dashboard/organization">Dashboard</a></p>
    <p><a href="/organization/referral">Referral Code</a></p>
    <p><a href="/organization/unassigned-volunteer">Pending Volunteers</a></p>
    <p><a href="/organization/configure-team">Planting Team</a></p>
    <p><a href="#profile">Create Packages</a></p>
  </>
)

const PlantMenu = ({}) => (
  <>
    <p><a href="#profile">Order List</a></p>
  </>
)

const AdminMenu = ({}) => (
  <>
    <p><a href="#profile">User Management</a></p>
    <p><a href="#settings">Organization Management</a></p>
  </>
)

const Navbar = ({isAuthenticated, setIsAuthenticated, user}) => {
  const [toggleMenu, setToggleMenu] = useState(false);
  const usenavigate = useNavigate();
  var userData = JSON.parse(user);
  var userId = userData?.userId;
  var userRole = userData?.role;

  useEffect(() => {
    if(userData){
      setIsAuthenticated(true);
    }
  }, [setIsAuthenticated])

  //logout logic
  const handleLogout = () => {
    localStorage.removeItem('user');
    setIsAuthenticated(false);
    usenavigate('/');
  }

  return (
    <div className="kinoro__navbar text-bg-dark">
      <div className="kinoro__navbar-links">
        <div className="kinoro__navbar-links_logo">
          {/* <img src={logo} alt="logo" /> */}
          <h3>Kinoro</h3>
        </div>
        <div className="kinoro__navbar-links_container">
          {isAuthenticated ? null : <GeneralMenu />}
        </div>
      </div>
      <div className="kinoro__navbar-sign">
        {isAuthenticated && userRole === 'organization' ? <OrgMenu /> : null}
        {isAuthenticated && userRole === 'planting' ? <PlantMenu /> : null}
        {isAuthenticated ? <UserMenu onLogout={handleLogout} /> : <LogReg />}
      </div>
      <div className="kinoro__navbar-menu">
        {toggleMenu ? (
          <RiCloseLine
            color="#fff"
            size={27}
            onClick={() => setToggleMenu(false)}
          />
        ) : (
          <RiMenu3Line
            color="#fff"
            size={27}
            onClick={() => setToggleMenu(true)}
          />
        )}
        {toggleMenu && (
          <div className="kinoro__navbar-menu_container scale-up-center bg-dark">
            <div className="kinoro__navbar-menu_container-links">
              {isAuthenticated ? <></> : <GeneralMenu />}
            </div>
            <div className="kinoro__navbar-menu_container-links-sign">
              {isAuthenticated && userRole === 'organization' ? <OrgMenu /> : null}
              {isAuthenticated && userRole === 'planting' ? <PlantMenu /> : null}
              {isAuthenticated ? <UserMenu onLogout={handleLogout} /> : <LogReg />}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}

export default Navbar;