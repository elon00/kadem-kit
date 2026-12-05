import LeanVerify.Invariants
namespace LeanVerify
theorem kadem_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kadem_kitMint st amt val = none := by
  simp [kadem_kitMint, hLock]

theorem kadem_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kadem_kitUnitCostWei) : kadem_kitMint st amt val = none := by
  unfold kadem_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem kadem_kit_zero_owner_rejected (st : ContractState) :
    kadem_kitAcceptOwner st 0 = none := by
  simp [kadem_kitAcceptOwner]
end LeanVerify
