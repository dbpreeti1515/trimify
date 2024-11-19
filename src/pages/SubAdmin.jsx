import React, { useEffect, useRef, useState } from "react";
import { format } from "date-fns";
import Swal from "sweetalert2";
import AddSubAdmin from "../components/AddSubAdmin";
import axios from "axios";

const SubAdmin = () => {
  const DEFAULT_ITEMS_PER_PAGE = 10;
  const [itemsPerPage, setItemsPerPage] = useState(DEFAULT_ITEMS_PER_PAGE);
  const [tableData, setTableData] = useState([]);
  const [loading, setLoading] = useState(true);
  const [currentPage, setCurrentPage] = useState(0);
  const [searchTerm, setSearchTerm] = useState("");
  const [openDropdown, setOpenDropdown] = useState(null);
  const [selectedUser, setSelectedUser] = useState(null);
  const [showModal, setShowModal] = useState(false);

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

  const handleFormSubmit = (user) => {
    if (user.id) {
      // If id exists, update the existing user
      setTableData((prevData) =>
        prevData.map((u) => (u.id === user.id ? user : u))
      );
    } else {
      // Otherwise, add a new user
      const newUser = {
        ...user,
        id: tableData.length + 1, // Assign a new id for the new user
        createdAt: new Date().toISOString().split("T")[0], // Set current date
      };
      setTableData((prevData) => [...prevData, newUser]);
    }
    Swal.fire({
      title: user.id ? "Sub-Admin Updated!" : "Sub-Admin Added!",
      icon: "success",
    });
    setShowModal(false);
    setSelectedUser(null);
  };

  const fetchData = () => {
    axios.get('/sanctum/csrf-cookie').then(() => {
      axios.get('/api/admin/view-subadmin').then((res) => {
        console.log(res.data); // Verify data structure here
        if (res.data.status === 'success') {
          setTableData(res.data.subAdmins);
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

  const handleToggleStatus = async (id) => {
    const updatedUser = tableData.find((user) => user.id === id);
    const newStatus = updatedUser.status === "Active" ? "Inactive" : "Active";

    const response = await axios.patch(`/api/admin/toggle-status/${id}`, {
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
        axios.delete(`/api/admin/delete-subadmin/${id}`).then((response) => {
          if (response.data.status === "success") {
            setTableData((prevData) => prevData.filter((user) => user.id !== id));
            Swal.fire("Deleted!", "Your user has been deleted.", "success");
          }
        }).catch((error) => {
          Swal.fire("Error!", "Something went wrong.", "error");
        });
      }
    });
  };
  

  const handleEdit = (id) => {
    const user = tableData.find((u) => u.id === id);
    if (user) {
      setSelectedUser(user); // Set selected user for editing
      setShowModal(true); // Open the modal
    }
  };

  const filteredData = tableData.filter((user) =>
    user.name.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const totalPages = Math.ceil(filteredData.length / itemsPerPage);
  const paginatedData = filteredData.slice(
    currentPage * itemsPerPage,
    (currentPage + 1) * itemsPerPage
  );
  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <div>
          <h1 className="">
            <span className="mr-4 fw-bold">&nbsp;All Sub Admins</span>
          </h1>
          <p></p>
        </div>
      </div>
      <div className="row">
        <div className="col-md-12 px-5">
          <div className="bt-ad-emp">
            <a
              className="add-btt btn"
              onClick={() => {
                setSelectedUser(null);
                setShowModal(true);
              }}
            >
              <i className="fa-regular fa-plus"></i> Add Sub Admin
            </a>
          </div>
        </div>
      </div>
      {showModal && (
        <div className="modal-overlay">
          <div className="modal-content">
            <AddSubAdmin
              user={selectedUser}
              onClose={() => setShowModal(false)}
              onSubmit={handleFormSubmit}
            />
          </div>
        </div>
      )}
      <div className="row mt-4">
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
                  <div className="table-responsive mt-2">
                    <table className="table table-bordered table-hover dt-responsive">
                      <thead>
                        <tr>
                          <th>S.No</th>
                          <th>Created At </th>
                          <th>User Name </th>
                          <th>Email ID</th>
                          <th>Hospital/Clinic Name</th>
                          <th>Designation</th>
                          <th>Location</th>
                          <th>Status</th>
                          <th>Action</th>
                        </tr>
                      </thead>
                      <tbody>
                        {paginatedData.map((user, index) => (
                          <tr key={user.id}>
                            <td>{index + 1 + currentPage * itemsPerPage}</td>
                            <td>
                            {user.name}
                            </td>
                            <td>{user.name}</td>
                            <td>{user.email}</td>
                            <td>{user.hospital}</td>
                            <td>{user.designation}</td>
                            <td>{user.location}</td>
                            <td>
                              <div className="form-check form-switch">
                                <input
                                  className="form-check-input"
                                  type="checkbox"
                                  role="switch"
                                  id={`toggle-${user.id}`}
                                  checked={user.status === "Active"}
                                  onChange={() =>
                                    handleToggleStatus(user.id)
                                  }
                                />
                              </div>
                            </td>
                            {/* <td>
                            <a
                              className="dropdown-item"
                              onClick={() => {
                                handleEdit(user.id);
                                setOpenDropdown(null); // Close the dropdown after clicking edit
                              }}
                            >
                              <i className="fa fa-edit"></i> 
                            </a>
                            <a
                              className="dropdown-item"
                              onClick={() => {
                                handleDelete(user.id);
                                setOpenDropdown(null); // Close the dropdown after clicking delete
                              }}
                            >
                              <i className="fa fa-trash"></i> 
                            </a>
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
                        ))}
                      </tbody>
                    </table>
                    <div
                      className="pagination mt-4 mb-2"
                      style={{
                        display: "flex",
                        alignItems: "flex-start",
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

export default SubAdmin;
