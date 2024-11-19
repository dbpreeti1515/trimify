import React, { useEffect, useRef, useState } from "react";
import { Editor } from "@tinymce/tinymce-react";
import Swal from "sweetalert2";
import { useParams } from "react-router-dom";
import axios from "axios";

const EditIntro = () => {
  const { id } = useParams();
  const [loading, setLoading] = useState(false);
  const editorRef = useRef(null);
  const [editorContent, setEditorContent] = useState("");
  const [error, setError] = useState("");
  const [isEdit, setIsEdit] = useState(false); // To determine if editing
  const api_key = "3e4i7xmjvw1ebtnzlwcfxtlk0tuwjfui4s1w0l2pibtj6egn";

  // Fetch introduction content when the component loads
  useEffect(() => {
    if (id) {
      setLoading(true);
      axios.get(`/api/admin/program-intro/${id}`)
        .then((response) => {
          if (response.data.status === "success") {
            setEditorContent(response.data.content || "");
            setIsEdit(true); // Data exists, enable edit mode
          }
          setLoading(false);
        })
        .catch(() => {
          setLoading(false);
        });
    }
  }, [id]);

  const handleSubmit = (e) => {
    e.preventDefault();

    if (!editorContent) {
      setError("Introduction content cannot be empty.");
      return;
    }

    Swal.fire({
      title: "Are you sure?",
      text: isEdit
        ? "You are about to update the introduction content."
        : "You are about to add new introduction content.",
      icon: "warning",
      showCancelButton: true,
      confirmButtonColor: "#3085d6",
      cancelButtonColor: "#d33",
      confirmButtonText: "Yes, submit it!",
    }).then((result) => {
      if (result.isConfirmed) {
        setLoading(true);

        const apiEndpoint = isEdit
          ? `/api/admin/program-intro/update/${id}` // Update endpoint
          : "/api/admin/program-intro"; // Add endpoint

        const payload = {
          id, // Include id for updates
          content: editorContent,
        };

        axios.get('/sanctum/csrf-cookie').then(() => {
          axios.post(apiEndpoint, payload)
            .then((response) => {
              if (response.data.status === "success") {
                Swal.fire({
                  title: "Success!",
                  text: `Introduction ${isEdit ? "updated" : "added"} successfully.`,
                  icon: "success",
                  confirmButtonText: "OK",
                }).then(() => {
                  window.location.reload();
                });
              }
              setLoading(false);
            })
            .catch((error) => {
              const errorMessage = error.response?.data?.message || "An error occurred. Please try again.";
              Swal.fire({
                title: "Error",
                text: errorMessage,
                icon: "error",
                confirmButtonText: "OK",
              });
              setLoading(false);
            });
        });
      }
    });
  };

  const handleBack = () => {
    window.history.back();
  };

  return (
    <main className="app-content" style={{ position: "relative" }}>
      <div className="app-title tile p-3">
        <h1>Introduction</h1>
      </div>
      <button
        className="btn mb-2 ms-2"
        style={{ backgroundColor: "#002538", color: "white" }}
        onClick={handleBack}
      >
        <i className="fa-solid fa-arrow-left" style={{ color: "#fff" }}></i> &nbsp;Previous
      </button>
      <div className="row">
        <div className="col-md-12 px-5">
          <div className="tile mt-3">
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
              <h4 style={{ marginTop: "12px" }}>
                {isEdit ? "Edit Introduction" : "Add Introduction"}
              </h4>
            </div>
            <div className="tile-body p-3">
              <form onSubmit={handleSubmit}>
                <div className="row">
                  <div className="col-lg-12 mt-2">
                    <label htmlFor="editorContent">Introduction Content</label>
                    <Editor
                      apiKey={api_key}
                      value={editorContent}
                      onEditorChange={setEditorContent}
                      onInit={(_evt, editor) => (editorRef.current = editor)}
                    />
                    {error && <div className="invalid-feedback d-block">{error}</div>}
                  </div>
                  <div className="col-lg-12 col-sm-12 col-md-12 mt-2 text-center">
                    <button
                      className="btn custom-btn text-white mt-2 w-20pr"
                      type="submit"
                    >
                      {isEdit ? "Update Introduction" : "Add Introduction"}
                    </button>
                  </div>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </main>
  );
};

export default EditIntro;
