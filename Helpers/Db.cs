using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;

namespace Nuka__Skincare
{
    public static class Db
    {
        private static string ConnectionString
        {
            get
            {
                ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings["NukaDB"];
                if (settings == null || String.IsNullOrWhiteSpace(settings.ConnectionString))
                    throw new ConfigurationErrorsException("The NukaDB connection string is missing from Web.config.");
                return settings.ConnectionString;
            }
        }

        internal static SqlConnection OpenConnection()
        {
            var connection = new SqlConnection(ConnectionString);
            connection.Open();
            return connection;
        }

        public static DataTable Query(string sql, params SqlParameter[] parameters)
        {
            using (var connection = new SqlConnection(ConnectionString))
            using (var command = new SqlCommand(sql, connection))
            using (var adapter = new SqlDataAdapter(command))
            {
                if (parameters != null) command.Parameters.AddRange(parameters);
                var result = new DataTable();
                adapter.Fill(result);
                return result;
            }
        }

        public static int Exec(string sql, params SqlParameter[] parameters)
        {
            using (var connection = new SqlConnection(ConnectionString))
            using (var command = new SqlCommand(sql, connection))
            {
                if (parameters != null) command.Parameters.AddRange(parameters);
                connection.Open();
                return command.ExecuteNonQuery();
            }
        }

        public static object Scalar(string sql, params SqlParameter[] parameters)
        {
            using (var connection = new SqlConnection(ConnectionString))
            using (var command = new SqlCommand(sql, connection))
            {
                if (parameters != null) command.Parameters.AddRange(parameters);
                connection.Open();
                return command.ExecuteScalar();
            }
        }

        public static string NewSalt()
        {
            byte[] salt = new byte[16];
            using (var rng = RandomNumberGenerator.Create()) rng.GetBytes(salt);
            return Convert.ToBase64String(salt);
        }

        public static string Hash(string password, string salt)
        {
            using (var derive = new Rfc2898DeriveBytes(password, Convert.FromBase64String(salt), 10000))
                return Convert.ToBase64String(derive.GetBytes(32));
        }

        public static DataTable GetProducts()
        {
            try { return Query("SELECT ProductId, Name, Category, Description, Price, Image FROM Products WHERE IsActive=1 ORDER BY ProductId"); }
            catch (SqlException)
            {
                var products = new DataTable();
                products.Columns.Add("ProductId", typeof(int));
                products.Columns.Add("Name");
                products.Columns.Add("Category");
                products.Columns.Add("Description");
                products.Columns.Add("Price", typeof(decimal));
                products.Columns.Add("Image");
                products.Rows.Add(1, "Nuka Red Ritual Set", "Skincare Set", "Cleanser, serum, mist and cream in one signature red collection.", 2499m, "n1.jpg");
                products.Rows.Add(2, "Nuka Noble Essence Perfume", "Perfume", "A rich, warm fragrance with notes of rose, amber and wood.", 1799m, "n2.jpg");
                products.Rows.Add(3, "Nuka Essence Gel Mask", "Face Mask", "Moisturizing gel cream mask for soft, plump, glowing skin.", 799m, "n3.jpg");
                products.Rows.Add(4, "Nuka Botanical Leaf Extract", "Wellness", "Mullein leaf drops with astragalus and thyme, 30 ml.", 1199m, "n4.jpg");
                products.Rows.Add(5, "Nuka Glow Boost Serum", "Serum", "10% Vitamin C with hyaluronic acid to brighten, firm and revive.", 999m, "n5.jpg");
                products.Rows.Add(6, "Nuka Noir Rouge Perfume", "Perfume", "Bold crystal-cut bottle with deep red florals and musk.", 1999m, "n6.jpg");
                products.Rows.Add(7, "Nuka Velvet Red Lipstick", "Lipstick", "Rich matte-satin colour in an iconic classic red shade.", 599m, "n7.jpg");
                products.Rows.Add(8, "Nuka AHA 30% + BHA 2% Peel", "Treatment", "10-minute exfoliating facial peel for smoother, clearer skin.", 899m, "n8.jpg");
                return products;
            }
        }
    }
}
