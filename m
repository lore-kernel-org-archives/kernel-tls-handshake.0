Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495269;
	b=CPudPgDwYF7v9Nn7k6kNy8NalWzAaoK5pLQc7y/thI+AjJ4prLmhPtXdg63NQV96QA6k
	 C9yGtUBZ2fxVA+kfaJKMDl5bHPOKgUjXt7lPAP1MwGgb6giL69desocEQS8VOlW4ZsWVj
	 8lusTvq4bpuHYLg9aMcISAN8w5S4lIHEkpbcWGu4wyzBjzWbmgCR0OuD65tP7NsMdWeMj
	 XCs3bnCEn8eaYgs27cNymJGLpU6tJh/EbDZvHu9tzaDIcJ5KF9MyhNoIYt601JHlNcpG2
	 +OVlxHZmsy5eNL9c6tak0eXcMCzbSe8sT7Jy3UDJqJA3hAADqrgbWPP/ZA7uzC8oQ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495269;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SG9rVYt0Kn07iHg5GCzwYdZo5tsbVJUicgJ/YN5xRcw=;
	b=0bvpr8BpnSgp9RI+9DIklmUTsVSOJILCEwHzJr5grTHwWmctFJ9s7l4bUR9gRmNRLKOL
	 hTnt0Z7nE/dmlcy7TDgJD7rwbL6rgb+HIqmdn0S1gOHXIPPYkUELXn+u7D6yowCh/ROjK
	 KOkl2Qxp5/SNTMjC6FvXbz3JDa3p5PujBDVljJD7iemleEdJBHQZSL+ccrJzlmkgkIkep
	 rtThhT9DSr87TcEWrxKHN80WLTbGsBjXWfGUFPxmN/p9pGF9x/exmWAIX0RYRfc8Mdpdq
	 750ANjtmpibXMfaZOgxdaDvLosp/wITSJer0wX2Yl0uE9B3C4qaYIlakUwi7IKeYDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiB4ENsZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75877606A31F
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiB4ENsZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1415C1F00A10
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495269;
	bh=SG9rVYt0Kn07iHg5GCzwYdZo5tsbVJUicgJ/YN5xRcw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=hiB4ENsZ7yvysc0aSqB4wINIU0mNdbsANFU38HOUc32I7JDWVizvYO0ycJ3Xu3N+o
	 U41sgWyxlqg/T2+3PaGHd+w9+u6Y8ku/wW99/U5LcbtAwQ0AQLwY5BpeKBerPDOeB3
	 B0DGTQ4YyDD3TiqjqJrkBwrlFKKvEYXSACJmAiovrMgUeC/E9A1QyQASRgP5rmarUk
	 syHHPBx5AMk1ffc3JxXeE60GQIzr+eFyjq3ACPIjhY3RtTHni4ZBswZnY6RCM4FKDF
	 oduwcqDaLhcw1IERmA5QseLgAOcjaxTZJX0SDf+r3js9uZs18w3QedKUw0N+4yAyZS
	 8Mg7AchDImg7g==
From: Chuck Lever <cel@kernel.org>
To: <kernel-tls-handshake@lists.linux.dev>
Subject: [PATCH 8/8] tlshd: Skip the session ticket after a failed QUIC handshake
Date: Sat,  5 Dec 2026 13:27:43 -0500
Message-ID: <20261205182743.79220-9-cel@kernel.org>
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

The handshake loop in tlshd_quic_start_handshake() exits on completion
and also when conn->errcode has been set. After a failure, a client
configured to receive a session ticket still waits for one, which
delays the report of the failure. An error while fetching or
processing a ticket also replaces the original value of
conn->errcode.

Return from tlshd_quic_recv_session_ticket() at once when the
handshake has failed.

Fixes: 22e0f96d059f ("tlshd: receive new session ticket msg after completing quic handshake")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 src/tlshd/quic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/tlshd/quic.c b/src/tlshd/quic.c
index 801a7d777a94..454c68855d2e 100644
--- a/src/tlshd/quic.c
+++ b/src/tlshd/quic.c
@@ -677,7 +677,7 @@ static void tlshd_quic_recv_session_ticket(struct tlshd_quic_conn *conn)
 	unsigned int len;
 	size_t size;
 
-	if (conn->is_serv || !conn->recv_ticket)
+	if (conn->errcode || conn->is_serv || !conn->recv_ticket)
 		return;
 
 	for (i = 0; i < 10 * conn->recv_ticket; i++) { /* wait and try for conn->recv_ticket secs */
-- 
2.56.0

