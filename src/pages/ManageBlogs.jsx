import React, { useEffect, useRef, useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import Swal from "sweetalert2"; // Import SweetAlert2
import ManageBlogsTable from "../components/TableFitzone/ManageBlogsTable";
import notfound from "../assets/images/notfound.png";
import axios  from "axios";

const ManageBlogs = () => {
  const DEFAULT_ITEMS_PER_PAGE = 10;
  const [itemsPerPage, setItemsPerPage] = useState(DEFAULT_ITEMS_PER_PAGE);
  const [tableData, setTableData] = useState([]);
  const [currentPage, setCurrentPage] = useState(0);
  const [searchTerm, setSearchTerm] = useState("");
  const [loading, setLoading] = useState(true);
  const [openDropdown, setOpenDropdown] = useState(null);
  const [selectedUser, setSelectedUser] = useState(null);
  const navigate = useNavigate();

  const dropdownRef = useRef(null);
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

  const fetchData = () => {
    axios.get('/sanctum/csrf-cookie').then(() => {
      axios.get('/api/admin/view-blog').then((res) => {
        console.log(res.data); 
        if (res.data.status === 'success') {
          setTableData(res.data.blogs);
        }
        setLoading(false); 
      });
    });
  };

  useEffect(() => {
    fetchData();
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

  const toggleStatus = async (id) => {
    try {
      const updatedblogcat = tableData.find((user) => user.id === id);
      const newStatus = updatedblogcat.status === "Active" ? "Inactive" : "Active";
  
      const response = await axios.patch(`/api/admin/toggle-status-blog/${id}`, {
        status: newStatus,
      });
  
      if (response.data.status === 'success') {
        setTableData((prevData) =>
          prevData.map((user) =>
            user.id === id ? { ...user, status: newStatus } : user
          )
        );
        Swal.fire({
          icon: 'success',
          title: 'Status Updated',
          text: response.data.message,
          confirmButtonText: 'OK',
        });
      }
    } catch (error) {
      if (error.response?.status === 400) {
        Swal.fire({
          icon: 'error',
          title: 'Not Found',
          text: error.data.message,
          confirmButtonText: 'OK',
        });
      }  Swal.fire({
        title: "An Error Occurred",
        text: error.response
            ? error.response.data.message
            : "Please try again later.",
        icon: "error",
        confirmButtonText: "OK",
    })
      
    }
  };
  
  const handleEdit = (id) => {
    // Navigating to the Edit page with the row id as state
    navigate("/blogs/manage-blogs/add-blogs", { state: { rowId: id } });
  };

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
        axios.delete(`/api/admin/delete-blog/${id}`).then((response) => {
          if (response.data.status === "success") {
            setTableData((prevData) => prevData.filter((user) => user.id !== id));
            Swal.fire("Deleted!", "Your user has been deleted.", "success");
          }
        }).catch((error) => {
          if (error.response && error.response.status === 404) {
            // Check if the error is a 404
            Swal.fire("Error!", error.response.data.message || "Blog not found", "error");
          } else {
            // For other errors
            Swal.fire("Error!", "Something went wrong.", "error");
          }
        });
      }
    });
  };
  
  const handlePublishPrivateChange = (index, newValue) => {
    const currentItem = tableData[index];
  
    if (currentItem["Public/Private"] !== newValue) {
      Swal.fire({
        title: "Are you sure?",
        text: `You are about to change the status to ${newValue}.`,
        icon: "warning",
        showCancelButton: true,
        confirmButtonColor: "#3085d6",
        cancelButtonColor: "#d33",
        confirmButtonText: "Yes, change it!",
      }).then((result) => {
        if (result.isConfirmed) {
          axios
            .patch(`/api/admin/toggle-publish-private/${currentItem.id}`, {
              status: newValue,
            })
            .then((response) => {
              if (response.data.status === "success") {
                setTableData((prevData) =>
                  prevData.map((item, i) =>
                    i === index ? { ...item, "Publish/Private": newValue } : item
                  )
                );
  
                Swal.fire("Changed!", `Status changed to ${newValue}.`, "success").then(() => {
                  window.location.reload();  
                });
              }
           
            })
            .catch((error) => {
              Swal.fire(
                "Error",
                error.response?.status === 404
                  ? "Blog post not found."
                  : "Failed to change status.",
                "error"
              );
            });
        }
      });
    }
  };
  

  const filteredData = tableData.filter(
    (user) =>
      user.title.toLowerCase().includes(searchTerm.toLowerCase()) ||
      user.description.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const totalPages = Math.ceil(filteredData.length / itemsPerPage);
  const paginatedData = filteredData.slice(
    currentPage * itemsPerPage,
    (currentPage + 1) * itemsPerPage
  );

  const handleActionButtonClick = (index) => {
    setOpenDropdownIndex((prevIndex) => (prevIndex === index ? null : index));
  };

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <div>
          <h1 className="fw-bold">Manage Blogs</h1>
        </div>
      </div>

      <div className="row mb-5">
        <div className="col-md-12 px-5">
          <div className="bt-ad-emp">
            <Link className="add-btt btn" to="/blogs/manage-blogs/add-blogs">
              <i className="fa-regular fa-plus"></i> Add Blogs
            </Link>
          </div>
        </div>
      </div>

      <div className="row">
        <div className="col-md-12 px-5">
          <div className="tile">
            <div className="tile-body p-3">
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
                  <div className="table-responsive">
                    <table className="table table-bordered table-hover dt-responsive mt-2">
                      <thead>
                        <tr>
                          <th>Sr.no</th>
                          <th>Title</th>
                          <th>Description</th>
                          <th>Category</th>
                          <th>Status</th>
                          <th>Publish/Private</th>
                          <th>Action</th>
                        </tr>
                      </thead>
                      <tbody>
                        {paginatedData.length === 0 ? (
                          <tr>
                            <td colSpan="7" className="text-center">
                              <img src={notfound} alt="" />
                            </td>
                          </tr>
                        ) : (
                          paginatedData.map((row, index) => (
                            <tr key={row.id}>
                              <td>{index + 1 + currentPage * itemsPerPage}</td>
                              <td>{row.title}</td>
                              <td>{row.description.replace(/<[^>]+>/g, '')}</td>
                              <td>{row.category ? row.category.title : ''}</td>
                              <td>
                                <div className="form-check form-switch">
                                  <input
                                    className="form-check-input"
                                    type="checkbox"
                                    role="switch"
                                    id={`toggle-${row.id}`}
                                    checked={row.status === "Active"}
                                    onChange={() =>
                                      toggleStatus(row.id)
                                    }
                                  />
                                </div>
                              </td>
                              <td>
                                <select
                                  value={row.visibility_status}  
                                  onChange={(e) =>
                                    handlePublishPrivateChange(index, e.target.value)
                                  }
                                >
                                  <option value="Publish">Public</option>
                                  <option value="Private">Private</option>
                                </select>
                              </td>
                              <td>
                                <ManageBlogsTable
                                  openDropdown={openDropdown}
                                  setOpenDropdown={setOpenDropdown}
                                  user={row}
                                  handleDelete={handleDelete}
                                  handleEdit={handleEdit}
                                />
                              </td>
                            </tr>
                          ))
                        )}
                      </tbody>
                    </table>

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
                      <div
                        style={{
                          position: "absolute",
                          right: "12px",
                          margin: "0px 0px 0px 0px",
                        }}
                      >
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
                )}
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
};

export default ManageBlogs;
