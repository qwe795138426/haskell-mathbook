import Data.Char (isSpace)
import Data.Ratio (denominator, numerator)
import Numeric (readFloat, readSigned)
import System.Exit (die)

primeNumber :: Integer -> Bool
primeNumber n = n >= 2 && all ((/= 0) . mod n) divisors
  where
    divisors = takeWhile (\d -> d * d <= n) [2..]

main :: IO ()
main = do
    print "n"
    input <- getLine
    case readSigned readFloat (dropWhile isSpace input) of
        [(value, rest)] | all isSpace rest ->
            print (denominator value == 1 && primeNumber (numerator value))
        _ -> die "Expected a number"
