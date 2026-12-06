import LeanVerify.Correctness
namespace LeanVerify
def omar_khayyam_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (omar_khayyam_aiDisburse omar_khayyam_aiInitReserve 7 200).isSome = true := by decide
example : omar_khayyam_aiDisburse omar_khayyam_aiInitReserve 9 200 = none := by decide
example : omar_khayyam_aiDisburse omar_khayyam_aiInitReserve 7 600 = none := by decide
end LeanVerify
