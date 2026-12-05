import LeanVerify.Transitions
namespace LeanVerify
def jacques_monod_aiCurvePrice (supply : Nat) : Nat :=
  jacques_monod_aiInitialPrice + jacques_monod_aiSlope * supply
end LeanVerify
