using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace neworder
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        public void clear()
        {
            txtname.Text = "";
            txthousename.Text = "";
            txtplace.Text = "";
            txtemail.Text = "";
            txtphone.Text = "";
            txtuname.Text = "";
            txtpwd.Text = "";
            txtconfirm.Text = "";

        }
        protected void btnregister_Click(object sender, EventArgs e)
        {
            string constr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(constr))
            {
                con.Open();

                // 1️⃣ Check if username already exists
                string checkUserQuery = "SELECT COUNT(*) FROM users WHERE username = @username";
                using (SqlCommand checkCmd = new SqlCommand(checkUserQuery, con))
                {
                    checkCmd.Parameters.AddWithValue("@username", txtuname.Text.Trim());

                    int existingUserCount = (int)checkCmd.ExecuteScalar();

                    if (existingUserCount > 0)
                    {
                        Label1.Text = "Username already exists. Please choose another.";
                        return; // Stop execution
                    }
                }

                // 2️⃣ Insert new user (parameterized query to prevent SQL injection)
                string insertQuery = @"INSERT INTO users 
                                (name, house_name, place, email, phone_no, username, password_hash) 
                                VALUES (@name, @house_name, @place, @email, @phone_no, @username, @password_hash)";

                using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                {
                    cmd.Parameters.AddWithValue("@name", txtname.Text.Trim());
                    cmd.Parameters.AddWithValue("@house_name", txthousename.Text.Trim());
                    cmd.Parameters.AddWithValue("@place", txtplace.Text.Trim());
                    cmd.Parameters.AddWithValue("@email", txtemail.Text.Trim());
                    cmd.Parameters.AddWithValue("@phone_no", txtphone.Text.Trim());
                    cmd.Parameters.AddWithValue("@username", txtuname.Text.Trim());
                    cmd.Parameters.AddWithValue("@password_hash", txtpwd.Text.Trim()); // ❗ Should hash this

                    cmd.ExecuteNonQuery();
                }

                con.Close();
                clear();
                Label1.Text = "Registered! Start Ordering Now!";
            }
        }
        

        protected void btncancel_Click(object sender, EventArgs e)
        {
            clear();
        }

    }
}