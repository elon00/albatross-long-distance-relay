import LeanVerify.Security
namespace LeanVerify
theorem albatross_long_distance_relay_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : albatross_long_distance_relayMint st amt val = some st') :
    st'.totalSupply <= albatross_long_distance_relayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold albatross_long_distance_relayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem albatross_long_distance_relay_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : albatross_long_distance_relayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold albatross_long_distance_relayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
