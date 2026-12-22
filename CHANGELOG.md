# Changelog

## [1.0.0](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/tag/v1.0.0) (2026-12-22)

First version, for Fedora 45.

### Features

* Support the reader of the Galaxy Book2 360 and Book3 360 with the driver by Kristofer Pagnussat (`patches`)
* Install the driver, turn on fingerprint login and lock the version with one command (`install`)

### Fixes

* Keep the reader working when the laptop sleeps while it waits for a finger (`patches`)
* Free the reader when a program lets go of it during sleep (`patches`)

### Known issues

* After about 1 in 20 cancelled readings, the reader takes a second or two longer to be ready. It recovers by itself.
