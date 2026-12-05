import LeanVerify.Invariants
namespace LeanVerify
theorem guardian_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guardian_kitMint st amt val = none := by
  simp [guardian_kitMint, hLock]

theorem guardian_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guardian_kitUnitCostWei) : guardian_kitMint st amt val = none := by
  unfold guardian_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem guardian_kit_zero_owner_rejected (st : ContractState) :
    guardian_kitAcceptOwner st 0 = none := by
  simp [guardian_kitAcceptOwner]
end LeanVerify
