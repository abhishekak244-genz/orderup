using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace neworder
{
    public partial class Admin : System.Web.UI.Page
    {
        string constr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            // --- IMPORTANT: Enforce Admin Login ---
            if (Session["IsAdminLoggedIn"] == null || !(bool)Session["IsAdminLoggedIn"])
            {
                Response.Redirect("AdminLogin.aspx"); // Redirect to login page if not authenticated
            }
            // --- End Login Enforcement ---

            if (!IsPostBack)
            {
                // Set initial active panel and load its data
                Session["ActiveAdminPanel"] = "Dishes"; // Default to Dishes panel
                SetPanelVisibility();
                LoadDishes();
                PopulateDishDropdowns(); // Populate dropdowns for dish form
                LoadHotels(); // Load hotels for hotel management
                LoadCategories(); // Load categories for category management
                // Removed LoadOrders();
            }
        }

        // --- Logout Functionality ---
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();    // Clears all session variables
            Session.Abandon();  // Ends the current session
            Response.Redirect("AdminLogin.aspx"); // Redirect to the login page
        }

        // --- Panel Visibility Management ---
        protected void btnShowSection_Click(object sender, EventArgs e)
        {
            Button clickedButton = (Button)sender;
            Session["ActiveAdminPanel"] = clickedButton.CommandArgument.ToString();
            SetPanelVisibility();

            // Reload data for the newly active panel
            switch (Session["ActiveAdminPanel"].ToString())
            {
                case "Dishes":
                    LoadDishes();
                    PopulateDishDropdowns();
                    break;
                case "Hotels":
                    LoadHotels();
                    break;
                case "Categories":
                    LoadCategories();
                    break;
                    // Removed "Orders" case
            }
            lblDishMessage.Text = ""; // Clear messages when switching sections
            lblHotelMessage.Text = "";
            lblCategoryMessage.Text = ""; // Clear category message
            // Removed lblOrderMessage.Text = "";
        }

        private void SetPanelVisibility()
        {
            pnlDishes.Visible = false;
            pnlHotels.Visible = false;
            pnlCategories.Visible = false; // New category panel
            // Removed pnlOrders.Visible = false;

            // Reset active button styles
            btnShowDishes.CssClass = "nav-button";
            btnShowHotels.CssClass = "nav-button";
            btnShowCategories.CssClass = "nav-button"; // New category button
            // Removed btnShowOrders.CssClass = "nav-button";

            switch (Session["ActiveAdminPanel"].ToString())
            {
                case "Dishes":
                    pnlDishes.Visible = true;
                    btnShowDishes.CssClass += " active";
                    break;
                case "Hotels":
                    pnlHotels.Visible = true;
                    btnShowHotels.CssClass += " active";
                    break;
                case "Categories":
                    pnlCategories.Visible = true;
                    btnShowCategories.CssClass += " active";
                    break;
                    // Removed "Orders" case
            }
        }

        // --- Helper Methods for Dropdowns ---
        private void PopulateDishDropdowns()
        {
            // Populate Category Dropdown
            ddlDishCategory.Items.Clear();
            ddlDishCategory.Items.Add(new ListItem("-- Select Category --", ""));
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT category_id, category_name FROM Category_details";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    ddlDishCategory.Items.Add(new ListItem(reader["category_name"].ToString(), reader["category_id"].ToString()));
                }
                reader.Close();
            }

            // Populate Hotel Dropdown
            ddlDishHotel.Items.Clear();
            ddlDishHotel.Items.Add(new ListItem("-- Select Hotel --", ""));
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT hotel_id, hotel_name FROM Hotel_details";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    ddlDishHotel.Items.Add(new ListItem(reader["hotel_name"].ToString(), reader["hotel_id"].ToString()));
                }
                reader.Close();
            }
        }

        // --- Dish Management ---
        private void LoadDishes()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = @"SELECT
                                        d.dish_id AS DishId,
                                        d.dish_name AS DishName,
                                        d.price AS Price,
                                        c.category_name AS CategoryName,
                                        h.hotel_name AS HotelName,
                                        d.category_id AS CategoryId, -- Include for dropdown selection
                                        d.hotel_id AS HotelId        -- Include for dropdown selection
                                FROM
                                        dish_details d
                                INNER JOIN
                                        Category_details c ON d.category_id = c.category_id
                                INNER JOIN
                                        Hotel_details h ON d.hotel_id = h.hotel_id";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDishes.DataSource = dt;
                gvDishes.DataBind();
            }
        }

        protected void btnAddDish_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = @"INSERT INTO dish_details (dish_name, price, category_id, hotel_id)
                                           VALUES (@DishName, @Price, @CategoryId, @HotelId)";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@DishName", txtDishName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtDishPrice.Text.Trim()));
                    cmd.Parameters.AddWithValue("@CategoryId", Convert.ToInt32(ddlDishCategory.SelectedValue));
                    cmd.Parameters.AddWithValue("@HotelId", Convert.ToInt32(ddlDishHotel.SelectedValue));
                    con.Open();
                    cmd.ExecuteNonQuery();
                    lblDishMessage.Text = "Dish added successfully!";
                    lblDishMessage.ForeColor = Color.Green;
                    ClearDishForm();
                    LoadDishes();
                }
            }
            catch (Exception ex)
            {
                lblDishMessage.Text = "Error adding dish: " + ex.Message;
                lblDishMessage.ForeColor = Color.Red;
            }
        }

        protected void gvDishes_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvDishes.EditIndex = e.NewEditIndex; // This is not for inline editing, but for selecting a row to populate form
            LoadDishes(); // Rebind grid to show selected row (if using EditIndex for visual feedback)

            // Get the selected row's data key (DishId)
            string dishId = gvDishes.DataKeys[e.NewEditIndex].Value.ToString();

            // Populate the form fields with the selected dish's data
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = @"SELECT dish_id, dish_name, price, category_id, hotel_id
                                     FROM dish_details WHERE dish_id = @DishId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@DishId", dishId);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    txtDishId.Text = reader["dish_id"].ToString();
                    txtDishName.Text = reader["dish_name"].ToString();
                    txtDishPrice.Text = reader["price"].ToString();
                    ddlDishCategory.SelectedValue = reader["category_id"].ToString();
                    ddlDishHotel.SelectedValue = reader["hotel_id"].ToString();
                }
                reader.Close();
            }
            lblDishMessage.Text = "Dish details loaded for editing.";
            lblDishMessage.ForeColor = Color.Blue;
        }

        protected void btnUpdateDish_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtDishId.Text))
                {
                    lblDishMessage.Text = "Please select a dish to update by clicking 'Edit' in the grid or entering a Dish ID.";
                    lblDishMessage.ForeColor = Color.Orange;
                    return;
                }

                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = @"UPDATE dish_details SET
                                           dish_name = @DishName,
                                           price = @Price,
                                           category_id = @CategoryId,
                                           hotel_id = @HotelId
                                           WHERE dish_id = @DishId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@DishName", txtDishName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtDishPrice.Text.Trim()));
                    cmd.Parameters.AddWithValue("@CategoryId", Convert.ToInt32(ddlDishCategory.SelectedValue));
                    cmd.Parameters.AddWithValue("@HotelId", Convert.ToInt32(ddlDishHotel.SelectedValue));
                    cmd.Parameters.AddWithValue("@DishId", Convert.ToInt32(txtDishId.Text.Trim()));
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblDishMessage.Text = "Dish updated successfully!";
                        lblDishMessage.ForeColor = Color.Green;
                        ClearDishForm();
                        LoadDishes();
                    }
                    else
                    {
                        lblDishMessage.Text = "Dish not found or no changes made.";
                        lblDishMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (Exception ex)
            {
                lblDishMessage.Text = "Error updating dish: " + ex.Message;
                lblDishMessage.ForeColor = Color.Red;
            }
        }

        protected void gvDishes_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string dishId = gvDishes.DataKeys[e.RowIndex].Value.ToString();
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "DELETE FROM dish_details WHERE dish_id = @DishId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@DishId", dishId);
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblDishMessage.Text = "Dish deleted successfully!";
                        lblDishMessage.ForeColor = Color.Green;
                        ClearDishForm();
                        LoadDishes();
                    }
                    else
                    {
                        lblDishMessage.Text = "Dish not found.";
                        lblDishMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (Exception ex)
            {
                lblDishMessage.Text = "Error deleting dish: " + ex.Message;
                lblDishMessage.ForeColor = Color.Red;
            }
        }

        protected void btnDeleteDish_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtDishId.Text))
                {
                    lblDishMessage.Text = "Please enter a Dish ID to delete.";
                    lblDishMessage.ForeColor = Color.Orange;
                    return;
                }
                string dishId = txtDishId.Text.Trim();
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "DELETE FROM dish_details WHERE dish_id = @DishId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@DishId", Convert.ToInt32(dishId));
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblDishMessage.Text = "Dish deleted successfully!";
                        lblDishMessage.ForeColor = Color.Green;
                        ClearDishForm();
                        LoadDishes();
                    }
                    else
                    {
                        lblDishMessage.Text = "Dish not found.";
                        lblDishMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (FormatException)
            {
                lblDishMessage.Text = "Invalid Dish ID format. Please enter a number.";
                lblDishMessage.ForeColor = Color.Red;
            }
            catch (Exception ex)
            {
                lblDishMessage.Text = "Error deleting dish: " + ex.Message;
                lblDishMessage.ForeColor = Color.Red;
            }
        }

        protected void btnClearDishForm_Click(object sender, EventArgs e)
        {
            ClearDishForm();
            lblDishMessage.Text = "";
        }

        private void ClearDishForm()
        {
            txtDishId.Text = "";
            txtDishName.Text = "";
            txtDishPrice.Text = "";
            ddlDishCategory.SelectedIndex = 0;
            ddlDishHotel.SelectedIndex = 0;
            gvDishes.EditIndex = -1; // Reset edit index
        }

        // --- Hotel Management ---
        private void LoadHotels()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT hotel_id AS HotelId, hotel_name AS HotelName, hotel_place AS HotelPlace FROM Hotel_details";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvHotels.DataSource = dt;
                gvHotels.DataBind();
            }
        }

        protected void btnAddHotel_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = @"INSERT INTO Hotel_details (hotel_name, hotel_place)
                                           VALUES (@HotelName, @HotelPlace)";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@HotelName", txtHotelName.Text.Trim());
                    cmd.Parameters.AddWithValue("@HotelPlace", txtHotelPlace.Text.Trim());
                    con.Open();
                    cmd.ExecuteNonQuery();
                    lblHotelMessage.Text = "Hotel added successfully!";
                    lblHotelMessage.ForeColor = Color.Green;
                    ClearHotelForm();
                    LoadHotels();
                    PopulateDishDropdowns(); // Update dish dropdowns as hotels changed
                }
            }
            catch (Exception ex)
            {
                lblHotelMessage.Text = "Error adding hotel: " + ex.Message;
                lblHotelMessage.ForeColor = Color.Red;
            }
        }

        protected void gvHotels_RowEditing(object sender, GridViewEditEventArgs e)
        {
            LoadHotels();
            string hotelId = gvHotels.DataKeys[e.NewEditIndex].Value.ToString();

            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT hotel_id, hotel_name, hotel_place FROM Hotel_details WHERE hotel_id = @HotelId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@HotelId", hotelId);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    txtHotelId.Text = reader["hotel_id"].ToString();
                    txtHotelName.Text = reader["hotel_name"].ToString();
                    txtHotelPlace.Text = reader["hotel_place"].ToString();
                }
                reader.Close();
            }
            lblHotelMessage.Text = "Hotel details loaded for editing.";
            lblHotelMessage.ForeColor = Color.Blue;
        }

        protected void btnUpdateHotel_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtHotelId.Text))
                {
                    lblHotelMessage.Text = "Please select a hotel to update by clicking 'Edit' in the grid or entering a Hotel ID.";
                    lblHotelMessage.ForeColor = Color.Orange;
                    return;
                }

                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = @"UPDATE Hotel_details SET
                                           hotel_name = @HotelName,
                                           hotel_place = @HotelPlace
                                           WHERE hotel_id = @HotelId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@HotelName", txtHotelName.Text.Trim());
                    cmd.Parameters.AddWithValue("@HotelPlace", txtHotelPlace.Text.Trim());
                    cmd.Parameters.AddWithValue("@HotelId", Convert.ToInt32(txtHotelId.Text.Trim()));
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblHotelMessage.Text = "Hotel updated successfully!";
                        lblHotelMessage.ForeColor = Color.Green;
                        ClearHotelForm();
                        LoadHotels();
                        PopulateDishDropdowns(); // Update dish dropdowns as hotels changed
                    }
                    else
                    {
                        lblHotelMessage.Text = "Hotel not found or no changes made.";
                        lblHotelMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (Exception ex)
            {
                lblHotelMessage.Text = "Error updating hotel: " + ex.Message;
                lblHotelMessage.ForeColor = Color.Red;
            }
        }

        protected void gvHotels_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string hotelId = gvHotels.DataKeys[e.RowIndex].Value.ToString();
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "DELETE FROM Hotel_details WHERE hotel_id = @HotelId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@HotelId", hotelId);
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblHotelMessage.Text = "Hotel deleted successfully!";
                        lblHotelMessage.ForeColor = Color.Green;
                        ClearHotelForm();
                        LoadHotels();
                        PopulateDishDropdowns(); // Update dish dropdowns as hotels changed
                    }
                    else
                    {
                        lblHotelMessage.Text = "Hotel not found.";
                        lblHotelMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (Exception ex)
            {
                lblHotelMessage.Text = "Error deleting hotel: " + ex.Message;
                lblHotelMessage.ForeColor = Color.Red;
            }
        }

        protected void btnDeleteHotel_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtHotelId.Text))
                {
                    lblHotelMessage.Text = "Please enter a Hotel ID to delete.";
                    lblHotelMessage.ForeColor = Color.Orange;
                    return;
                }
                string hotelId = txtHotelId.Text.Trim();
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "DELETE FROM Hotel_details WHERE hotel_id = @HotelId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@HotelId", Convert.ToInt32(hotelId));
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblHotelMessage.Text = "Hotel deleted successfully!";
                        lblHotelMessage.ForeColor = Color.Green;
                        ClearHotelForm();
                        LoadHotels();
                        PopulateDishDropdowns();
                    }
                    else
                    {
                        lblHotelMessage.Text = "Hotel not found.";
                        lblHotelMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (FormatException)
            {
                lblHotelMessage.Text = "Invalid Hotel ID format. Please enter a number.";
                lblHotelMessage.ForeColor = Color.Red;
            }
            catch (Exception ex)
            {
                lblHotelMessage.Text = "Error deleting hotel: " + ex.Message;
                lblHotelMessage.ForeColor = Color.Red;
            }
        }

        protected void btnClearHotelForm_Click(object sender, EventArgs e)
        {
            ClearHotelForm();
            lblHotelMessage.Text = "";
        }

        private void ClearHotelForm()
        {
            txtHotelId.Text = "";
            txtHotelName.Text = "";
            txtHotelPlace.Text = "";
            gvHotels.EditIndex = -1;
        }

        // --- Category Management (New Section) ---
        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT category_id AS CategoryId, category_name AS CategoryName FROM Category_details";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvCategories.DataSource = dt;
                gvCategories.DataBind();
            }
        }

        protected void btnAddCategory_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = @"INSERT INTO Category_details (category_name)
                                           VALUES (@CategoryName)";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@CategoryName", txtCategoryName.Text.Trim());
                    con.Open();
                    cmd.ExecuteNonQuery();
                    lblCategoryMessage.Text = "Category added successfully!";
                    lblCategoryMessage.ForeColor = Color.Green;
                    ClearCategoryForm();
                    LoadCategories();
                    PopulateDishDropdowns(); // Update dish dropdowns as categories changed
                }
            }
            catch (Exception ex)
            {
                lblCategoryMessage.Text = "Error adding category: " + ex.Message;
                lblCategoryMessage.ForeColor = Color.Red;
            }
        }

        protected void gvCategories_RowEditing(object sender, GridViewEditEventArgs e)
        {
            LoadCategories();
            string categoryId = gvCategories.DataKeys[e.NewEditIndex].Value.ToString();

            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT category_id, category_name FROM Category_details WHERE category_id = @CategoryId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CategoryId", categoryId);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    txtCategoryId.Text = reader["category_id"].ToString();
                    txtCategoryName.Text = reader["category_name"].ToString();
                }
                reader.Close();
            }
            lblCategoryMessage.Text = "Category details loaded for editing.";
            lblCategoryMessage.ForeColor = Color.Blue;
        }

        protected void btnUpdateCategory_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtCategoryId.Text))
                {
                    lblCategoryMessage.Text = "Please select a category to update by clicking 'Edit' in the grid or entering a Category ID.";
                    lblCategoryMessage.ForeColor = Color.Orange;
                    return;
                }

                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = @"UPDATE Category_details SET
                                           category_name = @CategoryName
                                           WHERE category_id = @CategoryId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@CategoryName", txtCategoryName.Text.Trim());
                    cmd.Parameters.AddWithValue("@CategoryId", Convert.ToInt32(txtCategoryId.Text.Trim()));
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblCategoryMessage.Text = "Category updated successfully!";
                        lblCategoryMessage.ForeColor = Color.Green;
                        ClearCategoryForm();
                        LoadCategories();
                        PopulateDishDropdowns(); // Update dish dropdowns as categories changed
                    }
                    else
                    {
                        lblCategoryMessage.Text = "Category not found or no changes made.";
                        lblCategoryMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (Exception ex)
            {
                lblCategoryMessage.Text = "Error updating category: " + ex.Message;
                lblCategoryMessage.ForeColor = Color.Red;
            }
        }

        protected void gvCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string categoryId = gvCategories.DataKeys[e.RowIndex].Value.ToString();
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "DELETE FROM Category_details WHERE category_id = @CategoryId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@CategoryId", categoryId);
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblCategoryMessage.Text = "Category deleted successfully!";
                        lblCategoryMessage.ForeColor = Color.Green;
                        ClearCategoryForm();
                        LoadCategories();
                        PopulateDishDropdowns(); // Update dish dropdowns as categories changed
                    }
                    else
                    {
                        lblCategoryMessage.Text = "Category not found.";
                        lblCategoryMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (Exception ex)
            {
                lblCategoryMessage.Text = "Error deleting category: " + ex.Message;
                lblCategoryMessage.ForeColor = Color.Red;
            }
        }

        protected void btnDeleteCategory_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtCategoryId.Text))
                {
                    lblCategoryMessage.Text = "Please enter a Category ID to delete.";
                    lblCategoryMessage.ForeColor = Color.Orange;
                    return;
                }
                string categoryId = txtCategoryId.Text.Trim();
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "DELETE FROM Category_details WHERE category_id = @CategoryId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@CategoryId", Convert.ToInt32(categoryId));
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        lblCategoryMessage.Text = "Category deleted successfully!";
                        lblCategoryMessage.ForeColor = Color.Green;
                        ClearCategoryForm();
                        LoadCategories();
                        PopulateDishDropdowns();
                    }
                    else
                    {
                        lblCategoryMessage.Text = "Category not found.";
                        lblCategoryMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (FormatException)
            {
                lblCategoryMessage.Text = "Invalid Category ID format. Please enter a number.";
                lblCategoryMessage.ForeColor = Color.Red;
            }
            catch (Exception ex)
            {
                lblCategoryMessage.Text = "Error deleting category: " + ex.Message;
                lblCategoryMessage.ForeColor = Color.Red;
            }
        }

        protected void btnClearCategoryForm_Click(object sender, EventArgs e)
        {
            ClearCategoryForm();
            lblCategoryMessage.Text = "";
        }

        private void ClearCategoryForm()
        {
            txtCategoryId.Text = "";
            txtCategoryName.Text = "";
            gvCategories.EditIndex = -1;
        }

    }
}
