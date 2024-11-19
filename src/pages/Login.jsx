import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import logo from "../assets/images/dsa.png";
import videobg from "../assets/images/video.mp4";
import axios from "axios"; 
import Swal from 'sweetalert2';

const Login = () => {
  const [formData, setFormData] = useState({
     email: "", password: ""
  });
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [emailError, setEmailError] = useState("");
  const [passwordError, setPasswordError] = useState("");
  // const [isAlertVisible, setIsAlertVisible] = useState(false);
  const navigate = useNavigate();
  const [backendErrors, setBackendErrors] = useState({});

  const { email, password } = formData;

  const handleChange = (e) => {
    setFormData({ ...formData, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setEmailError("");
    setPasswordError("");
    setError("");
    setBackendErrors({});

    if (email.length === 0) {
      setEmailError("Please enter your email.");
      return;
    }

    if (!/\S+@\S+\.\S+/.test(email)) {
      setEmailError("Please enter a valid email address.");
      return;
    }

    if (password.length === 0) {
      setPasswordError("Please enter your password.");
      return;
    }
    setLoading(true);
    

    const data = {
      email: formData.email,
      password: formData.password,

    }

    axios.get('/sanctum/csrf-cookie').then(response =>{
      axios.post('api/admin/login' ,data).then(res=>{

        console.log(response);
        if (res.data.status === 'success') {
          // Successful login
          localStorage.setItem('auth_token', res.data.token);
          localStorage.setItem('auth_name', res.data.admin.name);
           
          navigate('/dashboard');

        } 
        else if(res.data.status === 401){

          setError("Invalid email or password. Please try again.");
        }
        else if (res.data.status === 422) {
          // Set backend validation errors
          setBackendErrors(res.data.validation_errors);
        }
      })
      .catch((error) => {
        if (error.response && error.response.status === 401) {
          // Handle unauthorized error specifically
          setError("Invalid email or password. Please try again.");
        } else if (error.response && error.response.status === 422) {
          // Handle validation error
          setBackendErrors(error.response.data.errors || {});
        } else {
          
          setError("An unexpected error occurred. Please try again later.");
        }
      })
     .finally(() => {
      setLoading(false); 
    });
  });
    
  };


  return (
    <div className="bg-img">
      <video className="video-background" muted loop autoPlay>
        <source src={videobg} type="video/mp4" />
      </video>
      <section className="login-content">
        <div className="row">
          <div className="col-lg-8 offset-lg-4">
            <div className="login-box">
              <form className="login-form" onSubmit={handleSubmit}>
                <div className="logo mx-auto text-center">
                  <img style={{ height: "100px" }} src={logo} alt="Logo" />
                </div>
                <div className="mb-3">
                  <label className="text-white">Email</label>
                  <input
                    // className={`form-control ${emailError ? "is-invalid" : ""}`}
                    className={`form-control ${emailError || backendErrors.email ? "is-invalid" : ""}`}
                    type="email"
                    placeholder="Email"
                    value={email}
                    onChange={handleChange}
                    name="email"
                    autoFocus
                  />
                  {emailError && <small className="text-danger">{emailError}</small>}
                  {backendErrors.email && <small className="text-danger">{backendErrors.email[0]}</small>}
                </div>
                <div className="mb-3">
                  <label className="text-white" htmlFor="password">Password</label>
                  <input
                    // className={`form-control ${passwordError ? "is-invalid" : ""}`}

                    className={`form-control ${passwordError || backendErrors.password ? "is-invalid" : ""}`}
                    type="password"
                    placeholder="Password"
                    value={password}
                    onChange={handleChange}
                    name="password"
                  />
                  {passwordError && <small className="text-danger">{passwordError}</small>}
                  {backendErrors.password && <small className="text-danger">{backendErrors.password[0]}</small>}

                </div>
                <div className="mt-4 btn-container d-grid">
                  <button
                    type="submit"
                    className="btn btn-dark custom-btn btn-block"
                    disabled={loading}
                  >
                    {loading ? (
                      <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>
                    ) : (
                      <i className="bi bi-box-arrow-in-right me-2 fs-5"></i>
                    )}
                    {loading ? " Signing In..." : "SIGN IN"}
                  </button>
                </div>
             
                {error && (
                    <div className="alert alert-dismissible alert-danger" style={{ padding: '10px',marginTop: '10px' }}>
                      <strong>{error}</strong>
                    </div>
                  )}
              </form>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
};

export default Login;
