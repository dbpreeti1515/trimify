import React, { useEffect, useState } from "react";
import "dropify/dist/css/dropify.css";
import $ from "jquery";
import "dropify";
import Swal from "sweetalert2";
import Select from "react-select";
import axios from "axios";
import { useParams } from "react-router-dom";
import { useLocation } from "react-router-dom";

const AddFitzoneSession = ( ) => {
  const location = useLocation();
  const user = location.state ? location.state.user : null;
  const baseUrl = 'http://localhost:8000/'; 

  const { id } = useParams();
  const [formData, setFormData] = useState({
    title: "",
    video: null,
    category: "",
    description: "",
    id: id, 
  });
  const [errors, setErrors] = useState({});
  const [loading, setLoading] = useState(false);
  const [isEditMode, setIsEditMode] = useState(false);
  const [selectedCategory, setSelectedCategory] = useState([]);
  const [categoryOptions, setCategoryOptions] = useState([]);
  const [videoPreview, setVideoPreview] = useState(null);

  //fitzone-workoutsession
  useEffect(() => {
    axios.get('/sanctum/csrf-cookie').then(() => {
      axios.get('/api/admin/fitzone-workoutsession').then((res) => {
        console.log(res.data); // Verify data structure here
        if (res.data.status === 'success') {
          setCategoryOptions(res.data.category);
        }
        setLoading(false); 
      });
    });

  }, []);

  //edit mde fetch data 
  useEffect(() => {
    if (user) {
      setFormData((prevFormData) => ({
        ...prevFormData,
        title: user.title || "",
        category: user.workoutcat_id || "",
        description: user.description || "",
        video: user.video || "",
      }));
      setSelectedCategory(user.workoutcat_id || ""); 
      if (user.video) {
        try {
          const decodedVideos = JSON.parse(user.video); // Assuming user.video is a JSON string
          setVideoPreview(decodedVideos); // Set decoded video paths for display
        } catch (error) {
          console.error("Error decoding video paths:", error);
        }
      }
      setIsEditMode(true);
    }
  }, [user]);


  useEffect(() => {
    $(".dropify").dropify();
  }, []);

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setFormData({
      ...formData,
      [name]: value,
    });
  };

  const handleSelectChange = (e) => {
    const value = e.target.value;
    setSelectedCategory(value);

    setFormData((prevFormData) => ({
      ...prevFormData,
      category: value,
    }));

    // Update the error state if a valid category is selected
    if (value) {
      setErrors((prevErrors) => {
        const newErrors = { ...prevErrors };
        delete newErrors.category;
        return newErrors;
      });
    }
  };

  const handleFileChange = (e) => {
    const files = e.target.files;
    setFormData((prevData) => ({
      ...prevData,
      video: files,
    }));

    if (files.length > 0) {
      setErrors((prevErrors) => {
        const newErrors = { ...prevErrors };
        delete newErrors.video;
        return newErrors;
      });
    }

    if (files) {
      const videoUrl = URL.createObjectURL(files);
      setVideoPreview(videoUrl); // Update the preview
    }
  };

  const validateForm = () => {
    const formErrors = {};
  
    // Apply validation only if in add mode or field is not pre-filled (in edit mode)
    if (!isEditMode || !formData.title) {
      if (!formData.title) formErrors.title = "Title is required.";
    }
    if (!isEditMode || !formData.category) {
      if (!formData.category) formErrors.category = "Category is required.";
    }
    if (!isEditMode || !formData.description) {
      if (!formData.description) formErrors.description = "Description is required.";
    }
  
    // Skip video validation if in edit mode and there is already an existing video
    if (!formData.video || (Array.isArray(formData.video) && formData.video.length === 0)) {
      // This means no new video has been uploaded, and validation is needed for new video only
      if (!isEditMode) {
        formErrors.video = "Video upload is required."; // Only show this error if no video is uploaded in add mode
      }
    } else if (formData.video && Array.isArray(formData.video) && formData.video.length > 0) {
      // Check file type only if there's a video being uploaded (either in edit or add mode)
      const file = formData.video[0];
      const validTypes = ["video/mp4", "video/avi", "video/mov"];
      if (!validTypes.includes(file.type)) {
        formErrors.video = "Invalid file type. Allowed types are MP4, AVI, and MOV.";
      }
    }
  
    setErrors(formErrors);
    return Object.keys(formErrors).length === 0;
  };
  
  



  const handleSubmit = (e) => {
    e.preventDefault();
    setLoading(true);
  
    // Validate form data before submitting
    if (!validateForm()) return;

    setLoading(true);

    if (!formData.video || formData.video.length === 0) {
      setErrors((prevErrors) => ({
          ...prevErrors,
          video: 'Please upload a video file.'
      }));
      setLoading(false);
      return;
  }

  const formDataToSend = new FormData();
  formDataToSend.append('title', formData.title);
  formDataToSend.append('description', formData.description);

  // Ensure that the video is being sent as an array's first element
  if (formData.video && formData.video.length > 0) {
      formDataToSend.append('video', formData.video[0]);  // Use the first file if it's an array
  }

  // Append other fields
  formDataToSend.append('category', formData.category);
  formDataToSend.append('id', formData.id);

  
    // Determine the API endpoint based on whether it's an edit or add operation
    const apiUrl = isEditMode
      ? `api/admin/update-fitzonesession/${user.id}`  // Assuming `user.id` is the identifier for the session
      : "api/admin/add-fitzonesession";
  
    axios.get("/sanctum/csrf-cookie").then(() => {
      // Make the API request to add or update session
      axios
        .post(apiUrl, formData, {
        
        })
        .then((response) => {
          if (response.data.status === "success") {
            // Show success message and navigate
            Swal.fire({
              title: isEditMode ? "Session Updated!" : "Session Added!",
              text: isEditMode ? "Session updated successfully" : "Session added successfully",
              icon: "success",
              confirmButtonText: "OK",
            }).then(() => {
            
              window.history.back();
            });
          }
          setLoading(false);
        })
        .catch((error) => {
          setLoading(false);
          if (error.response && error.response.status === 422) {
            // Handle validation errors
            const errorMessages = error.response.data.errors;
            const formattedErrors = Object.values(errorMessages).flat().join("\n");
            Swal.fire({
              title: "Validation Errors",
              text: formattedErrors,
              icon: "warning",
              confirmButtonText: "OK",
            });
          } else {
            // Handle generic errors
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
  

  const handleBack = () => {
    window.history.back();
  };

 

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <h1>
          <span className="mr-4 fw-bold">&nbsp; Add Session</span>
        </h1>
      </div>
      <button
        className="btn mb-2 ms-2"
        style={{ backgroundColor: "#002538", color: "white" }}
        type="button"
        onClick={handleBack}
      >
        <i className="fa-solid fa-arrow-left" style={{ color: "#fff" }}></i>{" "}
        &nbsp;Previous
      </button>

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
              className="case-status d-flex justify-content-center"
              style={{
                backgroundColor: "#002538",
                color: "#fff",
                height: "50px",
                textAlign: "center",
                width: "100%",
              }}
            >
              <h4 className="mt-2">{ isEditMode ?'Edit Session':'Add Session'}</h4>
            </div>
            <div className="tile-body p-3">
              <form onSubmit={handleSubmit}>
                <div className="mb-3 w-100">
                  <label className="form-label">Title</label>
                  
                  <input
                    className="form-control"
                    type="text"
                    placeholder="Enter Title Here"
                    name="title"
                    value={formData.title}
                    onChange={handleInputChange}
                  />
                  {errors.title && (
                    <small className="text-danger">{errors.title}</small>
                  )}
                </div>

                {videoPreview && (Array.isArray(videoPreview) ? videoPreview.length > 0 : videoPreview) && (
                  <div className="mb-3 w-100">
                    <label className="form-label">Current Video</label>
                    <div className="video-preview">
                      {Array.isArray(videoPreview) ? (
                        videoPreview.map((videoPath, index) => (
                          <div key={index} className="video-item">
                            <a href={baseUrl + videoPath} target="_blank" rel="noopener noreferrer">
                              {baseUrl + videoPath}
                            </a> {/* Make path clickable */}
                          </div>
                        ))
                      ) : (
                        // If it's a single video, display it
                        <div className="video-item">
                          <a href={baseUrl + videoPreview} target="_blank" rel="noopener noreferrer">
                            {baseUrl + videoPreview}
                          </a> {/* Make path clickable */}
                        </div>
                      )}
                    </div>
                  </div>
                )}
                
                <div className="mb-3 w-100">
                  <label className="form-label">Video</label>
                  <input
                    name="video"
                    type="file"
                    className="dropify"
                    data-height="100"
                    accept=".mp4,.avi,.mov"
                    onChange={handleFileChange}
                  />
                  {errors.video && (
                    <small className="text-danger">{errors.video}</small>
                  )}
                </div>
                <div className="mb-3 col-md-12">
                  <label className="form-label">Category</label>
                 
                  <select
                    className="form-select"
                    value={selectedCategory}
                    onChange={handleSelectChange}
                    disabled={loading}
                  >
                    <option value="" disabled>
                    Select a category
                    </option>
                    {categoryOptions.map((category) => (
                      <option key={category.id} value={category.id}>
                        {category.title}
                      </option>
                    ))}
                  </select>
            
                  {errors.category && (
                    <small className="text-danger">{errors.category}</small>
                  )}
                </div>

                <div className="mb-3 w-100">
                  <label className="form-label">Description</label>
                  <textarea
                    rows={6}
                    className="form-control"
                    placeholder="Enter Description"
                    name="description"
                    value={formData.description}
                    onChange={handleInputChange}
                  ></textarea>
                  {errors.description && (
                    <small className="text-danger">{errors.description}</small>
                  )}
                </div>

                <div className="text-center mt-3">
                  <button
                    className="btn custom-btn text-white w-50"
                    type="submit"
                  >
                    <i className="fa-thin fa-paper-plane"></i> &nbsp;{ isEditMode?'Update':'Add'}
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

export default AddFitzoneSession;
