param(
  [string]$InputFile = "foldvec-source.zip.enc.json",
  [string]$OutputZip = "foldvec-source.zip",
  [string]$Password
)
$ErrorActionPreference = "Stop"
if (-not $Password) { $Password = Read-Host "Enter FoldVec archive password" }
$obj = Get-Content -Raw -Encoding UTF8 $InputFile | ConvertFrom-Json
$salt = [Convert]::FromBase64String($obj.kdf.salt_b64)
$nonce = [Convert]::FromBase64String($obj.aead.nonce_b64)
$cipher = [Convert]::FromBase64String($obj.ciphertext_b64)
$iterations = [int]$obj.kdf.iterations

# Derive key (PBKDF2-SHA256)
$pwBytes = [Text.Encoding]::UTF8.GetBytes($Password)
$pbkdf2 = New-Object Security.Cryptography.Rfc2898DeriveBytes($pwBytes, $salt, $iterations, [Security.Cryptography.HashAlgorithmName]::SHA256)
$key = $pbkdf2.GetBytes(32)

# AES-GCM decrypt (requires .NET with AesGcm; PowerShell 7+/modern .NET)
try { [Security.Cryptography.AesGcm] | Out-Null } catch {
  throw "AesGcm not available in this PowerShell/.NET runtime. Use Python decryption script or PowerShell 7+."
}
$tagLen = 16
$ct = $cipher[0..($cipher.Length-$tagLen-1)]
$tag = $cipher[($cipher.Length-$tagLen)..($cipher.Length-1)]
$plain = New-Object byte[] $ct.Length
$aes = [Security.Cryptography.AesGcm]::new($key)
$aad = [Text.Encoding]::UTF8.GetBytes([string]$obj.aead.aad)
$aes.Decrypt($nonce, $ct, $tag, $plain, $aad)
[IO.File]::WriteAllBytes($OutputZip, $plain)
$hash = (Get-FileHash -Algorithm SHA256 $OutputZip).Hash.ToLower()
if ($hash -ne [string]$obj.plaintext.sha256) { throw "SHA256 mismatch" }
Write-Host "Decrypted OK -> $OutputZip"
