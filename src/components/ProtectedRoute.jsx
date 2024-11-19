import React from "react";
import Layout from "./Layout";
import { Outlet, Navigate } from "react-router-dom";

const isAuthenticated = () => {

  return localStorage.getItem("auth_token") !== null; 
};

const ProtectedRoute = () => {

  if (!isAuthenticated()) {
    return <Navigate to="/" />;
  }

  return (
    <>
      <Layout />
      <Outlet />
    </>
  );
};

export default ProtectedRoute;



// import React from "react";
// import { Outlet, Navigate } from "react-router-dom";
// import Layout from "./Layout";

// const ProtectedRoute = () => {
//   const isAuthenticated = localStorage.getItem('auth_token'); // Check for auth token in localStorage

//   return isAuthenticated ? (
//     <>
//       <Layout />
//       <Outlet />
//     </>
//   ) : (
//     <Navigate to="/" replace />
//   );
// };

// export default ProtectedRoute;
