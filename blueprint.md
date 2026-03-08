
# Proyecto de Aplicación Flutter: Gestión de Clientes

## Visión General

El objetivo de este proyecto es construir una aplicación Flutter con una interfaz de usuario moderna y funcional para la autenticación y gestión de clientes. La aplicación cuenta con una pantalla de inicio de sesión, un home con un listado de clientes y una pantalla de detalle por cliente.

## Diseño y Estilo

La aplicación sigue una estética moderna y limpia, con los siguientes elementos de diseño:

*   **Paleta de Colores:**
    *   **Primario:** Un azul profundo (`Theme.of(context).colorScheme.primary`) se utiliza como color de fondo principal, proporcionando una apariencia consistente en toda la app.
    *   **Texto y Títulos:** El blanco es el color principal para el texto, asegurando la legibilidad sobre los fondos oscuros.

*   **Fondo Animado Dinámico:**
    *   Se ha implementado un fondo animado global (`AnimatedBackground`) que se muestra en todas las pantallas principales.
    *   Este fondo consiste en múltiples circunferencias con bordes blancos y un centro transparente que se desplazan suavemente por la pantalla de forma aleatoria.
    *   El efecto añade una capa de profundidad visual y dinamismo a la interfaz, creando una experiencia de usuario más moderna y atractiva sin distraer del contenido principal.

*   **Tipografía:** Se utiliza la tipografía por defecto de Material Design, con énfasis en la jerarquía visual mediante diferentes tamaños y grosores de fuente.

*   **Componentes:**
    *   Se utilizan componentes de Material Design 3, como `Card`, `ElevatedButton`, y `TextFormField`.
    *   Los bordes son redondeados (`BorderRadius.circular(15.0)`) para una apariencia suave y moderna.

## Características Implementadas

### Versión Actual (v1.5)

*   **Mejora de la Interfaz de Usuario Global:**
    *   **Fondo Animado:** Se ha añadido un fondo dinámico con círculos en movimiento a todas las pantallas de la aplicación para crear una experiencia visual más rica y cohesiva.

*   **Flujo de Autenticación:**
    *   **Pantalla de Inicio de Sesión (`login_screen.dart`):** Permite a los usuarios ingresar sus credenciales en una tarjeta flotante.

*   **Pantalla de Inicio (`home_screen.dart`):**
    *   **Listado de Clientes:** Muestra una lista de clientes con paginación.
    *   **Búsqueda y Menú:** Incluye una barra de búsqueda y un menú lateral de navegación.

*   **Pantalla de Detalles del Cliente (`client_detail_screen.dart`):**
    *   **Panel de Características:** Presenta opciones en tarjetas interactivas.

*   **Pantalla de Selección de Idioma (`language_screen.dart`):**
    *   **Menú Desplegable:** Permite al usuario seleccionar un idioma (Español o Inglés).
    *   **Botón de Confirmación:** Un botón "Aceptar" para confirmar la selección.

## Plan de Trabajo Actual

*   Implementar la lógica completa para el cambio de idioma en toda la aplicación.
*   Implementar la funcionalidad de navegación para las 4 tarjetas restantes en la `ClientDetailScreen`.
*   Desarrollar las pantallas correspondientes a "cotizaciones" y "proveedores".
*   Implementar la lógica de búsqueda de productos en la `create_product_screen.dart`.
*   Implementar la lógica de búsqueda de clientes en la `HomeScreen`.
*   Conectar la aplicación a una fuente de datos real.
