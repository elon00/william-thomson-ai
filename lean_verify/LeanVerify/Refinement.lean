import LeanVerify.Correctness
namespace LeanVerify
def william_thomson_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (william_thomson_aiDisburse william_thomson_aiInitReserve 7 200).isSome = true := by decide
example : william_thomson_aiDisburse william_thomson_aiInitReserve 9 200 = none := by decide
example : william_thomson_aiDisburse william_thomson_aiInitReserve 7 600 = none := by decide
end LeanVerify
