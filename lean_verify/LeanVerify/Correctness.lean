import LeanVerify.Security
namespace LeanVerify
theorem flee_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fleeMint st amt val = some st') :
    st'.totalSupply <= fleeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fleeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem flee_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fleeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fleeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
