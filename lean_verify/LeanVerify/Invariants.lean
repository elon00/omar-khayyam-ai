import LeanVerify.Transitions
namespace LeanVerify
def omar_khayyam_aiCurvePrice (supply : Nat) : Nat :=
  omar_khayyam_aiInitialPrice + omar_khayyam_aiSlope * supply
end LeanVerify
