using System;
using System.Globalization;

namespace ClubDeportivo.Entidades
{
    /// <summary>Comprobante interno de un cobro. No es una factura fiscal.</summary>
    public class ComprobantePago : IComprobante
    {
        public string Numero { get; set; }
        public string Persona { get; set; }
        public string Dni { get; set; }
        public string Concepto { get; set; }
        public decimal Importe { get; set; }
        public DateTime FechaPago { get; set; }

        public string GenerarComprobante()
        {
            var cultura = CultureInfo.GetCultureInfo("es-AR");
            return string.Join(Environment.NewLine,
                "CLUB DEPORTIVO",
                "Comprobante de pago " + Numero,
                string.Empty,
                "Nombre: " + Persona,
                "DNI: " + Dni,
                "Concepto: " + Concepto,
                "Fecha de pago: " + FechaPago.ToString("dd/MM/yyyy", cultura),
                "Importe: $" + Importe.ToString("N2", cultura),
                string.Empty,
                "Documento no válido como factura.");
        }
    }
}
