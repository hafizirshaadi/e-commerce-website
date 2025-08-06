using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace WebApplication415
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string sql = @"SELECT * FROM UserAccounts WHERE username = @username";

            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnShop"].ConnectionString);

            SqlCommand cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@username", txtUserName.Text);

            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            if(dt.Rows.Count > 0)
            {
                // Username found
                Object objPasswordHash = dt.Rows[0]["PasswordHash"];
                Object objRole = dt.Rows[0]["Role"];
                Object objEnabled = dt.Rows[0]["Enabled"];
                Object objUserId = dt.Rows[0]["Id"];

                string password = txtPassword.Text;
                string storedPasswordHash = objPasswordHash.ToString();

                PBKDF2Hash hash = new PBKDF2Hash(password, storedPasswordHash);
                bool check = hash.PasswordCheck;
                bool enabled = Convert.ToBoolean(objEnabled);

                if(check && enabled)
                {
                    // Password correct and account enabled
                    Session["UserName"] = txtUserName.Text;
                    Session["Role"] = objRole;
                    Session["UserId"] = objUserId;

                    if (Session["Role"].ToString() == "user") {
                        Response.Redirect("WebFormShop.aspx");
                    }
                    
                    else if (Session["Role"].ToString() == "admin") {
                        Response.Redirect("Admin.aspx");
                    }
                }

                else
                {
                    lblStatus.Text = "Invalid password or account has been disabled";
                }
            }

            else
            {
                // Username not found
                lblStatus.Text = "Invalid username";
            }
        }
    }
}