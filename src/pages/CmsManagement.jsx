import React, { useEffect, useRef, useState } from "react";
import { Editor } from "@tinymce/tinymce-react";
import Swal from "sweetalert2";
import axios from "axios";

const CmsManagement = () => {
  const editorRef = useRef(null);
  const api_key = "3e4i7xmjvw1ebtnzlwcfxtlk0tuwjfui4s1w0l2pibtj6egn";

  const DEFAULT_ITEMS_PER_PAGE = 10;
  const [itemsPerPage, setItemsPerPage] = useState(DEFAULT_ITEMS_PER_PAGE);
  const [tableData, setTableData] = useState([]);
  const [currentPage, setCurrentPage] = useState(0);
  const [searchTerm, setSearchTerm] = useState("");
  const [loading, setLoading] = useState(true);
  const [pageName, setPageName] = useState("");
  const [editorContent, setEditorContent] = useState("");
  const [editingItem, setEditingItem] = useState(null);
  const [errors, setErrors] = useState({ pageName: "", editorContent: "" });
  const [openDropdown, setOpenDropdown] = useState(null);
  const [isModalOpen, setIsModalOpen] = useState(false);
  const dropdownRef = useRef(null);

  const fetchData = () => {

    axios.get('/sanctum/csrf-cookie').then(() => {
      axios.get('/api/admin/get_pages').then((res) => {
   
        if (res.data.status === 'success') {
          setTableData(res.data.Cms);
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

  // Toggle status between Active and Inactive
  const toggleStatus = async (id) => {
    const updatedFaq = tableData.find((Cms) => Cms.id === id);
    const newStatus = updatedFaq.status === "Active" ? "Inactive" : "Active";
  
    const response = await axios.patch(`/api/admin/toggle-status-cms/${id}`, {
      status: newStatus,
    });
  
    if (response.data.status === 'success') {
      setTableData((prevData) =>
        prevData.map((Cms) =>
          Cms.id === id ? { ...Cms, status: newStatus } : Cms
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


  // Filter data based on search term
  const filteredData = tableData.filter(
    (Cms) =>
      Cms.page_name.toLowerCase().includes(searchTerm.toLowerCase()) ||
    Cms.description.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const totalPages = Math.ceil(filteredData.length / itemsPerPage);
  const paginatedData = filteredData.slice(
    currentPage * itemsPerPage,
    (currentPage + 1) * itemsPerPage
  );

  const handleSubmit = (e) => {
    e.preventDefault();
  
    let newErrors = { pageName: "", editorContent: "" };
  
    // if (!pageName) {
    //   newErrors.pageName = "Page Name is required.";
    // }
  
    if (!editorContent || editorContent.trim() === "") {
      newErrors.editorContent = "Page Content is required.";
    }
  
    if (newErrors.pageName || newErrors.editorContent) {
      setErrors(newErrors);
      return;
    }
  
    Swal.fire({
      title: "Update Item?",
      text: "Are you sure you want to update this item?",
      icon: "warning",
      showCancelButton: true,
    }).then((result) => {
      if (result.isConfirmed) {
        // API call to update item, with data matching the database field names
        axios
          .put(`api/admin/update-page-content/${editingItem.id}`, {
            page_name: pageName,       // Using 'page_name' to match the database
            description: editorContent // Using 'description' to match the database
          })
          .then((response) => {
            setTableData((prevData) =>
              prevData.map((Cms) =>
                Cms.id === editingItem.id
                  ? { ...Cms, title: pageName, content: editorContent }
                  : Cms
              )
            );
            console.log(response);
            resetForm();
            Swal.fire("Success!", "Your item has been updated.", "success").then(() => {
              window.location.reload();
            });
            
          })
          .catch((error) => {
            Swal.fire("Error!", "There was an error updating the item.", "error");
            console.error("Error updating item:", error);
          });
      }
    });
  };
  
  const handleClose = () => {
    setIsModalOpen(false);
  };  

  const handleEdit = (Cms) => {
    setEditingItem(Cms);
    setPageName(Cms.page_name);
    setEditorContent(Cms.description);
    setIsModalOpen(true);
  };

  const resetForm = () => {
    setPageName("");
    setEditorContent("");
    setErrors({ pageName: "", editorContent: "" });
    setEditingItem(null);
    if (editorRef.current) {
      editorRef.current.setContent(""); // Clear editor content
    }
  };

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <div>
          <h1>
            <span className="mr-4 fw-bold">&nbsp;CMS</span>
          </h1>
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
                  <div className="table-responsive">
                    <table
                      className="table table-bordered table-hover dt-responsive mt-2"
                      id="data-table"
                    >
                      <thead>
                        <tr>
                          <th>Sr. num</th>
                          <th>Page name</th>
                          <th>Status</th>
                          <th>Action</th>
                        </tr>
                      </thead>
                      <tbody>
                        {paginatedData?.length > 0 ? (
                          paginatedData?.map((Cms, index) => (
                            <tr key={Cms.id}>
                              <td>{index + 1 + currentPage * itemsPerPage}</td>
                              <td>{Cms.page_name}</td>
                              <td>
                                <div className="form-check form-switch">
                                  <input
                                    className="form-check-input"
                                    type="checkbox"
                                    role="switch"
                                    checked={Cms.status === "Active"}
                                    onChange={() => toggleStatus(Cms.id)}
                                  />
                                </div>
                              </td>
                              <td>
                                <div className="dropdown text-center">
                                  <button
                                    className="dropdown-button"
                                    onClick={() =>
                                      setOpenDropdown(
                                        openDropdown === Cms.id
                                          ? null
                                          : Cms.id
                                      )
                                    }
                                    aria-haspopup="true"
                                    aria-expanded={openDropdown === Cms.id}
                                  >
                                    <i
                                      className={`fa fa-ellipsis-v ${openDropdown === Cms.id
                                        ? "rotate-icon"
                                        : ""
                                        }`}
                                    ></i>
                                  </button>
                                  {openDropdown === Cms.id && (
                                    <div className="dropdown-menu show" ref={dropdownRef}>
                                      <a
                                        className="dropdown-item"
                                        onClick={() => {
                                          handleEdit(Cms);
                                          setOpenDropdown(null);
                                        }}
                                      >
                                        <i className="fa fa-edit"></i> Edit
                                      </a>
                                    </div>
                                  )}
                                </div>
                              </td>
                            </tr>
                          ))
                        ) : (
                          <tr>
                            <h1 className="text-center">No Data Found</h1>{" "}
                          </tr>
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
      {isModalOpen && (
        <div className="modal-overlay">
          <div className="modal-content">
          <button className="cross-button" aria-label="Close" onClick={handleClose}>
        <i className="fa-solid fa-times"></i>
      </button>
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
              <h4 style={{ marginTop: "12px" }}>{editingItem ? "Edit CMS" : "Add CMS"}</h4>
            </div>
            <div className="tile-body p-3">
              <form onSubmit={handleSubmit}>
                <div className="row">
                  <div className="col-lg-12 mt-2">
                    <label className="form-label" htmlFor="editorContent">
                      Page Content
                    </label>
                    <div>
                      <Editor
                        apiKey={api_key}
                        onEditorChange={(content) =>
                          setEditorContent(content)
                        }
                        value={editorContent}
                        onInit={(evt, editor) => (editorRef.current = editor)}
                      />
                    </div>
                    {errors.editorContent && (
                      <div className="invalid-feedback d-block">
                        {errors.editorContent}
                      </div>
                    )}
                  </div>
                  <div className="col-lg-12 text-center mt-2">
                    <button
                      className="btn custom-btn text-white mt-2 w-20pr"
                      type="submit"
                    >
                      Update Page
                      
                    </button>
                    <button
                      className="btn btn-secondary mt-2 w-20pr"
                      style={{ marginLeft: "10px" }}
                      onClick={() => setIsModalOpen(false)}
                    >
                      Cancel
                    </button>
                  </div>
                </div>
              </form>
            </div>
          </div>
        </div>
      )}
    </main>
  );
};

export default CmsManagement;
