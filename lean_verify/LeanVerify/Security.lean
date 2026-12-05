import LeanVerify.Invariants
namespace LeanVerify
theorem chronos_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chronos_kitMint st amt val = none := by
  simp [chronos_kitMint, hLock]

theorem chronos_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chronos_kitUnitCostWei) : chronos_kitMint st amt val = none := by
  unfold chronos_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem chronos_kit_zero_owner_rejected (st : ContractState) :
    chronos_kitAcceptOwner st 0 = none := by
  simp [chronos_kitAcceptOwner]
end LeanVerify
