import LeanVerify.Correctness
namespace LeanVerify
def clearing_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clearing_kitMint clearing_kitInit 2 (2 * clearing_kitUnitCostWei)).isSome = true := by decide
example : clearing_kitMint { clearing_kitInit with locked := 2 } 1 clearing_kitUnitCostWei = none := by decide
example : clearing_kitAcceptOwner clearing_kitInit 0 = none := by decide
end LeanVerify
