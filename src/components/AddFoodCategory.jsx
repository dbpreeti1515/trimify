import React, { useEffect, useRef, useState } from "react";
import Swal from "sweetalert2";
import axios  from "axios";
import "dropify/dist/css/dropify.css";
import $ from "jquery";
import "dropify";
import { useNavigate, useLocation } from "react-router-dom";

const AddFoodCategory= () => {
  const dropdownRef = useRef(null);

  const [name, setName] = useState('');
  const [image, setImage] = useState(null);
  const [error, setError] = useState({ name: '', image: '' });
 
  const [formData, setFormData] = useState([])
  
  const [foodcategories , setFoodCategory] = useState([]);
  const [loading, setLoading] = useState(true);
  const baseUrl = 'http://localhost:8000'; 

  useEffect(() => {
    axios.get('/sanctum/csrf-cookie').then(() => {
      axios.get('/api/admin/get-foodcategoriesdrop').then((res) => {
        console.log(res.data); 
        if (res.data.status === 'success') {
          setFoodCategory(res.data.foodcategories);
        }
        setLoading(false);
      });
    });
  }, []);

    // Initialize dropify
    useEffect(() => {
      $(".dropify").dropify();
    }, []);

  const DEFAULT_ITEMS_PER_PAGE = 10;

  const [editId, setEditId] = useState(null);
  const [itemsPerPage, setItemsPerPage] = useState(DEFAULT_ITEMS_PER_PAGE);
  const [currentPage, setCurrentPage] = useState(0);
  const [searchTerm, setSearchTerm] = useState("");
  const [openDropdown, setOpenDropdown] = useState(null);

  const visiblePages = 4;

  const getPaginationButtons = () => {
    const buttons = [];
    let startPage = Math.max(0, currentPage - Math.floor(visiblePages / 2));
    let endPage = Math.min(totalPages - 1, startPage + visiblePages - 1);

    if (endPage - startPage < visiblePages - 1) {
      startPage = Math.max(0, endPage - visiblePages + 1);
    }

    for (let i = startPage; i <= endPage; i++) {
      const isActive = i === currentPage;
      buttons.push(
        <button
          key={i}
          style={{
            padding: "7px 10px",
            backgroundColor: isActive ? "#002538" : "#e9ecef",
            color: isActive ? "white" : "#002538",
            border: "1px solid lightgrey",
          }}
          className={`page-btn ${isActive ? "active" : ""}`}
          onClick={() => handlePageChange(i)}
        >
          {i + 1}
        </button>
      );
    }

    return buttons;
  };

  useEffect(() => {
    const handleClickOutside = (event) => {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target)) {
        setOpenDropdown(null);
      }
    };

    document.addEventListener("mousedown", handleClickOutside);

    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, []);


  // On initial load, populate the name with the current category name (if in edit mode)


  const handleSubmit = (e) => {
    e.preventDefault();
    let hasError = false;
    const newError = { name: "", image: "" };
  
    // Reset error before validation
    setError(newError);
  
    // Validation checks
    if (!name) {
      newError.name = "Category Name is required.";
      hasError = true;
    }
  
    if (!image && !editId) { // Only check image if not in edit mode
      newError.image = "Image is required.";
      hasError = true;
    }
  
    if (hasError) {
      setError(newError);
      return;
    }
  
    // CSRF Token for authentication
    axios.get("/sanctum/csrf-cookie").then((response) => {
      console.log(response);
  
      Swal.fire({
        title: editId !== null ? "Update Category?" : "Add New Category?",
        text: editId !== null
          ? "Are you sure you want to update this category?"
          : "Are you sure you want to add this category?",
        icon: "warning",
        showCancelButton: true,
        confirmButtonColor: "#3085d6",
        cancelButtonColor: "#d33",
        confirmButtonText: "Yes, proceed!",
      }).then((result) => {
        if (result.isConfirmed) {
          const formData = new FormData();
          formData.append("name", name);
          if (image) {
            formData.append("image", image);
          }
  
          // Send the form data to the server based on edit or add
          if (editId) {
            // Update category
            axios
              .post(`api/admin/update-foodcategory/${editId}`, formData)
              .then((response) => {
                Swal.fire("Updated!", "Category has been updated.", "success");
                // Reload the page after update
                window.location.reload();
              })
              .catch((error) => {
                Swal.fire("Error!", "There was an error updating the category.", "error");
              });
          } else {
            // Add new category
            axios
              .post("api/admin/add-foodcategory", formData)
              .then((response) => {
                Swal.fire("Added!", "Category has been added.", "success");
                // Reload the page after adding
                window.location.reload();
             
              })
              
              .catch((error) => {
                Swal.fire("Error!", "There was an error adding the category.", "error");
              });
          }
        }
      });
    });
  };
  


const handleEdit = (id) => {
  const categoryToEdit = paginatedData.find((foodcategory) => foodcategory.id === id);
  setName(categoryToEdit.name);
  setImage(categoryToEdit.image);
  setEditId(id);
};

//   const faqToEdit = paginatedData.find(faq => faq.id === id);

//   if (faqToEdit) {
//     setFormData({
//       id: faqToEdit.id,
//       question: faqToEdit.question,
//       answer: faqToEdit.answer,

//     });
//     setEditId(true); // Optionally set an editing state if you're using modals
//   }toggl
// };

  const handleDelete = (id) => {
    Swal.fire({
      title: "Are you sure?",
      text: "You won't be able to revert this!",
      icon: "warning",
      showCancelButton: true,
      confirmButtonColor: "#d33",
      cancelButtonColor: "#3085d6",
      confirmButtonText: "Yes, delete it!",
    }).then((result) => {
      if (result.isConfirmed) {
        axios.delete(`/api/admin/delete-foodcategory/${id}`).then((response) => {
          if (response.data.status === "success") {
            setFoodCategory((prevData) => prevData.filter((user) => user.id !== id));
            Swal.fire("Deleted!", "Food Category has been deleted.", "success");
          }
        }).catch((error) => {
          Swal.fire("Error!", "Something went wrong.", error);
        });
      }
    });
  };

 
  //togglestaus
  const toggleStatus = async (id) => {
    const updatedFaq = faqs.find((faq) => faq.id === id);
    const newStatus = updatedFaq.status === "Active" ? "Inactive" : "Active";
  
    const response = await axios.patch(`/api/admin/toggle-status-faq/${id}`, {
      status: newStatus,
    });
  
    if (response.data.status === 'success') {
      setFoodCategory((prevData) =>
        prevData.map((faq) =>
          faq.id === id ? { ...faq, status: newStatus } : faq
        )
      );
      Swal.fire({
        icon: 'success',
        title: 'Status Updated',
        text: response.data.message,
        confirmButtonText: 'OK',
      });
    }
  };


  const handleItemsPerPageChange = (e) => {
    setItemsPerPage(Number(e.target.value));
    setCurrentPage(0);
  };

  const handleSearchChange = (e) => {
    setSearchTerm(e.target.value);
    setCurrentPage(0);
  };

  const handlePageChange = (page) => {
    setCurrentPage(page);
  };

  const filteredData = foodcategories.filter((foodcategory) =>
    foodcategory.name && foodcategory.name.toLowerCase().includes(searchTerm.toLowerCase())
  );
  


  const totalPages = Math.ceil(filteredData.length / itemsPerPage);
  const paginatedData = filteredData.slice(
    currentPage * itemsPerPage,
    (currentPage + 1) * itemsPerPage
  );


  const resetForm = () => {
    setName('');
    setImage(null);
    setError({ name: '', image: '' });
  };
  

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <h1>
          <span className="mr-4 fw-bold">&nbsp;Food Category</span>
        </h1>
      </div>

      <div className="row">
        <div
          className="col-md-12 mx-auto"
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
              }}
            >
              <h4 className="mt-2">Add Food Category</h4>
            </div>
            <div className="tile-body p-3">
            <form onSubmit={handleSubmit}>
                <div className="row">
                  <div className="col-lg-12 mt-2">
                    <label className="form-label">Category Name</label>
                    <input
                      className={`form-control mt-2 ${error.name ? "is-invalid" : ""}`}
                      type="text"
                      placeholder="Enter category name"
                      value={name}
                      onChange={(e) => setName(e.target.value)}
                    />
                    {error.name && (
                      <div className="invalid-feedback">{error.name}</div>
                    )}
                  </div>

                  {editId && (
                    <>
                      <label className="form-label">Uploaded Icon</label><br />
                      {image && ( 
                        <img
                          src={baseUrl + image} 
                          alt="Category Icon"
                          style={{ maxWidth: '100px' }} 
                        />
                      )}
                    </>
                  )}                  
                  <div className="form-group mb-0 pb-0">
                    <label className="form-label">Upload New Icon</label>
                    <input
                      name="image"
                      type="file"
                      className="dropify"
                      data-height="100"
                      accept=".jpg,.jpeg,.png,.gif,.webp,.pdf"
                      onChange={(e) => setImage(e.target.files[0])}
                    />
                    {error.image && (
                      <div className="invalid-feedback d-block">{error.image}</div>
                    )}
                    <small className="form-text text-muted upload-info mt-2 mb-2">
                      Maximum Icon Size: Up to 6MB per upload
                    </small>
                  </div>

                  <div className="col-lg-12 mt-3">
                    <button type="submit" className="btn custom-btn text-white">
                      {editId !== null ? "Update" : "Submit"}
                    </button>
                  </div>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>

      <div className="row">
        <div className="col-md-12 px-5">
          <div className="tile p-3">
            <div className="tile-body">
              <div className="table-responsive">
                <div
                  className="table-controls"
                  style={{
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "space-between",
                  }}
                >
                  <div className="items-per-page-container">
                    <select
                      value={itemsPerPage}
                      onChange={handleItemsPerPageChange}
                      className="items-per-page-select"
                    >
                      <option value={10}>10</option>
                      <option value={25}>25</option>
                      <option value={50}>50</option>
                    </select>
                    <span
                      className="entries-text"
                      style={{ marginLeft: "10px" }}
                    >
                      entries per page
                    </span>
                  </div>
                  <div className="search-container">
                    <span
                      className="search-text"
                      style={{ marginRight: "10px" }}
                    >
                      Search:
                    </span>
                    <input
                      type="text"
                      value={searchTerm}
                      onChange={handleSearchChange}
                      className="search-input"
                    />
                  </div>
                </div>
                {loading ? (
                  <div
                    style={{
                      height: "200px",
                      display: "flex",
                      alignItems: "center",
                      justifyContent: "center",
                    }}
                  >
                    <div className="loader"></div>
                  </div>
                ) : (
                <table className="table mt-2 table-bordered table-hover dt-responsive">
                  <thead>
                    <tr>
                      <th>S.Num</th>
                      <th>Category Name</th>
                      <th>Action</th>
                    </tr>
                  </thead>
                  <tbody>
                    {paginatedData.map((foodcategory, index) => (
                      <tr key={foodcategory.id}>
                        <td>{index + 1 + currentPage * itemsPerPage}</td>
                        <td>{foodcategory.name}</td>
                        <td>
                          <div className="dropdown text-center">
                            <button
                              className="dropdown-button"
                              onClick={() =>
                                setOpenDropdown(
                                  openDropdown === foodcategory .id
                                    ? null
                                    : foodcategory .id
                                )
                              }
                              aria-haspopup="true"
                              aria-expanded={openDropdown === foodcategory.id}
                            >
                              <i
                                className={`fa fa-ellipsis-v ${openDropdown === foodcategory.id
                                  ? "rotate-icon"
                                  : ""
                                  }`}
                              ></i>
                            </button>
                            {openDropdown === foodcategory.id && (
                              <div className="dropdown-menu show" ref={dropdownRef}>
                                <a
                                  className="dropdown-item"
                                  onClick={() => {
                                    handleEdit(foodcategory.id);
                                    setOpenDropdown(null);
                                  }}
                                >
                                  <i className="fa fa-edit"></i> Edit
                                </a>

                                <a
                                  className="dropdown-item"
                                  onClick={() => {
                                    handleDelete(foodcategory.id);
                                    setOpenDropdown(null);
                                  }}
                                >
                                  <i className="fa fa-trash"></i> Delete
                                </a>
                              </div>
                            )}
                          </div>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
                )}
                <div
                  className="pagination"
                  style={{
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "space-between",
                  }}
                >
                  <span className="pagination-info">
                    Showing {currentPage * itemsPerPage + 1} to{" "}
                    {Math.min(
                      (currentPage + 1) * itemsPerPage,
                      filteredData.length
                    )}{" "}
                    of {filteredData.length} entries
                  </span>
                  <div>
                    <button
                      style={{
                        padding: "7px 10px",
                        backgroundColor: "#e9ecef",
                        color: "#002538",
                        border: "1px solid lightgrey",
                        borderRadius: "5px 0px 0px 5px",
                      }}
                      onClick={() => handlePageChange(0)}
                      disabled={currentPage === 0}
                      aria-label="First Page"
                    >
                      &laquo;
                    </button>
                    <button
                      style={{
                        padding: "7px 10px",
                        backgroundColor: "#e9ecef",
                        color: "#002538",
                        border: "1px solid lightgrey",
                      }}
                      onClick={() => handlePageChange(currentPage - 1)}
                      disabled={currentPage === 0}
                      aria-label="Previous Page"
                    >
                      &#x3c;
                    </button>
                    {getPaginationButtons()}
                    <button
                      style={{
                        padding: "7px 10px",
                        backgroundColor: "#e9ecef",
                        color: "#002538",
                        border: "1px solid lightgrey",
                      }}
                      onClick={() => handlePageChange(currentPage + 1)}
                      disabled={currentPage >= totalPages - 1}
                      aria-label="Next Page"
                    >
                      &#x3e;
                    </button>
                    <button
                      style={{
                        padding: "7px 10px",
                        backgroundColor: "#e9ecef",
                        color: "#002538",
                        border: "1px solid lightgrey",
                        borderRadius: "0px 5px 5px 0px",
                      }}
                      onClick={() => handlePageChange(totalPages - 1)}
                      disabled={currentPage >= totalPages - 1}
                      aria-label="Last Page"
                    >
                      &raquo;
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
};

export default AddFoodCategory;
