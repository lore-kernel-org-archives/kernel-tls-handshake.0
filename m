Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161371;
	b=sfaaXMj82Zc40MkBS+gRgFljGPBJHwbo3/Z+z33ymT6D9jLGxrCPfLBFnqbD5s/fNl0S
	 7KjWkfj/GYQUseh1WBTzDnRkYmpUnUimxLGyiIxZGfPAEIWDcjclieDN1F0VHuE8EjB5v
	 +9HMImskcmuLTz4BqlROzZknBK2CijnTKzr3m96miEr/sESvUJCSerHpdibI2UpUHOveE
	 1Ym3R2RrIuL4pV6KnqDw/+I4dHa9pVQBTpiIeaM3nAhWVtBTmd6tCklKRbMqxF4V5De6Z
	 kOmv/GMHnjgVvX0DYg1Jpu4gC3Sp8xDjtR8kY4TxCks9+pnvBBngKFkDPtPcY09gJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161371;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lj0B0QsFvOUdtuRpF2SbkafrJ2AcSho2vqB6q1J0Hok=;
	b=whhKl9f/t0aIaMHotU0ajuYiQ6Jv2TqVuTP+kHK/LvRzxbzgDNSiVodl2Cc+YyfVDEuv
	 zPzrBRaSrFLOhHRqt4S5OJCzy6dZi2Qj0wA6HNyxydJs5YtNFzN+urd+sM1VkWWc5UrgD
	 Qe/l3vlvFZIl1eiSx4tIvPzyB18DwJJOA+DI26BUsAoARx1kiLggIOilxRiD0RXuSwVFc
	 ZkUAx7tKzDj5c2K2HL25BE5XnNXNVexy7qdZea2mEFTfzYxPvp3xLkprvHhE4UHuDspQ3
	 va8CQFwgvEU5S/xPM3aXVhPqCHWnPk4b5rOS8etEKUNkR6qGjb4nd9Q6G5DwssSvwJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck22b+zt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8993606A325
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 21:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck22b+zt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A631F000C1
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 21:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161370;
	bh=Lj0B0QsFvOUdtuRpF2SbkafrJ2AcSho2vqB6q1J0Hok=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ck22b+zt3jvtTawJBghai3Fed1enJOW/6zpI3CmUTwKLnmqYBEGf7pmaAkZAiOrgV
	 rE3z5ZvhOam23Fe5naSHw56bEbJbka5B8wxp+W8ezJNk+/8nhsa0QHfawtz0SGhdXJ
	 ZD6t+SPyO5F0fskLHutJIj25EBSqwGvN6Bm6TtRaqWneZgs49jL4nkkSVWSHFIad1U
	 Xcy18vgCOqcEC3tC1Ws2iwlvseb00F9ZRsY8r17ez1m24hlWBzZUsNCJw9DwoecIeZ
	 u650VELvGo0nzWqRuB8FXgAbAEeQRp4BsYqXwk4/PKikA/ASiwfmMZuaqT0Amv+DpU
	 EZKxTHWLjU/YA==
From: Chuck Lever <cel@kernel.org>
To: <kernel-tls-handshake@lists.linux.dev>
Subject: [PATCH v1 2/9] tlshd: Require the serverAuth key purpose on server certificates
Date: Tue,  1 Dec 2026 16:42:41 -0500
Message-ID: <20261201214249.296675-3-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201214249.296675-1-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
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

tlshd_client_verify_peer() checks the server's certificate chain with
gnutls_certificate_verify_peers3(), which passes GnuTLS the peer's
hostname and nothing else. GnuTLS therefore does not check the
extended key usage of the end-entity certificate, and a certificate
issued only for TLS client authentication is accepted as a server
certificate for a name it covers.

Pass GNUTLS_KP_TLS_WWW_SERVER alongside the hostname. GnuTLS then
rejects an end-entity certificate whose extended key usage extension
omits serverAuth and anyPurpose. A certificate that carries no
extended key usage extension is still accepted.

Fixes: 26b539227f24 ("tlshd: Add client-side certificate verification")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 src/tlshd/client.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/src/tlshd/client.c b/src/tlshd/client.c
index b85b54c77269..eb4f9eacdda0 100644
--- a/src/tlshd/client.c
+++ b/src/tlshd/client.c
@@ -368,6 +368,16 @@ tlshd_x509_retrieve_key_cb(gnutls_session_t session,
 static int tlshd_client_verify_peer(gnutls_session_t session,
 				    struct tlshd_handshake_parms *parms)
 {
+	gnutls_typed_vdata_st data[2] = {
+		{
+			.type	= GNUTLS_DT_KEY_PURPOSE_OID,
+			.data	= (void *)GNUTLS_KP_TLS_WWW_SERVER,
+		},
+		{
+			.type	= GNUTLS_DT_DNS_HOSTNAME,
+			.data	= (void *)parms->peername,
+		},
+	};
 	unsigned int status;
 	int ret, dane;
 
@@ -377,8 +387,8 @@ static int tlshd_client_verify_peer(gnutls_session_t session,
 	if (dane > 0)
 		return GNUTLS_E_SUCCESS;
 
-	ret = gnutls_certificate_verify_peers3(session, parms->peername,
-					       &status);
+	ret = gnutls_certificate_verify_peers(session, data,
+					      parms->peername ? 2 : 1, &status);
 	if (ret != GNUTLS_E_SUCCESS) {
 		tlshd_log_gnutls_error(ret);
 		return GNUTLS_E_CERTIFICATE_ERROR;
-- 
2.56.0

