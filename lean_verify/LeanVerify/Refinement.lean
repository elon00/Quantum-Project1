import LeanVerify.Correctness
namespace LeanVerify
def quantum_project1Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_project1Mint quantum_project1Init 2 (2 * quantum_project1UnitCostWei)).isSome = true := by decide
example : quantum_project1Mint { quantum_project1Init with locked := 2 } 1 quantum_project1UnitCostWei = none := by decide
example : quantum_project1AcceptOwner quantum_project1Init 0 = none := by decide
end LeanVerify
