import LeanVerify.Transitions
namespace LeanVerify
def ilya_prigogine_aiCurvePrice (supply : Nat) : Nat :=
  ilya_prigogine_aiInitialPrice + ilya_prigogine_aiSlope * supply
end LeanVerify
