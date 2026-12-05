Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495265;
	b=rpeiMEzXtmkLKKKzEdRkbZxdGuSgMvCoSKN2gQOJ92QIJPMbstZXHZOw7ctyaEbSZQhW
	 HW7U8aK8+XVBTuOpRtDzONbYL8OB7fFiYnOhpU1bVnOAu96yM+fzt8R/yNLYD1ZnZE21E
	 ydB6d9aypt2Dij0GZIdClTtRO4kZw5N4ITp0vGk2WcJX0Cyy1jWGm1SELJUMmFppszpr1
	 TKOS3eBiUsv8wu6ur5vW/qVyocsG7ECFslWYe1MV0Ybz68lVutgN/IVrkWrSGPfW8crJp
	 JFY/DdegaEjlDLR4xzJB4YxZ//JZm5n0dBTypRYOVQOrZWA2FxCmdSm37DX5f4W2YeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495265;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rwSqsv+SOcpWelkUa/c0/deB8nMNtlzT9wyF9PMacF0=;
	b=smrvMJ9NLPiw2ZF7BgNhoU9fTiaa3A//RyP/Cj9t5HQkbFynTqyDFMeZtIp+pmQ/tegx
	 +4lVEdwScxfYtyhidH9AQGXaukOBvu7ulj99iUJVpi/CqCSMUTdQGzEYRZF4m96cjFVWF
	 8O/tVOJaeh6S2tmZgFtlj9DMkUekkH2EJBHkuk9I9D6a9r5CgMmeyE1CJdCRjRgdFMdyB
	 0IEl69zqSYhmc4eqDPJPF2OfqfUmShMkoJ0vdDMuu6mQkysfFKyCJDfX7aTKRJeYhyNIw
	 94JyaUgz38um8KYqlJI5Nf0E+Nl2e1+3zOOGWJgQPFerOzHVG6iDJ8QJq7ZlDw1CbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsCDTGzc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A5606A31F
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsCDTGzc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D831F0092B
	for <kernel-tls-handshake@lists.linux.dev>; Sat,  5 Dec 2026 18:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495265;
	bh=rwSqsv+SOcpWelkUa/c0/deB8nMNtlzT9wyF9PMacF0=;
	h=From:To:Subject:Date;
	b=hsCDTGzcJOs980LqZW12J1tbcy8Yi67Uh69Kye7DgLOsNDSffQuplFqtmJQNaXP1T
	 CuDlQUkwuWLa9rd1ExrSrMHy9Je280lJcdHL4J+8yORo+R/XAaIXJVm3JLqe2MaAJI
	 CpUnGMCrF2sd2Ic1AUwgFogTbShOqkIGyvIl/INg9gbXM8gLyhfVA/3ZqcKqtdaoFE
	 TQjHKs/mZaHtzQI8SDoCIYHMyeRM2/N5Ie8schDXTuV7H9PNIocGLmbtzIwsSYC47Q
	 VtkLXWvGAdqtFHuJ5TsSpYbnqhvAq9A4I8dIO6cURxb13RkRYc0gYZCwRwuIc4giG1
	 PpVbnhyaqyGcw==
From: Chuck Lever <cel@kernel.org>
To: <kernel-tls-handshake@lists.linux.dev>
Subject: [PATCH 0/8] More security-related fixes
Date: Sat,  5 Dec 2026 13:27:35 -0500
Message-ID: <20261205182743.79220-1-cel@kernel.org>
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

Address low-priority review findings from the new Claude security
review tool.

Chuck Lever (8):
  tlshd: Unlink keyrings that a reload removes from the configuration
  tlshd: Escape client PSK identities before logging them
  tlshd: Escape the client certificate description before logging it
  tlshd: Limit the number of concurrent handshake processes
  tlshd: Enforce the QUIC handshake timeout in the event loop
  tlshd: Strip whitespace from keyring names
  tlshd: Escape certificate names before logging tag filter results
  tlshd: Skip the session ticket after a failed QUIC handshake

 man/man5/tlshd.conf.5 |   8 +--
 src/tlshd/config.c    |  59 ++++++++++++++++++--
 src/tlshd/keyring.c   |   7 ++-
 src/tlshd/netlink.c   | 121 +++++++++++++++++++++++++++++++++++-------
 src/tlshd/quic.c      |  86 +++++++++++++-----------------
 src/tlshd/server.c    |  18 +++++--
 src/tlshd/tags.c      |  10 +++-
 src/tlshd/tlshd.h     |   4 +-
 8 files changed, 226 insertions(+), 87 deletions(-)

-- 
2.56.0

