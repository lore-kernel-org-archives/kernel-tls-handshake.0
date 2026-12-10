Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941800;
	b=XaQD4enNmitKu6Rz1wt4bgnM4YKdo2eigUC8BGHl4P+TTGJJ05PjdktslrEe+lr3Z7KJ
	 flnineCbqEfLA5fD//BnieFBr4nN89G9ccQRRJVjxJ1/e+mJbJ1Ld2yIGDy1Oc9JkOARK
	 VUoFttaGttDAsTUnEgwbsIkoKM/5PRddrfgU5NglLsLluHqOi7xw+9xITHDIpdUCj2afd
	 TQ26W2SS88Lhy3iSZNYmxfnXyJhAZ5RV7dQ/QdfRvedN5BT1soQOPyiHRxI4Rv6sMp5fc
	 CIIo5upSXhB0DFuy4CHvRmJJhb17WXLLCHbrEnLJ1B9q8bqZrvJo2QtiVz/XyIfteuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6fgi5iqcweifcdifcu2TKTtB+kegemRqUZCFaTasGVs=;
	b=F6d5AkIyXiCMTuWw1WQvdfAXaT7gRMkNfyUqiOlgE94ZU012ZgoFhMAEepyqdWt3STvW
	 RDathRuldt1GSmoLMj0OVS8FAngNHQB0lgzl/xGJMQd8W8zGiV2SH61K19W25HUFDvPML
	 fHzXHN1hdFJM0EdqGKvvz+gxdHbv8gmljr3v0sixUvWKrM9qZZE1spChUfTUbl695i4QJ
	 siDWV/I1JpmP94w1Q/S9c3VugyS33vCGyKs1PalFgLf0A1AikMG8OE+K1gjnQ3JLIlI23
	 /4flf2nNdpLXj4A+OJepWr/WRnymxEiocy2U/BnWsu0L1l+HnKTdMnuPsk1yfqQCLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1TnVUPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D6C606A325
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 22:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1TnVUPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840321F00A04;
	Thu, 10 Dec 2026 22:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941800;
	bh=6fgi5iqcweifcdifcu2TKTtB+kegemRqUZCFaTasGVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S1TnVUPWcJRdrWays6L34iGuApJhba2KDE/lCEVxl6BSe09T4c27LaFYaptfIy+eC
	 ge9FxAbuMjQ60wACUg2OT8NFv+QoKNl7Jcadr4rap0u903+x0G8FQWTqSmSHmpHQiU
	 2IQSMZKmQu9+TmGNZJ3Cpp30/BfdDvlsBjKfX5x0wpexK2EjJ6j6r/BmDFxmVR68Xf
	 kIGT6OyhSzv8evNmO54G80DCmAzCewC4apcCxVXq8bHtx5YRSLhyJJ8YAc3CEqh/BL
	 2o30AilalWOrMMPsoA9/gZ2AVHJNOkdTDUgyBjeEtyKDqLatOgQErTkJtZp72FBlzL
	 1W610P9NCiRUw==
From: Chuck Lever <cel@kernel.org>
To: Leo <i@hardrain980.com>,
	Hannes Reinecke <hare@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>
Cc: kernel-tls-handshake@lists.linux.dev
Subject: [PATCH v4 1/3] tlshd: Select the PSK cipher list by hash, not key length
Date: Thu, 10 Dec 2026 17:29:55 -0500
Message-ID: <20261210222957.983775-2-cel@kernel.org>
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

TLS 1.3 associates each external PSK with one hash algorithm, which
defaults to SHA-256 when the PSK does not define one (RFC 9846, Section
4.3.11). The tlshd client follows that rule when it sets up the PSK
credentials. It uses SHA-384 only when an NVMe identity specifies
SHA-384.

tlshd_gnutls_priority_set() instead infers the hash from the key length.
A 48-byte key without an NVMe identity has a SHA-256 credential but gets
the SHA-384 cipher list. The handshake succeeds today only because
CHACHA20-POLY1305, a SHA-256 cipher, is wrongly in the SHA-384 list. The
handshake fails when the system policy disables CHACHA20-POLY1305.

Pass the credential's hash to tlshd_gnutls_priority_set() in place of the
key length. Return an error when the selected priority cache does not
exist, so that tlshd can leave a cache unbuilt when no enabled cipher
uses its hash.

Fixes: c3923f76ec7b ("Rework priority string setting for PSK")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 src/tlshd/client.c |  8 +++-----
 src/tlshd/ktls.c   | 11 +++++++----
 src/tlshd/server.c |  4 ++--
 src/tlshd/tlshd.h  |  2 +-
 4 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/src/tlshd/client.c b/src/tlshd/client.c
index eb4f9eacdda0..0c3900421c6d 100644
--- a/src/tlshd/client.c
+++ b/src/tlshd/client.c
@@ -142,7 +142,7 @@ static void tlshd_tls13_client_anon_handshake(struct tlshd_handshake_parms *parm
 		goto out_free_creds;
 	}
 
-	ret = tlshd_gnutls_priority_set(session, parms, 0);
+	ret = tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKNOWN);
 	if (ret != GNUTLS_E_SUCCESS) {
 		tlshd_log_gnutls_error(ret);
 		goto out_free_creds;
@@ -540,7 +540,7 @@ static void tlshd_tls13_client_x509_handshake(struct tlshd_handshake_parms *parm
 		tlshd_log_gnutls_error(ret);
 		goto out_free_certs;
 	}
-	ret = tlshd_gnutls_priority_set(session, parms, 0);
+	ret = tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKNOWN);
 	if (ret != GNUTLS_E_SUCCESS) {
 		tlshd_log_gnutls_error(ret);
 		goto out_free_certs;
@@ -568,9 +568,7 @@ out_free_creds:
 static void tlshd_tls13_client_psk_handshake_one(struct tlshd_handshake_parms *parms,
 						 key_serial_t peerid)
 {
-#ifdef HAVE_GNUTLS_PSK_ALLOCATE_CREDENTIALS2
 	gnutls_mac_algorithm_t mac = GNUTLS_MAC_SHA256;
-#endif
 	gnutls_psk_client_credentials_t psk_cred;
 	gnutls_session_t session;
 #ifdef HAVE_GNUTLS_PSK_ALLOCATE_CREDENTIALS2
@@ -637,7 +635,7 @@ static void tlshd_tls13_client_psk_handshake_one(struct tlshd_handshake_parms *p
 	gnutls_session_set_ptr(session, parms);
 	gnutls_credentials_set(session, GNUTLS_CRD_PSK, psk_cred);
 
-	ret = tlshd_gnutls_priority_set(session, parms, key.size);
+	ret = tlshd_gnutls_priority_set(session, parms, mac);
 	if (ret != GNUTLS_E_SUCCESS) {
 		tlshd_log_gnutls_error(ret);
 		goto out_free_creds;
diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index 92a5aa4c21f6..8da84c7cc353 100644
--- a/src/tlshd/ktls.c
+++ b/src/tlshd/ktls.c
@@ -706,24 +706,27 @@ out:
  * @brief Select GnuTLS priority cache to use for "session"
  * @param[in]     session  Session to initialize
  * @param[in]     parms    Handshake parameters
- * @param[in]     psk_len  Size of pre-shared key in bytes, or zero
+ * @param[in]     psk_mac  Hash associated with the pre-shared key, or
+ *                         GNUTLS_MAC_UNKNOWN if not yet known
  *
  * @returns GNUTLS_E_SUCCESS on success, otherwise an error code.
  */
 int tlshd_gnutls_priority_set(gnutls_session_t session,
 			      const struct tlshd_handshake_parms *parms,
-			      unsigned int psk_len)
+			      gnutls_mac_algorithm_t psk_mac)
 {
 	gnutls_priority_t priority = tlshd_gnutls_priority_x509;
 
 	if (parms->auth_mode == HANDSHAKE_AUTH_PSK) {
-		if (psk_len == 32)
+		if (psk_mac == GNUTLS_MAC_SHA256)
 			priority = tlshd_gnutls_priority_psk_sha256;
-		else if (psk_len == 48)
+		else if (psk_mac == GNUTLS_MAC_SHA384)
 			priority = tlshd_gnutls_priority_psk_sha384;
 		else
 			priority = tlshd_gnutls_priority_psk;
 	}
+	if (!priority)
+		return GNUTLS_E_NO_PRIORITIES_WERE_SET;
 
 	return gnutls_priority_set(session, priority);
 }
diff --git a/src/tlshd/server.c b/src/tlshd/server.c
index 19266054999c..752b9aa82d45 100644
--- a/src/tlshd/server.c
+++ b/src/tlshd/server.c
@@ -421,7 +421,7 @@ static void tlshd_tls13_server_x509_handshake(struct tlshd_handshake_parms *parm
 	gnutls_transport_set_int(session, parms->sockfd);
 	gnutls_session_set_ptr(session, parms);
 
-	ret = tlshd_gnutls_priority_set(session, parms, 0);
+	ret = tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKNOWN);
 	if (ret) {
 		tlshd_log_gnutls_error(ret);
 		gnutls_deinit(session);
@@ -601,7 +601,7 @@ static void tlshd_tls13_server_psk_handshake(struct tlshd_handshake_parms *parms
 
 	gnutls_credentials_set(session, GNUTLS_CRD_PSK, psk_cred);
 
-	ret = tlshd_gnutls_priority_set(session, parms, 0);
+	ret = tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKNOWN);
 	if (ret) {
 		tlshd_log_gnutls_error(ret);
 		goto out_free_creds;
diff --git a/src/tlshd/tlshd.h b/src/tlshd/tlshd.h
index 28c0c44f3bf1..80677c67397a 100644
--- a/src/tlshd/tlshd.h
+++ b/src/tlshd/tlshd.h
@@ -118,7 +118,7 @@ extern unsigned int tlshd_initialize_ktls(gnutls_session_t session);
 extern int tlshd_gnutls_priority_init(void);
 extern int tlshd_gnutls_priority_set(gnutls_session_t session,
 				     const struct tlshd_handshake_parms *parms,
-				     unsigned int psk_len);
+				     gnutls_mac_algorithm_t psk_mac);
 extern bool tlshd_gnutls_priority_have_sign(unsigned int sign);
 extern void tlshd_gnutls_priority_deinit(void);
 
-- 
2.56.0

