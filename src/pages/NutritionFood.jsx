import React, { useEffect, useState } from "react";
import * as XLSX from "xlsx";
import AddNutrition from "../components/AddNutrition";
import axios from "axios";
import Swal from "sweetalert2";

const NutritionFood = () => {
  const DEFAULT_ITEMS_PER_PAGE = 10;
  const [itemsPerPage, setItemsPerPage] = useState(DEFAULT_ITEMS_PER_PAGE);
  const [tableData, setTableData] = useState([]);
  const [currentPage, setCurrentPage] = useState(0);
  const [searchTerm, setSearchTerm] = useState("");
  const [loading, setLoading] = useState(true);
  const [showModal, setShowModal] = useState(false);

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

  //Get nutrition listing data setTableData
  const fetchData = () => {
    axios.get('/sanctum/csrf-cookie') 
      .then(() => axios.get('/api/admin/nutrition'))
      .then((res) => {
        console.log(res.data);
        if (res.data.status === 'success') {
          setTableData(res.data.nutrition);
        }
      })
      .catch((error) => {
        console.error('Error fetching data:', error);
      })
      .finally(() => {
        setLoading(false);
      });
  };
  
  useEffect(() => {
    fetchData();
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
    const updatedUser = tableData.find((user) => user.id === id);
    const newStatus = updatedUser.status === "Active" ? "Inactive" : "Active";

    const response = await axios.patch(`/api/admin/toggle-status-nutrition/${id}`, {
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

  const handleFileUpload = (event) => {
    const file = event.target.files[0];
    if (!file) return;

    const reader = new FileReader();
    reader.onload = (e) => {
      const binaryStr = e.target.result;
      const workbook = XLSX.read(binaryStr, { type: "binary" });
      const sheetName = workbook.SheetNames[0];
      const sheet = workbook.Sheets[sheetName];
      const data = XLSX.utils.sheet_to_json(sheet, { header: 1 });

      // const newData = data.slice(1).map((row) => ({
      //   Nutrition_id: row[0] || 'No nutrition',
      //   title: row[1] || 'No Title',
      //   protien: row[2] || 0,
      //   carbs: row[3] || 0,
      //   calories: row[4] || 0,
      //   fats: row[5] || 0,
      //   description: row[6] || 'No Description',
      // }));

      const newData = data.slice(1).map((row) => ({
  
        nutrition_title: row[0] || '',
        nutri_img_url:row[1] || '',
        nutri_description:row[2] || '',
        protein_in_gm: row[3] || '',
        carbs_in_gm: row[4] || '',
        calories_in_gm: row[4] || '',
        fats_in_gm: row[6] || '',
       
    }));

      // setTableData((prevData) => [...prevData, ...newData]);

    // upload sheet     
    
      axios.get('/sanctum/csrf-cookie').then(() => {
        axios.post('api/admin/upload-nutrition', { data: newData })
        .then(res => {
            if (res.data.status === 'success') {
                Swal.fire({
                    title: "Record Added!",
                    text: "Sheet added successfully.",
                    icon: "success",
                    confirmButtonText: "OK",
                }).then(() => {
                    window.location.reload(); // Reload the page after success
                });
            }
            setLoading(false);
        })
        .catch(error => {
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
            setLoading(false);
        });
     });
  

    };

    reader.onerror = (error) => {
      console.error("Error reading file:", error);
      alert("Failed to read file. Please try again.");
    };

    reader.readAsBinaryString(file);
  };

  const handleAddNutrition = () => {
    setShowModal(true);
  };

  // const handleFormSubmit = (data) => {
  //   const newData = {
  //     ...data,
  //     // srNum: tableData.length + 1,
  //     // createdAt: new Date().toLocaleString()
  //   };
  //   setTableData((prevData) => [...prevData, newData]);
  //   setShowModal(false);
  // };

  const filteredData = tableData.filter(
    (user) =>
      user.nutrition_title &&
    user.nutrition_title.toLowerCase().includes(searchTerm.toLowerCase())
      // user.nutri_description.toLowerCase().includes(searchTerm.toLowerCase())
  );

  const totalPages = Math.ceil(filteredData.length / itemsPerPage);
  const paginatedData = filteredData.slice(
    currentPage * itemsPerPage,
    (currentPage + 1) * itemsPerPage
  );

  return (
    <main className="app-content">
      <div className="app-title tile p-3">
        <h1 className="fw-bold">Nutrition Food</h1>
      </div>

      <div className="row mb-5">
        <div className="col-md-12 px-5">
          <div className="bt-ad-emp">
            <a className="add-btt btn" onClick={handleAddNutrition}>
              <i className="fa-regular fa-plus"></i> Add Nutrition
            </a>
            <a className="add-btt btn" style={{ marginLeft: "30px" }}>
              <label htmlFor="upload-excel">
                Upload Nutrition &nbsp;
                <i className="fa-regular fa-file-csv"></i>
                <input
                  type="file"
                  id="upload-excel"
                  style={{ display: "none" }}
                  accept=".xlsx,.xls"
                  onChange={handleFileUpload}
                />
              </label>
            </a>
          </div>
        </div>
      </div>

      <div className="row">
        <div className="col-md-12 px-5">
          <div className="tile p-3">
            <div className="tile-body">
              <div className="table-responsive">
                <div className="table-controls" style={{
                  display: "flex",
                  alignItems: "center",
                  justifyContent: "space-between"
                }}>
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
                    <span className="entries-text" style={{ marginLeft: "10px" }}>
                      entries per page
                    </span>
                  </div>
                  <div className="search-container">
                    <span className="search-text" style={{ marginRight: "10px" }}>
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
                  <div style={{
                    height: "200px",
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center"
                  }}>
                    <div className="loader"></div>
                  </div>
                ) : (
                  <div className="table-responsive">
                    <table className="table table-bordered table-hover dt-responsive mt-2">
                      <thead>
                        <tr>
                          <th>Sr. num</th>
                          <th>Created At</th>
                          <th>Food</th>
                          <th>Description</th>
                          <th>Status</th>
                        </tr>
                      </thead>
                      <tbody>
                      {paginatedData.length > 0 ? (
                          paginatedData.map((row, index) => (
                            <tr key={row.id}>
                              {/* Correct SNo Calculation */}
                              <td>{index + 1 + currentPage * itemsPerPage}</td>

                              {/* Date Formatting */}
                              <td>
                                {new Date(row.created_at).toLocaleDateString('en-GB', {
                                  day: 'numeric',
                                  month: 'short',
                                  year: 'numeric',
                                })}
                              </td>

                              {/* Title & Description */}
                              <td>{row.nutrition_title  || ""}</td>
                              <td>
                                {row.description?.length > 80
                                  ? `${row.description.substring(0, 80)}...`
                                  : row.nutri_description || ""}
                              </td>

                              {/* Status Toggle */}
                              <td>
                                <div className="form-check form-switch">
                                  <input
                                    className="form-check-input"
                                    type="checkbox"
                                    role="switch"
                                    checked={row.status === "Active"}
                                    onChange={() => toggleStatus(row.id)} 
                                  />
                                </div>
                              </td>
                            </tr>
                          ))
                        ) : (
                          /* No Records Fallback */
                          <tr>
                            <td colSpan="5">No Records Found...</td>
                          </tr>
                        )}
                      </tbody>
                    </table>
                    <div className="pagination" style={{
                      display: "flex",
                      alignItems: "center",
                      justifyContent: "space-between"
                    }}>
                      <span className="pagination-info">
                        Showing {currentPage * itemsPerPage + 1} to{" "}
                        {Math.min((currentPage + 1) * itemsPerPage, filteredData.length)} of {filteredData.length} entries
                      </span>
                      <div>
                        <button style={{
                          padding: "7px 10px",
                          backgroundColor: "#e9ecef",
                          color: "#002538",
                          border: "1px solid lightgrey",
                          borderRadius: "5px 0px 0px 5px",
                        }} onClick={() => handlePageChange(0)} disabled={currentPage === 0}>
                          &laquo;
                        </button>
                        <button style={{
                          padding: "7px 10px",
                          backgroundColor: "#e9ecef",
                          color: "#002538",
                          border: "1px solid lightgrey",
                        }} onClick={() => handlePageChange(currentPage - 1)} disabled={currentPage === 0}>
                          &#x3c;
                        </button>
                        {getPaginationButtons()}
                        <button style={{
                          padding: "7px 10px",
                          backgroundColor: "#e9ecef",
                          color: "#002538",
                          border: "1px solid lightgrey",
                        }} onClick={() => handlePageChange(currentPage + 1)} disabled={currentPage >= totalPages - 1}>
                          &#x3e;
                        </button>
                        <button style={{
                          padding: "7px 10px",
                          backgroundColor: "#e9ecef",
                          color: "#002538",
                          border: "1px solid lightgrey",
                          borderRadius: "0px 5px 5px 0px",
                        }} onClick={() => handlePageChange(totalPages - 1)} disabled={currentPage >= totalPages - 1}>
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

      {showModal && (
        <div className="modal-overlay">
          <div className="modal-content">
            <AddNutrition
              onClose={() => setShowModal(false)}
              // onSubmit={handleFormSubmit}
            />
          </div>
        </div>
      )}
    </main>
  );
};

export default NutritionFood;
