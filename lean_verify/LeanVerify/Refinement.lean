import LeanVerify.Correctness
namespace LeanVerify
def proofxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (proofxMint proofxInit 2 (2 * proofxUnitCostWei)).isSome = true := by decide
example : proofxMint { proofxInit with locked := 2 } 1 proofxUnitCostWei = none := by decide
example : proofxAcceptOwner proofxInit 0 = none := by decide
end LeanVerify
