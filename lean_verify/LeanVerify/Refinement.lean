import LeanVerify.Correctness
namespace LeanVerify
def stanley_prusiner_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (stanley_prusiner_aiDisburse stanley_prusiner_aiInitReserve 7 200).isSome = true := by decide
example : stanley_prusiner_aiDisburse stanley_prusiner_aiInitReserve 9 200 = none := by decide
example : stanley_prusiner_aiDisburse stanley_prusiner_aiInitReserve 7 600 = none := by decide
end LeanVerify
