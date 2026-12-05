# Security Policy

## Supported Versions

Security updates are provided for the latest major release of `node-seal`. Users are encouraged to keep their dependencies up to date.

| Version | Supported |
| ------- | --------- |
| 7.x     | :white_check_mark: |
| < 7.0   | :x: |

## Security Considerations

`node-seal` provides WebAssembly bindings for Microsoft SEAL and inherits its underlying cryptographic security model, assumptions, and limitations.

Users should familiarize themselves with the [Microsoft SEAL Security Policy](https://github.com/microsoft/SEAL/blob/main/SECURITY.md), particularly regarding:

- Handling and disclosure of decrypted values.
- Ciphertext authenticity and integrity.
- Secret key confidentiality.
- Timing and side-channel considerations.
- Security limitations of homomorphic encryption schemes.

Applications using `node-seal` are responsible for selecting appropriate encryption parameters, protecting secret keys, and implementing any additional security measures required by their threat model.

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub issues.**

Report vulnerabilities privately through [GitHub Security Advisories](https://github.com/s0l0ist/node-seal/security/advisories/new).

When submitting a report, please include:

- A description of the vulnerability and its potential impact.
- Affected versions.
- Steps to reproduce the issue.
- A minimal proof of concept, if available.

Reports will be reviewed as soon as reasonably possible. Response and remediation times may vary depending on severity, complexity, and maintainer availability.

Vulnerabilities originating in Microsoft SEAL should also be reported in accordance with its [security reporting policy](https://github.com/microsoft/SEAL/blob/main/SECURITY.md).

Please allow sufficient time for investigation and remediation before publicly disclosing a vulnerability.

## Responsible Disclosure

We appreciate responsible disclosure and welcome contributions that improve the security of `node-seal` and its users.
