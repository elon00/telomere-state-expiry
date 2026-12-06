-- Grounded in telomere-state-expiry (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def telomere_state_expiryUnitCostWei : Nat := 100000
def telomere_state_expiryMaxCap : Nat := 10000
def telomere_state_expiryDecimals : Nat := 18
inductive TelomereStateExpiryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
