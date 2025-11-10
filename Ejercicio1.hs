-- Ejercicio1.hs (Ejercicio1.hs)

-- Ordenar lista de diccionarios por key
import Data.List (sortBy)

data Car = Car { make :: String, model :: String, color :: String }
  deriving (Show, Eq)

-- Ordena lista de Cars por el campo 'model'
sortCarsByModel :: [Car] -> [Car]
sortCarsByModel = sortBy (\c1 c2 -> compare (model c1) (model c2))

main :: IO ()
main = do
  let cars = [ Car "Nokia" "216" "Black"
             , Car "Mi Max" "2" "Gold"
             , Car "Samsung" "7" "Blue"
             ]
  
  putStrLn "Lista original:"
  mapM_ print cars
  
  putStrLn "\nLista ordenada por 'model':"
  mapM_ print (sortCarsByModel cars)
