using System;
using System.Data;
using System.Data.SqlClient;

namespace donor
{
    public partial class DonorDashboard : System.Web.UI.Page
    {
        string connectionString = "Data Source=DESKTOP-364EM4J\\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=True";


        protected void Page_Load(object sender, EventArgs e)
        {
            // Temporary test session
            if (Session["Username"] == null)
            {
                Session["Username"] = "testdonor";
                Session["Role"] = "Donor";
            }

            if (!IsPostBack)
            {
                LoadProfile();
                LoadDonationHistory();
            }
        }

        private void LoadProfile()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = @"
                    SELECT U.Username, U.Email, U.Address, U.BloodType, D.LastDonationDate
                    FROM Users U
                    LEFT JOIN DonorProfiles D ON U.Id = D.UserId
                    WHERE U.Username = @Username";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblDonorName.Text = dr["Username"].ToString();
                    lblProfile.Text = $"Email: {dr["Email"]}, Address: {dr["Address"]}, Blood Type: {dr["BloodType"]}, " +
                                      $"Last Donation: {(dr["LastDonationDate"] == DBNull.Value ? "N/A" : Convert.ToDateTime(dr["LastDonationDate"]).ToString("yyyy-MM-dd"))}";

                    txtAddress.Text = dr["Address"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                }
                dr.Close();
            }
        }

        private void LoadDonationHistory()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = @"
                    SELECT BloodGroup, Units, DonatedAt 
                    FROM Donations
                    WHERE DonorUserId = (SELECT Id FROM Users WHERE Username=@Username)
                    ORDER BY DonatedAt DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvHistory.DataSource = dt;
                gvHistory.DataBind();
            }
        }

        protected void btnDonate_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtUnits.Text, out int units) || units <= 0)
            {
                lblDonateMsg.Text = "Enter valid units!";
                return;
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                // Get donor Id and BloodType
                string donorQuery = "SELECT Id, BloodType FROM Users WHERE Username=@Username";
                SqlCommand donorCmd = new SqlCommand(donorQuery, con);
                donorCmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());
                SqlDataReader dr = donorCmd.ExecuteReader();

                if (!dr.Read())
                {
                    lblDonateMsg.Text = "Donor not found!";
                    return;
                }

                int donorId = (int)dr["Id"];
                string bloodType = dr["BloodType"].ToString();
                dr.Close();

                // Insert donation
                string insertDonation = @"INSERT INTO Donations (DonorUserId, BloodGroup, Units) 
                                          VALUES (@DonorUserId, @BloodGroup, @Units)";
                SqlCommand cmd = new SqlCommand(insertDonation, con);
                cmd.Parameters.AddWithValue("@DonorUserId", donorId);
                cmd.Parameters.AddWithValue("@BloodGroup", bloodType);
                cmd.Parameters.AddWithValue("@Units", units);
                cmd.ExecuteNonQuery();

                // Update blood stock
                string updateStock = @"UPDATE BloodStock 
                                       SET UnitsAvailable = UnitsAvailable + @Units, UpdatedAt=GETDATE() 
                                       WHERE BloodGroup=@BloodGroup";
                SqlCommand stockCmd = new SqlCommand(updateStock, con);
                stockCmd.Parameters.AddWithValue("@Units", units);
                stockCmd.Parameters.AddWithValue("@BloodGroup", bloodType);
                stockCmd.ExecuteNonQuery();

                // Update last donation date in DonorProfiles
                string updateDonor = @"IF EXISTS (SELECT 1 FROM DonorProfiles WHERE UserId=@DonorUserId)
                                       BEGIN
                                           UPDATE DonorProfiles SET LastDonationDate=GETDATE() WHERE UserId=@DonorUserId
                                       END
                                       ELSE
                                       BEGIN
                                           INSERT INTO DonorProfiles (UserId, BloodGroup, Address, LastDonationDate) 
                                           VALUES (@DonorUserId, @BloodGroup, (SELECT Address FROM Users WHERE Id=@DonorUserId), GETDATE())
                                       END";
                SqlCommand donorUpdateCmd = new SqlCommand(updateDonor, con);
                donorUpdateCmd.Parameters.AddWithValue("@DonorUserId", donorId);
                donorUpdateCmd.Parameters.AddWithValue("@BloodGroup", bloodType);
                donorUpdateCmd.ExecuteNonQuery();
            }

            lblDonateMsg.Text = "Donation recorded successfully!";
            LoadProfile();
            LoadDonationHistory();
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = "UPDATE Users SET Address=@Address, Email=@Email WHERE Username=@Username";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());
                cmd.ExecuteNonQuery();

                // Sync address with DonorProfiles if profile exists
                string updateProfileAddress = @"IF EXISTS (SELECT 1 FROM DonorProfiles WHERE UserId=(SELECT Id FROM Users WHERE Username=@Username))
                                                UPDATE DonorProfiles SET Address=@Address WHERE UserId=(SELECT Id FROM Users WHERE Username=@Username)";
                SqlCommand profileCmd = new SqlCommand(updateProfileAddress, con);
                profileCmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                profileCmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());
                profileCmd.ExecuteNonQuery();
            }

            lblUpdateMsg.Text = "Profile updated successfully!";
            LoadProfile();
        }
    }
}
