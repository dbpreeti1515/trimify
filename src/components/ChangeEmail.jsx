import { useState } from "react";
import { useNavigate } from "react-router-dom";
import axios from "axios";
import Swal from "sweetalert2";

// swal
const ChangeEmail = () => {
  const [email, setEmail] = useState("");
  const [otp, setOtp] = useState("");
  const [isOtpSent, setIsOtpSent] = useState(false);
  const [emailError, setEmailError] = useState("");
  const [otpError, setOtpError] = useState("");
  const navigate = useNavigate();
  const [loading, setLoading] = useState(false);

  const validateEmail = (email) => {
    const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return regex.test(email);
  };

  const handleEmailSubmit = (e) => {
    e.preventDefault();
    setEmailError("");
    setLoading(true);
  
    if (!validateEmail(email)) {
      setEmailError("Please enter a valid email address.");
      setLoading(false); // Stop loading if email validation fails
      return;
    }
  
    // Send email to backend to generate and send OTP
    axios.get('/sanctum/csrf-cookie').then(() => {
      axios.post('/api/admin/update-email', { email })
        .then(res => {
          if (res.data.status === 'success') {
            Swal.fire({
              title: "OTP Sent",
              text: `An OTP has been sent to ${email}. Please check your email.`,
              icon: "success",
              confirmButtonText: "OK"
            });
            setIsOtpSent(true); // Show OTP form
          } else {
            setEmailError(res.data.message || "Failed to send OTP. Please try again.");
          }
        })
        .catch(error => {
          if (error.response && error.response.status === 400) {
            setEmailError("An error occurred. Please try again.");
          } else {
            setEmailError("An unexpected error occurred.");
          }
        })
        .finally(() => {
          setLoading(false); // Stop loading once request completes
        });
    });
  };
  

// Handle OTP submission and verify
const handleOtpSubmit = (e) => {
  e.preventDefault();
  setOtpError("");

  // Ensure OTP is 6 digits
  if (otp.length !== 6) {
    setOtpError("OTP must be 6 digits long.");
    return;
  }

  // Verify OTP with backend
  axios.get('/sanctum/csrf-cookie').then(() => {
    axios.post('/api/admin/verify-otp', { email, otp })
      .then(res => {
        if (res.data.status === 'success') {
          Swal.fire({
            title: "OTP Verified",
            text: "Your email has been verified successfully.",
            icon: "success",
            confirmButtonText: "OK"
          }).then(() => {
            // Redirect after success
            localStorage.removeItem('auth_token');
            localStorage.removeItem('auth_name');
          
            // Navigate to the login page
            navigate("/");
          });
        } else {
          setOtpError("Invalid OTP. Please try again."); 
        }
      })
      .catch(error => {
        if (error.response && error.response.status === 422) {
            const validationErrors = error.response.data.errors;
            if (validationErrors.otp) setOtpError(validationErrors.otp[0]);
            if (validationErrors.email) setOtpError(validationErrors.email[0]);
        } else if (error.response && error.response.status === 400) {
            setOtpError("Invalid OTP. Please try again.");
        } else {
            setOtpError("An error occurred. Please try again.");
        }
    });
    
  });
};



  return (
    <div>
      {!isOtpSent ? (
        <form onSubmit={handleEmailSubmit}>
          <div className="row">
            <div className="col-lg-12 mt-3">
              <label className="form-label">Enter New Email</label>
              <div className="input-group flex-nowrap">
                <input
                  type="email"
                  className={`form-control ${emailError  ? "is-invalid" : ""}`}
                  id="new-email"
                  placeholder="Email here"
                  autoComplete="off"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                />
              </div>
            
                {emailError && (
                  <div className="invalid-feedback" style={{ display: "block" }}>
                    {emailError}
                  </div>
                )}

            </div>
            <div className="col-lg-12 mt-3">
              <button
                className="btn custom-btn text-white col-lg-w-100"
                type="submit"
                disabled={loading}
              >
                {loading ? (
                  <>
                    <span
                      className="spinner-border spinner-border-sm"
                      role="status"
                      aria-hidden="true"
                    ></span>
                    <span> Submitting...</span>
                  </>
                ) : (
                  <>
                    <i className="icon pr-2 fa-solid fa-key-skeleton"></i>
                    <span>Submit</span>
                  </>
                )}
              </button>
            </div>

          </div>
        </form>
      ) : (
        <form onSubmit={handleOtpSubmit}>
          <div className="row">
            <div className="col-lg-12 mt-3">
              <label className="form-label">Enter OTP</label>
              <div className="input-group">
                <input
                  type="text"
                  className={`form-control ${otpError ? "is-invalid" : ""}`}
                  id="otp"
                  placeholder="Enter OTP here"
                  value={otp}
                  onChange={(e) => setOtp(e.target.value)}
                />
              </div>
              {/* {otpError && <div className="invalid-feedback">{otpError}</div>} */}

              {otpError && (
                  <div className="invalid-feedback" style={{ display: "block" }}>
                    {otpError}
                  </div>
                )}

            </div>
            <div className="col-lg-12 mt-3">
              <button
                className="btn custom-btn text-white col-lg-w-100"
                type="submit"
              >
                Verify OTP
              </button>
            </div>
          </div>
        </form>
      )}
    </div>
  );
};

export default ChangeEmail;
