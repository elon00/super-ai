import LeanVerify.Correctness
namespace LeanVerify
def super_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (super_aiMint super_aiInit 2 (2 * super_aiUnitCostWei)).isSome = true := by decide
example : super_aiMint { super_aiInit with locked := 2 } 1 super_aiUnitCostWei = none := by decide
example : super_aiAcceptOwner super_aiInit 0 = none := by decide
end LeanVerify
