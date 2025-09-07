using System;
using System.Data.SqlClient;

namespace WcfService1
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service1" in code, svc and config file together.
    // NOTE: In order to launch WCF Test Client for testing this service, please select Service1.svc or Service1.svc.cs at the Solution Explorer and start debugging.
    public class Service1 : IService1
    {
        private readonly string connectionString = "server=DESKTOP-364EM4J\\SQLEXPRESS;Initial Catalog=HopedropsDb;Integrated Security=true";

        public string RegisterUser(string Username, string email, string password, string role,
                            string address, string nic, string gender, string bloodType)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"INSERT INTO Users 
                            (Username, Email, Password, Role, Address, NIC, Gender, BloodType)
                             VALUES (@Username, @Email, @Password, @Role, @Address, @NIC, @Gender, @BloodType)";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Username", Username); // or split if you want first/last
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Password", password);
                        cmd.Parameters.AddWithValue("@Role", role);
                        cmd.Parameters.AddWithValue("@Address", address);
                        cmd.Parameters.AddWithValue("@NIC", nic);
                        cmd.Parameters.AddWithValue("@Gender", gender);
                        cmd.Parameters.AddWithValue("@BloodType", bloodType);


                        cmd.ExecuteNonQuery();
                    }
                }
                return "User successfully registered.";
            }
            catch (Exception ex)
            {
                return $"Error registering user: {ex.Message}";
            }
        }
        //**********************************************************************************************************

        public string GetData(int value)
        {
            return string.Format("You entered: {0}", value);
        }

        public CompositeType GetDataUsingDataContract(CompositeType composite)
        {
            if (composite == null)
            {
                throw new ArgumentNullException("composite");
            }
            if (composite.BoolValue)
            {
                composite.StringValue += "Suffix";
            }
            return composite;
        }

        
    }
}
