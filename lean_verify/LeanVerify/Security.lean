import LeanVerify.Invariants
namespace LeanVerify
theorem niob_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : niobMint st amt val = none := by
  simp [niobMint, hLock]

theorem niob_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * niobUnitCostWei) : niobMint st amt val = none := by
  unfold niobMint
  simp [Nat.not_le_of_lt hUnder]

theorem niob_zero_owner_rejected (st : ContractState) :
    niobAcceptOwner st 0 = none := by
  simp [niobAcceptOwner]
end LeanVerify
