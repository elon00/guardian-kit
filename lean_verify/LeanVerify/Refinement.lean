import LeanVerify.Correctness
namespace LeanVerify
def guardian_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guardian_kitMint guardian_kitInit 2 (2 * guardian_kitUnitCostWei)).isSome = true := by decide
example : guardian_kitMint { guardian_kitInit with locked := 2 } 1 guardian_kitUnitCostWei = none := by decide
example : guardian_kitAcceptOwner guardian_kitInit 0 = none := by decide
end LeanVerify
