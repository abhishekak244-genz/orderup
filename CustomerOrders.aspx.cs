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
    public partial class CustomerOrders : System.Web.UI.Page
    {
        string constr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCustomerOrders();
            }
        }

        private void LoadCustomerOrders()
        {
            string sessionId = HttpContext.Current.Session.SessionID;
            // In a real application with user registration, you would use UserId instead of SessionId here.
            // Example: string userId = Session["UserId"]?.ToString();
            // And modify the query to filter by UserId.

            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = @"SELECT
                                    OrderId,
                                    OrderDate,
                                    GrandTotal,
                                    OrderStatus
                                FROM
                                    Orders
                                WHERE
                                    SessionId = @SessionId -- Or UserId = @UserId if authenticated
                                ORDER BY
                                    OrderDate DESC"; // Show most recent orders first

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@SessionId", sessionId); // Or @UserId

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    gvCustomerOrders.DataSource = dt;
                    gvCustomerOrders.DataBind();
                    lblMessage.Text = ""; // Clear any previous messages
                }
                else
                {
                    gvCustomerOrders.DataSource = null;
                    gvCustomerOrders.DataBind();
                    lblMessage.Text = "You have no past orders.";
                    lblMessage.ForeColor = Color.Orange;
                }

                pnlOrderDetails.Visible = false; // Ensure details panel is hidden initially
                pnlOrderList.Visible = true;    // Ensure order list is visible
            }
        }

        protected void gvCustomerOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewOrderDetails")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                lblCurrentOrderId.Text = orderId.ToString(); // Display current order ID

                LoadCustomerOrderDetails(orderId);

                pnlOrderList.Visible = false;    // Hide order list
                pnlOrderDetails.Visible = true;  // Show order details panel
                lblMessage.Text = ""; // Clear any previous messages
            }
        }

        private void LoadCustomerOrderDetails(int orderId)
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = @"SELECT
                                    od.DishName,
                                    od.DishPrice,
                                    od.Quantity,
                                    od.Subtotal,
                                    od.IsOutForDelivery
                                FROM
                                    OrderDetails od
                                WHERE
                                    od.OrderId = @OrderId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@OrderId", orderId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvCustomerOrderDetails.DataSource = dt;
                gvCustomerOrderDetails.DataBind();
            }
        }

        protected void btnBackToOrders_Click(object sender, EventArgs e)
        {
            pnlOrderDetails.Visible = false; // Hide details panel
            pnlOrderList.Visible = true;    // Show order list
            LoadCustomerOrders(); // Reload the main order list
        }
    }
    }
