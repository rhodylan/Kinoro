import React, { useContext } from 'react'
import { Navigate } from 'react-router-dom'

const DashboardContent = () => {
  return (
    <div>
      <h1>Welcome to your dashboard</h1>
    </div>
  )
}
const Dashboard = ({isAuthenticated}) => {

  return (
    <div>
      {
        isAuthenticated ? 
        <DashboardContent/>
          : <Navigate to='/login'/>
      }
    </div>
  )
}

export default Dashboard