import LeanVerify.Invariants
namespace LeanVerify
theorem bytex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bytexMint st amt val = none := by
  simp [bytexMint, hLock]

theorem bytex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bytexUnitCostWei) : bytexMint st amt val = none := by
  unfold bytexMint
  simp [Nat.not_le_of_lt hUnder]

theorem bytex_zero_owner_rejected (st : ContractState) :
    bytexAcceptOwner st 0 = none := by
  simp [bytexAcceptOwner]
end LeanVerify
