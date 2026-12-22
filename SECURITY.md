# Security

Please do not describe a vulnerability in a public issue. Use **Report a vulnerability**
in the [Security tab](https://github.com/oyogi/galaxy-book-fingerprint-fedora/security). If
the button is missing, open an issue that only asks for a private contact. Fixes go into
the latest version.

This package replaces Fedora's libfprint, a library that helps decide who can unlock the
laptop. GitHub builds it from Fedora's signed source and the files in this repository. With
the [GitHub CLI](https://cli.github.com), you can check that a download came from here:

```sh
gh attestation verify libfprint-cb2000.fc45.x86_64.rpm --repo oyogi/galaxy-book-fingerprint-fedora
```

The reader sees a small part of the finger and cannot tell a fake one. For anything that
needs more than convenience, use a strong password.
