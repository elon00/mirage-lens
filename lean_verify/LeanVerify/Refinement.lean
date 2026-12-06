import LeanVerify.Correctness
namespace LeanVerify
def mirage_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mirage_lensMint mirage_lensInit 2 (2 * mirage_lensUnitCostWei)).isSome = true := by decide
example : mirage_lensMint { mirage_lensInit with locked := 2 } 1 mirage_lensUnitCostWei = none := by decide
example : mirage_lensAcceptOwner mirage_lensInit 0 = none := by decide
end LeanVerify
