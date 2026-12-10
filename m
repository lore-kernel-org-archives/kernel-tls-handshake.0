Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921829;
	b=BxN1NTyTFpm7uKFpQSCAosr+KTlX0Lp5VDIXOz/AjfOALR1IQjD2Tg9MYyUCrVU2V9m0
	 ON9WbfTcFS16/e5rke1BKq1MZzZk2sIsSu6VspPn4Z21mCkjIZG3WTG2GT8cuaTF8R2Cz
	 4yM2RmPclr5eD+Jxfq8Sm26L5Qj+jMm296EQlq7ClbBzIz5ZR0Kqz7MY9///LNFSxTl5d
	 RHDc0AThvhcAtlA0x5y2J5ZFtO3A3GsruZGS0I4P++vQ1sXOkJAx4i2QeWHcvRF6ZQNwl
	 NeI78DZbCzl+2cZH9/Hj2Lxc2rEaRsa3T20NBQJDtoMKFk9F2m1dr24yNjd7dC99lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921829;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=BF1z//ecQcjTi3V7mbevbnHaJI1k9BmBD71MvWgXvy4=;
	b=R3021lnj8HDwzZgCMYd10jrqi5Z99d5CQj3rfxqQjsDVufaeEOA8Uq23bH6b4nv6YxfQ
	 isACCV3L2ZUMHd8Qx3cIKLietYdisoKCOrnvgjxGxOOnlKhWJ4wGiNiD45W9qBHw4Gebn
	 HmCf2MihYCoEnhxGLhknJHddfJZT3fDHl/cyGQ4M9gGAyyBXQ/QjYfK/jcarkNbmWPmai
	 Tl85fU8kRvuC9xucvZ/xA5B6I5kzWGB76OYDb/Tmp4ei/PNrWA52PJGqcdniB2bZly1hf
	 70uVRSQGBFOXibnOZ/mTT0VpDUGj1xiWMIwPQnczEFnC4TUuJOFywVsIVKII4n498DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hardrain980.com;
	spf=pass smtp.mailfrom=hardrain980.com;
	dkim=pass header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail2 header.b=P1uLq8gS;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PrvmjmrH;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90488606A329
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 16:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90488606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail2 header.b=P1uLq8gS;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PrvmjmrH
DKIM-Signature: a=rsa-sha256; b=P1uLq8gSD2Yp6s+aPCpdAq3wo/o5eJWK6wQzT59uCvNR/jFnccJNgrvtUo2LhbiSBe+BA7gyNdgC5YEEO7APK/TzflSbJERdMVvb5p/+2bkyh9CaKPPouSqsfoJtVHaTUKHJOqIyY0thOsuVkIykBaX8o0E4ip7qBUjgSzg7dDcZmShbF45weY1nRGtsOuB0dmzxjQwN5zXBlWqV7+vxyDHLLSsgkY5zVgYvLok4lF8pWoIFtJvCyZu+T2MkDxKzyegjnfYvChsI6hMPrRBjML2bs1qs6MIcLNH9nZqI7f4V9SHgFzLuF9D0daz3lsHUHwmQWHHMGzMTOuRRV4VRlg==; s=purelymail2; d=hardrain980.com; v=1; bh=lbbfKzf4hBjeE4wSnanZ1bD41iDpKSiQoyG4EDeX6JA=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=PrvmjmrH5uH70K9KCXX1y8asrXylOpO3+C4jnDmHMmB2uhBOF+NYhDTCHizOLTYaY1DPFfKFxQm6zcCrOf7j6pch0dwC5VuF0onGwmO7R4i9JdZL9PbAANC93m/5Pe07pyLIVedSZ508/hBMbqNIqLdekQTcCkKFGcteuvi0ldqX3JjyQHcmUTCrY/17d04VRUgvSyxNwEPLMlNSxZEqITiM3e2P/KA5cVuBL6nNDH+Ci9dvK9/yFj4X7hHxq1JG3VIwdYAFtccKIACQASVexEFeFcU9mVsVdcf4YmdM4GcOI+knZaePTi2Cn36pAeR4bsY3UEe8hubMUlzBgDeXuw==; s=purelymail2; d=purelymail.com; v=1; bh=lbbfKzf4hBjeE4wSnanZ1bD41iDpKSiQoyG4EDeX6JA=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1876888:70668:null:purelymail
X-Pm-Original-To: kernel-tls-handshake@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 412348829;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 16:57:04 +0000 (UTC)
From: Leo <i@hardrain980.com>
To: kernel-tls-handshake@lists.linux.dev
Cc: Leo <i@hardrain980.com>
Subject: [PATCH] bugfix: src/tlshd/ktls.c miscategorized GNUTLS_CIPHER_CHACHA20_POLY1305 as sha384 which should be sha256
Date: Fri, 11 Dec 2026 00:56:51 +0800
Message-ID: <20261210165651.23248-1-i@hardrain980.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <25810403-3810-41a3-aa8e-83ee6145633f@slotpi15m67>
References: <25810403-3810-41a3-aa8e-83ee6145633f@slotpi15m67>
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

added `has_sha256` and `has_sha384` which defaults to false and set to true=
 when at least 1 sha256/sha384 cipher is populated,
and only initialize per-hash priority cache when corresponding flag is set =
to true.
fixes: https://lore.kernel.org/kernel-tls-handshake/25810403-3810-41a3-aa8e=
-83ee6145633f@slotpi15m67/

tested with this GNUTLS override with either of 5 `tls_disabled-cipher` com=
mented out: (which made it enabled)

```
[overrides]
tls-disabled-cipher =3D AES-256-GCM
tls-disabled-cipher =3D CHACHA20-POLY1305
tls-disabled-cipher =3D AES-128-GCM
tls-disabled-cipher =3D AES-128-CCM
tls-disabled-cipher =3D AES-128-CCM-8
```

also tested and passed disabling all AES-CCM + AES-256-GCM which is the cas=
e describe by Chuck Lever, a AES128 + CHACHA20 setup.

with this bug made disabling AES-128 (per NSA suggested, dec 2026) impossib=
le with such GNUTLS config override:

```
[overrides]
default-priority-string =3D NORMAL:-VERS-ALL:+VERS-TLS1.3:-GROUP-ALL:+GROUP=
-X25519-MLKEM768:+GROUP-SECP256R1-MLKEM768:+GROUP-SECP384R1-MLKEM1024:-CIPH=
ER-ALL:+AES-256-GCM:+CHACHA20-POLY1305:
```

which results in errors like:

```
leo@b.oxlab.org:~
$ journalctl -b -t tlshd | cat
Dec 04 17:28:55 b.oxlab.org tlshd[278]: Built from ktls-utils 1.5.0 on Sep =
24 2026 16:19:13
Dec 04 17:28:55 b.oxlab.org tlshd[278]: Failed to find keyring '.nvme'
Dec 04 17:28:55 b.oxlab.org tlshd[278]: x.509 priority string: -COMP-ALL:-V=
ERS-ALL:+VERS-TLS1.3:%NO_TICKETS:+GROUP-X25519-MLKEM768:+GROUP-SECP256R1-ML=
KEM768:+GROUP-SECP384R1-MLKEM1024:-CIPHER-ALL:+AES-256-GCM:+CHACHA20-POLY13=
05
Dec 04 17:28:55 b.oxlab.org tlshd[278]: PSK priority string: -COMP-ALL:-VER=
S-ALL:+VERS-TLS1.3:%NO_TICKETS:+GROUP-X25519-MLKEM768:+GROUP-SECP256R1-MLKE=
M768:+GROUP-SECP384R1-MLKEM1024:-CIPHER-ALL:+AES-256-GCM:+CHACHA20-POLY1305=
:+PSK:+DHE-PSK:+ECDHE-PSK
Dec 04 17:28:55 b.oxlab.org tlshd[278]: PSK SHA256 priority string: -COMP-A=
LL:-VERS-ALL:+VERS-TLS1.3:%NO_TICKETS:+GROUP-X25519-MLKEM768:+GROUP-SECP256=
R1-MLKEM768:+GROUP-SECP384R1-MLKEM1024:-CIPHER-ALL:+DHE-PSK:+ECDHE-PSK
Dec 04 17:28:55 b.oxlab.org tlshd[278]: gnutls: No or insufficient prioriti=
es were set. (-326)
Dec 04 17:28:55 b.oxlab.org tlshd[278]: Shutting down.
```

Signed-off-by: Leo <i@hardrain980.com>
---
 src/tlshd/ktls.c | 120 +++++++++++++++++++++++++++++------------------
 1 file changed, 74 insertions(+), 46 deletions(-)

diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index 92a5aa4..2fa752c 100644
--- a/src/tlshd/ktls.c
+++ b/src/tlshd/ktls.c
@@ -499,9 +499,12 @@ static int tlshd_gnutls_priority_init_list(const unsig=
ned int *ciphers,
 =09=09=09=09=09   int cipher_count)
 {
 =09char *pstring, *pstring_sha256, *pstring_sha384;
+=09bool has_sha256, has_sha384;
 =09const char *errpos;
 =09int ret, i;
=20
+=09has_sha256 =3D false;
+=09has_sha384 =3D false;
 =09pstring =3D strdup("-COMP-ALL");
 =09if (!pstring)
 =09=09return -ENOMEM;
@@ -565,14 +568,22 @@ static int tlshd_gnutls_priority_init_list(const unsi=
gned int *ciphers,
 =09=09=09free(pstring_sha384);
 =09=09=09return -ENOMEM;
 =09=09}
-=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_256_GCM)
+=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_256_GCM) {
 =09=09=09skip_sha256 =3D true;
-=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_128_GCM)
+=09=09=09has_sha384 =3D true;
+=09=09}
+=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_128_GCM) {
 =09=09=09skip_sha384 =3D true;
-=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_128_CCM)
+=09=09=09has_sha256 =3D true;
+=09=09}
+=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_128_CCM) {
 =09=09=09skip_sha384 =3D true;
-=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_CHACHA20_POLY1305)
-=09=09=09skip_sha256 =3D true;
+=09=09=09has_sha256 =3D true;
+=09=09}
+=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_CHACHA20_POLY1305) {
+=09=09=09skip_sha384 =3D true;
+=09=09=09has_sha256 =3D true;
+=09=09}
 =09=09if (!skip_sha256) {
 =09=09=09pstring_sha256 =3D tlshd_cipher_string_emit(pstring_sha256, ciphe=
rs[i]);
 =09=09=09if (!pstring_sha256) {
@@ -621,49 +632,64 @@ static int tlshd_gnutls_priority_init_list(const unsi=
gned int *ciphers,
 =09=09return -EIO;
 =09}
 =09free(pstring);
-=09pstring =3D tlshd_string_concat(pstring_sha256, ":+DHE-PSK:+ECDHE-PSK")=
;
-=09if (!pstring) {
-=09=09free(pstring_sha384);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09return -ENOMEM;
-=09}
=20
-=09tlshd_log_debug("PSK SHA256 priority string: %s\n", pstring);
-=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha256,
-=09=09=09=09   pstring, &errpos,
-=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
-=09if (ret !=3D GNUTLS_E_SUCCESS) {
+=09tlshd_log_debug("has_sha256: %s\n", has_sha256 ? "true" : "false");
+=09tlshd_log_debug("has_sha384: %s\n", has_sha384 ? "true" : "false");
+
+=09if (has_sha256) {
+=09=09pstring =3D tlshd_string_concat(pstring_sha256, ":+DHE-PSK:+ECDHE-PS=
K");
+=09=09if (!pstring) {
+=09=09=09free(pstring_sha384);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+=09=09=09return -ENOMEM;
+=09=09}
+
+=09=09tlshd_log_debug("PSK SHA256 priority string: %s\n", pstring);
+=09=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha256,
+=09=09=09=09=09   pstring, &errpos,
+=09=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
+=09=09if (ret !=3D GNUTLS_E_SUCCESS) {
+=09=09=09free(pstring);
+=09=09=09free(pstring_sha384);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+=09=09=09tlshd_log_gnutls_error(ret);
+=09=09=09return -EIO;
+=09=09}
 =09=09free(pstring);
-=09=09free(pstring_sha384);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09tlshd_log_gnutls_error(ret);
-=09=09return -EIO;
-=09}
-=09free(pstring);
-=09pstring =3D tlshd_string_concat(pstring_sha384, ":+DHE-PSK:+ECDHE-PSK")=
;
-=09if (!pstring) {
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09tlshd_log_gnutls_error(ret);
-=09=09return -EIO;
+=09} else {
+=09=09tlshd_gnutls_priority_psk_sha256 =3D NULL;
 =09}
=20
-=09tlshd_log_debug("PSK SHA384 priority string: %s\n", pstring);
-=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha384,
-=09=09=09=09   pstring, &errpos,
-=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
-=09if (ret !=3D GNUTLS_E_SUCCESS) {
+=09if (has_sha384) {
+=09=09pstring =3D tlshd_string_concat(pstring_sha384, ":+DHE-PSK:+ECDHE-PS=
K");
+=09=09if (!pstring) {
+=09=09=09if (tlshd_gnutls_priority_psk_sha256)
+=09=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+=09=09=09tlshd_log_gnutls_error(ret);
+=09=09=09return -EIO;
+=09=09}
+
+=09=09tlshd_log_debug("PSK SHA384 priority string: %s\n", pstring);
+=09=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha384,
+=09=09=09=09=09   pstring, &errpos,
+=09=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
+=09=09if (ret !=3D GNUTLS_E_SUCCESS) {
+=09=09=09free(pstring);
+=09=09=09if (tlshd_gnutls_priority_psk_sha256)
+=09=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+=09=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+=09=09=09tlshd_log_gnutls_error(ret);
+=09=09=09return -EIO;
+=09=09}
 =09=09free(pstring);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09tlshd_log_gnutls_error(ret);
-=09=09return -EIO;
+=09} else {
+=09=09tlshd_gnutls_priority_psk_sha384 =3D NULL;
 =09}
-=09free(pstring);
=20
 =09return 0;
 }
@@ -717,9 +743,9 @@ int tlshd_gnutls_priority_set(gnutls_session_t session,
 =09gnutls_priority_t priority =3D tlshd_gnutls_priority_x509;
=20
 =09if (parms->auth_mode =3D=3D HANDSHAKE_AUTH_PSK) {
-=09=09if (psk_len =3D=3D 32)
+=09=09if (psk_len =3D=3D 32 && tlshd_gnutls_priority_psk_sha256)
 =09=09=09priority =3D tlshd_gnutls_priority_psk_sha256;
-=09=09else if (psk_len =3D=3D 48)
+=09=09else if (psk_len =3D=3D 48 && tlshd_gnutls_priority_psk_sha384)
 =09=09=09priority =3D tlshd_gnutls_priority_psk_sha384;
 =09=09else
 =09=09=09priority =3D tlshd_gnutls_priority_psk;
@@ -753,6 +779,8 @@ void tlshd_gnutls_priority_deinit(void)
 {
 =09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
 =09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
-=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha384);
+=09if (tlshd_gnutls_priority_psk_sha256)
+=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
+=09if (tlshd_gnutls_priority_psk_sha384)
+=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha384);
 }
--=20
2.56.1

