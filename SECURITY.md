# Security boundary

Desktop programs run as the logged-in user. DEX Monitor reads kernel metrics
without root. Privileged remastering belongs only inside the dedicated builder
and requires trusted source code and trusted build outputs. Use a private build
directory, never a shared or attacker-writable staging path.

`gpgv` authenticates the upstream checksum list before the image hash is used.
The resulting ISO digest identifies a local artifact; it is not a DEX release
signature. Secure Boot, session locking and installer policy are release tests.
