using System;
using System.Data;
using MySql.Data.MySqlClient;

namespace ClubDeportivo.Datos
{
    internal class UsuariosRepositorio
    {
        // Creamos un método que retorne una tabla con la información
        public DataTable Log_Usu(string L_Usu, string P_Usu)
        {
            MySqlDataReader resultado; // Variable de tipo datareader
            DataTable tabla = new DataTable();
            MySqlConnection sqlCon = new MySqlConnection();
            try
            {
                // Usamos GetInstancia() con mayúscula como corregimos antes
                sqlCon = Conexion.GetInstancia().CrearConexion();

                MySqlCommand comando = new MySqlCommand("IngresoLogin", sqlCon);
                comando.CommandType = CommandType.StoredProcedure;

                // Definimos los parámetros que tiene el procedure en MySQL
                comando.Parameters.Add("Usu", MySqlDbType.VarChar).Value = L_Usu;

                sqlCon.Open();
                resultado = comando.ExecuteReader();
                tabla.Load(resultado);

                // La base guarda un resumen de la contraseña: se compara acá
                if (tabla.Rows.Count > 0 &&
                    !Contrasenas.Coincide(P_Usu, tabla.Rows[0]["clave"].ToString()))
                {
                    tabla.Clear();
                }

                // El resumen no sale de esta capa
                tabla.Columns.Remove("clave");
                return tabla;
            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                if (sqlCon.State == ConnectionState.Open)
                {
                    sqlCon.Close();
                }
            }
        }
    }
}