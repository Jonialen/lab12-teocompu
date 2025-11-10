-- Ejercicio2.hs (Ejercicio2.hs)

-- Calcular potencia n-ésima de cada elemento

-- Eleva cada elemento de la lista a la potencia n
powerList :: Int -> [Int] -> [Int]
powerList n = map (\x -> x ^ n)

main :: IO ()
main = do
  let numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
  let n = 3
  
  putStrLn $ "Lista original: " ++ show numbers
  putStrLn $ "Potencia n = " ++ show n
  putStrLn $ "Resultado: " ++ show (powerList n numbers)
