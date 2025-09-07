using System;
using System.Data.SqlClient;
using System.Configuration;

namespace donor
{
    public partial class AddBlood : System.Web.UI.Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string connectionString = "Data Source=DESKTOP-364EM4J\\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=True";
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO AvailableBlood (FacilityName, BloodGroup, BloodBagNumber, Component) VALUES (@FacilityName, @BloodGroup, @BloodBagNumber, @Component)";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@FacilityName", txtFacility.Text);
                    cmd.Parameters.AddWithValue("@BloodGroup", txtBloodGroup.Text);
                    cmd.Parameters.AddWithValue("@BloodBagNumber", txtBagNumber.Text);
                    cmd.Parameters.AddWithValue("@Component", txtComponent.Text);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Optional: Clear fields after submit
            txtFacility.Text = txtBloodGroup.Text = txtBagNumber.Text = txtComponent.Text = "";
        }
    }
}
