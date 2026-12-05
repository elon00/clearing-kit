import LeanVerify.Invariants
namespace LeanVerify
theorem clearing_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clearing_kitMint st amt val = none := by
  simp [clearing_kitMint, hLock]

theorem clearing_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clearing_kitUnitCostWei) : clearing_kitMint st amt val = none := by
  unfold clearing_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem clearing_kit_zero_owner_rejected (st : ContractState) :
    clearing_kitAcceptOwner st 0 = none := by
  simp [clearing_kitAcceptOwner]
end LeanVerify
