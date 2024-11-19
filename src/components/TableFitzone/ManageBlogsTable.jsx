import React, { useEffect, useRef } from "react";

const ManageBlogsTable = ({
  setOpenDropdown,
  user,
  openDropdown,
  handleEdit,
  handleDelete,
}) => {
  const dropdownRef = useRef(null);

  useEffect(() => {
    const handleClickOutside = (event) => {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target)) {
        if (openDropdown === user.id) {  // Change srNum to id
          setOpenDropdown(null);
        }
      }
    };

    document.addEventListener("mousedown", handleClickOutside);

    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, [openDropdown, setOpenDropdown, user.id]);  // Change srNum to id

  return (
    <div className="dropdown text-center" ref={dropdownRef}>
      <button
        className="dropdown-button"
        onClick={() =>
          setOpenDropdown(openDropdown === user.id ? null : user.id)  // Change srNum to id
        }
        aria-haspopup="true"
        aria-expanded={openDropdown === user.id}  // Change srNum to id
      >
        <i
          className={`fa fa-ellipsis-v ${
            openDropdown === user.id ? "rotate-icon" : ""
          }`}
        ></i>
      </button>
      {openDropdown === user.id && (  // Change srNum to id
        <div className="dropdown-menu show">
          <button
            className="dropdown-item"
            onClick={() => {
              handleEdit(user.id);  // Change srNum to id
              setOpenDropdown(null);
            }}
          >
            <i className="fa fa-edit"></i> Edit
          </button>
          <button
            className="dropdown-item"
            onClick={() => {
              handleDelete(user.id);  // Change srNum to id
              setOpenDropdown(null);
            }}
          >
            <i className="fa fa-trash"></i> Delete
          </button>
        </div>
      )}
    </div>
  );
};

export default ManageBlogsTable;
