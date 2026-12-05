import LeanVerify.Security
namespace LeanVerify
theorem chronos_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chronos_kitMint st amt val = some st') :
    st'.totalSupply <= chronos_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chronos_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chronos_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chronos_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chronos_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
