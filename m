Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495268;
	b=UGe74/j3VXn/TXQnl0CnxiiWlPAWO07/1ofX6orHNl+E/GYJ3PgUTWbTateYeF0Pfmel
	 +3aQwkl4QDtxVjCaepSibF4WyTULQezS004YLKWUTpxN7P7LZlUqMHQegSPWDPT6KL4fQ
	 atVRtdJfFSuzL9f/CZhkl+ak4mE2jfjPFwP7gF4fUHgCUIaWRUQ+wKEpvObKjLPx2r0Wt
	 ncr+egYJ0CeXJ6Vd2o3urv1iRTUsLzML5RnGOAudtmHIghp16Yp3Md1urVCEufZcbL4/D
	 ljTLSOGr28s/hfz+4vRSbn+wABZoG3jMLcwrzci0heJP5pjDgjy9Zze3/rd2qtctA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495268;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xXK9/GZOOlZ69IXdNdrb/WoMGlaigQAkaLHotNRWWhI=;
	b=l1v/Sel39At1aWT4B9rUOeEvpXet6F/sq463x2tiefiOIGzSSgqJZ7i6LmEF0xvQHrDF
	 VYw55EQQdnwbPuQf6d/xk7tRXeitbrP1UJoGTvOSCepSFs0YKkfaycwpaEMXrzNRoQEAB
	 GrAyxlZWqYppZYQxcj3tG8l/TuCJi+tiB1rtAlNNaQRV4EVaiw9eTIxFiPmXhg3EfmeXX
	 1wYgt6xyrtCTHhR78w6+Ua1Vx0505KvWpHWIoET5Cwn//6TkopvTM3xP+iip7cuMwGh9m
	 j8Zx7ys9PtGQEWneui4Fm6PjzowpKpJjxJ7WQpI9ogTvcTJHhFb4VRtEj6TQYHr4/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkXoJxjq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B4E606A31F
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkXoJxjq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B47D1F00A07
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495268;
	bh=xXK9/GZOOlZ69IXdNdrb/WoMGlaigQAkaLHotNRWWhI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=WkXoJxjqn/0tXB7emAecaM/c2Cdasft36B6pZpjPssaD1/jEeEeXwLQ0BRyjhehMD
	 WXCIxxmYUmNfTXAsp2bFsN+XSu4vT2aF5+VVCkOaeZb01H4SUysUpbCROk+tLKHf0W
	 S7OIfdAmJA+7uy4RXoi+MiE5a1f1FvVxQukpslSnr9h0ScnLgCuP3BQBgForFTfz/I
	 3B56qDSdSqXgonOg036pM3DEkz8A9djurMUysJboYJw1YAC51Hy4y5JAqvrR1NH//v
	 7a6m4iurJl9tmGA7OJR9oZIQ21FeuLzCG+4MXr3mRcLeafohN+nympYIBKcPe7msKf
	 9F4U83vHerRNQ==
From: Chuck Lever <cel@kernel.org>
To: <kernel-tls-handshake@lists.linux.dev>
Subject: [PATCH 6/8] tlshd: Strip whitespace from keyring names
Date: Sat,  5 Dec 2026 13:27:41 -0500
Message-ID: <20261205182743.79220-7-cel@kernel.org>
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

GKeyFile does not strip the whitespace around a list separator, so
"keyrings=a; b" yields the name " b". The lookup of " b" fails and
tlshd does not link keyring "b". A reload after an edit that only adds
the space also unlinks a previously linked "b".

Strip each name before using it, as is already done for the
dane.resolver list.

Fixes: 58741f474fb5 ("tlshd: add 'keyrings' configuration option")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 src/tlshd/config.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/tlshd/config.c b/src/tlshd/config.c
index 79ec46165aa3..1cfcb8283799 100644
--- a/src/tlshd/config.c
+++ b/src/tlshd/config.c
@@ -146,6 +146,7 @@ static void tlshd_config_apply(void)
 					      "keyrings", &length, NULL);
 	if (keyrings) {
 		for (i = 0; i < length; i++) {
+			g_strstrip(keyrings[i]);
 			if (!strcmp(keyrings[i], ".nvme"))
 				continue;
 			if (!strcmp(keyrings[i], ".nfs"))
-- 
2.56.0

