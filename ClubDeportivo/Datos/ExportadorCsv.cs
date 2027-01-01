using System;
using System.Data;
using System.Linq;
using System.Text;

namespace ClubDeportivo.Datos
{
    /// <summary>
    /// Convierte un listado en texto CSV. Usa punto y coma, el separador
    /// que espera Excel con la configuración regional de Argentina.
    /// </summary>
    internal static class ExportadorCsv
    {
        private const string Separador = ";";

        public static string Generar(DataTable tabla)
        {
            var csv = new StringBuilder();
            csv.Append(string.Join(Separador,
                tabla.Columns.Cast<DataColumn>().Select(c => Escapar(c.ColumnName))));
            csv.Append("\r\n");

            foreach (DataRow fila in tabla.Rows)
            {
                csv.Append(string.Join(Separador,
                    fila.ItemArray.Select(valor => Escapar(Convert.ToString(valor)))));
                csv.Append("\r\n");
            }

            return csv.ToString();
        }

        private static string Escapar(string valor)
        {
            bool necesitaComillas = valor.Contains(Separador) || valor.Contains("\"")
                || valor.Contains("\n") || valor.Contains("\r");
            return necesitaComillas ? "\"" + valor.Replace("\"", "\"\"") + "\"" : valor;
        }
    }
}
