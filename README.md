# 🛒 Sistema de Gestión de Ventas "Comercio Ya"

📊 **Proyecto de Base de Datos Relacional en SQL**

---

## 👤 Información del Estudiante

- **Nombre:** Germán Riveros Sepúlveda  
- **Curso:** RTD-25-01-01-0002-1  
- **Jornada:** Vespertina  

---

## 📌 Descripción del Proyecto

Este proyecto documenta el diseño e implementación de un sistema de base de datos relacional para la pyme **"Comercio Ya"**, migrando desde un sistema basado en planillas (propenso a errores) hacia una solución estructurada en SQL.

El objetivo principal es mejorar:
- La **integridad de los datos**
- La **eficiencia en consultas**
- La **toma de decisiones basada en datos**

---

## 📚 Índice

- [1. Lecciones y Objetivos](#1-lecciones-y-objetivos)
- [2. Resultados y Conclusiones](#2-resultados-y-conclusiones)

---

## 1. Lecciones y Objetivos

### 🧩 Lección 1: Fundamentos y Estructura Relacional

**Qué hace:**
- Define la base teórica del sistema
- Justifica el uso de bases de datos relacionales
- Modela las tablas principales: `Clientes`, `Productos`, `Ventas`

**Resultados:**
- Base de datos SQLite inicializada
- Diagrama conceptual alineado con el negocio

---

### 👥 Lección 2: Gestión de Clientes

**Qué hace:**
- Creación de tabla `Clientes`
- Inserción de datos con `INSERT`
- Consultas con `SELECT`, `WHERE` y `LIKE`

**Resultados:**
- Búsqueda eficiente de clientes
- Optimización en la atención al cliente

---

### 🔗 Lección 3: Integridad y Relaciones

**Qué hace:**
- Creación de tablas `Productos` y `Ventas`
- Definición de claves primarias (PK) y foráneas (FK)

**Resultados:**
- Integridad referencial asegurada
- Reportes completos con `LEFT JOIN`

---

### 📈 Lección 4: Métricas de Negocio

**Qué hace:**
- Uso de funciones de agregación:
  - `SUM`
  - `AVG`
  - `COUNT`

**Resultados:**
- Total de ventas por cliente
- Facturación total
- Ticket promedio

---

### 🧠 Lección 5: Inteligencia de Datos

**Qué hace:**
- Uso de subconsultas para análisis avanzado

**Resultados:**
- Producto más vendido
- Cliente con mayor gasto
- Identificación de clientes recurrentes

---

### 📦 Lección 6: Inventario y Ciclo de Vida

**Qué hace:**
- Implementación de control de stock
- Uso de DDL y DML
- Estrategia de borrado lógico

**Resultados:**
- Actualización automática de inventario
- Conservación del historial de ventas

---

## 2. Resultados y Conclusiones

### ✅ Integridad Referencial
El sistema evita registros inválidos, asegurando consistencia en los datos.

### 📊 Escalabilidad
El modelo cumple con principios de normalización, permitiendo crecimiento sin redundancia.

### 🔍 Trazabilidad
Cada transacción es completamente rastreable, facilitando auditorías y control en tiempo real.

---

## 🛠️ Tecnologías Utilizadas

- SQL (SQLite)
- Modelamiento de datos relacional

---

## 🚀 Posibles Mejoras Futuras

- Implementación de interfaz web (Frontend)
- Integración con API REST
- Automatización de reportes
- Dashboard con visualización de datos

---

## 📄 Licencia

Este proyecto es de carácter académico.