import React, { useEffect, useRef, useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import Swal from "sweetalert2";
import AddProgram from "../components/AddProgram";
import axios from "axios";

const ManageProgram = () => {
  const DEFAULT_ITEMS_PER_PAGE = 10;
  const [itemsPerPage, setItemsPerPage] = useState(DEFAULT_ITEMS_PER_PAGE);
  const [tableData, setTableData] = useState([]);
  const [loading, setLoading] = useState(true);
  const [currentPage, setCurrentPage] = useState(0);
  const [searchTerm, setSearchTerm] = useState("");
  const [openDropdown, setOpenDropdown] = useState(null);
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
      axios.get('/api/admin/view-programs').then((res) => {
        console.log(res.data); 
        if (res.data.status === 'success') {
          setTableData(res.data.programs);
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
        axios.delete(`/api/admin/delete-program/${id}`).then((response) => {
          if (response.data.status === "success") {
            setTableData((prevData) => prevData.filter((user) => user.id !== id));
            Swal.fire("Deleted!", "Your Program has been deleted.", "success");
          }
        }).catch((error) => {
          if (error.response && error.response.status === 404) {
            // Check if the error is a 404
            Swal.fire("Error!", error.response.data.message || "program not found", "error");
          } else {
            // For other errors
            Swal.fire("Error!", "Something went wrong.", "error");
          }
        });
      }
    });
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

  const toggleStatus = async (id) => {
    try {
      const updatedblogcat = tableData.find((user) => user.id === id);
      const newStatus = updatedblogcat.status === "Active" ? "Inactive" : "Active";
  
      const response = await axios.patch(`/api/admin/toggle-status-program/${id}`, {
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

  const filteredData = tableData.filter((user) =>
    user.title.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const totalPages = Math.ceil(filteredData.length / itemsPerPage);
  const paginatedData = filteredData.slice(
    currentPage * itemsPerPage,
    (currentPage + 1) * itemsPerPage
  );



  const handleEdit = (id) => {
    // Navigating to the Edit page with the row id as state
    navigate("/manage-program/add-program", { state: { rowId: id } });
  };

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <div>
          <h1>
            <span className="mr-4 fw-bold">&nbsp; Manage Program</span>
          </h1>
        </div>
      </div>

      <div className="row mb-5">
        <div className="col-md-12 px-5">
          <div className="bt-ad-emp">
            <Link to="/manage-program/add-program" className="add-btt btn">
              <i className="fa-regular fa-plus"></i> Add Program
            </Link>
          </div>
        </div>
      </div>
      <div className="row mt-4">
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
                    <table
                      className="table table-bordered table-hover dt-responsive mt-2"
                      id="data-table"
                    >
                      <thead>
                        <tr>
                          <th>S.No</th>
                          <th>Program Name</th>
                          <th>Status</th>
                          <th>Manage Program</th>
                          <th>Action</th>
                        </tr>
                      </thead>
                      <tbody>
                      {loading ? (
                        <tr>
                          <td colSpan="5" className="text-center">
                            Loading...
                          </td>
                        </tr>
                      ) : (
                        paginatedData.length > 0 ? (
                          paginatedData.map((user, index) => (
                            <tr key={user.id}>
                              <td>{currentPage * itemsPerPage + index + 1}</td>
                              <td>{user.title}</td>
                              <td>
                                <div className="form-check form-switch">
                                  <input
                                    className="form-check-input"
                                    type="checkbox"
                                    role="switch"
                                    checked={user.status === "Active"}
                                    onChange={() => toggleStatus(user.id)}
                                  />
                                </div>
                              </td>
                              <td style={{ display: "flex", alignItems: "center", justifyContent: "center" }}>
                                <Link
                                  className="btns btns-first"
                                  to={`/manage-program/manage/${user.id}`}  
                                  title="Manage Program"
                                >
                                  Open Program
                                </Link>
                              </td>
                              {/* <td>
                                <div ref={dropdownRef} className="dropdown text-center">
                                  <button
                                    className="dropdown-button"
                                    onClick={() =>
                                      setOpenDropdown(openDropdown === user.id ? null : user.id)
                                    }
                                    aria-haspopup="true"
                                    aria-expanded={openDropdown === user.id}
                                  >
                                    <i
                                      className={`fa fa-ellipsis-v ${openDropdown === user.id ? "rotate-icon" : ""}`}
                                    ></i>
                                  </button>
                                  {openDropdown === user.id && (
                                    <div className="dropdown-menu show">
                                      <a
                                        className="dropdown-item"
                                        onClick={() => {
                                          handleEdit(user.id);
                                          setOpenDropdown(null);
                                        }}
                                      >
                                        <i className="fa fa-edit"></i> Edit
                                      </a>
                                      <a
                                        className="dropdown-item"
                                        onClick={() => {
                                          handleDelete(user.id);
                                          setOpenDropdown(null);
                                        }}
                                      >
                                        <i className="fa fa-trash"></i> Delete
                                      </a>
                                    </div>
                                  )}
                                </div>
                              </td> */}
                                    <td>
                                <div className="dropdown text-center">
                                  <button
                                    className="dropdown-button"
                                    onClick={() =>
                                      setOpenDropdown(
                                        openDropdown === user.id
                                          ? null
                                          : user.id
                                      )
                                    }
                                    aria-haspopup="true"
                                    aria-expanded={openDropdown === user.id}
                                  >
                                    <i
                                      className={`fa fa-ellipsis-v ${openDropdown === user.id
                                        ? "rotate-icon"
                                        : ""
                                        }`}
                                    ></i>
                                  </button>
                                  {openDropdown === user.id && (
                                    <div className="dropdown-menu show" ref={dropdownRef}>
                                      <a
                                        className="dropdown-item"
                                        onClick={() => {
                                          handleEdit(user.id);
                                          setOpenDropdown(null);
                                        }}
                                      >
                                        <i className="fa fa-edit"></i> Edit
                                      </a>

                                      <a
                                        className="dropdown-item"
                                        onClick={() => {
                                          handleDelete(user.id);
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
                        ))
                      ) : null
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
                      <div>
                        <button
                          style={{
                            padding: "7px 10px",
                            backgroundColor: "#e9ecef",
                            color: "#002538",
                            border: "1px solid lightgrey",
                            borderRadius: "5px 0px 0px 5px",
                          }}
                          className="page-btn"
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
                          className="page-btn"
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
                          className="page-btn"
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
                          className="page-btn"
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

export default ManageProgram;
