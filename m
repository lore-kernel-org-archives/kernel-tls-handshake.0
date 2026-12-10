Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922735;
	b=zazlq5N1zqim/f+Jx0ud0BXJjhmcPTxCX7116iZu6LP6cXcK9ueNbrmPZQ0wM/Lyws1O
	 9mlBq2awHmzRFmawfd1nxpx8g6ELBvpCKjgOjFRHztAaKI2kcRbZG21vu3XeDL6LLFXd+
	 k/eSXi05E+Pk5t4nOGohwh6eWBw66xGNyXCq9wf2NUk7+u2rUsVIbHUmfnsRawZGtt8Eo
	 q57nE5x0xBCd91nN9qEIXLp0Dr3xb1QyZDa6OUjqL1YjMAnZUIo/sXeilNxI7Ro9wQosW
	 PIaUd2JKT1/7CydD93hPusfvmTvZM4btNHvfCShrSBSd6agJCuGBTvFAfu73n6nxwGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922735;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=dJUq+5EYncTRCX9pH4lgjYIbTWck4Wca/9uVqwGFd0g=;
	b=tPybaJrDSfhzpBKcxe5yxDBIrk6HWHDQBuHD4XvNz5PNtAZQkxbyfUFhD02IVhbX2QHW
	 a1kkgcuF91XhznaJJGsHwZqO4kqYtrvrFrmWSYXummdARBG0zpVAq1d8oegsZlR2a3i/t
	 Egy4In0XYNAs8iVjvyKXAh5u6t3rIdGc7oDeQqEz5zbkhGE/ABtzV5QtStQb4TXYfR3iJ
	 8SEIAndQnOgxWS+Z19U3uzs0cluFeuzQYRK5r5TMAs9aLS0bn3F55LLM6x9T966fhEnux
	 YQSJzMFRul615biOTDqSwStA2J1ty+aV6lt8AmCBTpb7npt+1hpymHzwZG90U5uR0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hardrain980.com;
	spf=pass smtp.mailfrom=hardrain980.com;
	dkim=pass header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail2 header.b=DszfQRYy;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=AUg94PIh;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A257B606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 17:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A257B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail2 header.b=DszfQRYy;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=AUg94PIh
DKIM-Signature: a=rsa-sha256; b=DszfQRYywg4Wm08KRqvGY7veYeveH0YvOig33SvRyE8SgeR5w1mafWWbU9rxT+t+B/GbNZyIZzFefcpGKcgs+vNFSR3WneZqHNyv0/DL/9D27c7FSu0kJ9Z+flf68vN4U6XdncH45cmXT69X9ZIVUxtRClZCfYKeMqo0vfpFPGCcA7YV2OLtKFKDHjxoYnpoKknLccg4SszpoDI7BCkCgFMfY/UMgBYfEcMpuoDItkxnsuk66kMa3T0F25RmbjMM2qSSua3DISCsGIW9ZQ30J6457ipKbkYg9AvZ89+G5kbHuDHCLDLyM2tJ1KR5J1Z701lmAenTZJxpMdascB3Wyw==; s=purelymail2; d=hardrain980.com; v=1; bh=atMDJ5Iign45rVWE0LqI2hFrtfqAop35jSx62DUboxo=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=AUg94PIheAa8EzqhBrKKyiUKI7XXT1CInZFTOO03L0OmFV87r9iY3eGI7/t7f5q394T+hC+WhQVVg1ChTlc9GRGBhqgai0y1e7O8CKru7iXL9nlw9DjP9DLxiMAUPz0es/+ISXINXKr/OrvyQZ/CLsKqVFP+aDM79Cw5GjOObPcAs7JRAMGoPV4EZGf8pRkNxH24UhC1aw7Ntl64pmiXWCKaxwPfQeBF9KpstUlvs4RYvjrkvyl1J1oH9/MVKDKRnepw/M5t6T7iF2cm60dDt8CUVW9aqF4JKVs3lam4rPMe/w8iNzG40zeqj//CL8l+D8bZjEWUiNW4CnqHV0qwSA==; s=purelymail2; d=purelymail.com; v=1; bh=atMDJ5Iign45rVWE0LqI2hFrtfqAop35jSx62DUboxo=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1876888:70668:null:purelymail
X-Pm-Original-To: kernel-tls-handshake@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -2021106264;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 17:12:09 +0000 (UTC)
From: Leo <i@hardrain980.com>
To: kernel-tls-handshake@lists.linux.dev
Cc: Leo <i@hardrain980.com>
Subject: [PATCH] bugfix: src/tlshd/ktls.c miscategorized GNUTLS_CIPHER_CHACHA20_POLY1305 as sha384 which should be sha256
Date: Fri, 11 Dec 2026 01:12:03 +0800
Message-ID: <20261210171203.26008-1-i@hardrain980.com>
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
 src/tlshd/ktls.c | 119 +++++++++++++++++++++++++++++------------------
 1 file changed, 73 insertions(+), 46 deletions(-)

diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index 92a5aa4..f866014 100644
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
@@ -621,49 +632,63 @@ static int tlshd_gnutls_priority_init_list(const unsi=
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
+=09=09tlshd_log_debug("PSK SHA256 priority string not configured, no such =
ciphers specified\n");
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
+=09=09tlshd_log_debug("PSK SHA384 priority string not configured, no such =
ciphers specified\n");
+=09=09tlshd_gnutls_priority_psk_sha384 =3D NULL;
 =09}
-=09free(pstring);
=20
 =09return 0;
 }
@@ -717,9 +742,9 @@ int tlshd_gnutls_priority_set(gnutls_session_t session,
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
@@ -753,6 +778,8 @@ void tlshd_gnutls_priority_deinit(void)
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

