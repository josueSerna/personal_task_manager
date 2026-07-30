# CRUD Local Storage

CRUD Local Storage es una aplicación desarrollada en Flutter que permite administrar una lista de tareas. En ella es posible crear, editar, eliminar y cambiar el estado de las tareas, guardando toda la información de manera local en el dispositivo.

Este proyecto fue desarrollado como práctica para aprender el manejo de almacenamiento local, organización del proyecto por capas, navegación entre pantallas y manejo de estado.

## Funcionalidades

* Crear nuevas tareas.
* Editar tareas existentes.
* Eliminar tareas.
* Cambiar el estado de una tarea entre pendiente y completada.
* Ver el detalle de cada tarea.
* Actualización automática de la lista de tareas al realizar cambios.
* Guarda el estado al cerrar la aplicación

## Tecnologías utilizadas

* Flutter
* Dart
* Riverpod para el manejo del estado.
* Hive para el almacenamiento local.
* GoRouter para la navegación.
* UUID para generar identificadores únicos.
* Intl para el formato de fechas.

## Estructura del proyecto

El proyecto está organizado separando la configuración, el manejo de datos, la lógica de la aplicación y la interfaz de usuario.

```text
lib/
│
├── core/
│   ├── providers/
│   └── router/
│
├── data/
│   ├── adapters/
│   ├── datasource/
│   ├── model/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   └── repositories/
│
├── presentation/
│   ├── screen/
│   └── widget/
│
└── main.dart
```

## Descripción

La aplicación inicia mostrando una lista con todas las tareas almacenadas. Desde la pantalla principal el usuario puede crear nuevas tareas, consultar su información, modificarlas, cambiar su estado o eliminarlas.

Los cambios realizados se reflejan automáticamente en la interfaz gracias al uso de Streams, permitiendo que la lista permanezca siempre actualizada sin necesidad de reiniciar la aplicación.

## Instalación

Clonar el repositorio:

```bash
git clone https://github.com/josueSerna/personal_task_manager.git
```