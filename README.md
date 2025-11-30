# Gestión de Productos - Aplicación Flutter Offline

Aplicación Flutter multiplataforma para gestión de productos con almacenamiento offline. Funciona en Android, iOS, Windows, Linux, macOS y Web.

## Características

- CRUD completo de productos (Crear, Leer, Actualizar, Eliminar)
- Funciona completamente offline en todas las plataformas
- Interfaz responsive y moderna
- Tema claro y oscuro automático
- Base de datos local según plataforma

## Tecnologías Utilizadas

### Base de Datos

- **SQLite**: Para Android, iOS, Windows, Linux y macOS
  - `sqflite`: Paquete para SQLite en móviles
  - `sqflite_common_ffi`: Paquete para SQLite en escritorio

- **Hive**: Para Web (usa IndexedDB)
  - `hive`: Base de datos NoSQL ligera
  - `hive_flutter`: Integración con Flutter

### Dependencias Principales

- `sqflite: ^2.3.0` - SQLite para móviles
- `sqflite_common_ffi: ^2.3.0` - SQLite para escritorio
- `hive: ^2.2.3` - Base de datos para Web
- `hive_flutter: ^1.1.0` - Integración Hive con Flutter
- `path: ^1.8.3` - Manejo de rutas de archivos
- `path_provider: ^2.1.1` - Obtener rutas del sistema

## Estructura del Proyecto

```
lib/
├── database/
│   ├── database_service.dart       # Interfaz abstracta
│   ├── database_io_impl.dart       # Implementación SQLite
│   ├── database_web_impl.dart      # Implementación Hive
│   └── database.dart               # Selector de implementación
├── models/
│   └── producto.dart                # Modelo de datos
├── screens/
│   ├── home_screen.dart             # Lista de productos
│   ├── producto_form_screen.dart    # Formulario crear/editar
│   └── producto_detail_screen.dart  # Detalles del producto
├── routes/
│   └── app_routes.dart              # Configuración de rutas
├── theme/
│   └── app_theme.dart               # Tema de la aplicación
└── main.dart                        # Punto de entrada
```

## Arquitectura de Base de Datos

La aplicación usa un patrón de diseño que permite cambiar la implementación de base de datos según la plataforma:

### DatabaseService (Interfaz)

Define los métodos que todas las implementaciones deben cumplir:
- `init()` - Inicializar la base de datos
- `getProductos()` - Obtener todos los productos
- `getProducto(id)` - Obtener un producto por ID
- `insertProducto(producto)` - Insertar un nuevo producto
- `updateProducto(producto)` - Actualizar un producto
- `deleteProducto(id)` - Eliminar un producto
- `close()` - Cerrar la conexión

### DatabaseIoImpl (SQLite)

Implementación para Android, iOS, Windows, Linux y macOS:
- Usa SQLite como motor de base de datos
- Almacena datos en archivo local
- Soporta consultas SQL completas

### DatabaseWebImpl (Hive)

Implementación para Web:
- Usa Hive que internamente usa IndexedDB del navegador
- Funciona completamente offline en el navegador
- Almacena datos en el navegador del usuario

### Selector Automático

El archivo `database.dart` usa imports condicionales de Dart para seleccionar automáticamente la implementación correcta:
- Si se compila para Web: usa `database_web_impl.dart`
- Si se compila para otras plataformas: usa `database_io_impl.dart`

## Modelo de Datos

El modelo `Producto` contiene:
- `id`: Identificador único (opcional para nuevos productos)
- `nombre`: Nombre del producto
- `descripcion`: Descripción del producto
- `precio`: Precio del producto
- `cantidad`: Cantidad disponible
- `fechaCreacion`: Fecha y hora de creación

## Funcionalidades

### Pantalla Principal (HomeScreen)

- Lista todos los productos usando ListView
- Muestra información en Cards con ListTiles
- Permite refrescar la lista
- Acciones por producto: Ver detalles, Editar, Eliminar
- Botón flotante para agregar nuevos productos

### Formulario de Producto (ProductoFormScreen)

- Crear nuevos productos
- Editar productos existentes
- Validación de campos
- Interfaz con Cards para organizar la información

### Detalles del Producto (ProductoDetailScreen)

- Muestra toda la información del producto
- Permite editar desde aquí
- Permite eliminar con confirmación
- Diseño con Cards informativos

## Instalación

1. Clonar o descargar el proyecto
2. Ejecutar `flutter pub get` para instalar dependencias
3. Ejecutar `flutter run` para iniciar la aplicación

## Uso

1. Al iniciar la aplicación, se muestra la lista de productos (vacía al inicio)
2. Presionar el botón "+" para agregar un nuevo producto
3. Llenar el formulario y guardar
4. Los productos se muestran en la lista principal
5. Tocar un producto para ver sus detalles
6. Desde el menú de opciones se puede editar o eliminar

## Plataformas Soportadas

- Android: SQLite local
- iOS: SQLite local
- Windows: SQLite local
- Linux: SQLite local
- macOS: SQLite local
- Web: Hive con IndexedDB (offline)

## Notas Técnicas

- La aplicación detecta automáticamente la plataforma y usa la base de datos apropiada
- Todos los datos se almacenan localmente, no requiere conexión a internet
- El tema se adapta automáticamente al tema del sistema (claro/oscuro)
- Las rutas están configuradas con nombres para facilitar la navegación
