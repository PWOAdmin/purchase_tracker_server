with Currency;
use Currency;

package Money is

Type Price_Type is delta 0.01 digits 12 range 0.00 .. 10_000_000.00;

type Money is record
      Amount   : Price_Type;
      Currency : Currency_Type;
end record;

function "+" (L, R : Money) return Money;
function "-" (L, R : Money) return Money;
function "=" (L, R: Money) return Boolean;

end Money;