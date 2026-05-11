import System.Random (randomRIO)
import System.IO (hFlush, stdout)
import Data.Time.Clock.POSIX (getPOSIXTime)
import Numeric (showHex)

-- Gera um nome de arquivo aleatório usando timestamp e número aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Pega o timestamp atual como parte do nome
    timestamp <- getPOSIXTime
    let timestampPart = showHex (floor timestamp :: Integer) ""
    
    -- Gera um número aleatório adicional
    randomNum <- randomRIO (1000, 9999) :: IO Int
    
    return $ "arquivo_" ++ timestampPart ++ "_" ++ show randomNum ++ ".txt"

main :: IO ()
main = do
    -- Solicita entrada ao usuário
    putStr "Digite algum texto: "
    hFlush stdout
    
    -- Lê a entrada do usuário
    entrada <- getLine
    
    -- Gera um nome de arquivo aleatório
    nomeArquivo <- generateRandomFileName
    
    -- Salva a entrada no arquivo
    writeFile nomeArquivo entrada
    
    -- Informa ao usuário onde o conteúdo foi salvo
    putStrLn $ "\nConteúdo salvo no arquivo: " ++ nomeArquivo
    putStrLn $ "Conteúdo: " ++ entrada
