using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;


namespace donor
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string connectionString = "Data Source=DESKTOP-364EM4J\\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBloodStock();
                AutoApproveRequests();
                LoadApprovedRequests();
                LoadDonationHistory();
                LoadDonorSuggestions();
            }
        }

        private void LoadBloodStock()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = "SELECT BloodGroup, UnitsAvailable FROM BloodStock";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvBloodStock.DataSource = dt;
                gvBloodStock.DataBind();
            }
        }

        private void AutoApproveRequests()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                // Get all pending requests
                string selectQuery = "SELECT RequestId, BloodGroup, Units FROM BloodRequests WHERE Status='Pending'";
                SqlCommand cmdSelect = new SqlCommand(selectQuery, con);
                SqlDataReader reader = cmdSelect.ExecuteReader();

                DataTable dt = new DataTable();
                dt.Load(reader);

                reader.Close();

                foreach (DataRow row in dt.Rows)
                {
                    int requestId = Convert.ToInt32(row["RequestId"]);
                    string bloodGroup = row["BloodGroup"].ToString();
                    int unitsRequested = Convert.ToInt32(row["Units"]);

                    // Deduct from stock
                    string updateStockQuery = "UPDATE BloodStock SET UnitsAvailable = UnitsAvailable - @Units WHERE BloodGroup=@BloodGroup";
                    SqlCommand cmdStock = new SqlCommand(updateStockQuery, con);
                    cmdStock.Parameters.AddWithValue("@Units", unitsRequested);
                    cmdStock.Parameters.AddWithValue("@BloodGroup", bloodGroup);
                    cmdStock.ExecuteNonQuery();

                    // Mark as approved
                    string updateRequestQuery = "UPDATE BloodRequests SET Status='Approved' WHERE RequestId=@RequestId";
                    SqlCommand cmdReq = new SqlCommand(updateRequestQuery, con);
                    cmdReq.Parameters.AddWithValue("@RequestId", requestId);
                    cmdReq.ExecuteNonQuery();
                }
            }
        }

        private void LoadApprovedRequests()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = @"
                    SELECT R.RequestId, U.Username AS PatientUsername, R.BloodGroup, R.Units, R.RequiredDate, R.ContactInfo
                    FROM BloodRequests R
                    JOIN Users U ON R.PatientUserId = U.Id
                    WHERE R.Status='Approved'";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvApprovedRequests.DataSource = dt;
                gvApprovedRequests.DataBind();
            }
        }

        private void LoadDonationHistory()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = @"
                    SELECT U.Username, D.BloodGroup, D.Units, D.DonatedAt
                    FROM Donations D
                    JOIN Users U ON D.DonorUserId = U.Id
                    ORDER BY D.DonatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDonations.DataSource = dt;
                gvDonations.DataBind();
            }
        }

        private void LoadDonorSuggestions()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = @"
                    SELECT U.Username, U.BloodType, D.LastDonationDate
                    FROM Users U
                    JOIN DonorProfiles D ON U.Id = D.UserId
                    WHERE U.Role='Donor' 
                    AND (D.LastDonationDate IS NULL OR D.LastDonationDate <= DATEADD(MONTH, -3, GETDATE()))";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDonorSuggestions.DataSource = dt;
                gvDonorSuggestions.DataBind();
            }
        }

        protected void btnUpdateStock_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                foreach (GridViewRow row in gvBloodStock.Rows)
                {
                    string bloodGroup = row.Cells[0].Text;
                    int units = int.Parse(row.Cells[1].Text);

                    string updateQuery = "UPDATE BloodStock SET UnitsAvailable=@Units WHERE BloodGroup=@BloodGroup";
                    SqlCommand cmd = new SqlCommand(updateQuery, con);
                    cmd.Parameters.AddWithValue("@Units", units);
                    cmd.Parameters.AddWithValue("@BloodGroup", bloodGroup);
                    cmd.ExecuteNonQuery();
                }
            }

            lblStockMsg.Text = "Blood stock updated successfully!";
            lblStockMsg.CssClass = "text-success";
            LoadBloodStock();
        }





    }
}
