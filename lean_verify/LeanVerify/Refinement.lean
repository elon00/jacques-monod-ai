import LeanVerify.Correctness
namespace LeanVerify
def jacques_monod_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jacques_monod_aiDisburse jacques_monod_aiInitReserve 7 200).isSome = true := by decide
example : jacques_monod_aiDisburse jacques_monod_aiInitReserve 9 200 = none := by decide
example : jacques_monod_aiDisburse jacques_monod_aiInitReserve 7 600 = none := by decide
end LeanVerify
