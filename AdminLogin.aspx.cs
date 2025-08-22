using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace neworder
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Optional: If a user is already logged in, redirect them to the admin panel
            if (Session["IsAdminLoggedIn"] != null && (bool)Session["IsAdminLoggedIn"])
            {
                Response.Redirect("Admin.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // --- IMPORTANT: For demonstration purposes only ---
            // In a real application, you would:
            // 1. Hash the password before storing it in a database.
            // 2. Retrieve hashed password from database based on username.
            // 3. Compare the entered password (after hashing) with the stored hashed password.
            // 4. Consider using ASP.NET Identity for robust authentication and authorization.
            string validUsername = "admin";
            string validPassword = "password123"; // Replace with a strong, hashed password in production

            if (username == validUsername && password == validPassword)
            {
                Session["IsAdminLoggedIn"] = true; // Set session variable to indicate successful login
                lblMessage.Text = "Login successful!";
                lblMessage.ForeColor = Color.Green;
                Response.Redirect("Admin.aspx"); // Redirect to the admin panel
            }
            else
            {
                lblMessage.Text = "Invalid username or password.";
                lblMessage.ForeColor = Color.Red;
            }

        }
    }
}