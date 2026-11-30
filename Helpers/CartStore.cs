using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.SessionState;

namespace Nuka__Skincare
{
    public static class CartStore
    {
        private const string CartSessionKey = "NukaCart";

        public static void Save(HttpSessionState session, int userId)
        {
            if (session == null) throw new ArgumentNullException("session");
            if (userId <= 0) throw new ArgumentOutOfRangeException("userId");

            List<CartLine> lines = session[CartSessionKey] as List<CartLine> ?? new List<CartLine>();
            var quantities = new Dictionary<int, int>();
            foreach (CartLine line in lines)
            {
                if (line == null || line.ProductId <= 0 || line.Quantity <= 0) continue;
                int quantity;
                quantities.TryGetValue(line.ProductId, out quantity);
                quantities[line.ProductId] = checked(quantity + line.Quantity);
            }

            using (SqlConnection connection = Db.OpenConnection())
            using (SqlTransaction transaction = connection.BeginTransaction())
            {
                try
                {
                    using (var delete = new SqlCommand(
                        "DELETE FROM dbo.CartItems WHERE UserId=@UserId", connection, transaction))
                    {
                        delete.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        delete.ExecuteNonQuery();
                    }

                    using (var insert = new SqlCommand(
                        "INSERT INTO dbo.CartItems(UserId,ProductId,Quantity) " +
                        "SELECT @UserId,@ProductId,@Quantity " +
                        "WHERE EXISTS (SELECT 1 FROM dbo.Products WHERE ProductId=@ProductId)",
                        connection, transaction))
                    {
                        insert.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        insert.Parameters.Add("@ProductId", SqlDbType.Int);
                        insert.Parameters.Add("@Quantity", SqlDbType.Int);
                        foreach (KeyValuePair<int, int> line in quantities)
                        {
                            insert.Parameters["@ProductId"].Value = line.Key;
                            insert.Parameters["@Quantity"].Value = line.Value;
                            insert.ExecuteNonQuery();
                        }
                    }

                    transaction.Commit();
                }
                catch
                {
                    try { transaction.Rollback(); } catch { }
                    throw;
                }
            }
        }

        public static void MergeOnLogin(HttpSessionState session, int userId)
        {
            if (session == null) throw new ArgumentNullException("session");
            if (userId <= 0) throw new ArgumentOutOfRangeException("userId");

            DataTable savedLines = Db.Query(
                "SELECT ProductId,Quantity FROM dbo.CartItems WHERE UserId=@UserId",
                new SqlParameter("@UserId", SqlDbType.Int) { Value = userId });
            List<CartLine> lines = session[CartSessionKey] as List<CartLine> ?? new List<CartLine>();
            var quantities = new Dictionary<int, int>();

            foreach (CartLine line in lines)
            {
                if (line == null || line.ProductId <= 0 || line.Quantity <= 0) continue;
                int quantity;
                quantities.TryGetValue(line.ProductId, out quantity);
                quantities[line.ProductId] = checked(quantity + line.Quantity);
            }
            foreach (DataRow row in savedLines.Rows)
            {
                int productId = Convert.ToInt32(row["ProductId"]);
                int quantity;
                quantities.TryGetValue(productId, out quantity);
                quantities[productId] = checked(quantity + Convert.ToInt32(row["Quantity"]));
            }

            session[CartSessionKey] = quantities.Select(item => new CartLine
            {
                ProductId = item.Key,
                Quantity = item.Value
            }).ToList();
            Save(session, userId);
        }

        public static void Clear(HttpSessionState session, int userId)
        {
            if (session == null) throw new ArgumentNullException("session");
            if (userId <= 0) throw new ArgumentOutOfRangeException("userId");

            session[CartSessionKey] = new List<CartLine>();
            Db.Exec("DELETE FROM dbo.CartItems WHERE UserId=@UserId",
                new SqlParameter("@UserId", SqlDbType.Int) { Value = userId });
        }
    }
}
