import React, { useRef, useEffect } from "react";
const FitzoneSessionAddTable = ({
  openDropdownIndex,
  setOpenDropdownIndex,
  user,
  handleEdit,
}) => {
  const dropdownRef = useRef(null);

  useEffect(() => {
    const handleClickOutside = (event) => {
      // Only close the dropdown if it was clicked outside
      if (dropdownRef.current && !dropdownRef.current.contains(event.target)) {
        // Close dropdown if openDropdownIndex matches this user id
        if (openDropdownIndex === user.id) {
          setOpenDropdownIndex(null);
        }
      }
    };
    document.addEventListener("mousedown", handleClickOutside);
    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, [openDropdownIndex, setOpenDropdownIndex, user.id]);

  return (
    <div className="dropdown text-center" ref={dropdownRef}>
      <button
        className="dropdown-button"
        onClick={() => setOpenDropdownIndex(openDropdownIndex === user.id ? null : user.id)}
        aria-haspopup="true"
        aria-expanded={openDropdownIndex === user.id}
      >
        <i className="fa fa-ellipsis-v"></i>
      </button>
      {openDropdownIndex === user.id && (
        <div className="dropdown-menu show">
          <button className="dropdown-item" onClick={() => handleEdit(user)}>
            <i className="fa fa-edit"></i> Edit
          </button>
          {/* Optionally add delete button */}
          {/* <a className="dropdown-item" onClick={() => handleDelete(user.SNo)}>
            <i className="fa fa-trash"></i> Delete
          </a> */}
        </div>
      )}
    </div>
  );
};

export default FitzoneSessionAddTable;
