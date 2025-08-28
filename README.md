# clean_architecture

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

Esta app incluye una notificación webhook cuando se crea una tarea (sirve para demostrar inyección de dependencias).
Se usa webhook.site
 para visualizar el POST.

Cómo probar

Abre https://webhook.site
 y copia  “API URL” (formato: https://webhook.site/<tu-uuid>).

Nota: no usar las URLs de view ni token; debe ser la corta con solo el UUID.

Ejecutar la app fuera del navegador (Android/iOS/Windows/Linux/macOS) pasando la URL por --dart-define:

flutter run -



Si no pasas WEBHOOK_URL, la app usa un notificador “Noop” (no envía nada) y funciona igual.

Crea una nueva tarea (el webhook se dispara solo en create).
En la bandeja de webhook.site verás un POST con un JSON como:

{
  "event": "task_created",
  "payload": { "id": "...", "title": "Mi tarea", "priority": 2 }
}

O Usar la url del proyecto si aun esta vigente si no ha expirado simplemente flutter run, usando emulador obligtario 
al crear ir a la url y corroborar la notificacion de post.