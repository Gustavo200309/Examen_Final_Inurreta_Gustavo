# App de Clima - Proyecto Final Computo Movil

Aplicacion Flutter multiplataforma enfocada en la consulta del clima por ciudad.

## Funcionalidades principales

- Busqueda de ciudades con formulario validado.
- Consumo de API publica de clima (Open-Meteo).
- Visualizacion de clima actual y pronostico de 5 dias.
- Manejo de estados de carga y errores en UI.
- Persistencia local de favoritos e historial con SharedPreferences.
- Navegacion entre 3 pantallas funcionales: Inicio, Favoritos e Historial.

## Arquitectura

Estructura por capas:

- `lib/presentation`: pantallas, widgets y provider (estado).
- `lib/data/services`: consumo HTTP de APIs.
- `lib/data/repositories`: abstraccion de acceso a datos.
- `lib/data/local`: persistencia local.
- `lib/data/models`: entidades/modelos.

## Requisitos tecnicos cubiertos

- Flutter con null safety.
- 3 o mas pantallas y navegacion.
- Manejo de estado con Provider.
- Persistencia local con SharedPreferences.
- Consumo de API REST publica.
- Formularios con validaciones.
- Diseno Material responsivo.

## Ejecucion

1. Instalar dependencias:

```bash
flutter pub get
```

2. Ejecutar la app:

```bash
flutter run
```

## API usada

- Geocoding: `https://geocoding-api.open-meteo.com/v1/search`
- Forecast: `https://api.open-meteo.com/v1/forecast`
