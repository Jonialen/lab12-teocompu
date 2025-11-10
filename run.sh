#!/bin/bash

set -e  # Detener si hay algún error

IMAGE_NAME="laboratorio12-haskell"

# Validar que se proporcionó un argumento
if [ -z "$1" ]; then
  echo "Error: Debe especificar el número de ejercicio"
  echo ""
  echo "Uso: ./run.sh [1-4]"
  echo ""
  echo "Ejemplos:"
  echo "  ./run.sh 1  # Ejecuta el Ejercicio 1"
  echo "  ./run.sh 2  # Ejecuta el Ejercicio 2"
  exit 1
fi

# Validar que el argumento sea un número entre 1 y 4
if ! [[ "$1" =~ ^[1-4]$ ]]; then
  echo "Error: El número de ejercicio debe ser 1, 2, 3 o 4"
  exit 1
fi

echo "Laboratorio 12 - Ejercicios Haskell"
echo ""

# Verificar si la imagen Docker existe
if [[ "$(docker images -q $IMAGE_NAME 2> /dev/null)" == "" ]]; then
  echo "Construyendo la imagen Docker por primera vez..."
  echo "Este proceso puede tardar unos minutos..."
  echo ""
  
  docker build -t $IMAGE_NAME .
  
  if [ $? -eq 0 ]; then
    echo ""
    echo "Imagen construida exitosamente"
  else
    echo ""
    echo "Error al construir la imagen Docker"
    exit 1
  fi
else
  echo "Imagen Docker encontrada: $IMAGE_NAME"
fi

echo ""
echo "▶ Ejecutando Ejercicio $1..."
echo ""

# Ejecutar el contenedor
# --rm: Elimina el contenedor automáticamente cuando termina
# $IMAGE_NAME: Nombre de la imagen a usar
# "$1": Pasa el número de ejercicio al contenedor
docker run --rm $IMAGE_NAME "$1"

echo ""
echo "Ejecución completada"