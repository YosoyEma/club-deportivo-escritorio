using System;
using System.Security.Cryptography;

namespace ClubDeportivo.Datos
{
    /// <summary>
    /// Guarda y comprueba contraseñas sin conservar el texto original.
    /// Formato guardado: pbkdf2-sha256$iteraciones$sal$resumen
    /// </summary>
    internal static class Contrasenas
    {
        private const string Prefijo = "pbkdf2-sha256";
        private const int Iteraciones = 120000;
        private const int BytesSal = 16;
        private const int BytesResumen = 32;

        /// <summary>Devuelve el resumen que se guarda en la base de datos.</summary>
        public static string Cifrar(string contrasena)
        {
            var sal = new byte[BytesSal];
            using (var generador = RandomNumberGenerator.Create())
            {
                generador.GetBytes(sal);
            }

            var resumen = Derivar(contrasena, sal, Iteraciones);
            return string.Join("$", Prefijo, Iteraciones,
                Convert.ToBase64String(sal), Convert.ToBase64String(resumen));
        }

        /// <summary>Indica si la contraseña ingresada corresponde al resumen guardado.</summary>
        public static bool Coincide(string contrasena, string guardada)
        {
            var partes = (guardada ?? string.Empty).Split('$');
            int iteraciones;
            if (partes.Length != 4 || partes[0] != Prefijo) return false;
            if (!int.TryParse(partes[1], out iteraciones) || iteraciones <= 0) return false;

            try
            {
                var esperado = Convert.FromBase64String(partes[3]);
                var obtenido = Derivar(contrasena, Convert.FromBase64String(partes[2]), iteraciones);
                return SonIguales(esperado, obtenido);
            }
            catch (FormatException)
            {
                return false;
            }
            catch (ArgumentException)
            {
                return false;
            }
        }

        private static byte[] Derivar(string contrasena, byte[] sal, int iteraciones)
        {
            using (var derivador = new Rfc2898DeriveBytes(
                contrasena ?? string.Empty, sal, iteraciones, HashAlgorithmName.SHA256))
            {
                return derivador.GetBytes(BytesResumen);
            }
        }

        // Comparación en tiempo constante
        private static bool SonIguales(byte[] a, byte[] b)
        {
            if (a.Length != b.Length) return false;
            int diferencia = 0;
            for (int i = 0; i < a.Length; i++) diferencia |= a[i] ^ b[i];
            return diferencia == 0;
        }
    }
}
