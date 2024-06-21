import { useState } from 'react';
import './App.css';
import { Routes, Route} from 'react-router-dom';
import Landing from './Components/Landing';
import Login from './Components/login/Login';
import Recovery from './Components/recovery/Recovery';
import Register from './Components/register/Register';
import Dashboard from './Components/dashboard/Dashboard';
import { Navbar } from './Components';
import OrgRegister from './Components/register/OrgRegister';
import PlantRegister from './Components/register/PlantRegister';
import OrgDashboard from './Components/dashboard/OrgDashboard';
import PlantDashboard from './Components/dashboard/PlantDashboard';
import Referral from './Components/organization/Referral';
import UnassignedVolunteer from './Components/organization/UnassignedVolunteer';
import ConfigureTeam from './Components/organization/ConfigureTeam';
import Sidebar from './Components/sidebar/Sidebar';
import ManagePackage from './Components/organization/ManagePackage';
import Profile from './Components/profile/Profile';
import ViewPlantMember from './Components/plantmember/ViewPlantMember';
import AssignedVolunteer from './Components/organization/AssignedVolunteer';
import Gemini from './Components/gemini/Gemini';
import PlaceOrder from './Components/customer/PlaceOrder';
import AdminDashboard from './Components/dashboard/AdminDashboard';
import ManageOrg from './Components/admin/ManageOrg';
import Checkout from './Components/customer/Checkout';
import ReviewOrder from './Components/organization/order/ReviewOrder';
import OrderAssignment from './Components/plantmember/OrderAssignment';
import UploadTreeOrder from './Components/plantmember/UploadTreeOrder';
import RefundOrder from './Components/customer/RefundOrder';
import OrgRefundOrder from './Components/organization/OrgRefundOrder';
import TrackOrder from './Components/customer/TrackOrder';

const App = () => {
  const [isAuthenticated, setIsAuthenticated] = useState(false);
  const [cart, setCart] = useState({});

  return (
    <div>
      <Navbar
        isAuthenticated={isAuthenticated}
        setIsAuthenticated={setIsAuthenticated}
        user={localStorage.getItem("user")}
      />

      <div className="content-sidebar-container">
        {/* Return sidebar only if user is authenticated and userRole is organization or planting member */}
        {isAuthenticated &&
        (JSON.parse(localStorage.getItem("user")).role === "organization" ||
          JSON.parse(localStorage.getItem("user")).role === "planting" ||
          JSON.parse(localStorage.getItem("user")).role === "admin") ? (
          <Sidebar
            isAuthenticated={isAuthenticated}
            setIsAuthenticated={setIsAuthenticated}
            user={localStorage.getItem("user")}
          />
        ) : null}
        <div className="content">
          <Routes>
            {/*if authentication is true, skip landing page and go dashboard*/}
            <Route
              path="/"
              element={
                isAuthenticated ? (
                  <Dashboard
                    isAuthenticated={isAuthenticated}
                    setIsAuthenticated={setIsAuthenticated}
                    user={localStorage.getItem("user")}
                  />
                ) : (
                  <Landing />
                )
              }
            />
            <Route
              path="/customer/place-order"
              element={<PlaceOrder cart={cart} setCart={setCart} />}
            />
            <Route path="/customer/refund-order" element={<RefundOrder />} />
            <Route path="/customer/track-order" element={<TrackOrder />} />
            <Route
              path="/customer/checkout"
              element={<Checkout cart={cart} setCart={setCart} />}
            />
            <Route
              path="/login"
              element={<Login setIsAuthenticated={setIsAuthenticated} />}
            />
            <Route path="/recovery" element={<Recovery />} />
            <Route path="/register" element={<Register />} />
            <Route path="/gemini-kinoro" element={<Gemini />} />
            <Route
              path="/register-organization"
              element={
                <OrgRegister
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/register-plant"
              element={
                <PlantRegister
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/dashboard"
              element={
                <Dashboard
                  isAuthenticated={isAuthenticated}
                  setIsAuthenticated={setIsAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/dashboard/organization"
              element={
                <OrgDashboard
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/dashboard/plant"
              element={
                <PlantDashboard
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/dashboard/admin"
              element={
                <AdminDashboard
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/organization/referral"
              element={
                <Referral
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/organization/unassigned-volunteer"
              element={
                <UnassignedVolunteer
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/organization/assigned-volunteer"
              element={
                <AssignedVolunteer
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/organization/configure-team"
              element={
                <ConfigureTeam
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/organization/manage-package"
              element={
                <ManagePackage
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/organization/review-order"
              element={
                <ReviewOrder
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/organization/refund-order"
              element={
                <OrgRefundOrder
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/profile"
              element={
                <Profile
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/plant/order-assignment"
              element={
                <OrderAssignment
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/plant/upload-order"
              element={
                <UploadTreeOrder
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/plant/view-member"
              element={
                <ViewPlantMember
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
            <Route
              path="/admin/manage-organization"
              element={
                <ManageOrg
                  isAuthenticated={isAuthenticated}
                  user={localStorage.getItem("user")}
                />
              }
            />
          </Routes>
        </div>
      </div>
    </div>
  );
};

export default App;