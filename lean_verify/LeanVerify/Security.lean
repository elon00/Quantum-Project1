import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_project1_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_project1Mint st amt val = none := by
  simp [quantum_project1Mint, hLock]

theorem quantum_project1_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_project1UnitCostWei) : quantum_project1Mint st amt val = none := by
  unfold quantum_project1Mint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_project1_zero_owner_rejected (st : ContractState) :
    quantum_project1AcceptOwner st 0 = none := by
  simp [quantum_project1AcceptOwner]
end LeanVerify
