Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954741;
	b=q/txXsJM+QuOhrImukNSI0jx2YMKEgKfZnIJgCF9GEgR3EOhYFYUDLW59DMBJ8d/4SNS
	 kcuNVNyJeGB4cCnWE3AeSTijC0IoGvTJdSBJ1GiHyyg08EnnFvxAczOrxjWOJTsARB83X
	 NJsozQ4kKqtA8VLWVHK0GOXEqoCvIB1ssRjuP/Wd1Yykwfq962krivSSy0XcxUYu9uU3Q
	 TvS0S53soKTEvYOf7VdYVj+ugm6KUil+xNgRlB7Ew728wscpgCmviBUvH93S/scs5+rzC
	 wJwqLXxZJt/dyxCHOYeGcZI5DMRAXYzst1k6Sf7siSIpNBw2a3M6zEK41FfvPsnFhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954741;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=FFeMNQelQOc2fuLeQVOpiDfC2XoqPf00ikQVLk3kIeo=;
	b=jGiLckwVKopXgajKCNnPY925DxVrH5gp/vTA1DmW8W+HEEre0mb5Xr1ALu53GrkU9hkS
	 ozMu8fdIe1MyUqbsSexbdbfyoLJaSNpSdEKIRjcGr8KLlcPsWosXV3PIkY595itKR47hR
	 NRP+/+xEThAmv0PSnuL3PawEHNG/QrkaOGvQ2tqRvyB+9uDYqhDCg7+a4IDNZAtBCU5iX
	 Py/wn2vIxosCtThFEbGZBfV7tr+Sz2azMV6EIh9R5WMHZwTEomwNjAD2b8nQWxtPXwOyj
	 kJoa4hKybPgDW2NjiJjp7w51fyWfGeRCHONhO5nhHPq9klQnV9wxpoAZVlK3zWQCVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hardrain980.com;
	spf=pass smtp.mailfrom=hardrain980.com;
	dkim=pass header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail2 header.b="nCDc/VaH";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b="nxoYa/tt";
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB365606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 02:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB365606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail2 header.b=nCDc/VaH;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=nxoYa/tt
DKIM-Signature: a=rsa-sha256; b=nCDc/VaHaOhDsESNkLy+03yB5bwVdULALsIKJoBQFguf2S+P3Jjbn3ajZg8oiAnRbTsYywg43W959jhZao7CErMZRXUhC83/0JINMUu1ooHHcLBepAVMTP8TvMcO4rYJ11qGDbxQSExRwpH4y+xgedFOmiau68IM7T8NxcfoNg374/qjeKgOG0b9gVgMbwTGbmsdZ/wZKbFlF8o1TZSVrkMh7mgOOV2q/0e3FxnhD+zrGBokhyS34umdDTXPUfpI5dgnJP7yVshiWqjyVSIUxnvcLejoHwML6e81/7ZtxjR51xCo5rXNZr0sMe3ZLVcRxju5sciClbhwyZTn9hgJNA==; s=purelymail2; d=hardrain980.com; v=1; bh=PK/2Vei+IfxuDweRVt+Qhh6VDdzKBmuHTx8l+slYPE4=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=nxoYa/ttJXr1uHgCU0T1Wc8Kg/sA7tLr0OORrGYxfyTdvK6s73eaPIuVsZGFgoEJO1gV4aGJyN6H4B/hyG+rGMm/eXLWV4F6g+9pnuCeGkdPkcvmhmu4pXmInogpVqiewSAx+yz/9MGgi/wfS03tEUC33QPTEWkqg/sdtDvah7uheFR3rn2opCd5KlB+5vSZ2TaCGeg4SCmhA5GTdfmyfWn4Mmh4ZmxLmFCLEDnNzODGyuCqH01dUTTOIySiF1Dbh4NcGS7NYkrUrIxVA1J2to3w48LhW/IuSdSEXwYDfA7JESTPkK7ikFVJQKELug7hyV/s2rEO4yq2nwjQ6YK5KQ==; s=purelymail2; d=purelymail.com; v=1; bh=PK/2Vei+IfxuDweRVt+Qhh6VDdzKBmuHTx8l+slYPE4=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1876888:70668:null:purelymail
X-Pm-Original-To: kernel-tls-handshake@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 360093762;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 11 Dec 2026 02:05:38 +0000 (UTC)
From: Leo <i@hardrain980.com>
To: kernel-tls-handshake@lists.linux.dev
Cc: Leo <i@hardrain980.com>
Subject: [PATCH] bugfix: src/tlshd/ktls.c miscategorized GNUTLS_CIPHER_CHACHA20_POLY1305 as sha384 which should be sha256
Date: Fri, 11 Dec 2026 10:05:30 +0800
Message-ID: <20261211020530.15676-1-i@hardrain980.com>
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
also include debug log outputs when PSK SHA cache is not configured due to =
absent of such ciphers.
fixes: https://lore.kernel.org/kernel-tls-handshake/25810403-3810-41a3-aa8e=
-83ee6145633f@slotpi15m67/

propose a `end:` flag with `goto end` to do cleanups for any malloc'ed if n=
ot NULL, also avoid double-free by explicitly set
var to NULL after free in `tlshd_gnutls_priority_init_list()`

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
 src/tlshd/ktls.c | 196 +++++++++++++++++++++--------------------------
 1 file changed, 88 insertions(+), 108 deletions(-)

diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index 92a5aa4..8d953ba 100644
--- a/src/tlshd/ktls.c
+++ b/src/tlshd/ktls.c
@@ -23,6 +23,7 @@
  * 02110-1301, USA.
  */
=20
+#include <asm-generic/errno-base.h>
 #include <config.h>
=20
 #include <sys/types.h>
@@ -499,38 +500,46 @@ static int tlshd_gnutls_priority_init_list(const unsi=
gned int *ciphers,
 =09=09=09=09=09   int cipher_count)
 {
 =09char *pstring, *pstring_sha256, *pstring_sha384;
+=09bool has_sha256, has_sha384;
 =09const char *errpos;
-=09int ret, i;
+=09int ret, i, r;
+
+=09has_sha256 =3D false;
+=09has_sha384 =3D false;
+=09pstring =3D NULL;
+=09pstring_sha256 =3D NULL;
+=09pstring_sha384 =3D NULL;
+=09r =3D 0;
+
+=09tlshd_gnutls_priority_x509 =3D NULL;
+=09tlshd_gnutls_priority_psk =3D NULL;
+=09tlshd_gnutls_priority_psk_sha256 =3D NULL;
+=09tlshd_gnutls_priority_psk_sha384 =3D NULL;
=20
 =09pstring =3D strdup("-COMP-ALL");
-=09if (!pstring)
-=09=09return -ENOMEM;
+=09if (!pstring) {r =3D -ENOMEM; goto end;}
=20
 =09/* All kernel TLS consumers require TLS v1.3 or newer. */
 =09pstring =3D tlshd_string_concat(pstring, ":-VERS-ALL:+VERS-TLS1.3:%NO_T=
ICKETS");
-=09if (!pstring)
-=09=09return -ENOMEM;
+=09if (!pstring) {r =3D -ENOMEM; goto end;}
=20
 =09/* Enable post-quantum ECDHE + ML-KEM hybrid groups. */
 =09if (gnutls_group_get_id("X25519-MLKEM768")) {
 =09=09pstring =3D tlshd_string_concat(pstring,
 =09=09=09":+GROUP-X25519-MLKEM768");
-=09=09if (!pstring)
-=09=09=09return -ENOMEM;
+=09=09if (!pstring) {r =3D -ENOMEM; goto end;}
 =09}
=20
 =09if (gnutls_group_get_id("SECP256R1-MLKEM768")) {
 =09=09pstring =3D tlshd_string_concat(pstring,
 =09=09=09":+GROUP-SECP256R1-MLKEM768");
-=09=09if (!pstring)
-=09=09=09return -ENOMEM;
+=09=09if (!pstring) {r =3D -ENOMEM; goto end;}
 =09}
=20
 =09if (gnutls_group_get_id("SECP384R1-MLKEM1024")) {
 =09=09pstring =3D tlshd_string_concat(pstring,
 =09=09=09":+GROUP-SECP384R1-MLKEM1024");
-=09=09if (!pstring)
-=09=09=09return -ENOMEM;
+=09=09if (!pstring) {r =3D -ENOMEM; goto end;}
 =09}
=20
 =09/*
@@ -541,131 +550,100 @@ static int tlshd_gnutls_priority_init_list(const un=
signed int *ciphers,
 =09 * The resulting list is ordered by local system priority.
 =09 */
 =09pstring =3D tlshd_string_concat(pstring, ":-CIPHER-ALL");
-=09if (!pstring)
-=09=09return -ENOMEM;
+=09if (!pstring) {r =3D -ENOMEM; goto end;}
 =09pstring_sha256 =3D strdup(pstring);
-=09if (!pstring_sha256) {
-=09=09free(pstring);
-=09=09return -ENOMEM;
-=09}
+=09if (!pstring_sha256) {r =3D -ENOMEM; goto end;}
 =09pstring_sha384 =3D strdup(pstring);
-=09if (!pstring_sha384) {
-=09=09free(pstring_sha256);
-=09=09free(pstring);
-=09=09return -ENOMEM;
-=09}
+=09if (!pstring_sha384) {r =3D -ENOMEM; goto end;}
=20
 =09for (i =3D 0; i < cipher_count; ++i) {
 =09=09bool skip_sha256 =3D false;
 =09=09bool skip_sha384 =3D false;
=20
 =09=09pstring =3D tlshd_cipher_string_emit(pstring, ciphers[i]);
-=09=09if (!pstring) {
-=09=09=09free(pstring_sha256);
-=09=09=09free(pstring_sha384);
-=09=09=09return -ENOMEM;
-=09=09}
-=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_256_GCM)
+=09=09if (!pstring) {r =3D -ENOMEM; goto end;}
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
-=09=09=09if (!pstring_sha256) {
-=09=09=09=09free(pstring_sha384);
-=09=09=09=09free(pstring);
-=09=09=09=09return -ENOMEM;
-=09=09=09}
+=09=09=09if (!pstring_sha256) {r =3D -ENOMEM; goto end;}
 =09=09}
 =09=09if (!skip_sha384) {
 =09=09=09pstring_sha384 =3D tlshd_cipher_string_emit(pstring_sha384, ciphe=
rs[i]);
-=09=09=09if (!pstring_sha384) {
-=09=09=09=09free(pstring_sha256);
-=09=09=09=09free(pstring);
-=09=09=09=09return -ENOMEM;
-=09=09=09}
+=09=09=09if (!pstring_sha384) {r =3D -ENOMEM; goto end;}
 =09=09}
 =09}
=20
 =09tlshd_log_debug("x.509 priority string: %s\n", pstring);
 =09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_x509, pstring, &er=
rpos,
 =09=09=09=09    GNUTLS_PRIORITY_INIT_DEF_APPEND);
-=09if (ret !=3D GNUTLS_E_SUCCESS) {
-=09=09free(pstring_sha256);
-=09=09free(pstring_sha384);
-=09=09free(pstring);
-=09=09tlshd_log_gnutls_error(ret);
-=09=09return -EIO;
-=09}
+=09if (ret !=3D GNUTLS_E_SUCCESS) {tlshd_log_gnutls_error(ret); r =3D -EIO=
; goto end;}
 =09pstring =3D tlshd_string_concat(pstring, ":+PSK:+DHE-PSK:+ECDHE-PSK");
-=09if (!pstring) {
-=09=09free(pstring_sha256);
-=09=09free(pstring_sha384);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09return -ENOMEM;
-=09}
+=09if (!pstring) {r =3D -ENOMEM; goto end;}
=20
 =09tlshd_log_debug("PSK priority string: %s\n", pstring);
 =09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk, pstring, &err=
pos,
 =09=09=09=09    GNUTLS_PRIORITY_INIT_DEF_APPEND);
-=09if (ret !=3D GNUTLS_E_SUCCESS) {
-=09=09free(pstring_sha256);
-=09=09free(pstring_sha384);
-=09=09free(pstring);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09tlshd_log_gnutls_error(ret);
-=09=09return -EIO;
-=09}
+=09if (ret !=3D GNUTLS_E_SUCCESS) {tlshd_log_gnutls_error(ret); r =3D -EIO=
; goto end;}
 =09free(pstring);
-=09pstring =3D tlshd_string_concat(pstring_sha256, ":+DHE-PSK:+ECDHE-PSK")=
;
-=09if (!pstring) {
-=09=09free(pstring_sha384);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09return -ENOMEM;
-=09}
-
-=09tlshd_log_debug("PSK SHA256 priority string: %s\n", pstring);
-=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha256,
-=09=09=09=09   pstring, &errpos,
-=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
-=09if (ret !=3D GNUTLS_E_SUCCESS) {
+=09pstring =3D NULL;
+
+=09if (has_sha256) {
+=09=09pstring =3D tlshd_string_concat(pstring_sha256, ":+DHE-PSK:+ECDHE-PS=
K");
+=09=09pstring_sha256 =3D NULL;
+=09=09if (!pstring) {r =3D -ENOMEM; goto end;}
+
+=09=09tlshd_log_debug("PSK SHA256 priority string: %s\n", pstring);
+=09=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha256,
+=09=09=09=09=09   pstring, &errpos,
+=09=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
+=09=09if (ret !=3D GNUTLS_E_SUCCESS) {tlshd_log_gnutls_error(ret); r =3D -=
EIO; goto end;}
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
-=09}
-
-=09tlshd_log_debug("PSK SHA384 priority string: %s\n", pstring);
-=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha384,
-=09=09=09=09   pstring, &errpos,
-=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
-=09if (ret !=3D GNUTLS_E_SUCCESS) {
+=09=09pstring =3D NULL;
+=09} else
+=09=09tlshd_log_debug("PSK SHA256 priority string not configured, no such =
ciphers specified\n");
+
+=09if (has_sha384) {
+=09=09pstring =3D tlshd_string_concat(pstring_sha384, ":+DHE-PSK:+ECDHE-PS=
K");
+=09=09pstring_sha384 =3D NULL;
+=09=09if (!pstring) {tlshd_log_gnutls_error(ret); r =3D -EIO; goto end;}
+
+=09=09tlshd_log_debug("PSK SHA384 priority string: %s\n", pstring);
+=09=09ret =3D gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha384,
+=09=09=09=09=09   pstring, &errpos,
+=09=09=09=09=09   GNUTLS_PRIORITY_INIT_DEF_APPEND);
+=09=09if (ret !=3D GNUTLS_E_SUCCESS) {tlshd_log_gnutls_error(ret); r =3D -=
EIO; goto end;}
 =09=09free(pstring);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-=09=09gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-=09=09tlshd_log_gnutls_error(ret);
-=09=09return -EIO;
+=09=09pstring =3D NULL;
+=09} else
+=09=09tlshd_log_debug("PSK SHA384 priority string not configured, no such =
ciphers specified\n");
+
+end:
+=09if (r !=3D 0) {
+=09=09if (tlshd_gnutls_priority_x509) {gnutls_priority_deinit(tlshd_gnutls=
_priority_x509); tlshd_gnutls_priority_x509 =3D NULL;}
+=09=09if (tlshd_gnutls_priority_psk) {gnutls_priority_deinit(tlshd_gnutls_=
priority_psk); tlshd_gnutls_priority_psk =3D NULL;}
+=09=09if (tlshd_gnutls_priority_psk_sha256) {gnutls_priority_deinit(tlshd_=
gnutls_priority_psk_sha256); tlshd_gnutls_priority_psk_sha256 =3D NULL;}
+=09=09if (tlshd_gnutls_priority_psk_sha384) {gnutls_priority_deinit(tlshd_=
gnutls_priority_psk_sha384); tlshd_gnutls_priority_psk_sha384 =3D NULL;}
 =09}
-=09free(pstring);
=20
-=09return 0;
+=09if (pstring) {free(pstring); pstring =3D NULL;}
+=09if (pstring_sha256) {free(pstring_sha256); pstring_sha256 =3D NULL;}
+=09if (pstring_sha384) {free(pstring_sha384); pstring_sha384 =3D NULL;}
+=09return r;
 }
=20
 /**
@@ -717,9 +695,9 @@ int tlshd_gnutls_priority_set(gnutls_session_t session,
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
@@ -753,6 +731,8 @@ void tlshd_gnutls_priority_deinit(void)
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

