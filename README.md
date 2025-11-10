## Repositorio

**Link:** https://github.com/Jonialen/lab12-teocompu.git

## Contenido del Repositorio

- `Ejercicio1.hs` - Ordenar lista de diccionarios por key
- `Ejercicio2.hs` - Calcular potencia n-ésima de elementos
- `Ejercicio3.hs` - Calcular matriz transpuesta
- `Ejercicio4.hs` - Eliminar elementos de una lista
- `run.sh` - Script bash para ejecutar automáticamente los ejercicios dentro de Docker
- `Dockerfile` - Archivo para construir y ejecutar el entorno en Docker
- `README.md` - Este archivo

## Requisitos

- **Docker** instalado en tu sistema (recomendado)
- Opcional: **GHC** (Glasgow Haskell Compiler) versión 8.0 o superior, si deseas ejecutar localmente

### Verificar instalación de Docker

```bash
docker --version
```

## Ejecución automática con Docker

Este proyecto incluye un script (`run.sh`) que se encarga de **construir el contenedor y ejecutar los ejercicios** dentro de Docker.

No necesitas instalar Haskell ni compilar manualmente los archivos.

### Primer uso

Otorga permisos de ejecución al script:

```bash
chmod +x run.sh
```

### ▶ Ejecutar un ejercicio

Simplemente corre el siguiente comando desde la raíz del proyecto:

```bash
./run.sh 1
```

Donde el número corresponde al ejercicio que deseas ejecutar (1–4).

Ejemplos:

```bash
./run.sh 1   # Ejecuta Ejercicio1.hs
./run.sh 2   # Ejecuta Ejercicio2.hs
./run.sh 3   # Ejecuta Ejercicio3.hs
./run.sh 4   # Ejecuta Ejercicio4.hs
```

El script automáticamente:

1. Verifica si la imagen Docker existe.
2. La construye si es la primera vez.
3. Ejecuta el ejercicio correspondiente dentro del contenedor.

## Compilación y ejecución (modo local, opcional)

Si prefieres no usar Docker, también puedes compilar y ejecutar los archivos manualmente.

### Compilar

```bash
ghc Ejercicio1.hs
ghc Ejercicio2.hs
ghc Ejercicio3.hs
ghc Ejercicio4.hs
```

### Ejecutar

```bash
./Ejercicio1
./Ejercicio2
./Ejercicio3
./Ejercicio4
```

O directamente con `runhaskell` sin compilar:

```bash
runhaskell Ejercicio1.hs
runhaskell Ejercicio2.hs
runhaskell Ejercicio3.hs
runhaskell Ejercicio4.hs
```

## Video Demostración

**Link al video:** https://youtu.be/LqrFyUg9aDs
