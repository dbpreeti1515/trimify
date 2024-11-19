import React, { useState, useEffect } from "react";
import Swal from "sweetalert2"; // Import SweetAlert2
import { useLocation } from "react-router-dom";
import axios from "axios";
import { useParams } from "react-router-dom";

const AddFood = () => {

  const { id } = useParams();
  console.log(id);
  const location = useLocation();
  const userData = location.state ? location.state.user : null;

  // State variables
  const [foodName, setFoodName] = useState(userData ? userData.food_name : "");
  const [category, setCategory] = useState(userData ? userData.food_category_id  : "");
  // const [foodType, setFoodType] = useState(userData ? userData.FoodType : "");
  const [approvalStatus, setApprovalStatus] = useState(userData ? userData.approval_status : "");
  // const [image, setImage] = useState(null); // State for uploaded image
  const [categories, setCategories] = useState([]); 


  const [showModal, setShowModal] = useState(false); 
  const [errors, setErrors] = useState({});
  // const [foodItems, setFoodItems] = useState([]); 
  const [loading, setLoading] = useState(true);
 // get category dropdown
  useEffect(() => {
  axios.get('/sanctum/csrf-cookie').then(() => {
    axios.get('/api/admin/get-foodcategoriesdrop').then((res) => {
      console.log(res.data); // Verify data structure here
      if (res.data.status === 'success') {
        setCategories(res.data.foodcategories);
      }
      setLoading(false); 
    });
  });
}, []);

  useEffect(() => {
    if (userData) {
      setFoodName(userData.food_name);
      setCategory(userData.food_category_id );
      // setFoodType(userData.FoodType || "");
      setApprovalStatus(userData.approval_status);
    }
  }, [userData]);

  // Validate form function
  const validateForm = () => {
    let formErrors = {};

    if (!foodName.trim()) {
      formErrors.foodName = "Food name is required.";
    }
    if (!category) {
      formErrors.category = "Please select a category.";
    }
    // if (!foodType.trim()) {
    //   formErrors.foodType = "Food type is required.";
    // }
    if (!approvalStatus) {
      formErrors.approvalStatus = "Please select an approval status.";
    }

    setErrors(formErrors);
    return Object.keys(formErrors).length === 0; // Return true if no errors
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (!validateForm()) return;

    setLoading(true);

    const formData = new FormData();
    formData.append("foodName", foodName);
    formData.append("category", category);
    // formData.append("foodType", foodType);
    formData.append("approvalStatus", approvalStatus);

    if (id) {
      formData.append("id", id); // Append the program_id
    }

    const apiUrl = userData
      ? `api/admin/update-food/${userData.id}` // Update if editing
      : "api/admin/add-food"; // Add if creating new

    axios
      .get("/sanctum/csrf-cookie")
      .then(() => {
        axios
          .post(apiUrl, formData)
          .then((response) => {
            if (response.data.status === "success") {
              Swal.fire({
                title: userData ? "Food Updated!" : "Food Added!",
                text: userData ? "Food updated successfully" : "Food added successfully",
                icon: "success",
                confirmButtonText: "OK",
              }).then(() => {

                window.location.reload();
                window.history.back();
               
              });
            }
            setLoading(false);
          })
          .catch((error) => {
            setLoading(false);
            if (error.response && error.response.status === 422) {
              const errorMessages = error.response.data.errors;
              const formattedErrors = Object.values(errorMessages)
                .flat()
                .join("\n");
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
      })
      .catch((error) => {
        console.error("CSRF cookie error:", error);
      });
  };

  const resetForm = () => {
    setFoodName("");
    setCategory("");
    // setFoodType("");
    setApprovalStatus("");
    // setImage(null);
    // setNewCategory("");
    // setNewCategoryImage(null);
    setErrors({});
  };



  // Function to go back to the previous page
  const handleBack = () => {
    window.history.back();
  };

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <h1>
          <span className="mr-4 fw-bold">&nbsp;Food Categories</span>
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
      <div className="row justify-content-center">
        <div className="col-md-10 px-5">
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
              <h4 className="mt-2">{userData ? "Edit Food" : "Add Food"}</h4>
            </div>
            <div className="tile-body p-3">
              <form onSubmit={handleSubmit}>
                <div>
                  <div className="mb-3 w-100">
                    <label className="form-label">Food Name</label>
                    <input
                      className={`form-control ${errors.foodName ? "is-invalid" : ""}`}
                      type="text"
                      placeholder="Enter food name"
                      value={foodName}
                      onChange={(e) => setFoodName(e.target.value)}
                    />
                    {errors.foodName && (
                      <div className="invalid-feedback">{errors.foodName}</div>
                    )}
                  </div>
                  <div className="mb-3 col-lg-12">
                    <label className="form-label">Category</label>
                    <div className="d-flex align-items-center">
                    <select
                        className={`form-select ${errors.category ? "is-invalid" : ""}`}
                        value={category}
                        onChange={(e) => setCategory(e.target.value)}
                      >
                        <option value="" disabled>
                          Select a category
                        </option>
                        {categories.map((cat, index) => (
                          <option key={index} value={cat.id}> {/* Set category ID as value */}
                            {cat.name} {/* Display category name */}
                          </option>
                        ))}
                      </select>

                      {/* <button
                        className="btn ms-2"
                        type="button"
                        style={{ backgroundColor: "#002538", color: "white" }}
                        onClick={() => setShowModal(true)}
                      >
                        <i className="fa fa-plus"></i>
                      </button> */}
                    </div>
                    {errors.category && (
                      <div className="invalid-feedback">{errors.category}</div>
                    )}
                  </div>
{/* 
                  <div className="mb-3 col-lg-12">
                    <label className="form-label">Food Type</label>
                    <input
                      className={`form-control ${errors.foodType ? "is-invalid" : ""}`}
                      type="text"
                      placeholder="Enter food type"
                      value={foodType}
                      onChange={(e) => setFoodType(e.target.value)}
                    />
                    {errors.foodType && (
                      <div className="invalid-feedback">{errors.foodType}</div>
                    )}
                  </div> */}

                  <div className="mb-3 col-lg-12">
                    <label className="form-label">Approval Status</label>
                    <div style={{ display: "flex" }}>
                      <div className="form-check">
                        <input
                          className="form-check-input"
                          type="radio"
                          name="approvalStatus"
                          value="Approved"
                          checked={approvalStatus === "Approved"}
                          onChange={(e) => setApprovalStatus(e.target.value)}
                        />
                        <label className="form-check-label" style={{ marginLeft: "5px" }}>
                          Approved
                        </label>
                      </div>
                      <div className="form-check" style={{ marginLeft: "10px" }}>
                        <input
                          className="form-check-input"
                          type="radio"
                          name="approvalStatus"
                          value="Non Approved"
                          checked={approvalStatus === "Non Approved"}
                          onChange={(e) => setApprovalStatus(e.target.value)}
                        />
                        <label className="form-check-label" style={{ marginLeft: "5px" }}>
                          Non Approved
                        </label>
                      </div>
                    </div>
                    {errors.approvalStatus && (
                      <div className="invalid-feedback">{errors.approvalStatus}</div>
                    )}
                  </div>

                  {/* <div className="mb-3 text-center mt-3">
                    <button className="btn custom-btn text-white w-50" type="submit">
                      Submit
                    </button>
                  </div> */}



                  <div className="mb-3 text-center mt-3">
                  <button className="btn custom-btn text-white" type="submit">
                  {loading ? (
                      <>
                        <span className="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> &nbsp; {userData ? "Updating.." : "Adding.."}
                      </>
                    ) : (
                      <>
                        <i className="fa-thin fa-paper-plane"></i> &nbsp; {userData ? "Update Food" : "Add Food"}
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

      {/* Add New Category Modal */}
      {showModal && (
        <div className="modal-overlay" style={{ display: "flex", alignItems: "center", justifyContent: "flex-start", flexDirection: "column" }}>
          <div className="modal-content animated-modal">
            <div className="modal-header">
              <h5 className="modal-title">Add New Category</h5>
              <button
                type="button"
                className="btn-close"
                onClick={() => setShowModal(false)}
              ></button>
            </div>
            <div className="modal-body">
              <div className="mb-3">
                <label htmlFor="newCategory" className="form-label">
                  Category Name
                </label>
                <input
                  type="text"
                  className="form-control"
                  id="newCategory"
                  placeholder="Enter new category name"
                  value={newCategory}
                  onChange={(e) => setNewCategory(e.target.value)}
                />
              </div>
              <div className="mb-3">
                <label htmlFor="newCategoryImage" className="form-label">
                  Food Icon
                </label>
                <input
                  type="file"
                  className="form-control"
                  id="newCategoryImage"
                  accept="image/*"
                  onChange={handleNewCategoryImageChange}
                />
                {newCategoryImage && (
                  <img
                    src={newCategoryImage}
                    alt="New Category Icon"
                    className="mt-2"
                    style={{ maxWidth: '100px', maxHeight: '100px' }}
                  />
                )}
              </div>
            </div>
            <div className="modal-footer">
              <button
                type="button"
                className="btn btn-secondary"
                onClick={() => setShowModal(false)}
              >
                Close
              </button>
              <button
                type="button"
                className="btn ms-2"
                style={{ backgroundColor: "#002538", color: "white" }}
                onClick={handleSaveCategory}
              >
                Save Category
              </button>
            </div>
          </div>
          <div className="mt-3 modal-content animated-modal">
            <table className="table mt-2 table-bordered table-hover dt-responsive">
              <thead>
                <tr>
                  <th>Sr.No</th>
                  <th>Category</th>
                  <th>Icon</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
                {categories.map((cat, index) => (
                  <tr key={index}>
                    <td>{index + 1}</td>
                    <td>{cat}</td>
                    <td>
                      <img src={newCategoryImage} alt="icon" />
                    </td>
                    <td>
                      <button className="btn btn-warning" onClick={() => handleEditCategory(index)}>Edit</button>
                      <button className="btn btn-danger" style={{ marginLeft: "10px" }} onClick={() => handleDeleteCategory(index)}>Delete</button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      )}

      <style>{`
        .modal-overlay {
          position: fixed;
          top: 0;
          left: 0;
          width: 100%;
          height: 100%;
          background: rgba(0, 0, 0, 0.5);
          display: flex;
          justify-content: center;
          align-items: flex-start;
          padding-top: 50px;
          z-index: 1000;
        }
        .modal-content {
          background: white;
          border-radius: 8px;
          padding: 20px;
          max-width: 500px;
          width: 100%;
        }
        .modal-header {
          display: flex;
          justify-content: space-between;
          align-items: center;
        }
        .btn-close {
          background: none;
          border: none;
          font-size: 1.5rem;
        }
        @keyframes slideDown {
          0% {
            transform: translateY(-100%);
            opacity: 0;
          }
          100% {
            transform: translateY(0);
            opacity: 1;
          }
        }
        .animated-modal {
          animation: slideDown 0.5s ease-in-out;
        }
      `}</style>
    </main>
  );
};

export default AddFood;
