import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import Login from "./pages/Login";
import ProtectedRoute from "./components/ProtectedRoute";
import Dashboard from "./pages/Dashboard";
import SubAdmin from "./pages/SubAdmin";
import Users from "./pages/Users";
import ManageProgram from "./pages/ManageProgram";
import FitzoneManagement from "./pages/FitzoneManagement";
import CmsManagement from "./pages/CmsManagement";
import Faq from "./pages/Faq";
import AccountSettings from "./pages/AccountSettings";
import PushNotification from "./pages/PushNotification";
import NutritionFood from "./pages/NutritionFood";
import DietPlan from "./pages/DietPlan";
import AddFoodCategory from "./components/AddFoodCategory";
import ManageBlogsCategory from "./pages/ManageBlogsCategory";
import ManageBlogs from "./pages/ManageBlogs";
import AddCategory from "./components/AddCategory";
import AddBlogs from "./components/AddBlogs";
import AddNutrition from "./components/AddNutrition";
import AddDiet from "./components/AddDiet";
import AddFitzone from "./components/AddFitzone";
import AddSubAdmin from "./components/AddSubAdmin";
import AddProgram from "./components/AddProgram";
import ManageProgramSection from "./components/ManageProgramSection";
import EditIntro from "./components/EditIntro";
import ApproveNonApprove from "./components/ApproveNonApprove";
import Diet from "./components/Diet";
import AddFood from "./components/AddFood";
import DietMeal from "./components/DietMeal";
import AddUser from "./components/AddUser";
import ManageFitzone from "./components/ManageFitzone";
import EditFitIntro from "./components/EditFitIntro";
import FitzoneCategory from "./components/FitzoneCategory";
import FitzoneSession from "./components/FitzoneSession";
import AddFitezoneCategory from "./components/AddFitezoneCategory";
import AddFitzoneSession from "./components/AddFitzoneSession";
import axios from "axios";
axios.defaults.baseURL = 'http://127.0.0.1:8000/';
axios.defaults.headers.post['Accept'] = 'application/json';
axios.defaults.headers.post['Content-Type'] = 'application/json';
axios.defaults.headers.post['Content-Type'] = 'multipart/form-data';
axios.defaults.withCredentials = true;
axios.interceptors.request.use(function (config){

  const token = localStorage.getItem('auth_token');

  config.headers.Authorization = token ? `Bearer ${token}`: '';

  
  return config;
  
});

function App() {


  return (
    <Router>
      <Routes>
        <Route path="/" element={<Login />} />
        <Route element={<ProtectedRoute />}>
          <Route path="/dashboard" element={<Dashboard />} />
          <Route path="/sub-admin" element={<SubAdmin />} />
          <Route path="/sub-admin/add-subadmin" element={<AddSubAdmin />} />
          <Route path="/users" element={<Users />} />
          <Route path="/users/edit-user" element={<AddUser />} />
          <Route path="/manage-program" element={<ManageProgram />} />
          <Route path="/manage-program/add-program" element={<AddProgram />} />
          <Route
            path="/manage-program/manage/:id"
            element={<ManageProgramSection />}
          />
          <Route
            path="/manage-program/manage/edit-intro/:id"
            element={<EditIntro />}
          />
          <Route
            path="/manage-program/manage/food/:id"
            element={<ApproveNonApprove />}
          />

          <Route
            path="manage-program/manage/food/add-food-category"
            element={<AddFoodCategory />}
          />

          <Route
            path="/manage-program/manage/food/add-food/:id"
            element={<AddFood />}
          />
          <Route path="/manage-program/manage/diet-plan/:id" element={<Diet />} />
          <Route DietMeal
            path="/manage-program/manage/diet-plan/add-diet/:id"
            element={<DietMeal />}
          />
          <Route path="/fitzone-manage" element={<FitzoneManagement />} />
          <Route path="/fitzone-manage/add-fitzone" element={<AddFitzone />} />
          <Route path="/fitzone-manage/manage/:id" element={<ManageFitzone />} />
          <Route
            path="/fitzone-manage/manage/edit-intro/:id"
            element={<EditFitIntro />}
          />
          <Route
            path="/fitzone-manage/manage/category/:id"
            element={<FitzoneCategory />}
          />
          <Route
            path="/fitzone-program/manage/catgory/add-category/:id"
            element={<AddFitezoneCategory />}
          />
          <Route
            path="/fitzone-program/manage/catgory/add-session/:id"
            element={<AddFitzoneSession />}
          />
          <Route
            path="/fitzone-manage/manage/session/:id"
            element={<FitzoneSession />}
          />
          <Route path="/cms-manage" element={<CmsManagement />} />
          <Route path="/faq" element={<Faq />} />
          <Route path="/account-settings" element={<AccountSettings />} />
          <Route path="/notification" element={<PushNotification />} />
          <Route
            path="/data-manage/nutrition-food"
            element={<NutritionFood />}
          />
          <Route
            path="/data-manage/nutrition-food/add-nutrition"
            element={<AddNutrition />}
          />
             <Route path="/data-manage/diet-plan" element={<DietPlan />} />
          <Route path="/data-manage/diet-plan/add-diet" element={<AddDiet />} />
          <Route
            path="/blogs/manage-category"
            element={<ManageBlogsCategory />}
          />
          <Route path="/blogs/manage-blogs" element={<ManageBlogs />} />
          <Route path="/blogs/manage-blogs/add-blogs" element={<AddBlogs />} />
          <Route
            path="/blog/manage-category/add-category"
            element={<AddCategory />}
          />
          <Route />
        </Route>
      </Routes>
    </Router>
  );
}

export default App;
