-- Grounded in Quantum-Project1 (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, quantum_gates.py)
namespace LeanVerify
def quantum_project1UnitCostWei : Nat := 100000
def quantum_project1MaxCap : Nat := 10000
def quantum_project1Decimals : Nat := 18
inductive QuantumProject1Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
