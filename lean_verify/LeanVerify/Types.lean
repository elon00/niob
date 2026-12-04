-- Grounded in niob (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def niobUnitCostWei : Nat := 1
def niobMaxCap : Nat := 10000
def niobDecimals : Nat := 9
inductive NiobErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
