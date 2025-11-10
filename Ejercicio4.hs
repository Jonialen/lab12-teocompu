-- Ejercicio4.hs (Ejercicio4.hs)

-- Eliminar elementos indicados de una lista

-- Filtra elementos que no están en la lista de eliminación
removeElements :: Eq a => [a] -> [a] -> [a]
removeElements toRemove = filter (\x -> not (x `elem` toRemove))

main :: IO ()
main = do
  let colors = ["rojo", "verde", "azul", "amarillo", "gris", "blanco", "negro"]
  let toRemove = ["amarillo", "café", "blanco"]
  
  putStrLn $ "Lista original: " ++ show colors
  putStrLn $ "Elementos a eliminar: " ++ show toRemove
  putStrLn $ "Lista resultante: " ++ show (removeElements toRemove colors)
