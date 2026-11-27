using System;
using System.Security.Cryptography;

namespace Nuka__Skincare
{
    public static class Security
    {
        private const int Iterations = 150000;
        private const int SaltBytes = 16;
        private const int HashBytes = 32;

        public static string HashPassword(string password)
        {
            if (password == null) throw new ArgumentNullException("password");
            byte[] salt = new byte[SaltBytes];
            using (var rng = RandomNumberGenerator.Create()) rng.GetBytes(salt);
            using (var derive = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
            {
                return "v2$" + Iterations + "$" + Convert.ToBase64String(salt) + "$" + Convert.ToBase64String(derive.GetBytes(HashBytes));
            }
        }

        public static bool VerifyPassword(string password, string stored)
        {
            if (String.IsNullOrEmpty(password) || String.IsNullOrEmpty(stored)) return false;
            try
            {
                string[] parts = stored.Split('$');
                if (parts.Length == 4 && parts[0] == "v2")
                {
                    int iterations;
                    if (!Int32.TryParse(parts[1], out iterations) || iterations < 100000 || iterations > 1000000) return false;
                    return VerifyDerived(password, parts[2], parts[3], iterations, HashAlgorithmName.SHA256);
                }

                // Accept the original reference project's salted PBKDF2-SHA1 format so existing accounts can upgrade at login.
                string[] legacy = stored.Split(':');
                if (legacy.Length == 2) return VerifyDerived(password, legacy[0], legacy[1], 10000, HashAlgorithmName.SHA1);
            }
            catch (FormatException) { return false; }
            catch (CryptographicException) { return false; }
            return false;
        }

        public static bool NeedsRehash(string stored)
        {
            return String.IsNullOrEmpty(stored) || !stored.StartsWith("v2$" + Iterations + "$", StringComparison.Ordinal);
        }

        private static bool VerifyDerived(string password, string saltText, string hashText, int iterations, HashAlgorithmName algorithm)
        {
            byte[] salt = Convert.FromBase64String(saltText);
            byte[] expected = Convert.FromBase64String(hashText);
            if (salt.Length != SaltBytes || expected.Length != HashBytes) return false;
            using (var derive = new Rfc2898DeriveBytes(password, salt, iterations, algorithm))
            {
                byte[] actual = derive.GetBytes(HashBytes);
                int difference = 0;
                for (int i = 0; i < expected.Length; i++) difference |= expected[i] ^ actual[i];
                return difference == 0;
            }
        }
    }
}
