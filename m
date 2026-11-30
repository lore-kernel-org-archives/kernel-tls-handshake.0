Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038326;
	b=ZgNCNVnNQLSpPK/PS3zg5Wj+7uI12ixAqg/ZjSxVfv5yBxA1yGNPcwlFoQKlxbINiY1/
	 uerATr8Rr+N/jr5pV58IWgikr5CzAYsc7wB18UdiUXPGE4i4r4N4sTmIDtyttDA9ul8ui
	 4930GEDMXLdoKkXMQNcYVP+I8JcmwEaE/qQ0vNQUYLezIyK0KrakYmCfwqrQLMQwhb7QY
	 KZKPD+oz0W2Vvya7jYtHJcDkhfjsC/85SyAj/F1VjUQl/eYLEqDDmPOKj9GVYC/JxCEEd
	 spTbpKzsgiqTd4Bs4GvqxEIqyGNPuz1MLH8IPEK9GFUb+Kph2dkSG7VrFOH9AE4/VPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038326;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TcCNvfjUktMYtdoDwleQ8bOtRctmYNXIKEwq4iiHNX0=;
	b=kTV1zuTMM/bIjeLcNqA7qtjQzof1lITeiBItZHPkRg8CibqjNB8dPsPY067enkKX3iFS
	 GWU/V6Ompeq+As/t3brROdEhPufNZ8JKs+KFd0siEVxKqXmWFU3P/qurtYSr5GeV36B2M
	 lq+IohW00hge8xe990WwP7nTzHQ7A3l3wWiSrW/vu7POeYmjiie2Oisb7xh8sesVWAIP1
	 JT3amK/65c8cWXK0L+b87WZ9WSZWOtBhrYR+H0qTqMQz1zkJPYq8fz45PSCkRUn/7YsFt
	 GC33hS5Em3AthKK7xp5zZETx0GmpW06pNcWCYt3LJGbGJY/PTghKWSFD4hf6WtolenA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6wvUxJe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EC4606A320
	for <kernel-tls-handshake@lists.linux.dev>; Mon, 30 Nov 2026 11:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6wvUxJe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796038326;
	b=Xy8pIMuJtsrdFPHhCBvs9PVjVjkRglsbyFURxtj1ra63r1ax6LcmVNYRxGi7iZDVAy8W
	 DCS+4y+XaWm6aNmZZ7gYql4nabjsh7WkBZEyN5SaSGdYezZMc9W4K1DjKHexbTHqI0e8i
	 6jEKETnDFr8ygrqBjpJxZl84sRqzhqH67VA36iZwJEtbmw3frDKJ6kaU3bARENIu+Nw1g
	 VbmekjMbSr5iwyi4zyhyheKe+E6aNJcnqC26LgQ7vPhC2eIpjUTN67ANHQ5zqP2fv0Fuh
	 HAWpCHxaJD3xeAhEd46bRmBEnVk7zMrZzWAmfpvPpoCJrZluSdDjr0Pp1tIlSo9aORw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796038326;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TcCNvfjUktMYtdoDwleQ8bOtRctmYNXIKEwq4iiHNX0=;
	b=DFc2zCInkooyBQ2Tthl26tnaQfKbKBMFdPuewpy2ZFL+1J3iIyTNoEcvUujo42KLvoeD
	 H5aQJ0pwjEaHnRs3QY1yj250vDE7guYGV2m56InruMUpeOwYx5gW8Bv4LV4YljbnbmbTk
	 0uzaodyfH9N5jDBrhy7+cgSorBJ4V4bpSao9enU8CGee8A8OufrN/eYVXS1vxpXDFLYnX
	 Agp+1PvZ7UhO8kTq6lsfiBL5nZXJo3zwHrMVYfDS6tv/V4UeOq5ZTbOAecLqU7XwLJDGy
	 sfdqfgzA+xSVDYF/ER1JhDJdkFALZHBIidw9fK2zZJazal3cbdNy5FnTqemCVPbB01Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A2FE1F00897;
	Mon, 30 Nov 2026 11:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038326;
	bh=TcCNvfjUktMYtdoDwleQ8bOtRctmYNXIKEwq4iiHNX0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=m6wvUxJelXUgyFi1GE7Wbri7fKADWSFBZFkBfrznoLONjCq7myKna/m/aKqXJJSPN
	 ZQqw+rz4/9+9driNT/6Lu86dyVo+ycPLevXlObk9bke2+LR+brxkbj6p4ezEb7fz+v
	 FB7Qdq1+bewZHV7RTRguhS3J5Gg3poSoGu6UqlOnOkTq35tj7ZBbz2/YphYDVJM9IT
	 nvKlXPLl5k2QLy2pUUSevarWxJ/aQtI83wnedptCEGuPkwh1Zv/T0ccwdqBxZa1i0T
	 laWDw1MC89lI5c1l/xhxk5jBze9jQUpoW1Sevuwnet70iyAqyC4BB7n1vtUNPa4q9J
	 zMTrMYuznXnUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1E5E4E7C5;
	Mon, 30 Nov 2026 11:32:01 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 06:32:00 -0500
Subject: [PATCH] tlshd: allow kernels without TLS_TX_MAX_PAYLOAD_LEN
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-tx-payload-len-fallback-v1-1-b52dcfb18f15@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJB1OIXsW4mJYBBptCWjQYw
 t2tunyL/3fIklQyXKsdkrw06xwL6FSBHzkOgtoVQ23qhuhscN1w4XeYucMgEXsOwbF/IF2Ms2Q
 b620LpV6S9Lr9zrf73/npJvHrdwfH8QGGueK7ewAAAA==
X-Change-ID: 20261130-tx-payload-len-fallback-190b51565c57
To: kernel-tls-handshake@lists.linux.dev
Cc: Chuck Lever <cel@kernel.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>, 
 Martin Belanger <martin.nvme.dev@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796038321; l=2842;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=igwt2yLXsYdPVeU7tiz3F1aaNMKMQjsF68syMOLAfVw=;
 b=oRwOwMAcyzONgcHwPotAhltwAeZYHFo00AbWqejYAXEzZx0nfaY7y1qa651lPycbPUDFJEVq3
 FJwWUnfWbV1DrFI3vewOK7qLlAvVXzVcJaf9fiAKnkYZf7R4QtqmrsS
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

From: Martin Belanger <martin.belanger@dell.com>

configure detects TLS_TX_MAX_PAYLOAD_LEN in the installed kernel
headers. A kernel older than 6.19 rejects the option with
ENOPROTOOPT, and tlshd then fails every handshake. Distributions
often ship newer headers than the running kernel.

Ignore ENOPROTOOPT when the peer did not negotiate a record size
limit below 2^14 bytes. The kernel then sends records of at most
2^14 bytes, which the peer accepts. If the peer asked for smaller
records, the error stays fatal.

Fixes: c1610edc2f08 ("tlshd: support setting the record size limit")
Link: https://github.com/linux-nfs/ktls-utils/issues/63
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
Tested in a VM with nvme-tcp TLS to a loopback nvmet target, tlshd
built against 7.x kernel headers:
- 6.18.63: without the patch, the handshake fails ("setsockopt
  (TLS_TX_MAX_PAYLOAD_LEN): Protocol not available"). With the patch,
  the connect succeeds.
- 7.3.4: with the patch, the option is set and the connect succeeds.
Not tested: a peer that negotiates a smaller record_size_limit on an
old kernel. That case still fails, as intended.
---
 src/tlshd/ktls.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index 07651bc..2251753 100644
--- a/src/tlshd/ktls.c
+++ b/src/tlshd/ktls.c
@@ -348,18 +348,30 @@ static bool tlshd_set_chacha20_poly1305_info(gnutls_session_t session, int sock,
 #endif
 
 #if defined(HAVE_GNUTLS_RECORD_GET_MAX_SEND_SIZE) && defined(HAVE_TLS_TX_MAX_PAYLOAD_LEN)
+/* RFC 8446, Section 5.1: largest TLSPlaintext.fragment */
+#define TLSHD_MAX_PLAINTEXT	16384
+
 static int tlshd_set_record_size(gnutls_session_t session)
 {
-	uint16_t max_send_size;
+	size_t limit = gnutls_record_get_max_send_size(session);
+	uint16_t max_send_size = limit;
 	int ret;
 
-	max_send_size = gnutls_record_get_max_send_size(session);
 	/* For TLS 1.3 kernel expects us to account for the ContentType */
 	if (gnutls_protocol_get_version(session) == GNUTLS_TLS1_3)
 		max_send_size -= 1;
 
 	ret = setsockopt(gnutls_transport_get_int(session), SOL_TLS,
 			 TLS_TX_MAX_PAYLOAD_LEN, &max_send_size, sizeof(max_send_size));
+	if (ret < 0 && errno == ENOPROTOOPT && limit >= TLSHD_MAX_PLAINTEXT) {
+		/*
+		 * The kernel predates TLS_TX_MAX_PAYLOAD_LEN. It sends
+		 * records of up to 2^14 bytes, which the peer accepts
+		 * because it did not ask for a smaller record size limit.
+		 */
+		tlshd_log_debug("kernel does not support TLS_TX_MAX_PAYLOAD_LEN");
+		return 0;
+	}
 	if (ret < 0)
 		tlshd_log_perror("setsockopt (TLS_TX_MAX_PAYLOAD_LEN)");
 

---
base-commit: e957590189ea88663dee97348dd42a5dceb4a6ef
change-id: 20261130-tx-payload-len-fallback-190b51565c57

Best regards,
--  
Martin Belanger <martin.nvme.dev@gmail.com>


