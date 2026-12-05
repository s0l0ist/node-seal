# [node-seal](https://github.com/s0l0ist/node-seal)

[![npm version](https://badge.fury.io/js/node-seal.svg)](https://www.npmjs.com/package/node-seal)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![FOSSA Status](https://app.fossa.com/api/projects/git%2Bgithub.com%2Fs0l0ist%2Fnode-seal.svg?type=shield&issueType=license)](https://app.fossa.com/projects/git%2Bgithub.com%2Fs0l0ist%2Fnode-seal?ref=badge_shield&issueType=license)

Homomorphic encryption for TypeScript and JavaScript, powered by Microsoft SEAL
**4.7.3** and WebAssembly. Compute on encrypted data, then decrypt the result
with the secret key.

## Install

```sh
npm install node-seal
```

## Quick start

Encrypt three integers, double them while encrypted, and decrypt the result.
This example uses BFV, which supports exact integer arithmetic.

Save it as `example.mjs`, then run `node example.mjs`.

```javascript
import SEAL from 'node-seal'

const seal = await SEAL()

// Configure BFV for integer arithmetic.
const degree = 4096
const security = seal.SecLevelType.tc128

using parameters = new seal.EncryptionParameters(seal.SchemeType.bfv)
using coeffModulus = seal.CoeffModulus.BFVDefault(degree, security)
using plainModulus = seal.PlainModulus.Batching(degree, 20)

parameters.setPolyModulusDegree(degree)
parameters.setCoeffModulus(coeffModulus)
parameters.setPlainModulus(plainModulus)

using context = new seal.SEALContext(parameters, true, security)
if (!context.parametersSet()) {
  throw new Error(context.parameterErrorMessage())
}

// Generate the keys.
using keygen = new seal.KeyGenerator(context)
using publicKey = keygen.createPublicKey()
using secretKey = keygen.secretKey()

// Encode the integers and encrypt them with the public key.
const values = BigInt64Array.from([1n, 2n, 3n])
using encoder = new seal.BatchEncoder(context)
using plaintext = new seal.Plaintext()
encoder.encode(values, plaintext)

using encryptor = new seal.Encryptor(context, publicKey)
using ciphertext = new seal.Ciphertext()
encryptor.encrypt(plaintext, ciphertext)

// Double each encrypted value by adding the ciphertext to itself.
using evaluator = new seal.Evaluator(context)
evaluator.addInplace(ciphertext, ciphertext)

// Decrypt with the secret key and decode the result.
using decryptor = new seal.Decryptor(context, secretKey)
using decrypted = new seal.Plaintext()
decryptor.decrypt(ciphertext, decrypted)

const decoded = encoder.decodeBigInt64(decrypted)
console.log(Array.from(decoded.slice(0, values.length)))
// [2n, 4n, 6n]
```

The examples use `using` to release native objects at scope exit. See
[object lifetime](docs/advanced.md#object-lifetime) for cleanup details.
Initialize once and reuse the SEAL instance.

## Guides

- [Getting started](docs/getting-started.md): encrypt, serialize, compute, and
  decrypt a result.
- [Advanced usage](docs/advanced.md): schemes, parameters, key generation,
  compact serialization, and performance choices.

## Runtime

The package includes ES modules, Wasm binaries, and TypeScript declarations.
The runtime needs WebAssembly SIMD128, WebAssembly exception handling, and BigInt typed arrays.
For bundlers that relocate the Wasm file, see
[Wasm deployment](docs/advanced.md#wasm-deployment).

`node-seal` and `node-seal/throws` reject transparent ciphertext results.
Use `node-seal/allows` when your calculation needs those results, such as
subtracting a ciphertext from itself. Both variants expose the same API.

## Reference

- [Bindings](https://github.com/s0l0ist/SEAL/tree/main/native/src/seal/bindings)
  and [tests](src/__tests__) cover the available API.
- [Microsoft SEAL examples](https://github.com/microsoft/SEAL/tree/main/native/examples)
  explain the underlying library. Some C++ overloads are not available here.
- [Contributing](CONTRIBUTING.md) and [release notes](CHANGES.md).

## License

[MIT](LICENSE).

[![FOSSA
Status](https://app.fossa.com/api/projects/git%2Bgithub.com%2Fs0l0ist%2Fnode-seal.svg?type=large&issueType=license)](https://app.fossa.com/projects/git%2Bgithub.com%2Fs0l0ist%2Fnode-seal?ref=badge_large&issueType=license)
