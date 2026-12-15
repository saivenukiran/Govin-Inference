# Signing certificate

The Windows files (`.exe`, `.msi`) are Authenticode-signed and the Linux files carry a detached signature (`<file>.sig`), all made with one **self-signed** code-signing certificate:

| Field | Value |
|---|---|
| Subject | CN=Bolla Sai Venu Kiran |
| Valid | 2026-12-15 to 2029-12-14 |
| Key | RSA 3072, SHA-256 |
| SHA-256 fingerprint | `EF:12:0E:0F:DC:EC:49:42:54:BC:14:D0:D3:4C:BB:46:7D:8D:70:8A:90:7D:D3:05:71:0C:AC:0D:7B:66:9C:50` |
| SHA-1 thumbprint | `8B:B8:63:AE:D1:83:69:64:DD:C0:DE:6D:BF:B1:5C:A7:9B:BC:02:03` |
| Files | `govin-codesign.cer` (Windows), `govin-codesign.crt.pem` (certificate), `govin-codesign.pub.pem` (public key) |

A self-signed certificate is not issued by a public authority, so Windows shows an "unknown publisher" or SmartScreen warning until you decide to trust it. Compare the fingerprint above with the one Windows shows before you do. There is no timestamp.

## Check a Windows file

```powershell
Get-AuthenticodeSignature .\<file>   # SignerCertificate.Subject = CN=Bolla Sai Venu Kiran; Status shows UnknownError until the certificate is trusted
(Get-AuthenticodeSignature .\<file>).SignerCertificate.Thumbprint   # must equal the SHA-1 thumbprint above (no colons)
```

## Check a Linux file

```sh
openssl dgst -sha256 -verify govin-codesign.pub.pem -signature <file>.sig <file>   # prints: Verified OK
sha256sum -c SHA256SUMS
```
