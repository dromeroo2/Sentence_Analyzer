# 🌳 Analizador, Simplificador y Traductor Sintáctico en Prolog

<div align="center">
  <img src="images/oracion.png" width="500">
</div>

## Autores
*Jorge Revenga Martín de Vidales, Víctor Ismael del Pozo Ocaña y David Romero Oñoro*

## 📖 Descripción del Proyecto
Este repositorio contiene el código fuente de la Práctica 2 de la asignatura **Conocimiento y Razonamiento Automatizado**. La aplicación implementa una gramática de cláusulas definidas (DCG) en **Prolog** para realizar el análisis sintáctico, la simplificación y la traducción de oraciones en lenguaje natural.

El proyecto permite procesar sentencias tanto en español como en inglés, dibujando su árbol sintáctico correspondiente, desglosando oraciones complejas (compuestas y subordinadas) en oraciones simples, y traduciendo el resultado al otro idioma.

## ⭐ Características Principales
* **Análisis Sintáctico con Árboles ASCII:** Generación de árboles sintácticos en la terminal para representar la estructura gramatical (grupos nominales, verbales, preposicionales, etc.) mediante el módulo de renderizado.
* **Simplificador de Oraciones:** Algoritmo capaz de transformar oraciones compuestas (coordinadas y subordinadas) en un conjunto de oraciones simples equivalentes, basándose en el análisis de su estructura.
* **Traductor Bidireccional (Español <-> Inglés):** Funcionalidad integrada para traducir sentencias de forma automática asegurando la equivalencia de estructuras sintácticas entre idiomas.
* **Optimización mediante Preprocesamiento:** El sistema preprocesa la oración para contar el número de verbos antes del análisis formal. Esto le permite enrutar rápidamente la evaluación hacia las cláusulas de oración simple o compuesta, mejorando el rendimiento.
* **Manejo de Concordancia y Unicode:** Soporte completo de codificación UTF-8 para procesar tildes y caracteres especiales, así como validación de concordancia en género, número y persona.
* **Banco de Pruebas Interactivo:** Incluye un menú interactivo con encabezados *ASCII Art* que permite seleccionar el idioma y probar el sistema contra un banco de 14 oraciones predefinidas.

<div align="center">
  <img src="images/analisis.png" width="500">
</div>


## 🗂️ Estructura del Código
El proyecto sigue una arquitectura modular separada en múltiples ficheros para facilitar su mantenimiento:
* `main.pl`: Punto de entrada del programa. Contiene el menú interactivo, la lógica de control del banco de pruebas y formatea la salida en terminal.
* `gramaticaCastellano.pl`: Define la gramática DCG y el diccionario léxico para el idioma español. Incluye reglas para oraciones simples, compuestas y el control estricto de concordancia léxica.
* `gramaticaIngles.pl`: Implementa la gramática DCG y el diccionario para el idioma inglés, adaptando las reglas sintácticas y gestionando la concordancia de número y persona.
* `traductor.pl`: Módulo transversal que establece las correspondencias (mapeo léxico y estructural) permitiendo la conversión dinámica entre las oraciones de ambas gramáticas.
* `draw.pl`: Librería auxiliar encargada de procesar las estructuras generadas por la gramática para imprimir el diagrama del árbol sintáctico.
