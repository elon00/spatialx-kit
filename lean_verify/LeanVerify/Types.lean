-- Grounded in spatialx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spatialx_kitUnitCostWei : Nat := 100000
def spatialx_kitMaxCap : Nat := 10000
def spatialx_kitDecimals : Nat := 18
inductive SpatialxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
