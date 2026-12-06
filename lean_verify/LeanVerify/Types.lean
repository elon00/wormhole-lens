-- Grounded in wormhole-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wormhole_lensUnitCostWei : Nat := 100000
def wormhole_lensMaxCap : Nat := 10000
def wormhole_lensDecimals : Nat := 18
inductive WormholeLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
