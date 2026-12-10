Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941801;
	b=kXSUoHzHyrW2Zq2DXlNA2t40EuuPJ6Kl90/PU+8OeeNxR8h+/K1rk6eDcsVmQMRbqx5C
	 cV2/XwNaliD2XPhjiWOd5hfML4SfCqh9Z/Yul85JlurGB5ecd+ffvz1opCVa1xLr0nzLL
	 i/fJLnVAiJ9H3fbz2t6QBFiSZC03D97npr29BEPHV29ZGx0kZUd3xnWZOSE68h0JSyMcN
	 E4MYQgNqmpzJgiM7WIx23pmV8Z0b3eEpok463GSpGlkxObxAaiPtwm8JKOl+1j1yasSSb
	 25sd20eTs9TjQXlxeRridj/jvGQmw6Ra4y+DDNXhJtrvS/UEZdhURz0lWZHZP4kts0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rAF72aH/R+p2QJHxypBe8Oa0wZYowmqSnkFa7T16lf4=;
	b=5n98W1/bkf0ubu2Ahcuk/LWiKrWZwaMuu5dDzpdRaDCRPh+bc/4y2HB/OK/oEdSRvqBE
	 frOdEyIoGaQLsEXTzbD0+20RxnGy1OfvPelKLQPjvTVslqjeA9IKiwMW2IFNsW22vhuwe
	 AJUWdoohMU7RTUNukiyhDJRcwqrE/Wv6luQwr/aXGQYlG36XE85X/1CBrlbh9YX83pBFF
	 aZFSbIfeaLqEjF1rSZsx3jPQf55FKQi0G+J4KrqZUt22BoOJ+utwlDqzRhM9GGirHOOW9
	 i5VLinCNuw+ZllvbCKipOERkD9EDp8hzFSPRXajkr6AAR+TlDfbI1ahVulgke3jAy4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UndKxsXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3A3606A32D
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 22:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UndKxsXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3A71F00A04;
	Thu, 10 Dec 2026 22:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941801;
	bh=rAF72aH/R+p2QJHxypBe8Oa0wZYowmqSnkFa7T16lf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UndKxsXWjIaNEEHHid1uSHFN0r1M3jdq7gTUP9jjUgkqDdUd8LqKtxTOMtdqvVwRd
	 Wr38BFZVJkxwEzqclb6mwok2FMFlK56ufgfziRCIJFK3RqlQropA4N3hmVtGMzigPR
	 BFm85O1cpdiwC+nkW5yIydeE9sJw+nCpVO7h+mVD8PDM+baQgVOPcak2C0KJxYTBri
	 +Oxjiu/L7OzqfG4g0TYPzl9UA6uwgLFcwwM5LE6ihFuSOb9o80U5SuoSvbDKA/6gI3
	 Y7AM20Sw0/6ZHR4jDRFPsk/LLsQKsoC7DZr9NhQHdgb2tzO+FClxtutXOOLP8Sa+/O
	 dxlhG1eEAX6Xg==
From: Chuck Lever <cel@kernel.org>
To: Leo <i@hardrain980.com>,
	Hannes Reinecke <hare@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>
Cc: kernel-tls-handshake@lists.linux.dev
Subject: [PATCH v4 3/3] tlshd: Free the priority string of an unused PSK hash
Date: Thu, 10 Dec 2026 17:29:57 -0500
Message-ID: <20261210222957.983775-4-cel@kernel.org>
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

tlshd_gnutls_priority_init_list() allocates a priority string for each
PSK hash before it knows whether any enabled cipher uses that hash. The
call to tlshd_string_concat() that frees the string is skipped when no
such cipher is enabled, and the string is leaked.

Free the string when its priority cache is not built.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 src/tlshd/ktls.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
index eae9987f1f82..a7a6edd7830c 100644
--- a/src/tlshd/ktls.c
+++ b/src/tlshd/ktls.c
@@ -657,6 +657,7 @@ static int tlshd_gnutls_priority_init_list(const unsigned int *ciphers,
 		free(pstring);
 	} else {
 		tlshd_log_debug("PSK SHA256 priority string not configured, no such ciphers specified\n");
+		free(pstring_sha256);
 		tlshd_gnutls_priority_psk_sha256 = NULL;
 	}
 
@@ -687,6 +688,7 @@ static int tlshd_gnutls_priority_init_list(const unsigned int *ciphers,
 		free(pstring);
 	} else {
 		tlshd_log_debug("PSK SHA384 priority string not configured, no such ciphers specified\n");
+		free(pstring_sha384);
 		tlshd_gnutls_priority_psk_sha384 = NULL;
 	}
 
-- 
2.56.0

