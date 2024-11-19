import React, { useEffect, useState } from "react";
import { useLocation ,useNavigate } from "react-router-dom";
import "dropify/dist/css/dropify.css";
import $ from "jquery";
import "dropify";
import Swal from "sweetalert2";
import axios from "axios";

const AddFitzone = () => {

  const baseUrl = 'http://localhost:8000'; 
  const location = useLocation();
  const navigate = useNavigate();
  const [isAlert, setIsAlert] = useState(false);
  const isEditMode = location.state ? location.state.row : null;

  const [alertMessage, setAlertMessage] = useState("");
  const [loading, setLoading] = useState(false);
  
  // Form data state
  const [formData, setFormData] = useState({
    title: "",
    description: "",
    image: null,
 
  });
  
  const [errors, setErrors] = useState({}); // State to store validation errors

  useEffect(() => {
    $(".dropify").dropify(); // Initialize dropify

    if (isEditMode) {
      const { title, description , image } = location.state.row;
      setFormData((prev) => ({
        ...prev,
        title: title,
        description,
        image,
      }));
    }
  }, [location.state, isEditMode]);

  const validate = () => {
    const newErrors = {};
    if (!formData.title) newErrors.title = "Title is required.";
    if (!formData.description) newErrors.description = "Description is required.";
   

    if (!isEditMode && !formData.image) {
      newErrors.image = "Image upload is required.";
    } else {
      const file = formData.image;
      const validTypes = ["image/jpeg", "image/png", "image/gif", "image/webp"];

      if (!file) {
        newErrors.image = "No file selected.";
      } else {
        if (!isEditMode && !validTypes.includes(file.type)) {
          newErrors.image = "Invalid file type. Allowed types are JPG, PNG, GIF, and WEBP.";
        }
        if (file.size > 6 * 1024 * 1024) {
          newErrors.image = "File size is too large. Maximum size is 6MB.";
        }
      }
    }

    return newErrors;
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    setLoading(true);
  
    const newErrors = validate();
    if (Object.keys(newErrors).length > 0) {
      setErrors(newErrors);
      setLoading(false);
      return;
    }

    const apiUrl = isEditMode
      ? `api/admin/update-fitzone/${isEditMode.id}`
      : "api/admin/add-fitzone";
  
    axios.get("/sanctum/csrf-cookie").then(() => {
      axios
        .post(apiUrl, formData, {
         
        })
        .then((response) => {
          if (response.data.status === "success") {
            Swal.fire({
              title: isEditMode ? "Record Updated!" : "Record Added!",
              text: isEditMode
                ? "Fitzone updated successfully"
                : "Fitzone added successfully",
              icon: "success",
              confirmButtonText: "OK",
            }).then(() => {
              navigate('/fitzone-manage');
              window.location.reload();
            });
          }
          setLoading(false);
        })
        .catch((error) => {
          setLoading(false);
          if (error.response && error.response.status === 422) {
            const errorMessages = error.response.data.errors;
            const formattedErrors = Object.values(errorMessages).flat().join("\n");
            Swal.fire({
              title: "Validation Errors",
              text: formattedErrors,
              icon: "warning",
              confirmButtonText: "OK",
            });
          } else {
            Swal.fire({
              title: "An Error Occurred",
              text: error.response
                ? error.response.data.message
                : "Please try again later.",
              icon: "error",
              confirmButtonText: "OK",
            });
          }
        });
    });
  };

  const handleChange = (e) => {
    const { name, value, files } = e.target;
    setFormData((prevData) => ({
      ...prevData,
      [name]: files ? files[0] : value, // Handle file input separately
    }));
  };

  const handleCross = () => {
    setIsAlert(false);
    setAlertMessage("");
  };

  const handleBack = () => {
    window.history.back();
  };

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <div>
          <h1>
            <span className="mr-4">&nbsp; Add Fitzone</span>
          </h1>
        </div>
      </div>
      <div
        className="d-flex"
        style={{ alignItems: "center", justifyContent: "space-between" }}
      >
        <button
          className="btn mb-2 ms-2"
          style={{
            backgroundColor: "#002538",
            color: "white",
          }}
          type="button"
          onClick={handleBack}
        >
          <i className="fa-solid fa-arrow-left" style={{ color: "#fff" }}></i>{" "}
          &nbsp;Previous
        </button>
      </div>
      <div className="row">
        <div
          className="col-md-10 px-5 w-100"
          style={{
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
          }}
        >
          <div className="tile w-75">
            <div
              className="case-status d-flex justify-content-center text-align-center"
              style={{
                backgroundColor: "#002538",
                color: "#fff",
                height: "50px",
                textAlign: "center",
                width: "100%",
              }}
            >
              <h4 className="mt-2">Add Fitzone</h4>
            </div>
            <div className="tile-body p-3">
              {isAlert && (
                <div className="alert alert-success" onClick={handleCross}>
                  {alertMessage}
                </div>
              )}
              <form onSubmit={handleSubmit}>
                <div className="mb-3 col-md-6 w-100">
                  <label className="form-label">Title</label>
                  <input
                    className="form-control"
                    type="text"
                    placeholder="Enter Fitzone Title"
                    name="title"
                    value={formData.title}
                    onChange={handleChange}
                  />
                  {errors.title && <small className="text-danger">{errors.title}</small>}
                </div>

                <div className="mb-3 col-md-6 w-100">
                  <label className="form-label">Description</label>
                  <textarea
                    rows={6}
                    className="form-control"
                    placeholder="Enter Fitzone Description"
                    name="description"
                    value={formData.description}
                    onChange={handleChange}
                  ></textarea>
                  {errors.description && <small className="text-danger">{errors.description}</small>}
                </div>

                {/* <div className="mb-3 col-md-6 w-100">
                  <label className="form-label">Duration</label>
                  <input
                    className="form-control"
                    type="text"
                    placeholder="Enter Program Duration"
                    name="duration"
                    value={formData.duration}
                    onChange={handleChange}
                  />
                  {errors.duration && <small className="text-danger">{errors.duration}</small>}
                </div> */}

                {isEditMode && (
                    <>
                      <label className="form-label">Uploaded Icon</label><br />
                      {formData.image && (
                        <img
                          src={baseUrl + formData.image} // Concatenate the base URL with the icon path
                          alt="Icon"
                          style={{ maxWidth: '100px' }}
                        />
                      )}
                    </>
                  )}

                <div className="form-group mb-0 pb-0">
                  <label className="form-label">Upload Image</label>
                  <input
                    type="file"
                    className="dropify"
                    data-height="100"
                    name="image"
                    accept=".jpg,.jpeg,.png,.gif,.webp"
                    onChange={handleChange}
                  />
                  {errors.image && <small className="text-danger">{errors.image}</small>}
                  <small className="form-text text-muted upload-info mt-2 mb-2">
                    Maximum Image Size: Up to 6MB per upload
                  </small>
                </div>

                <div className="mb-3 col-lg-12 text-center">
                    <button className="btn custom-btn text-white w-25" type="submit">
                      {loading ? (
                        <>
                          <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> &nbsp; {isEditMode ? "Updating.." : "Adding.."}
                        </>
                      ) : (
                        <>
                          <i className="fa-thin fa-paper-plane"></i> &nbsp; {isEditMode ? "Update Fitzone" : "Add Fitzone"}
                        </>
                      )}
                    </button>
                  </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
};

export default AddFitzone;
