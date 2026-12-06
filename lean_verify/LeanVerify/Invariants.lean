import LeanVerify.Transitions
namespace LeanVerify
def stanley_prusiner_aiCurvePrice (supply : Nat) : Nat :=
  stanley_prusiner_aiInitialPrice + stanley_prusiner_aiSlope * supply
end LeanVerify
