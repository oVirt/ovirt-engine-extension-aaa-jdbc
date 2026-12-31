-- Modernize the password-based encryption defaults:
-- replace the deprecated PBKDF2WithHmacSHA1 algorithm and the low
-- iteration count. Existing password blobs are unaffected: the
-- algorithm, salt and iterations are read from each blob at check time.
--
-- Note PBKDF2WithHmacSHA256 is a real KDF: the SecretKeyFactory for
-- PBES2 cipher names (e.g. PBEWithHmacSHA512AndAES_256) returns the
-- raw password bytes, which would store the password as Base64 text.
UPDATE settings SET value = 'PBKDF2WithHmacSHA256'
WHERE uuid = '8669297e-cfd7-45e3-80cd-a464c90694d7';

UPDATE settings SET value = '600000'
WHERE uuid = 'fa528912-4f3a-4c3a-8e93-561e92d785e8';
