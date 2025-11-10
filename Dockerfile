# Usa la imagen oficial de Haskell
FROM haskell:latest

# Establece el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copia todos los archivos del proyecto al contenedor
COPY Ejercicio1.hs Ejercicio2.hs Ejercicio3.hs Ejercicio4.hs ./
COPY entrypoint.sh ./

# Dar permisos de ejecución al script
RUN chmod +x entrypoint.sh

# Compila todos los ejercicios de Haskell
# Esto crea los binarios: Ejercicio1, Ejercicio2, Ejercicio3, Ejercicio4
RUN ghc -o Ejercicio1 Ejercicio1.hs && \
    ghc -o Ejercicio2 Ejercicio2.hs && \
    ghc -o Ejercicio3 Ejercicio3.hs && \
    ghc -o Ejercicio4 Ejercicio4.hs

# Define el script que se ejecutará cuando el contenedor inicie
ENTRYPOINT ["/bin/bash", "./entrypoint.sh"]