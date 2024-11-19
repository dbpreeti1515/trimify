import React, { useEffect, useState } from "react";
import "dropify/dist/css/dropify.css";
import $ from "jquery";
import "dropify";
import { useNavigate, useLocation } from "react-router-dom";
import axios from "axios";
import Swal from "sweetalert2";

const AddCategory = () => {
  const baseUrl = 'http://localhost:8000'; 
  const [loading, setLoading] = useState(false);
  const navigate = useNavigate();

  const [formData, setFormData] = useState({
    title: "",
    description: "",
  });
  const [errors, setErrors] = useState({});
  const location = useLocation();
  const [isEditMode, setIsEditMode] = useState(false);

  // Initialize dropify
  useEffect(() => {
    $(".dropify").dropify();
  }, []);

  // Check if data is passed for edit mode
  useEffect(() => {
    if (location.state?.rowId) {
     
      setIsEditMode(true);
      setLoading(true); 
   
      axios.get(`/api/admin/blog-category/${location.state.rowId}`).then((res) => {
        if (res.data) {
        
          setFormData({
            title: res.data.title,
            description: res.data.description,
            icon: res.data.icon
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

  // const handleChange = (e) => {
  //   const { id, value } = e.target;
  //   setFormData({ ...formData, [id]: value });
  //   setErrors({ ...errors, [id]: "" });
  // };

  const validateForm = () => {
    const newErrors = {};
  
    // Validate Title
    if (!formData.title) newErrors.title = "Title is required.";
  
    // Validate Description
    if (!formData.description) newErrors.description = "Description is required.";
  
    // Check for Icon (only in Edit Mode, check if the file is updated)
    if (isEditMode) {
      if (!formData.icon) {

        const fileInput = document.querySelector("input[name='icon[]']");
        if (fileInput.files && fileInput.files.length > 0) {
          const file = fileInput.files[0];
          if (file.size > 6 * 1024 * 1024) { // Check if file size exceeds 6MB
            newErrors.icon = "Icon must be less than 6MB.";
          }
        }
      }
    } else {
      // If in Add Mode, icon is required
      const fileInput = document.querySelector("input[name='icon[]']");
      if (!fileInput.files || fileInput.files.length === 0) {
        newErrors.icon = "Icon is required.";
      } else {
        const file = fileInput.files[0];
        if (file.size > 6 * 1024 * 1024) { // Check if file size exceeds 6MB
          newErrors.icon = "Icon must be less than 6MB.";
        }
      }
    }
  
    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  };
  
  
  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);
  
    if (!validateForm()) {
      setLoading(false);
      return;
    }
  
    const formDataToSend = new FormData();
    formDataToSend.append("title", formData.title);
    formDataToSend.append("description", formData.description);
  
    const fileInput = document.querySelector(".dropify");
  
   
    if (isEditMode) {
      
      if (fileInput && fileInput.files.length > 0) {
        formDataToSend.append("icon", fileInput.files[0]);
      }
    
    } else {
     
      if (fileInput && fileInput.files.length > 0) {
        formDataToSend.append("icon", fileInput.files[0]);
      } else {
        Swal.fire({
          title: "Error",
          text: "Icon file is required.",
          icon: "error",
          confirmButtonText: "OK",
        });
        setLoading(false);
        return;
      }
    }
  
    // Send data to either create or update the category based on isEditMode
    axios.get("/sanctum/csrf-cookie").then((response) => {
      const apiUrl = isEditMode
        ? `api/admin/update-blogcategory/${location.state.rowId}` 
        : "api/admin/add-blogcategory";  
  
      axios
        .post(apiUrl, formDataToSend)
        .then((res) => {
          if (res.data.status === "success") {
            Swal.fire({
              title: isEditMode ? "Record Updated!" : "Record Added!",
              text: isEditMode
                ? "Blog Category updated successfully"
                : "Blog Category Added successfully",
              icon: "success",
              confirmButtonText: "OK",
            }).then(() => {
              navigate('/blogs/manage-category');
              window.location.reload();
            });
          }
          setLoading(false);
        })
        .catch((error) => {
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
              text: error.response ? error.response.data.message : "Please try again later.",
              icon: "error",
              confirmButtonText: "OK",
            });
          }
          setLoading(false);
        });
    });
  };
  
  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <div>
          <h1>
            <span className="mr-4">&nbsp; {isEditMode ? "Edit" : "Add"} Category</span>
          </h1>
        </div>
      </div>
      <div className="row">
        <div className="col-md-10 px-5 w-100" style={{ display: "flex", alignItems: "center", justifyContent: "center" }}>
          <div className="tile w-75">
            <div className="case-status d-flex justify-content-center text-align-center" style={{ backgroundColor: "#002538", color: "#fff", height: "50px", textAlign: "center", width: "100%" }}>
              <h4 className="mt-2">{isEditMode ? "Edit Category" : "Add Category"}</h4>
            </div>
            <div className="tile-body p-3">
              <form onSubmit={handleSubmit}>
                <div className="mb-3 col-lg-12 col-sm-12 col-xs-12 col-md-12">
                  <h5 className="mt-3 mb-3">
                    {/* <strong>{isEditMode ? "Edit" : "Add"} Category</strong> */}
                  </h5>
                </div>
                <div>
                  <div className="mb-3 col-md-6 col-sm-12 col-xs-12 col-lg-6 w-100">
                    <label className="form-label">Title</label>
                    <input
                      id="title"
                      className="form-control"
                      type="text"
                      placeholder="Enter Title Here"
                      value={formData.title}
                      onChange={(e) => setFormData({...formData, title: e.target.value})}
                    />
                    {errors.title && <div className="invalid-feedback d-block">{errors.title}</div>}
                  </div>
                  <div className="mb-3 col-md-6 col-sm-12 col-xs-12 col-lg-6 w-100">
                    <label className="form-label">Description</label>
                    <textarea
                      id="description"
                      rows={6}
                      className="form-control"
                      placeholder="Enter Description Here"
                      value={formData.description}
                      onChange={(e) => setFormData({...formData, description: e.target.value})}
                    ></textarea>
                    {errors.description && <div className="invalid-feedback d-block">{errors.description}</div>}
                  </div>
                </div>

                  {isEditMode && (
                    <>
                      <label className="form-label">Uploaded Icon</label><br />
                      {formData.icon && (
                        <img
                          src={baseUrl + formData.icon} // Concatenate the base URL with the icon path
                          alt="Blog Category Icon"
                          style={{ maxWidth: '100px' }}
                        />
                      )}
                    </>
                  )}

                <div className="form-group mb-0 pb-0">
                  <label className="form-label">Upload New Icon</label>
                  <input name="icon[]" type="file" className="dropify" data-height="100" accept=".jpg,.jpeg,.png,.gif,.webp,.pdf" />
                  {errors.icon && <div className="invalid-feedback d-block">{errors.icon}</div>}
                  <small className="form-text text-muted upload-info mt-2 mb-2">Maximum Icon Size: Up to 6MB per upload</small>
                </div>

                <div className="mb-3 col-lg-12 text-center mt-3">
                  <button className="btn custom-btn text-white w-25" type="submit" disabled={loading}>
                    {loading ? (
                      <>
                        <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> &nbsp; Submitting...
                      </>
                    ) : (
                      <>
                        <i className="fa-thin fa-paper-plane"></i> &nbsp; {isEditMode ? "Update" : "Submit"}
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

export default AddCategory;
