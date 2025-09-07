using System;
using System.Data;
using System.Data.SqlClient;

namespace donor
{
    public partial class PatientDashboard : System.Web.UI.Page
    {
        string connectionString = @"Data Source=DESKTOP-364EM4J\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=True";

       // protected void Page_Load(object sender, EventArgs e)
       // {
        //    if (Session["Username"] == null)
         //   {
       //         Response.Redirect("Login.aspx"); // redirect to login if not logged in
       //     }
       //
       //     if (!IsPostBack)
       //     {
        //        LoadPatientName();
         //       LoadRequestHistory();
        //    }
       // }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Temporary test session
            if (Session["Username"] == null)
            {
                Session["Username"] = "testp";
                Session["Role"] = "Patient";
            }

            if (!IsPostBack)
            {
                LoadPatientName();
                LoadRequestHistory();
            }
        }


        private void LoadPatientName()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = "SELECT Username FROM Users WHERE Username=@Username";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());

                lblPatientName.Text = cmd.ExecuteScalar()?.ToString() ?? "Patient";
            }
        }

        private void LoadRequestHistory()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string query = @"
                    SELECT BloodGroup, Units, RequiredDate, Status, RequestedAt
                    FROM BloodRequests
                    WHERE PatientUserId = (SELECT Id FROM Users WHERE Username=@Username)
                    ORDER BY RequestedAt DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRequestHistory.DataSource = dt;
                gvRequestHistory.DataBind();
            }
        }

        protected void btnRequestBlood_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtUnits.Text, out int units) || units <= 0)
            {
                lblRequestMsg.Text = "Enter valid units!";
                lblRequestMsg.CssClass = "error";
                return;
            }

            if (!DateTime.TryParse(txtRequiredDate.Text, out DateTime requiredDate))
            {
                lblRequestMsg.Text = "Enter valid date!";
                lblRequestMsg.CssClass = "error";
                return;
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                // Get patient Id
                string getPatientIdQuery = "SELECT Id FROM Users WHERE Username=@Username";
                SqlCommand getIdCmd = new SqlCommand(getPatientIdQuery, con);
                getIdCmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());
                int patientId = (int)getIdCmd.ExecuteScalar();

                // Insert blood request
                string insertQuery = @"
                    INSERT INTO BloodRequests (PatientUserId, BloodGroup, Units, RequiredDate, ContactInfo)
                    VALUES (@PatientUserId, @BloodGroup, @Units, @RequiredDate, @ContactInfo)";
                SqlCommand cmd = new SqlCommand(insertQuery, con);
                cmd.Parameters.AddWithValue("@PatientUserId", patientId);
                cmd.Parameters.AddWithValue("@BloodGroup", ddlBloodGroup.SelectedValue);
                cmd.Parameters.AddWithValue("@Units", units);
                cmd.Parameters.AddWithValue("@RequiredDate", requiredDate);
                cmd.Parameters.AddWithValue("@ContactInfo", txtContactInfo.Text.Trim());
                cmd.ExecuteNonQuery();
            }

            lblRequestMsg.Text = "Blood request submitted successfully!";
            lblRequestMsg.CssClass = "msg";

            txtUnits.Text = "";
            txtRequiredDate.Text = "";
            txtContactInfo.Text = "";

            LoadRequestHistory(); // refresh history
        }
    }
}
