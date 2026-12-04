import LeanVerify.Invariants
namespace LeanVerify
theorem proofx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : proofxMint st amt val = none := by
  simp [proofxMint, hLock]

theorem proofx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * proofxUnitCostWei) : proofxMint st amt val = none := by
  unfold proofxMint
  simp [Nat.not_le_of_lt hUnder]

theorem proofx_zero_owner_rejected (st : ContractState) :
    proofxAcceptOwner st 0 = none := by
  simp [proofxAcceptOwner]
end LeanVerify
