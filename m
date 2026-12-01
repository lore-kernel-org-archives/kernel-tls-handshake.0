Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161370;
	b=ft8iIw9wKvIHu2Pryon0uBL2/0C6AHF5tbeNqtvBXqFbpcO57XlOjVaffIR1Lio6yEW8
	 2RS8HKa8od6vcG8nPrD265w/WzECnqMQgSEDXP9ko93OLAzTdmo3GQypEtxt2K2JKst21
	 roSvRFjVjUegDhOhDDx2iqjq9jGp0UGJ1R2fdE6c4kYfV08YiKdaE8O5DUQSAyWSGgMdC
	 g7zGJqcCLgXRPUlQ4FcqNcdPjYzcnLNOUztkz9A3mX1AkZ8KFkAq1GfibRMvR+RPsUArr
	 WZ1ABiEwJ4kr+vgBcjNknHWQg+zg94Pq9RAMpFIcVAn4F1eup0LidVEDOx8nGmWHimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161370;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3+R+qs18CObMFyZr0buFG9SHSlHvviZzlf29ryYlC8c=;
	b=bPIN5aQyg3RJogcOG0/YsMhw+nqfA+0cTXSXHjDNuIc3ARz/iw03G6ez2907CX8bBSGQ
	 fJlqesgvzX7Z81X+xVkULc/4zSAqYD9M2IcNjKrHOk+pxAByolXSvSqBznDF1EhsAAV2w
	 aQ6U/rBRF5SjQ8U+3YTo1PMXRpG2CFfUUhIc+wGSxHX4jt/DuF5zP6IWBWlEzr/px2ld5
	 KiLBSVfKaLmRXfW4zwnJwY5pLJUvETCRyvcjPe8tTL47G/t5scQqFEbn/hr/VEKjgesyu
	 l5euFYyYcwNYXAvO5QbFAOuU+z//e7QPQyfw4xzKakdNn10eg9C7dIt/DpuOXfzv5YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jt9dPO3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F21606A320
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 21:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jt9dPO3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0A21F000C1
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 21:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161370;
	bh=3+R+qs18CObMFyZr0buFG9SHSlHvviZzlf29ryYlC8c=;
	h=From:To:Subject:Date;
	b=jt9dPO3D1Y0TBr0shFkdHClNgeaxGOrasVicK50E7AWX5jp+Xe3/tJXy4cb0zHng0
	 w8PtoF4D5mWXz0Ix0JzrcobyVEGbkn8td1ya+UxSQQV09CKFNesDnOCxglTJmb9nWM
	 sVnNGDk49frz665dsBCcWbrAI5X05oBG5uES0rSDGaimL0PhDcKVfxWZTc/WJwmPIU
	 3l8hrUlaUjP9ZMAQA6SjqGYOCw9o7ViqmbASPApOvyxtoWP7BKwAPMTe3g5Jjh5p9L
	 xZBtZ/Nj/uB0h5xUtqBfYK1IEPFsjLPNzwOPQDebl+GJcSmNEAuLqF5zoZkQBfIExs
	 9V7WJrjsAdg0g==
From: Chuck Lever <cel@kernel.org>
To: <kernel-tls-handshake@lists.linux.dev>
Subject: [PATCH v1 0/9] Security-related fixes
Date: Tue,  1 Dec 2026 16:42:39 -0500
Message-ID: <20261201214249.296675-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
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

Address review findings from the new Claude security review tool.

Chuck Lever (9):
  tlshd: Require the clientAuth key purpose on client certificates
  tlshd: Require the serverAuth key purpose on server certificates
  tlshd: Fail the handshake when a configured trust store is missing
  tlshd: Accept only "psk" keys in the QUIC server PSK callback
  tlshd: Match session tags only after the client certificate verifies
  tlshd: Fix the direction of the certificate validity filters
  tlshd: Re-arm select() on each pass of the QUIC handshake loop
  tlshd: Link a configured keyring only when root owns it
  tlshd: Validate DN strings as UTF-8 before glob matching

 src/tlshd/client.c  | 14 ++++++++++++--
 src/tlshd/config.c  | 10 ----------
 src/tlshd/keyring.c | 34 ++++++++++++++++++++++++++++++++++
 src/tlshd/quic.c    | 10 ++++++----
 src/tlshd/server.c  | 25 ++++++++++++-------------
 src/tlshd/tags.c    | 16 ++++++++++++++--
 6 files changed, 78 insertions(+), 31 deletions(-)

-- 
2.56.0

