import React, { useState ,useRef,useEffect} from "react";
import Swal from "sweetalert2";
import axios from "axios";
import { useParams } from 'react-router-dom';


const AddFitezoneCategory = ({ onClose, category }) => {

  const closRef = useRef(null);
  const { id } = useParams();

  const [title, setTitle] = useState("");
  const [description, setDescription] = useState("");
  const [errors, setErrors] = useState({});
  const [loading, setLoading] = useState(false);
  const [isEditMode, setIsEditMode] = useState(false);

  useEffect(() => {
    if (category) {
      setTitle(category.title || "");
      setDescription(category.description || "");
      setIsEditMode(true);
    }
  }, [category]);

  const validateForm = () => {
    let formErrors = {};

    if (!title.trim()) {
      formErrors.title = "Title is required.";
    }

    
    if (!description.trim()) {
      formErrors.description = "Description is required.";
    }

    setErrors(formErrors);
    return Object.keys(formErrors).length === 0;
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    setLoading(true);

    const formErrors = validateForm();
    if (Object.keys(formErrors).length > 0) {
      setErrors(formErrors);
      setLoading(false);
      return;
    }

    const apiUrl = isEditMode
      ? `api/admin/update-workoutcat/${category.id}`  // Use category.id in the URL for updates
      : "api/admin/add-workoutcat";

    const formData = {
      title,
      description,
       id:id
    };

    
    axios.get("/sanctum/csrf-cookie").then(() => {
      axios
        .post(apiUrl, formData)
        .then((response) => {
          if (response.data.status === "success") {
            Swal.fire({
              title: isEditMode ? "Category Updated!" : "Category Added!",
              text: isEditMode
                ? "Workout category updated successfully."
                : "Workout category added successfully.",
              icon: "success",
              confirmButtonText: "OK",
            }).then(() => {
              window.location.reload(); // Reload the page to reflect changes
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

  return (
    <div className="" style={{ position: "relative" }}>
      <button className="cross-button" aria-label="Close" onClick={onClose}>
        <i className="fa-solid fa-times"></i>
      </button>
      <div
        className="case-status d-flex justify-content-center text-align-center"
        style={{
          backgroundColor: "#002538",
          color: "#fff",
          height: "50px",
          textAlign: "center",
        }}
      >
        <h4 className="mt-2">Add Category</h4>
      </div>
      <div className="tile-body p-3">
        <form onSubmit={handleSubmit}>
          <div className="mb-3 w-100">
            <label className="form-label">Title</label>
            <input
              className={`form-control ${errors.title ? "is-invalid" : ""}`}
              type="text"
              placeholder="Enter Title Here"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
            />
            {errors.title && (
              <div className="invalid-feedback">{errors.title}</div>
            )}
          </div>

          <div className="mb-3 w-100">
            <label className="form-label">Description</label>
            <textarea
              className={`form-control ${
                errors.description ? "is-invalid" : ""
              }`}
              placeholder="Enter Description"
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              disabled={loading}
              rows={4}
            ></textarea>
            {errors.description && (
              <div className="invalid-feedback">{errors.description}</div>
            )}
          </div>

          <div className="mb-3 text-center mt-3">
            <button className="btn custom-btn text-white w-25" type="submit">
              Submit
            </button>
          </div>
        </form>
      </div>
    </div>
  );
};

export default AddFitezoneCategory;
