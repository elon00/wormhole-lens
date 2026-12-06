import LeanVerify.Invariants
namespace LeanVerify
theorem wormhole_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wormhole_lensMint st amt val = none := by
  simp [wormhole_lensMint, hLock]

theorem wormhole_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wormhole_lensUnitCostWei) : wormhole_lensMint st amt val = none := by
  unfold wormhole_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem wormhole_lens_zero_owner_rejected (st : ContractState) :
    wormhole_lensAcceptOwner st 0 = none := by
  simp [wormhole_lensAcceptOwner]
end LeanVerify
