import React, { useEffect, useState, useRef } from "react";
import "dropify/dist/css/dropify.css";
import $ from "jquery";
import "dropify";
import Swal from "sweetalert2";
import { useLocation ,useNavigate } from "react-router-dom";
import Select from "react-select";
import axios from "axios";

const AddProgram = () => {
  const baseUrl = 'http://localhost:8000'; 
  const location = useLocation();
  const navigate = useNavigate();
  const [prevImage, setPrevImage] = useState(''); 
  const programData = location.state?.program;
  const dropifyRef = useRef(null);
  const [isEditMode, setIsEditMode] = useState(false);
  const [isAlert, setIsAlert] = useState(false);
  const [errors, setErrors] = useState({});
  const [loading, setLoading] = useState(false);
  const [formData, setFormData] = useState({

    title: programData ? programData.title : "",
    description: programData ? programData.description : "",
    image: programData ? programData.image : "",
    duration: programData ? programData.duration : "",

  });

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData((prevData) => ({ ...prevData, [name]: value }));
    setErrors((prevErrors) => ({ ...prevErrors, [name]: "" }));
  };

  const handleBack = () => {
    window.history.back();
  };

  const handleCross = () => {
    setIsAlert(false);
  };

  useEffect(() => {
    // Initialize Dropify
    const dropifyElement = $(".dropify").dropify();

    // Handle file input change event
    $(".dropify").on("change", function (event) {
      const file = event.target.files[0];
      setFormData((prevData) => ({ ...prevData, image: file }));
      setErrors((prevErrors) => ({ ...prevErrors, image: "" }));
    });

    // Cleanup Dropify instance on component unmount
    return () => {
      if (dropifyElement) {
        $(".dropify").dropify("destroy");
      }
    };
  }, []);

  const validate = () => {
    const newErrors = {};
    if (!formData.title) newErrors.title = "Title is required.";
    if (!formData.description)
      newErrors.description = "Description is required.";
   

    if (!isEditMode && !formData.image) {
      newErrors.image = "Image upload is required.";
    } else {
      const file = formData.image; // Assuming a single file is uploaded, not an array
      // Check if the file exists
      if (!file) {
        newErrors.image = "No file selected.";
      } else {
        // Validate file type and size
        const validTypes = ["image/jpeg", "image/png", "image/gif", "image/webp"];
        
        if (!isEditMode && !validTypes.includes(file.type)) {
          newErrors.image =
            "Invalid file type. Allowed types are JPG, PNG, GIF, and WEBP.";
        }
        if (file.size > 6 * 1024 * 1024) {
          newErrors.image = "File size is too large. Maximum size is 6MB.";
        }
      }
    }
    if (!formData.duration) newErrors.duration = "Duration is required.";

    return newErrors;
  };


    //  get data for edit   
    useEffect(() => {
      if (location.state?.rowId) {
       
        setIsEditMode(true);
        setLoading(true); 
     
        axios.get(`/api/admin/edit-program/${location.state.rowId}`).then((res) => {
          if (res.data) {
            const duration = res.data.duration ? parseInt(res.data.duration) : 1; 
            setFormData({
              title: res.data.title,
              description: res.data.description,
              duration: duration, 
              image: res.data.image,

            });
          }
        })
        .catch((err) => {
          console.error("Error fetching data:", err);
        })
        .finally(() => {
          setLoading(false); // Set loading state to false after fetching
        });
  
      }
    },[location.state?.rowId]);

    
  // const handleSubmit = (e) => {
  //   e.preventDefault();
  //   const newErrors = validate();
  //   if (Object.keys(newErrors).length > 0) {
  //     setErrors(newErrors);
  //     return;
  //   }

  //   Swal.fire({
  //     title: "Success!",
  //     text: `Program ${programData ? "updated" : "added"} successfully.`,
  //     icon: "success",
  //     confirmButtonText: "OK",
  //   });

  //   setFormData({ title: "", description: "", image: null, duration: "" });
  //   const dropifyElement = $(".dropify").dropify();
  //   dropifyElement.data("dropify").resetPreview();
  //   dropifyElement.data("dropify").clearElement();
  // };

  const handleSubmit = (e) => {
    e.preventDefault();
    setLoading(true);
  
    const newErrors = validate();
    if (Object.keys(newErrors).length > 0) {
      setErrors(newErrors);
      setLoading(false);
      return;
    }
    setLoading(true);
 
    const apiUrl = isEditMode
      ? `api/admin/update-program/${location.state.rowId}`
      : "api/admin/add-program";
  
    axios.get("/sanctum/csrf-cookie").then(() => {
      axios
        .post(apiUrl, formData)
        .then((response) => {
          if (response.data.status === "success") {
            Swal.fire({
              title: isEditMode ? "Record Updated!" : "Record Added!",
              text: isEditMode
                ? "Program updated successfully"
                : "Program added successfully",
              icon: "success",
              confirmButtonText: "OK",
            }).then(() => {
              navigate('/manage-program');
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

  
  const handleFileChange = (e) => {
    const file = e.target.files[0];  // Get the first file
    setFormData((prevData) => ({
      ...prevData,
      image: file,  // Store the file in formData
    }));
  
    if (file) {
      setErrors((prevErrors) => {
        const newErrors = { ...prevErrors };
        delete newErrors.image;  // Remove previous image error if any
        return newErrors;
      });
    }
  };
  

  // Options for Duration dropdown
  const durationOptions = Array.from({ length: 12 }, (_, i) => ({
    value: i + 1,
    label: `${i + 1} Week Plan`,
  }));

  const handleDurationChange = (selectedOption) => {
    setFormData((prevData) => ({
      ...prevData,
      duration: selectedOption.value,
    }));
    setErrors((prevErrors) => ({ ...prevErrors, duration: "" }));
  };

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <h1>
          <h4 className="mr-4 fw-bold">&nbsp;{isEditMode ? "Edit Program" : "Add Program"}</h4>
        </h1>
      </div>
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
      <div className="row justify-content-center">
        <div className="col-md-8 px-5">
          <div className="tile">
            <div
              className="case-status d-flex justify-content-center"
              style={{
                backgroundColor: "#002538",
                color: "#fff",
                height: "50px",
                textAlign: "center",
                width: "100%",
              }}
            >
              <h4 className="mt-2">{isEditMode ? "Edit Program" : "Add Program"}</h4>
            </div>
            <div className="tile-body p-3">
              <div className="bs-component mb-3">
              </div>
              <form onSubmit={handleSubmit}>
                <div className="row">
                  <div className="mb-3 col-md-12">
                    <label className="form-label">Title</label>
                    <input
                      className={`form-control ${
                        errors.title ? "is-invalid" : ""
                      }`}
                      name="title"
                      type="text"
                      placeholder="Enter Title"
                      value={formData.title}
                      onChange={handleChange}
                    />
                    {errors.title && (
                      <div className="invalid-feedback">{errors.title}</div>
                    )}
                  </div>
                  <div className="mb-3 col-md-12">
                    <label className="form-label">Description</label>
                    <textarea
                      className={`form-control ${
                        errors.description ? "is-invalid" : ""
                      }`}
                      name="description"
                      rows="6"
                      placeholder="Enter description"
                      value={formData.description}
                      onChange={handleChange}
                    ></textarea>
                    {errors.description && (
                      <div className="invalid-feedback">
                        {errors.description}
                      </div>
                    )}
                  </div>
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
                      className={`dropify ${errors.image ? "is-invalid" : ""}`}
                      data-height="100"
                      accept=".jpg,.jpeg,.png,.gif,.webp"
                      onChange={handleFileChange}
                    />
                    {errors.image && (
                      <small className="text-danger">{errors.image}</small>
                    )}
                    <small className="form-text text-muted upload-info mt-2 mb-2">
                      Maximum Image Size: Up to 6MB per upload
                    </small>
                  </div>

                  <div className="mb-3 col-md-12">
                    <label className="form-label">Duration</label>
                    <Select
                      options={durationOptions}
                      value={durationOptions.find(
                        (option) => option.value === formData.duration
                      )}
                      onChange={handleDurationChange}
                      className={`${errors.duration ? "is-invalid" : ""}`}
                    />
                    {errors.duration && (
                      <div className="invalid-feedback">{errors.duration}</div>
                    )}
                  </div>
                  <div className="mb-3 col-lg-12 text-center">
                    <button className="btn custom-btn text-white w-25" type="submit">
                      {loading ? (
                        <>
                          <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> &nbsp; {isEditMode ? "Updating.." : "Adding.."}
                        </>
                      ) : (
                        <>
                          <i className="fa-thin fa-paper-plane"></i> &nbsp; {isEditMode ? "Update Program" : "Add Program"}
                        </>
                      )}
                    </button>
                  </div>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
};

export default AddProgram;
