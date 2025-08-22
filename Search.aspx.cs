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
    public partial class Search : System.Web.UI.Page
    {
        string constr = @"Data Source=ABHISHEK;Initial Catalog=Order1707;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DropDownList1.Items.Clear();
                DropDownList1.Items.Add("--SELECT--");
                DropDownList1.Items.Add("Hotel Name");
                DropDownList1.Items.Add("Category");
                DropDownList1.Items.Add("Dish Name");
                // Initially hide the checkout link
                hlProceedToCheckout.Visible = false;
            }
            // On every postback, check if cart has items to decide link visibility
            CheckCartAndSetCheckoutLinkVisibility();
        }

        protected void btnsearch_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = @"SELECT
                                d.dish_id AS DishId , d.dish_name AS DishName, d.price as DishPrice,
                                c.category_name AS Category,
                                h.hotel_name AS HotelName,
                                h.hotel_place AS Place
                               FROM dish_details d
                               INNER JOIN Category_details c ON d.category_id = c.category_id
                               INNER JOIN Hotel_details h ON d.hotel_id = h.hotel_id
                               WHERE 1=1";

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                // Add conditions based on dropdown selection
                if (DropDownList1.SelectedValue == "Category")
                {
                    query += " AND c.category_name = @value";
                    cmd.Parameters.AddWithValue("@value", DropDownList2.SelectedValue);
                    lblHeading.Text = "Dishes in this category: " + DropDownList2.SelectedValue;
                }
                else if (DropDownList1.SelectedValue == "Hotel Name")
                {
                    query += " AND h.hotel_name = @value";
                    cmd.Parameters.AddWithValue("@value", DropDownList2.SelectedValue);
                    lblHeading.Text = "Dishes in Hotel: " + DropDownList2.SelectedValue;
                }
                else if (DropDownList1.SelectedValue == "Dish Name")
                {
                    query += " AND d.dish_name = @value";
                    cmd.Parameters.AddWithValue("@value", DropDownList2.SelectedValue);
                    lblHeading.Text = "Details of Dish: " + DropDownList2.SelectedValue;
                }

                cmd.CommandText = query;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            // After search, also check cart for link visibility
            CheckCartAndSetCheckoutLinkVisibility();
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            string connString = @"Data Source=ABHISHEK;Initial Catalog=Order1707;persist security info=False;integrated security=SSPI;";
            using (SqlConnection con = new SqlConnection(connString))
            {
                string selectedValue = DropDownList1.SelectedValue;
                DropDownList2.Items.Clear();

                string s = string.Empty;
                if (selectedValue == "Hotel Name")
                {
                    DropDownList2.Items.Add("--SELECT HOTEL --");
                    s = "SELECT hotel_name FROM hotel_details";
                }
                else if (selectedValue == "Category")
                {
                    DropDownList2.Items.Add("--SELECT CATEGORY--");
                    s = "SELECT category_name FROM category_details";
                }
                else if (selectedValue == "Dish Name")
                {
                    DropDownList2.Items.Add("--SELECT DISH--");
                    s = "SELECT DISTINCT dish_name FROM dish_details";
                }

                if (!string.IsNullOrEmpty(s))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand(s, con);
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        if (selectedValue == "Hotel Name")
                        {
                            DropDownList2.Items.Add(new ListItem(reader["hotel_name"].ToString()));
                        }
                        else if (selectedValue == "Category")
                        {
                            DropDownList2.Items.Add(new ListItem(reader["category_name"].ToString()));
                        }
                        else if (selectedValue == "Dish Name")
                        {
                            DropDownList2.Items.Add(new ListItem(reader["dish_name"].ToString()));
                        }
                    }
                }
            }
            // After dropdown change, also check cart for link visibility
            CheckCartAndSetCheckoutLinkVisibility();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                string dishId = e.CommandArgument.ToString();
                string sessionId = HttpContext.Current.Session.SessionID;
                Session["sessionID"] = sessionId;
                string dishName = string.Empty;
                decimal dishPrice = 0.00m;

                using (SqlConnection con = new SqlConnection(constr))
                {
                    string getDishDetailsQuery = "SELECT dish_name, price FROM dish_details WHERE dish_id = @DishId";
                    SqlCommand cmd = new SqlCommand(getDishDetailsQuery, con);
                    cmd.Parameters.AddWithValue("@DishId", dishId);

                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        dishName = reader["dish_name"].ToString();
                        dishPrice = Convert.ToDecimal(reader["price"]);
                    }
                    reader.Close();
                }

                if (string.IsNullOrEmpty(dishName))
                {
                    lblCartMessage.Text = "Error: Dish not found!";
                    lblCartMessage.ForeColor = Color.Red;
                    hlProceedToCheckout.Visible = false; // Ensure link is hidden on error
                    return;
                }

                using (SqlConnection con = new SqlConnection(constr))
                {
                    string checkCartQuery = "SELECT Quantity, CartItemId FROM CartItems WHERE SessionId = @SessionId AND DishId = @DishId";
                    SqlCommand checkCmd = new SqlCommand(checkCartQuery, con);
                    checkCmd.Parameters.AddWithValue("@SessionId", sessionId);
                    checkCmd.Parameters.AddWithValue("@DishId", dishId);

                    con.Open();
                    SqlDataReader reader = checkCmd.ExecuteReader();

                    if (reader.Read())
                    {
                        int currentQuantity = Convert.ToInt32(reader["Quantity"]);
                        int cartItemIdToUpdate = Convert.ToInt32(reader["CartItemId"]);
                        reader.Close();

                        int newQuantity = currentQuantity + 1;
                        string updateCartQuery = "UPDATE CartItems SET Quantity = @Quantity WHERE CartItemId = @CartItemId";
                        SqlCommand updateCmd = new SqlCommand(updateCartQuery, con);
                        updateCmd.Parameters.AddWithValue("@Quantity", newQuantity);
                        updateCmd.Parameters.AddWithValue("@CartItemId", cartItemIdToUpdate);
                        updateCmd.ExecuteNonQuery();

                        lblCartMessage.Text = $"Quantity for {dishName} in cart updated to {newQuantity}!";
                        lblCartMessage.ForeColor = Color.Blue;
                    }
                    else
                    {
                        reader.Close();

                        // >>> ADD A BREAKPOINT ON THE NEXT LINE <<<

                        string insertCartQuery = @"INSERT INTO CartItems (SessionId, DishId, DishName, DishPrice, Quantity)
                             VALUES (@SessionId, @DishId, @DishName, @DishPrice, @Quantity)";

                        SqlCommand insertCmd = new SqlCommand(insertCartQuery, con);
                        // >>> ADD ANOTHER BREAKPOINT ON THE NEXT LINE <<<

                        insertCmd.Parameters.AddWithValue("@SessionId", sessionId); // <-- Get this sessionId
                        insertCmd.Parameters.AddWithValue("@DishId", dishId);
                        insertCmd.Parameters.AddWithValue("@DishName", dishName);
                        insertCmd.Parameters.AddWithValue("@DishPrice", dishPrice);
                        insertCmd.Parameters.AddWithValue("@Quantity", 1);

                        insertCmd.ExecuteNonQuery();

                        lblCartMessage.Text = $"{dishName} added to cart!";
                        lblCartMessage.ForeColor = Color.Green;
                    }
                }
                // After adding/updating an item, make the checkout link visible
                hlProceedToCheckout.Visible = true;
            }
        }

        // Helper method to check if the cart has items and set link visibility
        private void CheckCartAndSetCheckoutLinkVisibility()
        {
            string sessionId = HttpContext.Current.Session.SessionID;
            using (SqlConnection con = new SqlConnection(constr))
            {
                string checkCartCountQuery = "SELECT COUNT(*) FROM CartItems WHERE SessionId = @SessionId";
                SqlCommand cmd = new SqlCommand(checkCartCountQuery, con);
                cmd.Parameters.AddWithValue("@SessionId", sessionId);
                con.Open();
                int itemCount = (int)cmd.ExecuteScalar();

                hlProceedToCheckout.Visible = (itemCount > 0);
            }
        }

        // New Logout button click handler for customers
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear the customer's session (e.g., their cart)
            Session.Clear();
            Session.Abandon();

            // Redirect to a home page or login page for customers
            Response.Redirect("Default.aspx"); // Assuming Home.aspx is your customer's main landing page
        }
    }
}


