Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737753;
	b=w1sWayRiROGpKX1izbdo2haq8RKz3h0+BeyZsaaJPX+YYVgC22Utu4zrjHinYKW/U628
	 T1/GrhVc9SUsk73V160rapmQNXViuTztcP4EglAxcNJLiTVnuXXXBCpQNdA6uYd5vMxgY
	 116zqZO0Iyx2cXjgY30/rIpgMRfzEa0RgdUhtvjoCl2nmrvAHKO5ZqCkpbFFRZhh9acDe
	 x1A8CZ5dw2uc0MnJ4sloIBgFPwx3uF/k8bQYAK195e3CNv/b2wN8faGBtHYcSpU3LqE5S
	 WTfSyj1c+OSiw8mhFtnH+mZ5XF18VqnmtrUbTQi+m6ulmRipe6Cmhr0IUIQ40vTmDqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737753;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=CRKTlarbU9qLZo2fvSMT4my/NJeGWAMTfvhfHRWkFb0=;
	b=sH4DqjdwZlfsbi0hYI6KiNo1v2JyBvd0ob5bG1iRr/F9GRWNlnzNxTC7C6F1bnLwNsFM
	 Yy3KSMS3Gk049b8+1myZJruOBosbBRomfT589o+kp3m3dXbN2mVmVLurzQ1LAlb06zPTA
	 o4L6v7chevRrcEsjwnCMuugQ2dCJwwjRsTVTS1Slh+m99rCVT8bcqVJCUtSmnTEhHLOM/
	 Hrxzwz5QjHTkjEps7sS4707K9y0cbS+wiD2qYLt+5/+TkF+PiiKNOpL3T+tpm5zvKaX8h
	 ZYxJQ7KEve247Zi1M4oepPUj0FCSgO79+M30Jp6JsAWrD4KcEuMxiPJekZh6A+cT/5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hardrain980.com;
	spf=pass smtp.mailfrom=hardrain980.com;
	dkim=pass header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail1 header.b=cfHifnM7;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=ISGxBV9L;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8CA606A33B
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  8 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8CA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardrain980.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hardrain980.com header.i=@hardrain980.com header.a=rsa-sha256 header.s=purelymail1 header.b=cfHifnM7;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=ISGxBV9L
DKIM-Signature: a=rsa-sha256; b=cfHifnM7kTpykYqPi2/GzRRiyyd5v/GGq0LZRtSYSg0evWPwEowGoVKfGQstNTmIQp8sBiALYe9JHzfqeZL2iwhVKowrr2ejscMwEgpbgeeid6leEbq58Ew8XcuUmOplP0rGUh1lltyb6omzvZ7lpB4AMb/ktLUGXSKM/aNC8AW+W8oQms3hGccjWutS0vJUrYihNVQ4NeXHfL8UAEBOyqr9kRw7vWgFJF+MyH/bQP14cpOEN+YbGZWhHb3SDzg4oS3prQnvbXQmU5d6lnlKHWq+iQVAfJA5y+rtgANGpDpSDyr1bgxUm+8IURsme68izJsIlmWh7Gr8BHxnLwfcUQ==; s=purelymail1; d=hardrain980.com; v=1; bh=CRKTlarbU9qLZo2fvSMT4my/NJeGWAMTfvhfHRWkFb0=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=ISGxBV9LictW8NDfZ6TwWgH+OUiH2czSL5kW2Q945kuzRAL9FjsCIy5Qg2/+lyFt1iHEHsgpPaNuh7rWKAEmvkJscvtdR44kXl459l6dmzCZwZLZZT+x6wc/xWJxxF1g8U9IyndDRtUo04v2F+CD2fkn2gU5/JmLS2fO+9FK2oRtLN6IYSfWYrt5tvM5DnLghNsNrSTg+8D9khyyELPyYfdwGrDYF/yGd34OO3VPHAzuLtzARoB9rw5ZLcTqfabHDcN1C+DoIdnarJWhFHsYVyVkCcsw6mv7YzO1GghU/DmAeo+IlckRK61mAZZ2ojAUVxLdxOOgSjC/tNPcVW+5/g==; s=purelymail1; d=purelymail.com; v=1; bh=CRKTlarbU9qLZo2fvSMT4my/NJeGWAMTfvhfHRWkFb0=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1876888:70668:null:purelymail
X-Pm-Original-To: kernel-tls-handshake@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1338883906;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 13:49:07 +0000 (UTC)
From: Leo <i@hardrain980.com>
To: kernel-tls-handshake@lists.linux.dev
Cc: Leo <i@hardrain980.com>
Subject: [PATCH] bugfix: src/tlshd/ktls.c miscategorized GNUTLS_CIPHER_CHACHA20_POLY1305 as sha384 which should be sha256, besides it lack of AES_128_CCM_8 cipher support
Date: Tue,  8 Dec 2026 21:48:57 +0800
Message-ID: <20261208134857.102401-1-i@hardrain980.com>
X-Mailer: git-send-email 2.56.1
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
 src/tlshd/ktls.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index 92a5aa4..da0325e 100644
--- a/src/tlshd/ktls.c
+++ b/src/tlshd/ktls.c
@@ -571,8 +571,10 @@ static int tlshd_gnutls_priority_init_list(const unsig=
ned int *ciphers,
 =09=09=09skip_sha384 =3D true;
 =09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_128_CCM)
 =09=09=09skip_sha384 =3D true;
+=09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_AES_128_CCM_8)
+=09=09=09skip_sha384 =3D true;
 =09=09if (ciphers[i] =3D=3D GNUTLS_CIPHER_CHACHA20_POLY1305)
-=09=09=09skip_sha256 =3D true;
+=09=09=09skip_sha384 =3D true;
 =09=09if (!skip_sha256) {
 =09=09=09pstring_sha256 =3D tlshd_cipher_string_emit(pstring_sha256, ciphe=
rs[i]);
 =09=09=09if (!pstring_sha256) {
--=20
2.56.1

