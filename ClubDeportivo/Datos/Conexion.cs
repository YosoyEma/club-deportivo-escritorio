using System;
using MySql.Data.MySqlClient;
using Microsoft.VisualBasic;

namespace ClubDeportivo.Datos
{
    public class Conexion   // La clase DEBE ser pública
    {
        // Declaramos las variables privadas con los datos de nuestro servidor
        private string _baseDatos;
        private string _servidor;
        private string _puerto;
        private string _usuario;
        private string _clave;
        private static Conexion _instancia = null;

        private Conexion()  // Constructor: Asignamos valores a las variables
        {
            string T_servidor = Interaction.InputBox("Ingrese servidor", "DATOS DE INSTALACIÓN MySQL", "localhost");
            string T_puerto = Interaction.InputBox("Ingrese puerto", "DATOS DE INSTALACIÓN MySQL", "3306");
            string T_usuario = Interaction.InputBox("Ingrese usuario", "DATOS DE INSTALACIÓN MySQL", "root");
            string T_clave = Interaction.InputBox("Ingrese clave", "DATOS DE INSTALACIÓN MySQL", "");

            Asignar(T_servidor, T_puerto, T_usuario, T_clave);
        }

        private Conexion(string servidor, string puerto, string usuario, string clave)
        {
            Asignar(servidor, puerto, usuario, clave);
        }

        private void Asignar(string servidor, string puerto, string usuario, string clave)
        {
            this._baseDatos = "Proyecto"; // O el nombre que tenga tu base
            this._servidor = servidor;
            this._puerto = puerto;
            this._usuario = usuario;
            this._clave = clave;
        }

        // Fija los datos del servidor sin preguntarlos (lo usan las pruebas automáticas)
        internal static void Configurar(string servidor, string puerto, string usuario, string clave)
        {
            _instancia = new Conexion(servidor, puerto, usuario, clave);
        }

        // Proceso de interacción
        public MySqlConnection CrearConexion()
        {
            // Instanciamos una conexión
            MySqlConnection cadena = new MySqlConnection();

            // El bloque try permite controlar errores
            try
            {
                cadena.ConnectionString = "datasource=" + this._servidor +
                                          ";port=" + this._puerto +
                                          ";username=" + this._usuario +
                                          ";password=" + this._clave +
                                          ";Database=" + this._baseDatos;
            }
            catch (Exception ex)
            {
                cadena = null;
                throw;
            }
            return cadena;
        }

        // Para evaluar la instancia de la conectividad (Patrón Singleton)
        public static Conexion GetInstancia()
        {
            if (_instancia == null) // Si la conexión está cerrada o no existe...
            {
                _instancia = new Conexion(); // Se crea una nueva
            }
            return _instancia;
        }

        // Método para reiniciar el Singleton si la conexión falla
        public static void ReiniciarConexion()
        {
            _instancia = null;
        }
    }
}