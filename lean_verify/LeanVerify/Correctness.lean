import LeanVerify.Security
namespace LeanVerify
theorem quantum_project1_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : quantum_project1Mint st amt val = some st') :
    st'.totalSupply <= quantum_project1MaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold quantum_project1Mint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem quantum_project1_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : quantum_project1Mint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold quantum_project1Mint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
