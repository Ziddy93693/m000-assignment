use cardano/address.{Credential}
use cardano/assets.{PolicyId}
use cardano/certificate.{Certificate}
use cardano/governance.{ProposalProcedure, Voter}
use cardano/transaction.{Transaction, OutputReference}

validator placeholder {
  mint(_redeemer: Data, _policy_id: PolicyId, _self: Transaction) {
    todo @"mint logic goes here"
  }

  spend(_datum: Option<Data>, _redeemer: Data, _utxo: OutputReference, _self: Transaction) {
    todo @"spend logic goes here"
  }

  withdraw(_redeemer: Data, _account: Credential, _self: Transaction) {
    todo @"withdraw logic goes here"
  }

  publish(_redeemer: Data, _certificate: Certificate, _self: Transaction) {
    todo @"publish logic goes here"
  }

  vote(_redeemer: Data, _voter: Voter, _self: Transaction) {
    todo @"vote logic goes here"
  }

  propose(_redeemer: Data, _proposal: ProposalProcedure, _self: Transaction) {
    todo @"propose logic goes here"
  }

  // // If needs be, remove any of unneeded handlers above, and use:
  //
  // else(_ctx: ScriptContext) {
  //   todo @"fallback logic if none of the other purposes match"
  // }
  //
  // // You will also need an additional import:
  // //
  // // use cardano/script_context.{ScriptContext}
}

test math_check() {
  let a = 3 * 4
  trace @"Multiplying 3 by 4"
  a == 12
}

test experiment() {
  trace @"Testing a calculation"
  let result = 7 * 6
  trace @"Result calculated"
  result == 42
}

test comparison () {
  let x = 10
  let y = 5
  x > y
}

test probability() {
  let n = 10
  let individual_probability = 1 / n
  trace @"the probability is less than 1"
  individual_probability < 1
}

test test_boolean() {
  let result = (4 > 5 && 5 == 0)
  trace @"Evaluated boolean expression"
  !result  // This returns True because result is False
}
