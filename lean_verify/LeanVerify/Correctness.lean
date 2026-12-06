import LeanVerify.Security
namespace LeanVerify
theorem vagus_nerve_pacemaker_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vagus_nerve_pacemakerMint st amt val = some st') :
    st'.totalSupply <= vagus_nerve_pacemakerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vagus_nerve_pacemakerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vagus_nerve_pacemaker_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vagus_nerve_pacemakerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vagus_nerve_pacemakerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
