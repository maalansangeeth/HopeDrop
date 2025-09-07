using System;
using System.Data.SqlClient;

namespace donor
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // 🔑 Hardcoded Admin
            if (username == "admin" && password == "admin123")
            {
                Session["Username"] = "admin";
                Session["Role"] = "Admin";
                Response.Redirect("AdminDashboard.aspx");
                return;
            }

            // 🔑 Donor / Patient from DB
            using (SqlConnection con = new SqlConnection("Data Source=DESKTOP-364EM4J\\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=True"))
            {
                con.Open();
                string query = "SELECT Role FROM Users WHERE Username=@Username AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                var role = cmd.ExecuteScalar();

                if (role != null)
                {
                    Session["Username"] = username;
                    Session["Role"] = role.ToString();

                    if (role.ToString() == "Donor")
                        Response.Redirect("DonorDashboard.aspx");
                    else if (role.ToString() == "Patient")
                        Response.Redirect("PatientDashboard.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid username or password!";
                }
            }
        }
    }
}
