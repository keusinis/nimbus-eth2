# beacon_chain
# Copyright (c) 2026 Status Research & Development GmbH
# Licensed and distributed under either of
#   * MIT license (license terms in the root directory or at https://opensource.org/licenses/MIT).
#   * Apache v2 license (license terms in the root directory or at https://www.apache.org/licenses/LICENSE-2.0).
# at your option. This file may not be copied, modified, or distributed except according to those terms.

{.push raises: [], gcsafe.}

import
  nimcrypto/[hash, keccak],
  ./digest

export digest

# https://github.com/lukassta/consensus-specs/blob/v1.7.0-eip8321.2/specs/_features/eip8321/beacon-chain.md#hash-chain
const HASH_CHAIN_RANDAO_DST* = "HASH_CHAIN_RANDAO"

func compute_hash_chain_link*(value: Eth2Digest): Eth2Digest =
  var data: array[HASH_CHAIN_RANDAO_DST.len + 32, byte]
  for i in 0 ..< HASH_CHAIN_RANDAO_DST.len:
    data[i] = byte(HASH_CHAIN_RANDAO_DST[i])
  data[HASH_CHAIN_RANDAO_DST.len ..< data.len] = value.data
  keccak256.digest(data)

func compute_hash_chain_mix*(mix, reveal: Eth2Digest): Eth2Digest =
  var data: array[64, byte]
  data[0 ..< 32] = mix.data
  data[32 ..< 64] = reveal.data
  keccak256.digest(data)
