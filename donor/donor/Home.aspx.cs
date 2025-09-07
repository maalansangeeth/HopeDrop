using System;
using System.Data;
using System.Data.SqlClient;

namespace donor
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAvailableBlood();
            }
        }

        private void LoadAvailableBlood()
        {
            // Direct connection string (SQL Server with Windows Authentication)
            string connectionString = "Data Source=DESKTOP-364EM4J\\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM AvailableBlood", con))
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    gvAvailableBlood.DataSource = reader;
                    gvAvailableBlood.DataBind();
                }
            }
        }
    }
}
