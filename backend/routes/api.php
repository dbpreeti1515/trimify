<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Admin\FaqsController;
use App\Http\Controllers\Admin\BlogController;
use App\Http\Controllers\Admin\PagesController;
use App\Http\Controllers\Admin\DashboardController;
use App\Http\Controllers\Admin\AdminAuthController;
use App\Http\Controllers\Admin\BlogCategoryController;
use App\Http\Controllers\Admin\NotificationController;
use App\Http\Controllers\Admin\SubAdminAuthController;
use App\Http\Controllers\Admin\ChangePasswordController;
use App\Http\Controllers\Admin\NutritionFoodController;
use App\Http\Controllers\Admin\Fitzone\FitzoneController;
use App\Http\Controllers\Admin\Fitzone\SessionController;
use App\Http\Controllers\Admin\Fitzone\FitzoneIntroController;
use App\Http\Controllers\Admin\Fitzone\WorkOutSessionController;
use App\Http\Controllers\Admin\ManageProgram\DietPlanController;
use App\Http\Controllers\Admin\ManageProgram\ManageProgramController;
use App\Http\Controllers\Admin\ManageProgram\FoodCategoryController;
use App\Http\Controllers\Admin\ManageProgram\ProgramIntroductionController;
use App\Http\Controllers\Admin\ManageProgram\ApprovedNonApprovedController;


/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

// Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
//     return $request->user();
// });

Route::post('/admin/login', [AdminAuthController::class, 'login']);


Route::middleware('auth:admin')->group(function () {
 
    Route::post('/admin/logout', [AdminAuthController::class, 'logout']);

    //Account settings
    Route::post('/admin/change-password', [ChangePasswordController::class, 'updatePassword']);
    Route::post('/admin/update-email', [ChangePasswordController::class, 'sendOtpForEmailUpdate']);
    Route::post('/admin/verify-otp', [ChangePasswordController::class, 'verifyOtpAndUpdateEmail']);

    //subadmin
    Route::post('/admin/add-subadmin', [SubAdminAuthController::class, 'AddSubAdmin']);
    Route::get('/admin/view-subadmin', [SubAdminAuthController::class, 'ViewSubAdmin']);
    Route::patch('/admin/toggle-status/{id}', [SubAdminAuthController::class, 'ToggleStatus']);
    Route::delete('/admin/delete-subadmin/{id}', [SubAdminAuthController::class, 'deleteSubAdmin']);
    Route::put('/admin/update-subadmin', [SubAdminAuthController::class, 'UpdateSubAdmin']);

    //Faq management
    Route::post('/admin/add-faqs', [FaqsController::class, 'AddFaq']);
    Route::put('/admin/update-faqs/{editId}', [FaqsController::class, 'UpdateFaqs']);
    Route::get('/admin/view-faqs', [FaqsController::class, 'ViewFaqs']);
    Route::patch('/admin/toggle-status-faq/{id}', [FaqsController::class, 'ToggleStatus']);
    Route::delete('/admin/delete-faq/{id}', [FaqsController::class, 'deleteFaq']);

    //Notification maanagement
    Route::post('/admin/add-notification', [NotificationController::class, 'AddNotification']);
    Route::get('/admin/get-notification', [NotificationController::class, 'FetchNotification']);

    //Cms management 
    Route::get('/admin/get_pages', [PagesController::class, 'GetPages']);
    Route::put('/admin/update-page-content/{id}', [PagesController::class, 'UpdatePageContent']);
    Route::patch('/admin/toggle-status-cms/{id}', [PagesController::class, 'ToggleStatus']);

    //Blog management[Categories]
    Route::post('/admin/add-blogcategory', [BlogCategoryController::class, 'AddBlogCategory']);
    Route::get('/admin/get-blogcategories', [BlogCategoryController::class, 'GetBlogCategories']);
    Route::patch('/admin/toggle-status-blog-category/{id}', [BlogCategoryController::class, 'ToggleStatus']);
    Route::delete('/admin/delete-blogcategories/{id}', [BlogCategoryController::class, 'DeleteBlogCategories']);
    Route::post('/admin/update-blogcategory/{id}', [BlogCategoryController::class, 'UpdateBlogCategory']);
    Route::get('/admin/blog-category/{id}', [BlogCategoryController::class, 'getBlogCategory']);
    
    //Blog management// 
    Route::get('/admin/get-blogcategoriesdrop', [BlogController::class, 'GetBlogCategories']);
    Route::post('/admin/add-blog', [BlogController::class, 'AddBlog']); // add
    Route::post('/admin/update-blog/{id}', [BlogController::class, 'UpdateBlog']); // update
    Route::get('/admin/view-blog', [BlogController::class, 'ViewBlog']); // show
    Route::delete('/admin/delete-blog/{id}', [BlogController::class, 'Deleteblog']); // delete
    Route::get('/admin/edit-blog-category/{id}', [BlogController::class, 'EditBlogCategory']);
    Route::patch('/admin/toggle-status-blog/{id}', [BlogController::class, 'ToggleStatus']);
    Route::patch('/admin/toggle-publish-private/{id}', [BlogController::class, 'togglePublishPrivate']);

    //Program management
    Route::post('/admin/add-program', [ManageProgramController::class, 'AddProgram']); // add
    Route::post('/admin/update-program/{id}', [ManageProgramController::class, 'UpdateProgram']); //update
    Route::get('/admin/view-programs', [ManageProgramController::class, 'ViewProgram']); // show
    Route::delete('/admin/delete-program/{id}', [ManageProgramController::class, 'DeleteProgram']); // delete
    Route::patch('/admin/toggle-status-program/{id}', [ManageProgramController::class, 'ToggleStatus']);
    Route::get('/admin/edit-program/{id}', [ManageProgramController::class, 'EditProgram']);
     
    //program introduction
    Route::get('/admin/program-intro/{id}', [ProgramIntroductionController::class, 'getIntro']);
    Route::post('/admin/program-intro', [ProgramIntroductionController::class, 'saveIntro']);


    //aprroved-nonapproved food ->Categories
    Route::get('/admin/get-foodcategoriesdrop', [FoodCategoryController::class, 'GetFoodCategory']); 
    Route::post('/admin/add-foodcategory', [FoodCategoryController::class, 'AddCategory']); 
    Route::post('/admin/update-foodcategory/{editId}', [FoodCategoryController::class, 'UpdateCategory']); 
    Route::delete('/admin/delete-foodcategory/{id}', [FoodCategoryController::class, 'DeleteFoodCategory']);

    //aprroved-nonapproved food
    Route::post('/admin/add-food', [ApprovedNonApprovedController::class, 'AddFood']); 
    Route::post('/admin/update-food/{id}', [ApprovedNonApprovedController::class, 'UpdateFood']); 
    Route::get('/admin/get-food/{program_id}', [ApprovedNonApprovedController::class, 'GetFood']); 


    // diet plan
    Route::get('/admin/get-dietmeal/{program_id}', [DietPlanController::class, 'GetDietMeal']); 
    Route::post('/admin/add-dietmeal', [DietPlanController::class, 'AddDietMeal']); 
    Route::post('/admin/update-dietmeal/{id}', [DietPlanController::class, 'UpdateDietMeal']); 
    Route::delete('/admin/delete-dietmeal/{id}', [DietPlanController::class, 'DeleteDietMeal']);

    //fitzone management
    Route::get('/admin/view-fitzone', [FitzoneController::class, 'ViewFitzone']);
    Route::post('/admin/add-fitzone', [FitzoneController::class, 'AddFitzone']); 
    Route::post('/admin/update-fitzone/{id}', [FitzoneController::class, 'UpdateFitzone']); 
    Route::patch('/admin/toggle-status-fitzone/{id}', [FitzoneController::class, 'ToggleStatus']);
    Route::delete('/admin/delete-fitzone/{id}', [FitzoneController::class, 'DeleteFitzone']);

    //fitzone introduction
    Route::get('/admin/fitzone-intro/{id}', [FitzoneIntroController::class, 'GetFitzone']);
    Route::post('/admin/fitzone-intro', [FitzoneIntroController::class, 'SaveFitzone']);

    //fitzone work out session categories
    Route::get('/admin/fitzone-workoutcat/{id}', [WorkOutSessionController::class, 'GetWorkOutCat']);
    Route::patch('/admin/toggle-status-worksession/{id}', [WorkOutSessionController::class, 'ToggleStatus']);
    Route::delete('/admin/delete-worksession/{id}', [WorkOutSessionController::class, 'DeleteFitzoneworksession']);
    Route::post('/admin/add-workoutcat', [WorkOutSessionController::class, 'AddWorkOutCat']);
    Route::post('/admin/update-workoutcat/{id}', [WorkOutSessionController::class, 'UpdateWorkOutCat']);

    //Session management
    Route::get('/admin/fitzone-session/{id}', [SessionController::class, 'FitzoneSession']);
    Route::post('/admin/add-fitzonesession', [SessionController::class, 'AddFitzoneSession']);
    Route::post('/admin/update-fitzonesession/{id}', [SessionController::class, 'UpdateFitzoneSession']);
    Route::patch('/admin/toggle-status-fitzonesession/{id}', [SessionController::class, 'ToggleStatus']);
    Route::get('/admin/fitzone-workoutsession', [SessionController::class, 'Getworkoutsession']);

    //dashboard management 
    Route::get('/admin/dashboard', [DashboardController::class, 'Dashboard']);
    Route::get('/admin/blog', [DashboardController::class, 'Blog']);
    Route::get('/admin/manageprogram', [DashboardController::class, 'ManageProgram']);
    Route::get('/admin/fitzonesession', [DashboardController::class, 'FitzoneSession']);

    //Nutrition
    
    Route::get('/admin/nutrition', [NutritionFoodController::class, 'Nutrition']);
    Route::post('/admin/add-nutrition', [NutritionFoodController::class, 'AddNutrition']);
    Route::patch('/admin/toggle-status-nutrition/{id}', [NutritionFoodController::class, 'ToggleStatus']);
    Route::post('/admin/upload-nutrition', [NutritionFoodController::class, 'UploadNutrition']);
});

// Route::middleware('auth:api')->post('/admin/change-password', [ChangePasswordController::class, 'updatePassword']);
