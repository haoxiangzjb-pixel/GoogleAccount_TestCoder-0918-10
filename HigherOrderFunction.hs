module HigherOrderFunction where

import System.Random
import Control.Monad
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandomly :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomly f xs = do
    randomName <- generateRandomName
    let result = map f xs
    writeFile (randomName ++ ".txt") (intercalate "\n" (map show result))
    putStrLn $ "Resultado guardado en " ++ randomName ++ ".txt"

-- Genera un nombre aleatorio para el archivo
generateRandomName :: IO String
generateRandomName = do
    randomPart <- replicateM 10 (randomRIO ('a', 'z'))
    return $ "output_" ++ randomPart