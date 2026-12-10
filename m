Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941801;
	b=H0rT12cIxVFaUmkv7Ah1vervwmfs1OcuszSB6T6x2eY6ogga8+BPqIVd6MEioJifuotD
	 PpzJJfyJUQI3RQu2VDmohLgFQJzrb9PBgE1UVnStu3OJzglPWd58KnSO3wBS8fO5abH/f
	 GP92QCrPKAz+9FDPED8z01NG9neAtPJJ7YfI5vzhLypOOYKrQ2DT86nP9/WkU46ETu39f
	 qQUrkFmYmOZCz9ypvU1dg5Meg1cpF1u3DMU2x6iUgN5qNTq75OUHomCUOmWlQPRLJnwkZ
	 zpG2zWJT61PxDpoX+QtJCkLO1WVh9lypvGjNBos83a2hinzvt/S99RUdQH4FA60CCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gRC5Z6T7i6Y75VvvaVmmc5LYp/6rY61gQ++MOpQLRjM=;
	b=bC5zMC7QHSTZQRHL18F7STtlteIrr2Zy8cCfspBJJ/4NHf81WMTUKzEBz52oYI6yRcRC
	 xE2/rNOmVhSBgQKOP23PIWWwXU4E5hPfwPyfxkzhdyZWrCzvE0qaZLBzUKqObHtyJZHOk
	 Qbxq9xNxcge/kcdD65XmCArnEDcKG7vB4eckFrAonLfpfBhif4WgMSMjZvadAJZE2fVzy
	 zwVtWwCxa3s60qSZ4yAFxiUeCv8Y81kiEwFivOiarKw8d90rtqMJ2EFLSIO9IFJHm1FEw
	 UvQxCLf5OvsAOU/nrYswMS+LfwG9tcwhiGKpNufuD208cKn6bJsl7vWHmAheGUy/Egw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnQVCp1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F44606A327
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 22:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnQVCp1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 546631F0092B;
	Thu, 10 Dec 2026 22:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941800;
	bh=gRC5Z6T7i6Y75VvvaVmmc5LYp/6rY61gQ++MOpQLRjM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KnQVCp1Ej5ovuWs3haC4Lu/CNTMSyhlw+hBaU+1spmnXlwVGF8H4QeNvG9/xlM68N
	 7u8f/jqX/WnaWmTOy+14+/7dTisZB+LgA4zuXlrD3voMKjUybPcNoYl1oI1hNbboew
	 2cBz2DbqAc+hxKYk9yLcqhFsCwjdObBUOftjje+pOf8lqzEuTQXQ8xt4c4xg3Jm9gs
	 wasqkZ8HCJ2uXTzhPiZWoSvWOD8IoDBFvyPJahWaUaWLA0mM87PDkzLep5XWmBKO5p
	 QbTmePKlcutFnhBWgxPuyFsjA8WQ0ewFk0pVo4L5ba2PNb27aLaJDoJDlD2X2je+7T
	 v9DxeJUFLIbjQ==
From: Chuck Lever <cel@kernel.org>
To: Leo <i@hardrain980.com>,
	Hannes Reinecke <hare@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>
Cc: kernel-tls-handshake@lists.linux.dev
Subject: [PATCH v4 2/3] tlshd: Fix the hash classification of CHACHA20-POLY1305
Date: Thu, 10 Dec 2026 17:29:56 -0500
Message-ID: <20261210222957.983775-3-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210222957.983775-1-cel@kernel.org>
References: <20261210222957.983775-1-cel@kernel.org>
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Leo <i@hardrain980.com>

TLS 1.3 pairs CHACHA20-POLY1305 only with SHA-256 (RFC 9846, Appendix
B.4), but tlshd places CHACHA20-POLY1305 in the SHA-384 priority list.
When the system policy enables only AES-256-GCM and CHACHA20-POLY1305,
the SHA-256 list is left without a cipher. GnuTLS rejects that list and
tlshd exits during startup:

  gnutls: No or insufficient priorities were set. (-326)
  Shutting down.

Move CHACHA20-POLY1305 to the SHA-256 list. AES-256-GCM is then the
only cipher in the SHA-384 list, so a policy that disables AES-256-GCM
would hit the same startup failure. Build a per-hash priority cache
only when at least one enabled cipher uses that hash.

After the change, a handshake with a SHA-256 PSK negotiates
CHACHA20-POLY1305 instead of AES-128-GCM when the system policy ranks
CHACHA20-POLY1305 higher.

Fixes: c3923f76ec7b ("Rework priority string setting for PSK")
Signed-off-by: Leo <i@hardrain980.com>
Link: https://patch.msgid.link/20261210171203.26008-1-i@hardrain980.com
[ cel: rewrote the subject and patch description; dropped the fallback
  to the generic PSK priority cache ]
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 src/tlshd/ktls.c | 117 +++++++++++++++++++++++++++++------------------
 1 file changed, 72 insertions(+), 45 deletions(-)

diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index 8da84c7cc353..eae9987f1f82 100644
--- a/src/tlshd/ktls.c
+++ b/src/tlshd/ktls.c
@@ -499,9 +499,12 @@ static int tlshd_gnutls_priority_init_list(const unsigned int *ciphers,
 					   int cipher_count)
 {
 	char *pstring, *pstring_sha256, *pstring_sha384;
+	bool has_sha256, has_sha384;
 	const char *errpos;
 	int ret, i;
 
+	has_sha256 = false;
+	has_sha384 = false;
 	pstring = strdup("-COMP-ALL");
 	if (!pstring)
 		return -ENOMEM;
@@ -565,14 +568,22 @@ static int tlshd_gnutls_priority_init_list(const unsigned int *ciphers,
 			free(pstring_sha384);
 			return -ENOMEM;
 		}
-		if (ciphers[i] == GNUTLS_CIPHER_AES_256_GCM)
+		if (ciphers[i] == GNUTLS_CIPHER_AES_256_GCM) {
 			skip_sha256 = true;
-		if (ciphers[i] == GNUTLS_CIPHER_AES_128_GCM)
+			has_sha384 = true;
+		}
+		if (ciphers[i] == GNUTLS_CIPHER_AES_128_GCM) {
 			skip_sha384 = true;
-		if (ciphers[i] == GNUTLS_CIPHER_AES_128_CCM)
+			has_sha256 = true;
+		}
+		if (ciphers[i] == GNUTLS_CIPHER_AES_128_CCM) {
 			skip_sha384 = true;
-		if (ciphers[i] == GNUTLS_CIPHER_CHACHA20_POLY1305)
-			skip_sha256 = true;
+			has_sha256 = true;
+		}
+		if (ciphers[i] == GNUTLS_CIPHER_CHACHA20_POLY1305) {
+			skip_sha384 = true;
+			has_sha256 = true;
+		}
 		if (!skip_sha256) {
 			pstring_sha256 = tlshd_cipher_string_emit(pstring_sha256, ciphers[i]);
 			if (!pstring_sha256) {
@@ -621,49 +632,63 @@ static int tlshd_gnutls_priority_init_list(const unsigned int *ciphers,
 		return -EIO;
 	}
 	free(pstring);
-	pstring = tlshd_string_concat(pstring_sha256, ":+DHE-PSK:+ECDHE-PSK");
-	if (!pstring) {
-		free(pstring_sha384);
-		gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-		gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-		return -ENOMEM;
+
+	if (has_sha256) {
+		pstring = tlshd_string_concat(pstring_sha256, ":+DHE-PSK:+ECDHE-PSK");
+		if (!pstring) {
+			free(pstring_sha384);
+			gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+			gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+			return -ENOMEM;
+		}
+
+		tlshd_log_debug("PSK SHA256 priority string: %s\n", pstring);
+		ret = gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha256,
+					   pstring, &errpos,
+					   GNUTLS_PRIORITY_INIT_DEF_APPEND);
+		if (ret != GNUTLS_E_SUCCESS) {
+			free(pstring);
+			free(pstring_sha384);
+			gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+			gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+			tlshd_log_gnutls_error(ret);
+			return -EIO;
+		}
+		free(pstring);
+	} else {
+		tlshd_log_debug("PSK SHA256 priority string not configured, no such ciphers specified\n");
+		tlshd_gnutls_priority_psk_sha256 = NULL;
 	}
 
-	tlshd_log_debug("PSK SHA256 priority string: %s\n", pstring);
-	ret = gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha256,
-				   pstring, &errpos,
-				   GNUTLS_PRIORITY_INIT_DEF_APPEND);
-	if (ret != GNUTLS_E_SUCCESS) {
-		free(pstring);
-		free(pstring_sha384);
-		gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-		gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-		tlshd_log_gnutls_error(ret);
-		return -EIO;
-	}
-	free(pstring);
-	pstring = tlshd_string_concat(pstring_sha384, ":+DHE-PSK:+ECDHE-PSK");
-	if (!pstring) {
-		gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
-		gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-		gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-		tlshd_log_gnutls_error(ret);
-		return -EIO;
-	}
+	if (has_sha384) {
+		pstring = tlshd_string_concat(pstring_sha384, ":+DHE-PSK:+ECDHE-PSK");
+		if (!pstring) {
+			if (tlshd_gnutls_priority_psk_sha256)
+				gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
+			gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+			gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+			tlshd_log_gnutls_error(ret);
+			return -EIO;
+		}
 
-	tlshd_log_debug("PSK SHA384 priority string: %s\n", pstring);
-	ret = gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha384,
-				   pstring, &errpos,
-				   GNUTLS_PRIORITY_INIT_DEF_APPEND);
-	if (ret != GNUTLS_E_SUCCESS) {
+		tlshd_log_debug("PSK SHA384 priority string: %s\n", pstring);
+		ret = gnutls_priority_init2(&tlshd_gnutls_priority_psk_sha384,
+					   pstring, &errpos,
+					   GNUTLS_PRIORITY_INIT_DEF_APPEND);
+		if (ret != GNUTLS_E_SUCCESS) {
+			free(pstring);
+			if (tlshd_gnutls_priority_psk_sha256)
+				gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
+			gnutls_priority_deinit(tlshd_gnutls_priority_psk);
+			gnutls_priority_deinit(tlshd_gnutls_priority_x509);
+			tlshd_log_gnutls_error(ret);
+			return -EIO;
+		}
 		free(pstring);
-		gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
-		gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-		gnutls_priority_deinit(tlshd_gnutls_priority_x509);
-		tlshd_log_gnutls_error(ret);
-		return -EIO;
+	} else {
+		tlshd_log_debug("PSK SHA384 priority string not configured, no such ciphers specified\n");
+		tlshd_gnutls_priority_psk_sha384 = NULL;
 	}
-	free(pstring);
 
 	return 0;
 }
@@ -756,6 +781,8 @@ void tlshd_gnutls_priority_deinit(void)
 {
 	gnutls_priority_deinit(tlshd_gnutls_priority_x509);
 	gnutls_priority_deinit(tlshd_gnutls_priority_psk);
-	gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
-	gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha384);
+	if (tlshd_gnutls_priority_psk_sha256)
+		gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha256);
+	if (tlshd_gnutls_priority_psk_sha384)
+		gnutls_priority_deinit(tlshd_gnutls_priority_psk_sha384);
 }
-- 
2.56.0

