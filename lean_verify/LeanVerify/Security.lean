import LeanVerify.Invariants
namespace LeanVerify
theorem voxelx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voxelx_runMint st amt val = none := by
  simp [voxelx_runMint, hLock]

theorem voxelx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voxelx_runUnitCostWei) : voxelx_runMint st amt val = none := by
  unfold voxelx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem voxelx_run_zero_owner_rejected (st : ContractState) :
    voxelx_runAcceptOwner st 0 = none := by
  simp [voxelx_runAcceptOwner]
end LeanVerify
