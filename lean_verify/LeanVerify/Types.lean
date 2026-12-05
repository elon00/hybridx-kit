-- Grounded in hybridx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hybridx_kitUnitCostWei : Nat := 100000
def hybridx_kitMaxCap : Nat := 10000
def hybridx_kitDecimals : Nat := 18
inductive HybridxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
