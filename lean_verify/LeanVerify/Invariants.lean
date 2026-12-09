import LeanVerify.Transitions
namespace LeanVerify
def quantum_project1SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_project1MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
