# 🧪 Proyecto Final – Automatización de Pruebas API con Karate

## 📌 Descripción
Este proyecto contiene la automatización de pruebas de servicios REST utilizando **Karate Framework**, **Maven** y **JUnit 5**.

Se validan endpoints públicos como:

- PetStore API
- ServeRest API

El objetivo es demostrar habilidades en pruebas automatizadas, validación de respuestas HTTP y manejo de escenarios válidos e inválidos.

---

## 🛠 Tecnologías Utilizadas

- Java 17
- Maven
- Karate Framework
- JUnit 5

---

## 📂 Estructura del Proyecto
src
└── test
├── java
│    └── runners
│         ├── StoreRunnerTest.java
│         └── UserRunnerTest.java
│
└── resources
├── features
│    ├── store.feature
│    └── user.feature
│
└── karate-config.js

target


---

## ▶️ Ejecución de Pruebas

### Ejecutar todos los tests

```bash
mvn test
Ejecutar un runner específico
mvn test -Dtest=RunnerTest
✅ Ejecutar por tags

mvn test -Dkarate.options="--tags @happy"
mvn test -Dkarate.options="--tags @unhappy"


##📊 Reportes

Karate genera reportes HTML automáticamente:

target/karate-reports/karate-summary.html

Abrir en navegador:

file:///target/karate-reports/karate-summary.html
✅ Cobertura de Pruebas

El proyecto incluye:

✔ Casos válidos (Happy Path)
✔ Casos inválidos (Unhappy Path)
✔ Validación de respuestas JSON
✔ Validación de status codes
✔ Manejo de datos dinámicos

🚀 Autor

Erick Zapata
Proyecto Final – Automatización de Pruebas API

