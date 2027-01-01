using System;
using System.Data;
using System.Drawing;
using System.Drawing.Imaging;
using System.Drawing.Printing;
using System.IO;
using System.Linq;
using System.Threading;
using System.Windows.Forms;
using ClubDeportivo;
using ClubDeportivo.Datos;
using ClubDeportivo.Entidades;
using MySql.Data.MySqlClient;

/// <summary>
/// Pruebas automáticas sobre una base creada con base/proyecto.sql.
/// Uso: Pruebas.exe servidor puerto usuario clave [carpeta para las capturas]
/// </summary>
internal static class Pruebas
{
    private static int _fallas;
    private static int _total;

    [STAThread]
    private static int Main(string[] args)
    {
        Application.EnableVisualStyles();
        Conexion.Configurar(args[0], args[1], args[2], args[3] == "sin-clave" ? "" : args[3]);

        Probar("Ingresa con el usuario de prueba", () =>
        {
            var usuario = new UsuariosRepositorio().Log_Usu("Admin", "1234");
            Igual(1, usuario.Rows.Count);
            Igual(false, usuario.Columns.Contains("clave"));
        });
        Probar("No ingresa con una contraseña incorrecta", () =>
            Igual(0, new UsuariosRepositorio().Log_Usu("Admin", "4321").Rows.Count));
        Probar("No ingresa con un usuario que no existe", () =>
            Igual(0, new UsuariosRepositorio().Log_Usu("Otro", "1234").Rows.Count));
        Probar("La contraseña no está guardada como texto", () =>
            Igual(true, Valor("SELECT clave FROM usuario WHERE idUsuario = 1").ToString().StartsWith("pbkdf2-sha256$")));
        Probar("Cifra y reconoce una contraseña", () =>
        {
            var guardada = Contrasenas.Cifrar("clave ñandú");
            Igual(true, Contrasenas.Coincide("clave ñandú", guardada));
            Igual(false, Contrasenas.Coincide("otra", guardada));
            Igual(false, Contrasenas.Coincide("1234", "1234"));
        });

        Probar("No inscribe a un socio sin apto físico", () =>
        {
            Igual("-2", Inscribir("91000001", false));
            Igual(0, Valor("SELECT COUNT(*) FROM persona WHERE dni = '91000001'"));
        });
        string nuevo = null;
        Probar("Inscribe a un socio con apto físico", () =>
        {
            nuevo = Inscribir("91000001", true);
            Igual(true, int.Parse(nuevo) > 0);
            Igual(1, Valor("SELECT COUNT(*) FROM socio WHERE aptoFisico = 1 AND idSocio = " + nuevo));
        });
        Probar("No inscribe dos veces el mismo DNI", () =>
            Igual("0", Inscribir("91000001", true)));

        Probar("No hay comprobante antes del primer pago", () =>
            Igual(null, FrmCuota.ObtenerComprobante(true, int.Parse(nuevo))));
        Probar("El recordatorio trae importe y vencimiento", () =>
        {
            var mensaje = FrmTabla.ArmarRecordatorio(true, 4, new DateTime(2026, 7, 2));
            Igual("Hola, Gloria. Te recordamos que tu cuota de $25.000,00 vence hoy. Club Deportivo", mensaje);
            Contiene("venció el 02/07/2026", FrmTabla.ArmarRecordatorio(true, 4, new DateTime(2026, 7, 3)));
            Contiene("vence el 02/07/2026", FrmTabla.ArmarRecordatorio(true, 4, new DateTime(2026, 7, 1)));
        });
        Probar("No hay recordatorio para una visita pagada", () =>
            Igual(null, FrmTabla.ArmarRecordatorio(false, 1, DateTime.Today)));

        Probar("Al pagar genera la cuota siguiente desde el vencimiento anterior", () =>
        {
            Igual("1", new CuotaRepositorio().CobrarCuotaSocio(4, new DateTime(2026, 7, 20)));
            Igual(new DateTime(2026, 8, 2),
                Valor("SELECT fechaVencimiento FROM cuota WHERE idSocio = 4 AND pagada = 0"));
        });
        Probar("Arma el comprobante del último pago", () =>
        {
            var texto = FrmCuota.ObtenerComprobante(true, 4).GenerarComprobante();
            Contiene("Comprobante de pago C-4", texto);
            Contiene("Nombre: Gloria Muestra", texto);
            Contiene("Concepto: Cuota mensual", texto);
            Contiene("Fecha de pago: 20/07/2026", texto);
            Contiene("Importe: $25.000,00", texto);
        });
        Probar("Arma el comprobante de una visita", () =>
            Contiene("Concepto: Visita, Basquet", FrmCuota.ObtenerComprobante(false, 4).GenerarComprobante()));

        Probar("Exporta el listado a CSV", () =>
        {
            var tabla = new DataTable();
            tabla.Columns.Add("Nombre");
            tabla.Columns.Add("Nota");
            tabla.Rows.Add("Íñigo", "uno; \"dos\"");
            Igual("Nombre;Nota\r\nÍñigo;\"uno; \"\"dos\"\"\"\r\n", ExportadorCsv.Generar(tabla));
            Contiene("NroSocio;DNI;Nombre;Apellido;Telefono", ExportadorCsv.Generar(new TablaRepositorio().ObtenerSocios()));
        });

        if (args.Length > 4)
        {
            Directory.CreateDirectory(args[4]);
            Probar("Abre las pantallas modificadas", () =>
            {
                Capturar(new FrmTabla(), Path.Combine(args[4], "listado.png"));
                Capturar(new frmRegistro(), Path.Combine(args[4], "alta.png"));
                Capturar(new FrmCuota(true, 4), Path.Combine(args[4], "cuota.png"));
            });
            Probar("Registrar pago abre el cobro de la persona elegida", () =>
            {
                string buscado = null, estado = null;
                using (var listado = new FrmTabla())
                using (var reloj = new System.Windows.Forms.Timer { Interval = 300 })
                {
                    listado.Show();
                    Application.DoEvents();
                    var grilla = (DataGridView)listado.Controls.Find("dgvDeudas", true)[0];
                    grilla.CurrentCell = grilla.Rows[1].Cells["DNI"];

                    // El cobro es una ventana modal: se lee y se cierra desde el reloj
                    reloj.Tick += (s, e) =>
                    {
                        var cobro = Application.OpenForms.OfType<FrmCuota>().FirstOrDefault();
                        if (cobro == null) return;
                        reloj.Stop();
                        buscado = cobro.Controls.Find("txtBuscar", true)[0].Text;
                        estado = cobro.Controls.Find("labelEstadoBusqueda", true)[0].Text;
                        cobro.Close();
                    };
                    reloj.Start();
                    ((Button)listado.Controls.Find("btnRegistrarPago", true)[0]).PerformClick();
                }
                Igual("2", buscado);
                Igual("Socio encontrado!", estado);
            });
            Probar("Prepara la página del comprobante", () =>
            {
                var vista = new PreviewPrintController();
                using (var documento = FrmCuota.CrearDocumento(FrmCuota.ObtenerComprobante(true, 4)))
                {
                    documento.PrintController = vista;
                    documento.Print();
                }
                var paginas = vista.GetPreviewPageInfo();
                Igual(1, paginas.Length);
                using (var hoja = new Bitmap(paginas[0].PhysicalSize.Width, paginas[0].PhysicalSize.Height))
                using (var lienzo = Graphics.FromImage(hoja))
                {
                    lienzo.Clear(Color.White);
                    lienzo.DrawImage(paginas[0].Image, 0, 0, hoja.Width, hoja.Height);
                    hoja.Save(Path.Combine(args[4], "comprobante.png"), ImageFormat.Png);
                }
            });
        }

        Console.WriteLine("{0} de {1} pruebas correctas", _total - _fallas, _total);
        return _fallas == 0 ? 0 : 1;
    }

    private static string Inscribir(string dni, bool apto)
    {
        return new SociosRepositorio().Nuevo_Socio_Inscripcion(
            dni, "Persona", "Prueba", "1100000010", 1, 2, DateTime.Today, DateTime.Today, apto);
    }

    private static object Valor(string sql)
    {
        using (var conexion = Conexion.GetInstancia().CrearConexion())
        using (var comando = new MySqlCommand(sql, conexion))
        {
            conexion.Open();
            return comando.ExecuteScalar();
        }
    }

    private static void Capturar(Form pantalla, string archivo)
    {
        using (pantalla)
        {
            pantalla.Show();
            Application.DoEvents();
            Thread.Sleep(300);
            Application.DoEvents();
            using (var imagen = new Bitmap(pantalla.Width, pantalla.Height))
            {
                pantalla.DrawToBitmap(imagen, new Rectangle(Point.Empty, pantalla.Size));
                imagen.Save(archivo, ImageFormat.Png);
            }
        }
    }

    private static void Probar(string nombre, Action prueba)
    {
        _total++;
        try
        {
            prueba();
            Console.WriteLine("BIEN   " + nombre);
        }
        catch (Exception ex)
        {
            _fallas++;
            Console.WriteLine("FALLA  " + nombre + ": " + ex.Message);
        }
    }

    private static void Igual(object esperado, object obtenido)
    {
        string a = Convert.ToString(esperado), b = Convert.ToString(obtenido);
        if (a != b) throw new Exception("se esperaba «" + a + "» y dio «" + b + "»");
    }

    private static void Contiene(string esperado, string obtenido)
    {
        if (!obtenido.Contains(esperado)) throw new Exception("falta «" + esperado + "» en «" + obtenido + "»");
    }
}
