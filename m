Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495266;
	b=wKuJN01WGL9wvMzU9drVUs3vyYFElm759qSRODNeiXscChmlIeyuAFI7HtMnmYk5W2qx
	 wbPd0OMpTPH6ZeAV/u6T8prez6Dvc2tYd6xjHmINT8XywV30L4LstFOQvcuvfWjscCgqB
	 xrtzTxnLXsEVXi00j8edLEth1pmRPz0Prdm14P6VYwy2s9OaYvm6j0x1UqoKC6LX3qo8k
	 SdsxwxrOvNv8M+ukgCgDsHhoFP1NvDq5bYxkL9mvXefcfks49pU2CUYiBXK1sjPT/oFFS
	 pbD4rj+I7+FdDHgd2fAuZ7126o6zkhetkpP6FLd7TOEMeuJ992Vt5tCjjkcT9tzbInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495266;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gD0jiG25u8rgJkxrXUhm57ujDTHXnKAn+n9w0SleQu4=;
	b=xiYH4x464+hZpPN+OhYumHnyYX1SOryJPyl1fPUUo0XJHI6tG/RRdFFFZeYDGr+xTFIR
	 kCSywkpYJIyihb5iVZ+SkaRfSlehEKTIFTtwdRmeFLKtUNgZHEYS6nmTy33nqyGLr7gKb
	 N8394XXAVb06jrThFydbbkK50jbuEE196gNBBDkmqc2w50bRvYNOxzhokAI1JqRdaVBPN
	 jNe74LWKymYLsqtdoo8Ccxpqb2F/TKsGvd9Okn74KCiChjBd/QWU0SpFcP6bZSFrozEN+
	 xIPypjjWIw7N5S49QY9kFe7mjUZDvEjk9cwQtLPdHgoL9/Ri+QZf0g8aX61PyB4SH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUFcX0st;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C64606A32F
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUFcX0st
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B6B1F00A07
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495266;
	bh=gD0jiG25u8rgJkxrXUhm57ujDTHXnKAn+n9w0SleQu4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MUFcX0sty2ntqlUOIlYCGgi2Cui5F6+cwe1GJpNJ3edMF4D1WoNphEhGvDebQfJPa
	 9StNJsduCWN1XPVuqyECsIEs2amVtp7WlDJGlGnHW1uEfI3zGnipp8yRgtPmFf4YxF
	 1qdW7xoOWipBoqKaszXin+l3ezmF2v7daghaG4s+xh0rmPTFnVN7S/g5R2bEG6YX0K
	 Zh3MXL+ypRFzn9qoBcRWG49gA1bPun+XjMTdv5XnvI15NQyac8Q/jGnf1/1MG4G94P
	 sOrfwXs/zn82Q2yWTCvRLSNWEsQLKMDeWb5+UszOCQIy8DOfyo6HAxxsTR61wKUu+K
	 +wJTMZUdyzS7Q==
From: Chuck Lever <cel@kernel.org>
To: <kernel-tls-handshake@lists.linux.dev>
Subject: [PATCH 2/8] tlshd: Escape client PSK identities before logging them
Date: Sat,  5 Dec 2026 13:27:37 -0500
Message-ID: <20261205182743.79220-3-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205182743.79220-1-cel@kernel.org>
References: <20261205182743.79220-1-cel@kernel.org>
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

The PSK identity in a ClientHello is chosen by the remote client and
arrives before any authentication. When no key matches it, both
server PSK callbacks pass the identity unmodified to syslog at
LOG_ERR in the LOG_AUTH facility. A client can embed newlines or
terminal escape sequences in the identity to add what look like
separate records to the authentication log, or to disturb a terminal
that displays the log.

Pass the identity through g_strescape() before logging it.

Fixes: 4632eb9bba64 ("tlshd: improve error logging for tlshd_server_psk_cb()")
Fixes: 43a15fed2f33 ("tlshd: add support for quic handshake")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 src/tlshd/server.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/src/tlshd/server.c b/src/tlshd/server.c
index 206fb9a45401..34965b0b036b 100644
--- a/src/tlshd/server.c
+++ b/src/tlshd/server.c
@@ -543,8 +543,11 @@ static int tlshd_server_psk_cb(gnutls_session_t session,
 
 	ret = tlshd_server_psk_search(TLS_DEFAULT_PSK_TYPE, username);
 	if (ret < 0) {
+		gchar *identity = g_strescape(username, NULL);
+
 		tlshd_log_error("failed to search '%s' key '%s'",
-				TLS_DEFAULT_PSK_TYPE, username);
+				TLS_DEFAULT_PSK_TYPE, identity);
+		g_free(identity);
 		return -1;
 	}
 
@@ -731,7 +734,11 @@ static int tlshd_quic_server_psk_cb(gnutls_session_t session, const char *userna
 
 	ret = tlshd_server_psk_search(TLS_DEFAULT_PSK_TYPE, username);
 	if (ret < 0) {
-		tlshd_log_error("key search error %d %s", errno, username);
+		int err = errno;
+		gchar *identity = g_strescape(username, NULL);
+
+		tlshd_log_error("key search error %d %s", err, identity);
+		g_free(identity);
 		return -1;
 	}
 
-- 
2.56.0

