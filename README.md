# Club Deportivo, aplicación de escritorio

Programa para la administración de un club que no tenía un sistema para controlar socios, cuotas y visitas. Trabajo grupal de la Tecnicatura Superior en Desarrollo de Software (IFTS 29), 2026.

![Portal con las cinco funciones del programa](docs/imagenes/portal.png)

| Cobro de cuota | Registro de visita |
|---|---|
| ![Cobro de la cuota de un socio](docs/imagenes/cuota.png) | ![Registro de la visita de un no socio](docs/imagenes/visita.png) |

## Qué hace
- Ingreso con usuario y contraseña.
- Inscripción de socios, con actividad, horario y plan quincenal o mensual.
- Registro y cobro de visitas de no socios, con el importe según la actividad.
- Cobro de cuotas y registro del apto físico.
- Listados con filtros por actividad, deudores y vencimientos del día.

## Reglas
- **Inhabilitación:** al abrir el programa, los socios con la cuota vencida quedan inhabilitados.
- **Reactivación:** el socio vuelve a estar activo cuando paga.
- **Próximo vencimiento:** se cuenta desde el vencimiento anterior, no desde el día del pago. Pagar tarde no regala días.
- **DNI:** no se puede inscribir dos veces a la misma persona.

## Cómo está hecha
- C# con Windows Forms, sobre .NET Framework 4.7.2, y MySQL.
- Tres partes: formularios, entidades (`Persona`, `Socio`, `NoSocio`, `Cuota`) y repositorios de datos.
- Altas, cobros, ingreso e inhabilitación con procedimientos almacenados y transacciones.
- Configuración de la conexión en un solo lugar (patrón Singleton), con los datos del servidor pedidos al iniciar.

## Cómo probarla
1. Crear la base de datos en MySQL con el script `base/proyecto.sql`.
2. Abrir `ClubDeportivo.slnx` en Visual Studio y restaurar los paquetes NuGet.
3. Ejecutar, ingresar los datos del servidor y entrar con el usuario de prueba: `Admin` / `1234`.

Las personas que trae el script son ficticias.

## Mi parte
Diseño inicial, diagramas, conexión a la base de datos, entidades y primera versión de la interfaz. La hicimos en grupo: el historial muestra el trabajo de cada uno.

## Qué mejoraría
- Programar los botones que quedaron sin función: imprimir factura y, en el listado, exportar a CSV, enviar recordatorio y registrar pago.
- Pedir el apto físico antes de completar la inscripción.
- Guardar la configuración del servidor en lugar de pedirla al iniciar.
- Cifrar las contraseñas y sumar pruebas automáticas.
