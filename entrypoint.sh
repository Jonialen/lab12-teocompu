EXERCISE_NUM=$1

# Validar que se recibió un argumento
if [ -z "$EXERCISE_NUM" ]; then
  echo "Error: No se especificó el número de ejercicio"
  exit 1
fi

# Ejecutar el ejercicio correspondiente
case $EXERCISE_NUM in
  1)
    echo "Ejercicio 1: Ordenar lista de diccionarios por key"
    ./Ejercicio1
    ;;
  2)
    echo "Ejercicio 2: Calcular potencia n-ésima de cada elemento"
    ./Ejercicio2
    ;;
  3)
    echo "Ejercicio 3: Calcular matriz transpuesta"
    ./Ejercicio3
    ;;
  4)
    echo "Ejercicio 4: Eliminar elementos indicados de una lista"
    ./Ejercicio4
    ;;
  *)
    echo "Error: Ejercicio $EXERCISE_NUM no válido"
    echo "Los ejercicios disponibles son: 1, 2, 3, 4"
    exit 1
    ;;
esac

# Verificar si la ejecución fue exitosa
if [ $? -eq 0 ]; then
  exit 0
else
  echo ""
  echo "Error al ejecutar el Ejercicio $EXERCISE_NUM"
  exit 1
fi