Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006201;
	b=Vqqe1WUopNqcKhPOGclwHVoU79rzIKqpbuFiUVfYrnnSKiTq1OLYOOA1xVEpyJ6cWBnP
	 zWZ1yfwEBdtANwJ8E/k98WYmWepKFOO3XGklzBYvVatZLOb9g490zSq/0rQVWVXAVsaju
	 sE14SLBxt8n5TbjPjAL/y2UGHS30wPtCOwsUNsZuADmxTxOeGKvMwcOhcJ+fwB0ax3bsK
	 TqNAaP7FHOr/ju37jZWz3lpqCMu/ZCIuP8BmAjENOt4SoI0eVhQM7npWsQd6aA8lmngKx
	 vt1sHDC23sAWeB4JdDDibsByp/4QfdGqtnglY+Wd7RAyPgCg3lveUYU7Gp06tOOuRJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006201;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=d8J8+t65eecGoPN1OgfGiuypnaNaRQkmRDJAUdTPo8U=;
	b=ebuTB5fblYCA4RD5JWLp7cUnsFSdHJuW8RgDzR1xD6jZYBQbvZ9kLPDSifTWrR5tA5s0
	 zZZjxHjX7X5Ub+jcz2GaP1UaeH2Q4DSU6lcUcsrJ4aDLwPdxsFKYaL+ej2ALJUQHYcBbk
	 03USGWPIIK9f1RiYocxZVIDLamFOVSqtexiUff6xtauBqcjzOEYjgwNhy27d3EZFSxjom
	 z33SNxzO8nijjDIAQiS+/pxV9rht+uMMhaeqn5RLB0jMTR3yQCPKf+GpAPIDcJ1rLLPit
	 g3IfUTN07wex+Srl5VUYjTWmcnvbc8169o2g9gDXR7XYdPYNEKO4DvHrpoOIRP4mXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNH9AGqa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874CB606A327
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 16:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNH9AGqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46FE1F0156A;
	Fri, 11 Dec 2026 16:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006201;
	bh=d8J8+t65eecGoPN1OgfGiuypnaNaRQkmRDJAUdTPo8U=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=hNH9AGqaF3FMnVS/OvjzifSpcvPfP87SJPWJcQcgO4E2fiIKIg/ftVAPPyUlcp3US
	 EZh5NlrZcz3TeYNlRikQmvl9dladHTwdc+QwRUpJXkTe4EbQLPHyxGk+x69g+/MgEA
	 +BV1zFNyHvelXdmFz5jIPuFGJ76eFU8lrDTb5bwUJzPbjJXKadq1DGsgCzYHP32Am8
	 qF0DQHvmwkb63tSxOC53VTkT+Zq8U/GEfl2OAJShzQdkLrIuSUDsA0dMkzqvtBbhMY
	 x7hv6xknMtgl/TrQOtA/Tzy5PHiYIVSN79tSAqJH54+jCY9kh7iKCsNyjMWozV6k6R
	 Z4IOTNhLU/ekg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 3F2F3F40066;
	Fri, 11 Dec 2026 11:23:20 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 11:23:20 -0500
X-ME-Sender: <xms:eCMca7ff_bPktr7i3pEIdNdst8Zf_sl2wZN0id2PuYg4tNDQy5CAWA>
    <xme:eCMca8B-WYQgeCkTua9wMRJFytwCv2TAJlDGEw6tE0K_wzaLJqaF6atxXBh19l05C
    YvBf1PKMXpD43qE8KtfYLJ_k7n5P1-sIuvIeJyY5MKxwuswCLNWEm0B>
X-ME-Proxy-Cause: dmFkZTGNUtryFHcPkfbQB5WzeEDoFFRJewlNVGyrIb7VMRpvVt2DbyZlGonDphX1DpJ3RD
    O+MKUNiWrd/2QnmoMoJaVCG+QJqBxsRt3HSPzZNqqcL9vOdxM3Y2zoKMqvL2NVFLijclSh
    HDCa436o4utuKV/lI5BP+4oZENWgjdZeh3CPb59ZfbN15BqgnouBOoD9KoT+dOcgHj6KpB
    jr/oHsYhouDke2+rhyNWC6lpIubYqWecNZTjOw+7gq01hXRz/8n44ZrRZnhCBKy/sHQ8qt
    TqYgdboFl6GaN9quP8yIY79bdkJ4RY+GZj8w8D8PH8ovechQsxDa1oRc/l4FXpf8NjfafI
    A0FEenzRdlPx8eNyPA+VP5h82BYdWIW6IG1o0OEz8Kwwzp7sIhZgoYt1c07TyZ++Om39pg
    9rQSgNs4mePK02LO8AqByGlzPOHn5w1YVNsxDhkTdRwd7TdvLTuPkQGVE2bBWn4k8V01w3
    CMhikp840/tNNpZ8/g+SHa+RxlvKaQaMhuaAn3KN52cPF4xy7Mjbfi5Yhj0ahlewvmJjhQ
    rCCvYe7ivOwHVoAYGqmt3Dm35IXcBWUghkHukIMZs6dekAIV69JbsS0svfm9IOCi9Fyx4Z
    uOhuGeRZ6E37tu1QYTkarmmETgJV286VRuMCiFvRHBB8gT0TVvJAeQymDLyA
X-ME-Proxy: <xmx:eCMca3HnuFPSzkyQ1XhvA13QCGoJIi7IGx-gozspRA_9p1wJdzSW8w>
    <xmx:eCMcayIf9viu7dS5CqOjDoLQMrLjWhpx1WVMP5yo85a-pQASmNYM6A>
    <xmx:eCMcazkDXf2HK8c1TjJteqzLkpWNIe6IhZmMNRB8RPFqVruii-HoKA>
    <xmx:eCMcayTjoSY2qISlwiZ0V5YXTOO8Ss3YL3OYWMH_AYuvAfwQY5hAow>
    <xmx:eCMca9IhGwoAKai9UprUh8x6enOVJdNh5Av-ed8g7wV1In3EE3hH-5ew>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1DDCB780070; Fri, 11 Dec 2026 11:23:20 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AXbWIPJgzrk7
Date: Fri, 11 Dec 2026 11:22:58 -0500
From: "Chuck Lever" <cel@kernel.org>
To: Leo <i@hardrain980.com>, "Hannes Reinecke" <hare@kernel.org>,
 "Alistair Francis" <alistair.francis@wdc.com>
Cc: kernel-tls-handshake@lists.linux.dev
Message-Id: <7a543133-693f-4ff2-ae2a-e0a2379fe253@app.fastmail.com>
In-Reply-To: <20261210222957.983775-1-cel@kernel.org>
References: <20261210222957.983775-1-cel@kernel.org>
Subject: Re: [PATCH v4 0/3] tlshd: Fix a startup failure and PSK cipher selection
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Thu, Dec 10, 2026, at 5:29 PM, Chuck Lever wrote:
> tlshd exits during startup when the system crypto policy leaves its
> SHA-256 or SHA-384 PSK cipher list empty. Leo hit the failure with a
> policy that disables AES-128. tlshd has CHACHA20-POLY1305 in the
> SHA-384 list, but TLS 1.3 uses that cipher only with SHA-256.
>
> Correcting the classification alone breaks 48-byte PSKs that do not
> have an NVMe identity. tlshd uses SHA-256 with those keys but selects
> the SHA-384 cipher list because of the key length. CHACHA20-POLY1305 is
> the only SHA-256 cipher in the SHA-384 list, so tlshd has to select the
> list by hash before CHACHA20-POLY1305 moves (patches 1 and 2).
>
> Each patch was tested with in-process GnuTLS handshakes that use
> tlshd's priority lists, under the default system policy and seven
> restricted cipher policies. The tests did not run the tlshd daemon, and
> they did not exercise kTLS or NVMe/TCP.
>
> Review and testing are welcome, especially with NVMe/TCP and PSKs. Leo,
> could you check that tlshd starts and completes handshakes with your
> AES-128-disabled policy?
>
> ---
> Changes in v4:
> - Select the PSK cipher list by hash instead of by key length
> - Return an error when no enabled cipher uses the PSK's hash
> - Fix a leak of the priority string when a cache is not built
> - Rewrite the subject and description of Leo's patch
> - Link to v3: https://lore.kernel.org/r/20261210171203.26008-1-i@hardrain980.com
>
> Changes in v3:
> - Log a debug message when a per-hash priority cache is not built
> - Link to v2: https://lore.kernel.org/r/20261210165651.23248-1-i@hardrain980.com
>
> Changes in v2:
> - Build a per-hash priority cache only when a cipher uses that hash
> - Drop the AES-128-CCM-8 check
> - Link to v1: 
> https://lore.kernel.org/r/20261208134857.102401-1-i@hardrain980.com
>
> Chuck Lever (2):
>   tlshd: Select the PSK cipher list by hash, not key length
>   tlshd: Free the priority string of an unused PSK hash
>
> Leo (1):
>   tlshd: Fix the hash classification of CHACHA20-POLY1305
>
>  src/tlshd/client.c |   8 ++-
>  src/tlshd/ktls.c   | 130 ++++++++++++++++++++++++++++-----------------
>  src/tlshd/server.c |   4 +-
>  src/tlshd/tlshd.h  |   2 +-
>  4 files changed, 87 insertions(+), 57 deletions(-)
>
>
> base-commit: acdb0d7ba6260a855ac27ca38cb52b48ba3f6e12
> -- 
> 2.56.0

I've created PR #67 for these patches to kick off CI. Please post
Tested-by and Reviewed-by to this list and I will update the PR
accordingly.


-- 
Chuck Lever
