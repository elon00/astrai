-- Grounded in astrai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def astraiUnitCostWei : Nat := 1
def astraiMaxCap : Nat := 10000
def astraiDecimals : Nat := 9
inductive AstraiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
