# 🎨 Galería de Componentes Flutter

**Nombre:** [Tu nombre completo]  
**Matrícula:** [Tu matrícula]  
**Materia:** Desarrollo Móvil Integral  
**Práctica 1:** Galería de Componentes Flutter

## 📱 Descripción del Proyecto

Esta aplicación móvil presenta una galería completa de componentes visuales personalizados desarrollados en Flutter. Cada componente cuenta con múltiples variantes que demuestran diferentes estilos, colores y formas, siguiendo las mejores prácticas de diseño Material Design 3.

## 🏗️ Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── screens/
│   └── gallery_screen.dart      # Pantalla principal con la galería
└── widgets/                     # Componentes personalizados
    ├── custom_button.dart       # Botones con 3 variantes
    ├── custom_card.dart         # Tarjetas con 3 variantes
    ├── custom_avatar.dart       # Avatares con 3 formas
    ├── custom_badge.dart        # Etiquetas con 4 tipos
    ├── custom_chip.dart         # Chips con 3 estilos
    ├── custom_alert.dart        # Alertas con 4 tipos
    ├── custom_input.dart        # Campos de entrada con 3 estilos
    └── custom_progress.dart     # Indicadores de progreso con 3 tipos
```

## 📋 Componentes Implementados

| # | Componente | Variantes | Descripción |
|---|------------|-----------|-------------|
| 1 | **CustomButton** | Primary, Secondary, Outlined | Botones con diferentes estilos y colores |
| 2 | **CustomCard** | Elevated, Outlined, Filled | Tarjetas contenedoras con distintas elevaciones |
| 3 | **CustomAvatar** | Circular, Rounded, Square | Avatares con diferentes formas geométricas |
| 4 | **CustomBadge** | Info, Success, Warning, Error | Etiquetas de estado con colores semánticos |
| 5 | **CustomChip** | Default, Outlined, Colored | Chips para selección y filtrado |
| 6 | **CustomAlert** | Info, Success, Warning, Error | Alertas informativas con iconos |
| 7 | **CustomInput** | Standard, Outlined, Filled | Campos de entrada con diferentes estilos |
| 8 | **CustomProgress** | Linear, Circular, Custom | Indicadores de progreso determinados e indeterminados |

## ✨ Características Principales

### 🎨 **Diseño Consistente**
- Paleta de colores unificada basada en Material Design 3
- BorderRadius consistente de 12px en todos los componentes
- Sombras y elevaciones coherentes
- Espaciados uniformes

### 🔧 **Arquitectura Limpia**
- Uso de enums para definir variantes
- Widgets StatelessWidget para componentes puramente visuales
- Separación clara entre lógica y presentación
- Código reutilizable y mantenible

### 📱 **Experiencia de Usuario**
- Interfaz intuitiva y organizada por secciones
- Scroll suave y navegación fluida
- Componentes responsive y adaptativos
- Feedback visual claro en interacciones

## 🛠️ Tecnologías Utilizadas

- **Flutter SDK:** 3.24.0 (o superior)
- **Dart:** 3.5.0 (o superior)
- **Material Design 3**
- **Arquitectura:** StatelessWidget
- **Gestión de Estado:** Sin gestión externa (componentes puramente visuales)

## 🚀 Instrucciones para Ejecutar el Proyecto

### Prerrequisitos
- Flutter SDK instalado y configurado
- Android Studio / VS Code con extensiones de Flutter
- Emulador Android o iOS configurado

### Pasos para ejecutar

1. **Obtener dependencias:**
```bash
flutter pub get
```

2. **Verificar instalación:**
```bash
flutter doctor
```

3. **Ejecutar la aplicación:**
```bash
flutter run
```

### Dispositivos soportados
- ✅ Android (API 21+)
- ✅ iOS (iOS 11.0+)
- ✅ Web (Chrome, Firefox, Safari)

## 🎯 Funcionalidades de los Componentes

### 🔘 CustomButton
- **Primary:** Botón principal con fondo azul y texto blanco
- **Secondary:** Botón secundario con fondo gris claro
- **Outlined:** Botón con borde azul sin relleno

### 📇 CustomCard
- **Elevated:** Tarjeta con sombra pronunciada (elevation: 8)
- **Outlined:** Tarjeta con borde gris sin sombra
- **Filled:** Tarjeta con fondo gris claro

### 👤 CustomAvatar
- **Circular:** Avatar completamente redondo
- **Rounded:** Avatar cuadrado con esquinas redondeadas
- **Square:** Avatar cuadrado sin bordes redondeados

### 🏷️ CustomBadge
- **Info:** Azul (#2196F3) para información
- **Success:** Verde (#4CAF50) para éxito
- **Warning:** Naranja (#FF9800) para advertencias
- **Error:** Rojo (#F44336) para errores

### 🔖 CustomChip
- **Default:** Chip estándar con fondo gris
- **Outlined:** Chip solo con borde
- **Colored:** Chip con colores dinámicos basados en hash

### ⚠️ CustomAlert
- **Info:** Alerta informativa con fondo azul claro
- **Success:** Alerta de éxito con fondo verde claro
- **Warning:** Alerta de advertencia con fondo naranja claro
- **Error:** Alerta de error con fondo rojo claro

### ✏️ CustomInput
- **Standard:** Campo con línea inferior
- **Outlined:** Campo con borde completo
- **Filled:** Campo con fondo gris claro

### ⏳ CustomProgress
- **Linear:** Barra horizontal de progreso
- **Circular:** Indicador circular
- **Custom:** Diseño personalizado con gradiente y sombra

## 🔧 Configuración de Desarrollo

### Herramientas Recomendadas
- **VS Code** con extensiones:
  - Flutter
  - Dart
  - Flutter Widget Snippets
- **Android Studio** con plugins de Flutter

### Comandos Útiles
```bash
# Análisis de código
flutter analyze

# Formateo de código
flutter format .

# Construcción para producción
flutter build apk

# Tests (cuando se implementen)
flutter test
```

## 📝 Versiones

- **v1.0.0** - Implementación inicial de los 8 componentes base

## 👨‍💻 Desarrollado por

**Jaime Castañeda Rodriguez**  
**Matrícula:** I20223tn088   
**Fecha:** Noviembre 2025

---
