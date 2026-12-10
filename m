Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941799;
	b=2KAeYyHKj+jLVTO1nfwUYn2JLU5TWoLpqWkFpSlrMjEdMBVnHg6dPSCmb4PFnW6ssaxS
	 F1p0Vi2MU1OOUB+QzuVZ0FMxBxT/V2aFZMOvTbE9fPqVIUFtUvi610L4FgCiXioZ2qY+H
	 Gw9y0TBk9QaKT85jjCGtI5rNADqQ8eMTalioZLZtD7i6X5VoVz1U2Aeg5gIPUmTEq0Kr4
	 NkEBJmlgO4ApxK7VM0NArzdiv4NsNBxUMWPVwt7ggYxjRQQCvHpkIGSov40PWrYXgQedv
	 8YZswxnmwriTKBjipSEjMx46/aKgefdftsTXgDTSihraBwWI4K4pZ/yCGcv6v07C+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kxWRJHZbStatrMIlFwZtxCie9jkR4vyzJj+ztK8jABE=;
	b=SFQKmZmib5b+GV7oazHUFnKmyvPrWIOviuhDLL9mzmkmYRXk/xrNSviKkN80KGBdtKuV
	 +9ZJUUL+AbW84BV6rVo9rmmZeHSkviIXmr31fzaI9T3nT/771Ixj99ZxSB+wGE9sLeAZd
	 vxHtTAb/kWAC7RU9sSrwTVvSlDA/a/hl/fnEMBiwFNdKJloI5KIo2Gjwbuh6yyy2sMoWt
	 OKH2Qc2/UpS3mxGsy3cK4y+DDViUEw2KOBeoZgOgtY3kSFDc02DsNE0gtiRnNdaAYXwQF
	 HUbWbNI/aWqOJKSZ4ZJjZPqczNKWvuYg2lidFNVdoHBDIiMIYEaDaJJHHi7DonFXpTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvoQRxSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1AA606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 22:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvoQRxSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27661F0092B;
	Thu, 10 Dec 2026 22:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941799;
	bh=kxWRJHZbStatrMIlFwZtxCie9jkR4vyzJj+ztK8jABE=;
	h=From:To:Cc:Subject:Date;
	b=WvoQRxSm6ZZEHHB9CFR28ZdweztjwTnI2OU/8QslR1XSTmL0bxqIZm1ki8Nas9vHH
	 iM+T8NOXZlLivaXsovftia9HFPyonECbb4ettZyYKPXzilP+nUBrmb7V90leHX5n9/
	 A0Ojx1RGW3i+5ASq73BsgG88N1+jKuhpBJZxaBP7I6Gkaj5iY6v9iFjVYkJpmxp1fB
	 IRi6+EJMMaDEnbZmLRyBgfNOVAW+onOwnM2urrAvx7i/vjfdX7H4LQzEj6gwxXemEa
	 yxEh/cS6XF4bed3/JQ/QNeVKnE0o9s6AkKlgQ6liGiY2Hlki9epI4eXOIWLykPukAq
	 bEx9zH25mOsJQ==
From: Chuck Lever <cel@kernel.org>
To: Leo <i@hardrain980.com>,
	Hannes Reinecke <hare@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>
Cc: kernel-tls-handshake@lists.linux.dev
Subject: [PATCH v4 0/3] tlshd: Fix a startup failure and PSK cipher selection
Date: Thu, 10 Dec 2026 17:29:54 -0500
Message-ID: <20261210222957.983775-1-cel@kernel.org>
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

tlshd exits during startup when the system crypto policy leaves its
SHA-256 or SHA-384 PSK cipher list empty. Leo hit the failure with a
policy that disables AES-128. tlshd has CHACHA20-POLY1305 in the
SHA-384 list, but TLS 1.3 uses that cipher only with SHA-256.

Correcting the classification alone breaks 48-byte PSKs that do not
have an NVMe identity. tlshd uses SHA-256 with those keys but selects
the SHA-384 cipher list because of the key length. CHACHA20-POLY1305 is
the only SHA-256 cipher in the SHA-384 list, so tlshd has to select the
list by hash before CHACHA20-POLY1305 moves (patches 1 and 2).

Each patch was tested with in-process GnuTLS handshakes that use
tlshd's priority lists, under the default system policy and seven
restricted cipher policies. The tests did not run the tlshd daemon, and
they did not exercise kTLS or NVMe/TCP.

Review and testing are welcome, especially with NVMe/TCP and PSKs. Leo,
could you check that tlshd starts and completes handshakes with your
AES-128-disabled policy?

---
Changes in v4:
- Select the PSK cipher list by hash instead of by key length
- Return an error when no enabled cipher uses the PSK's hash
- Fix a leak of the priority string when a cache is not built
- Rewrite the subject and description of Leo's patch
- Link to v3: https://lore.kernel.org/r/20261210171203.26008-1-i@hardrain980.com

Changes in v3:
- Log a debug message when a per-hash priority cache is not built
- Link to v2: https://lore.kernel.org/r/20261210165651.23248-1-i@hardrain980.com

Changes in v2:
- Build a per-hash priority cache only when a cipher uses that hash
- Drop the AES-128-CCM-8 check
- Link to v1: https://lore.kernel.org/r/20261208134857.102401-1-i@hardrain980.com

Chuck Lever (2):
  tlshd: Select the PSK cipher list by hash, not key length
  tlshd: Free the priority string of an unused PSK hash

Leo (1):
  tlshd: Fix the hash classification of CHACHA20-POLY1305

 src/tlshd/client.c |   8 ++-
 src/tlshd/ktls.c   | 130 ++++++++++++++++++++++++++++-----------------
 src/tlshd/server.c |   4 +-
 src/tlshd/tlshd.h  |   2 +-
 4 files changed, 87 insertions(+), 57 deletions(-)


base-commit: acdb0d7ba6260a855ac27ca38cb52b48ba3f6e12
-- 
2.56.0

