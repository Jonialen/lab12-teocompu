-- Ejercicio3.hs (Ejercicio3.hs)

-- Calcular matriz transpuesta

-- Transpone una matriz (intercambia filas por columnas)
transposeMatrix :: [[a]] -> [[a]]
transposeMatrix [] = []
transposeMatrix ([]:_) = []
transposeMatrix m = (\rows -> map head rows) m : transposeMatrix (map tail m)

main :: IO ()
main = do
  let x = [ [1, 2]
          , [3, 4]
          , [5, 6]
          ]
  
  putStrLn "Matriz original X:"
  mapM_ print x
  
  putStrLn "\nMatriz transpuesta X^T:"
  mapM_ print (transposeMatrix x)
