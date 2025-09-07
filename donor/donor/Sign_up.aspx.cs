using System;
using System.Data.SqlClient;

namespace donor
{
    public partial class Sign_up : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string address = txtAddress.Text.Trim();
            string email = txtEmail.Text.Trim();
            string gender = ddlGender.SelectedValue;
            string nic = txtNIC.Text.Trim();
            string bloodType = ddlBloodType.SelectedValue;
            string role = ddlRole.SelectedValue;

            if (role == "Admin")
            {
                lblMessage.Text = "You cannot register as Admin.";
                return;
            }

            using (SqlConnection con = new SqlConnection("Data Source=DESKTOP-364EM4J\\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=True"))
            {
                con.Open();
                string query = "INSERT INTO Users (Username, Password, Address, Email, Gender, NIC, BloodType, Role) " +
                               "VALUES (@Username, @Password, @Address, @Email, @Gender, @NIC, @BloodType, @Role)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Gender", gender);
                cmd.Parameters.AddWithValue("@NIC", nic);
                cmd.Parameters.AddWithValue("@BloodType", bloodType);
                cmd.Parameters.AddWithValue("@Role", role);

                cmd.ExecuteNonQuery();

                // If donor, add to donor profile table
                if (role == "Donor")
                {
                    string donorQuery = "INSERT INTO DonorProfiles (UserId, BloodGroup, Address) " +
                                        "VALUES ((SELECT Id FROM Users WHERE Username=@Username), @BloodType, @Address)";
                    SqlCommand donorCmd = new SqlCommand(donorQuery, con);
                    donorCmd.Parameters.AddWithValue("@Username", username);
                    donorCmd.Parameters.AddWithValue("@BloodType", bloodType);
                    donorCmd.Parameters.AddWithValue("@Address", address);
                    donorCmd.ExecuteNonQuery();
                }
            }

            lblMessage.Text = "Registration successful! You can now login.";
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }
    }
}
