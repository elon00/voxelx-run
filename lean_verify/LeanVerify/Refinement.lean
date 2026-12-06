import LeanVerify.Correctness
namespace LeanVerify
def voxelx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voxelx_runMint voxelx_runInit 2 (2 * voxelx_runUnitCostWei)).isSome = true := by decide
example : voxelx_runMint { voxelx_runInit with locked := 2 } 1 voxelx_runUnitCostWei = none := by decide
example : voxelx_runAcceptOwner voxelx_runInit 0 = none := by decide
end LeanVerify
