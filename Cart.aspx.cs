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
    public partial class Cart : System.Web.UI.Page
    {
        // Connection string to your database
        string constr = @"Data Source=ABHISHEK;Initial Catalog=Order1707;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // The fix is here: only load data on the initial page load, not on postbacks
            if (!IsPostBack)
            {
                LoadCartItems();
            }
        }

        // Method to load cart items from the database and bind to GridView
        private void LoadCartItems()
        {
            string sessionId = (string)Session["sessionID"];
            System.Diagnostics.Debug.WriteLine("Current Session ID: " + sessionId);

            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = @"SELECT
                                     CartItemId,
                                     DishId,
                                     DishName,
                                     DishPrice,
                                     Quantity,
                                     (DishPrice * Quantity) AS Subtotal
                                 FROM
                                     CartItems
                                 WHERE
                                     SessionId = @SessionId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@SessionId", sessionId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    gvCartItems.DataSource = dt;
                    gvCartItems.DataBind();
                    CalculateGrandTotal(dt);
                    lblEmptyCartMessage.Visible = false;
                    btnConfirmOrder.Enabled = true;
                    pnlDeliveryDetails.Visible = true;
                }
                else
                {
                    gvCartItems.DataSource = null;
                    gvCartItems.DataBind();
                    lblGrandTotal.Text = "0.00";
                    lblEmptyCartMessage.Visible = true;
                    btnConfirmOrder.Enabled = false;
                    pnlDeliveryDetails.Visible = false;
                }
            }
        }

        private void CalculateGrandTotal(DataTable dt)
        {
            decimal grandTotal = 0.00m;
            foreach (DataRow row in dt.Rows)
            {
                grandTotal += Convert.ToDecimal(row["Subtotal"]);
            }
            lblGrandTotal.Text = grandTotal.ToString("C");
        }

        protected void gvCartItems_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int cartItemId = Convert.ToInt32(e.CommandArgument);
            string sessionId = HttpContext.Current.Session.SessionID;

            using (SqlConnection con = new SqlConnection(constr))
            {
                con.Open();

                if (e.CommandName == "DeleteItem")
                {
                    string deleteQuery = "DELETE FROM CartItems WHERE CartItemId = @CartItemId AND SessionId = @SessionId";
                    SqlCommand cmd = new SqlCommand(deleteQuery, con);
                    cmd.Parameters.AddWithValue("@CartItemId", cartItemId);
                    cmd.Parameters.AddWithValue("@SessionId", sessionId);
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        lblCartMessage.Text = "Item removed from cart successfully!";
                        lblCartMessage.ForeColor = Color.Green;
                    }
                    else
                    {
                        lblCartMessage.Text = "Could not remove item from cart.";
                        lblCartMessage.ForeColor = Color.Red;
                    }
                }
                else if (e.CommandName == "ReduceQuantity")
                {
                    string getQuantityQuery = "SELECT Quantity FROM CartItems WHERE CartItemId = @CartItemId AND SessionId = @SessionId";
                    SqlCommand getQtyCmd = new SqlCommand(getQuantityQuery, con);
                    getQtyCmd.Parameters.AddWithValue("@CartItemId", cartItemId);
                    getQtyCmd.Parameters.AddWithValue("@SessionId", sessionId);

                    object currentQtyObj = getQtyCmd.ExecuteScalar();
                    if (currentQtyObj != null)
                    {
                        int currentQuantity = Convert.ToInt32(currentQtyObj);
                        if (currentQuantity > 1)
                        {
                            string updateQuantityQuery = "UPDATE CartItems SET Quantity = Quantity - 1 WHERE CartItemId = @CartItemId AND SessionId = @SessionId";
                            SqlCommand updateQtyCmd = new SqlCommand(updateQuantityQuery, con);
                            updateQtyCmd.Parameters.AddWithValue("@CartItemId", cartItemId);
                            updateQtyCmd.Parameters.AddWithValue("@SessionId", sessionId);
                            updateQtyCmd.ExecuteNonQuery();
                            lblCartMessage.Text = "Quantity reduced by one.";
                            lblCartMessage.ForeColor = Color.Blue;
                        }
                        else
                        {
                            string deleteQuery = "DELETE FROM CartItems WHERE CartItemId = @CartItemId AND SessionId = @SessionId";
                            SqlCommand deleteCmd = new SqlCommand(deleteQuery, con);
                            deleteCmd.Parameters.AddWithValue("@CartItemId", cartItemId);
                            deleteCmd.Parameters.AddWithValue("@SessionId", sessionId);
                            deleteCmd.ExecuteNonQuery();
                            lblCartMessage.Text = "Item removed from cart (quantity was 1).";
                            lblCartMessage.ForeColor = Color.Orange;
                        }
                    }
                    else
                    {
                        lblCartMessage.Text = "Item not found in cart.";
                        lblCartMessage.ForeColor = Color.Red;
                    }
                }
                else if (e.CommandName == "IncreaseQuantity")
                {
                    string updateQuantityQuery = "UPDATE CartItems SET Quantity = Quantity + 1 WHERE CartItemId = @CartItemId AND SessionId = @SessionId";
                    SqlCommand updateQtyCmd = new SqlCommand(updateQuantityQuery, con);
                    updateQtyCmd.Parameters.AddWithValue("@CartItemId", cartItemId);
                    updateQtyCmd.Parameters.AddWithValue("@SessionId", sessionId);
                    int rowsAffected = updateQtyCmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        lblCartMessage.Text = "Quantity increased by one.";
                        lblCartMessage.ForeColor = Color.DarkCyan;
                    }
                    else
                    {
                        lblCartMessage.Text = "Could not increase item quantity.";
                        lblCartMessage.ForeColor = Color.Red;
                    }
                }
            }
            // After any action, reload the cart items to reflect changes
            LoadCartItems();
        }

        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                lblCartMessage.Text = "Please fill in all required delivery details correctly.";
                lblCartMessage.ForeColor = Color.Red;
                return;
            }

            string sessionId = HttpContext.Current.Session.SessionID;
            DataTable cartItems = new DataTable();
            decimal grandTotal = 0.00m;

            using (SqlConnection con = new SqlConnection(constr))
            {
                string getCartItemsQuery = @"SELECT
                                                 CartItemId, DishId, DishName, DishPrice, Quantity, (DishPrice * Quantity) AS Subtotal
                                             FROM CartItems
                                             WHERE SessionId = @SessionId";
                SqlCommand cmd = new SqlCommand(getCartItemsQuery, con);
                cmd.Parameters.AddWithValue("@SessionId", sessionId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(cartItems);
            }

            if (cartItems.Rows.Count == 0)
            {
                lblCartMessage.Text = "Your cart is empty. Cannot confirm an empty order.";
                lblCartMessage.ForeColor = Color.Red;
                return;
            }

            foreach (DataRow row in cartItems.Rows)
            {
                grandTotal += Convert.ToDecimal(row["Subtotal"]);
            }

            string customerName = txtCustomerName.Text.Trim();
            string deliveryHouseName = txtDeliveryHouseName.Text.Trim();
            string deliveryPlace = txtDeliveryPlace.Text.Trim();
            string deliveryPhoneNo = txtDeliveryPhoneNo.Text.Trim();

            int orderId = 0;
            using (SqlConnection con = new SqlConnection(constr))
            {
                con.Open();
                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    string insertOrderQuery = @"INSERT INTO Orders (SessionId, OrderDate, GrandTotal, OrderStatus,
                                                                   CustomerName, DeliveryHouseName, DeliveryPlace, DeliveryPhoneNo)
                                                VALUES (@SessionId, GETDATE(), @GrandTotal, @OrderStatus,
                                                        @CustomerName, @DeliveryHouseName, @DeliveryPlace, @DeliveryPhoneNo);
                                                SELECT SCOPE_IDENTITY();";

                    SqlCommand insertOrderCmd = new SqlCommand(insertOrderQuery, con, transaction);
                    insertOrderCmd.Parameters.AddWithValue("@SessionId", sessionId);
                    insertOrderCmd.Parameters.AddWithValue("@GrandTotal", grandTotal);
                    insertOrderCmd.Parameters.AddWithValue("@OrderStatus", "Pending");
                    insertOrderCmd.Parameters.AddWithValue("@CustomerName", customerName);
                    insertOrderCmd.Parameters.AddWithValue("@DeliveryHouseName", deliveryHouseName);
                    insertOrderCmd.Parameters.AddWithValue("@DeliveryPlace", deliveryPlace);
                    insertOrderCmd.Parameters.AddWithValue("@DeliveryPhoneNo", deliveryPhoneNo);

                    orderId = Convert.ToInt32(insertOrderCmd.ExecuteScalar());

                    string insertOrderDetailQuery = @"INSERT INTO OrderDetails (OrderId, DishId, DishName, DishPrice, Quantity, Subtotal, IsOutForDelivery)
                                                     VALUES (@OrderId, @DishId, @DishName, @DishPrice, @Quantity, @Subtotal, @IsOutForDelivery)";

                    foreach (DataRow itemRow in cartItems.Rows)
                    {
                        SqlCommand insertDetailCmd = new SqlCommand(insertOrderDetailQuery, con, transaction);
                        insertDetailCmd.Parameters.AddWithValue("@OrderId", orderId);
                        insertDetailCmd.Parameters.AddWithValue("@DishId", itemRow["DishId"].ToString());
                        insertDetailCmd.Parameters.AddWithValue("@DishName", itemRow["DishName"].ToString());
                        insertDetailCmd.Parameters.AddWithValue("@DishPrice", Convert.ToDecimal(itemRow["DishPrice"]));
                        insertDetailCmd.Parameters.AddWithValue("@Quantity", Convert.ToInt32(itemRow["Quantity"]));
                        insertDetailCmd.Parameters.AddWithValue("@Subtotal", Convert.ToDecimal(itemRow["Subtotal"]));
                        insertDetailCmd.Parameters.AddWithValue("@IsOutForDelivery", false);

                        insertDetailCmd.ExecuteNonQuery();
                    }

                    string clearCartQuery = "DELETE FROM CartItems WHERE SessionId = @SessionId";
                    SqlCommand clearCartCmd = new SqlCommand(clearCartQuery, con, transaction);
                    clearCartCmd.Parameters.AddWithValue("@SessionId", sessionId);
                    clearCartCmd.ExecuteNonQuery();

                    transaction.Commit();

                    lblCartMessage.Text = $"Order #{orderId} confirmed successfully! Your items are being prepared and will be delivered to {deliveryHouseName}, {deliveryPlace}.";
                    lblCartMessage.ForeColor = Color.Green;
                    ClearDeliveryDetailsForm();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    lblCartMessage.Text = "Error confirming order: " + ex.Message;
                    lblCartMessage.ForeColor = Color.Red;
                }
            }
            LoadCartItems();
        }

        private void ClearDeliveryDetailsForm()
        {
            txtCustomerName.Text = "";
            txtDeliveryHouseName.Text = "";
            txtDeliveryPlace.Text = "";
            txtDeliveryPhoneNo.Text = "";
        }

        protected void btnBackToSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx");
        }
    }
}