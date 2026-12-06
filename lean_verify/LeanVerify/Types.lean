-- Grounded in voxelx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voxelx_runUnitCostWei : Nat := 100000
def voxelx_runMaxCap : Nat := 10000
def voxelx_runDecimals : Nat := 18
inductive VoxelxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
