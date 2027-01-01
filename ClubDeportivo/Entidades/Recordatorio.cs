using System;
using System.Globalization;

namespace ClubDeportivo.Entidades
{
    /// <summary>Arma el mensaje para recordar un pago pendiente.</summary>
    public static class Recordatorio
    {
        public static string Generar(string nombre, string concepto, decimal importe, DateTime vencimiento, DateTime hoy)
        {
            var cultura = CultureInfo.GetCultureInfo("es-AR");
            string fecha = vencimiento.ToString("dd/MM/yyyy", cultura);

            string cuando;
            if (vencimiento.Date < hoy.Date) cuando = "venció el " + fecha;
            else if (vencimiento.Date == hoy.Date) cuando = "vence hoy";
            else cuando = "vence el " + fecha;

            return string.Format(cultura,
                "Hola, {0}. Te recordamos que tu {1} de ${2:N2} {3}. Club Deportivo",
                nombre, concepto, importe, cuando);
        }
    }
}
