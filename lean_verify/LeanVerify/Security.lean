import LeanVerify.Invariants
namespace LeanVerify
theorem spatialx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spatialx_kitMint st amt val = none := by
  simp [spatialx_kitMint, hLock]

theorem spatialx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spatialx_kitUnitCostWei) : spatialx_kitMint st amt val = none := by
  unfold spatialx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem spatialx_kit_zero_owner_rejected (st : ContractState) :
    spatialx_kitAcceptOwner st 0 = none := by
  simp [spatialx_kitAcceptOwner]
end LeanVerify
