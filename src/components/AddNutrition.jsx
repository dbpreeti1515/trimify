import React, { useState } from "react";
import axios from "axios";
import Swal from "sweetalert2";

const AddNutrition = ({ onClose, onSubmit }) => {
  const [formData, setFormData] = useState({
    // nutrition_id: "",
    title: "",
    image:"",
    protein: "",
    carbs: "",
    calories: "",
    fats: "",
    description: "",
  });

  const [errors, setErrors] = useState({});

  const handleChange = (e) => {
    const { id, value } = e.target;
    setFormData((prevData) => ({
      ...prevData,
      [id]: value,
    }));
  };

  const validateForm = () => {
    const newErrors = {};

    // Generic validation for empty fields
    for (const field in formData) {
      if (!formData[field]) {
        newErrors[field] = `${field.charAt(0).toUpperCase() + field.slice(1)} is required.`;
      }
    }

    // Specific validation for number inputs (cannot be empty, zero, or negative)
    const numberFields = ["protein", "carbs", "calories", "fats"];
    numberFields.forEach((field) => {
      const value = formData[field];
      if (value === "" || parseFloat(value) <= 0) {
        newErrors[field] = `${field.charAt(0).toUpperCase() + field.slice(1)} must be a positive number and cannot be empty.`;
      }
    });

    return newErrors;
  };

  // const handleSubmit = (e) => {

    const handleSubmit = (e) => {
      e.preventDefault();
    
      // Validate form data
      const validationErrors = validateForm();
      if (Object.keys(validationErrors).length > 0) {
        setErrors(validationErrors);
      } else {
        setErrors({});
        
        axios.get('/sanctum/csrf-cookie')
          .then(() => {
            axios
              .post('api/admin/add-nutrition', formData)
              .then((response) => {
                if (response.data.status === 'success') {
                  Swal.fire({
                    title: "Record Added!",
                    text: "Nutrition data added successfully.",
                    icon: "success",
                    confirmButtonText: "OK",
                  }).then(() => {
                    window.location.reload(); 
                });
                }
              })
              .catch((error) => {
                if (error.response && error.response.status === 422) {
                  const errorMessages = error.response.data.messages;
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
                    text: error.response?.data?.message || "Please try again later.",
                    icon: "error",
                    confirmButtonText: "OK",
                  });
                }
              });
          })
          .catch((error) => {
            Swal.fire({
              title: "Error",
              text: "Unable to retrieve CSRF token. Please try again later.",
              icon: "error",
              confirmButtonText: "OK",
            });
          });
      }
    };
    
    

  //   e.preventDefault();
  //   const validationErrors = validateForm();
  //   if (Object.keys(validationErrors).length > 0) {
  //     setErrors(validationErrors);
  //   } else {
  //     setErrors({});
  //     onSubmit({ ...formData, createdAt: new Date().toLocaleString() });
  //     onClose();
  //   }
  // };

  return (
    <>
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
        <button className="cross-button" aria-label="Close" onClick={onClose}>
          &times;
        </button>
        <h4 className="mt-2">Add Nutrition</h4>
      </div>
      <div className="tile-body p-3">
        <form onSubmit={handleSubmit}>
          <div className="row">
            {/* <div className="mb-3 col-md-6">
              <label className="form-label">User Default ID</label>
              <input
                className={`form-control ${errors.nutrition_id ? 'is-invalid' : ''}`}
                id="nutrition_id"
                type="text"
                placeholder="User Default ID"
                value={formData.nutrition_id}
                onChange={handleChange}
              />
              {errors.nutrition_id && <div className="invalid-feedback">{errors.nutrition_id}</div>}
            </div> */}
            <div className="mb-3 col-md-6">
              <label className="form-label">Title</label>
              <input
                className={`form-control ${errors.title ? 'is-invalid' : ''}`}
                id="title"
                type="text"
                placeholder="Enter title"
                value={formData.title}
                onChange={handleChange}
              />
              {errors.title && <div className="invalid-feedback">{errors.title}</div>}
            </div>

            <div className="mb-3 col-md-6">
                <label className="form-label">Image URL</label>
                <input
                  className={`form-control ${errors.image ? "is-invalid" : ""}`}
                  id="image"
                  name="image"
                  type="text"
                  placeholder="Enter image URL"
                  value={formData.image}
                  onChange={handleChange}
                />
                {errors.image && (
                  <div className="invalid-feedback">{errors.image}</div>
                )}
              </div>
              <div className="mb-3 col-md-6">
                <label className="form-label">Proteins (g)</label>
                <input
                  className={`form-control ${errors.protein ? "is-invalid" : ""}`}
                  id="protein"
                  name="protein"
                  type="number"
                  placeholder="Enter proteins"
                  value={formData.protein}
                  onChange={handleChange}
                />
                {errors.protein && (
                  <div className="invalid-feedback">{errors.protein}</div>
                )}
              </div>
              <div className="mb-3 col-md-6">
                  <label className="form-label">Carbs (g)</label>
                  <input
                    className={`form-control ${errors.carbs ? "is-invalid" : ""}`}
                    id="carbs"
                    name="carbs"
                    type="number"
                    placeholder="Enter carbs"
                    value={formData.carbs}
                    onChange={handleChange}
                  />
                  {errors.carbs && (
                    <div className="invalid-feedback">{errors.carbs}</div>
                  )}
                </div>
                <div className="mb-3 col-md-6">
                    <label className="form-label">Calories (g)</label>
                    <input
                      className={`form-control ${errors.calories ? "is-invalid" : ""}`}
                      id="calories"
                      name="calories"
                      type="number"
                      placeholder="Enter calories"
                      value={formData.calories}
                      onChange={handleChange}
                    />
                    {errors.calories && (
                      <div className="invalid-feedback">{errors.calories}</div>
                    )}
                  </div>
                  <div className="mb-3 col-md-6">
                    <label className="form-label">Fats (g)</label>
                    <input
                      className={`form-control ${errors.fats ? "is-invalid" : ""}`}
                      id="fats"
                      name="fats"
                      type="number"
                      placeholder="Enter fats"
                      value={formData.fats}
                      onChange={handleChange}
                    />
                    {errors.fats && (
                      <div className="invalid-feedback">{errors.fats}</div>
                    )}
                  </div>

                  <div className="mb-3 col-md-12">
                    <label className="form-label">Description</label>
                    <textarea
                      className={`form-control ${errors.description ? "is-invalid" : ""}`}
                      id="description"
                      name="description"
                      placeholder="Enter description"
                      value={formData.description}
                      onChange={handleChange}
                    />
                    {errors.description && (
                      <div className="invalid-feedback">{errors.description}</div>
                    )}
                  </div>
            <div className="mb-2 mt-2 col-lg-12 text-center">
              <button className="btn custom-btn text-white w-50" type="submit">
                <i className="fa-thin fa-paper-plane"></i> &nbsp; Submit{" "}
              </button>
            </div>
          </div>
        </form>
      </div>
    </>
  );
};

export default AddNutrition;
