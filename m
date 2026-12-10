Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917898;
	b=1salXtbsvChdjjBoO/n2QCXs5xgssxltd+waBBa/tTIKqCi0k1xdC18z5Xtzs5mfyVk9
	 aCbpHjeIZP8W9HGdsqH++6bNH2jorIRELZrldHv0t+Tv2ectDFNV4Mhe0Y3U00q+sX/qk
	 /ncnWri/IdtRa3Hae/5Kfee8kiIRB3wvC6RWrGe1Wo+yyv7esYeKYUhFJ5BcRtwZHNUBi
	 zCUW/Ak+D0zNHaj0L1Qb8sleM9QtKlEFDOup7bDI7dHJmVs8b/is3sBgoQJiS12jsWgN8
	 gPJGfODR4CraLc/5yY9u16hPLY8J1nWMLmFtfxZpn0O16WBYLGDBCWykhEBuchyNCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917898;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Rlvffrp5Qgvi8prAzSHADPB5pdQumcUZbpHw4I5U2Mc=;
	b=fq1TnC9QWkL/zSakbmFo7wLlBBKD/ZqyHAtBZXlqbrhg3/0k+jKhtpPGz083T7Wnaxz2
	 DdbX0DSnbzluSO+NRGdMXMxtC2XAYbh4kIqjiH4JIaE+ULJLtcBbg8AvJENm5A1wJYUIS
	 nXbpJL7cjxh3KcPeRYq8ReToIDbe/PgurLTbQ9J14CB3h12DbFmP0JShAya4F/RCtpeIL
	 hVe9hUUGpNaDA+Q1cKkHrHOlORRbrc52laXueiptqAfXM8O9IEgazfD9eUL4N9pwPB+wC
	 jCdAJUXUNu943j/Zd9VPBe+X5vnoCL0d0FkSnZdkxEwf5kWlLMg5dw7kcJMgTZ+eUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRISQ30Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646EA606A33C
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 15:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRISQ30Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3371F00A25
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 10 Dec 2026 15:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917898;
	bh=Rlvffrp5Qgvi8prAzSHADPB5pdQumcUZbpHw4I5U2Mc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KRISQ30YkG0Mtgn4gXSIFHDBDnS/xY3AbHXhNto7cmZ9wY2fRS54RRZ+uimR0dHyi
	 VnmOHL7ajVhBCcXqOZZWBpeEVwbUgtDRjnhu5Oh/57Y4xLSpnbkis8GmAFt8+hysm5
	 e4ciQ/p7EGRHquCrqiv/6Up6NO2cEvnFlIEGnxpPmhB6l2FEMt9EGvCc0xjLHBhjHH
	 04A+7Z30XSb5NBVnAFq/HfDxnLuFCW6wM10DzXkqT1G4tCT1NwRb0fSB2/1WBpnMvj
	 VOm0C2l/VEbPmxk+BqzDtifK7WanCWc8EsKCuJ1tQG0IQWSXhofB5iqYWPbJ1+e7H/
	 Fn/eUiF8R3lfA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 35E1BF4006B;
	Thu, 10 Dec 2026 10:51:37 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 10:51:37 -0500
X-ME-Sender: <xms:icoaa1Kq5mr0DCdK1vQEoS_cRXO7KoidthNcSfBgkiXotctvMZC2XA>
    <xme:icoaa78EY7wlfMHrNOomLoRVq4DjU37RwxITDrtBr4pNYSjAjgwNGzyS6wpS5BCDY
    Qj9BSSH75EVfMgNfYx_o7b-bgP-b4r_SosCUEk4z6CE8QvFKe55OFH->
X-ME-Proxy-Cause: dmFkZTEkaoTiG7mdmINCJHs4XzrXmAaSUatidAxdhrACc0KtGvFTTIr2WhDmSbr9N331wl
    xuFTToBbcT8yk0tI39jkYUwEX+QDCr+FJL/R4xGW+r4cTKJcbMLRQHKIRC5LvT5WxH3OdP
    khezjBRIyGfDUeeCtPLAEBHAydXYr+GG98LbO00xhXwaW+tBhGN1QV1IYCqQqb8pBLzWXn
    uU36dHZ4aAMCpv6Ecn1UeBGe5xdf+OH5yyqaSIQx98VhbsXjrSJxpePxU6cpLu/LdkYEfH
    KwJPfdCfklFpORcdlwVFRma6kp2FN4o+jbitML1N3RMrtLE37bn3OsHlgnSX5SKLSoT1Sw
    QbjeAsW/lJh3JaW407yqOiSjOJNhuVqaqj/bqP49jsebASx6gf4TcVWXEoPw6t/oIsuMhv
    +D3SJen/ujl8voYhXLwPd9Q0zIm12PdqOdcwghjtrZ13jsNOr6ad7Y63j8kXfBgcZhtNv0
    11LbRWMcyhIwKBukj/9oy6PipA91juAw3kuPqz+YpVD2R0lGLEQtkmH5yC7QRstJadFhIL
    GdBUq5PPEdDOPVz9wa1/5CHXFO3AZEqK1Jr9V6pil3X2CKjMbdONXNuCXTngus2S0csvNj
    FmP3WqrpNLm/IDYQePF3KK71htI2qNH+ybNXaNk0CPT/cDjsfJkJxYWBpwUw
X-ME-Proxy: <xmx:icoaa_1JWNqnKmPkDre75tgOIcDXdpvg52HyzJtW2BOPFqVPuhQJYw>
    <xmx:icoaa8AXJw0GZF2P0VgTgpVa06eyCnSaeLwUso2KxNRAkFTsUagXBA>
    <xmx:icoaa3cawgdujzWXBJbWLoR0YpeA19WV2Slmg24IQKRWjfynmaaQkA>
    <xmx:icoaaxgauOb3waaQSVsRTQhNr7BEDifT979fwTwDIS5lpy9GneVLWA>
    <xmx:icoaa_peiV1Yb10nLfJuw45PQBYswFdFmxBz4UXsd47xPzN5zQj1i9G6>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 18492780070; Thu, 10 Dec 2026 10:51:37 -0500 (EST)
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
X-ThreadId: AqPZ5jEEOQ7Z
Date: Thu, 10 Dec 2026 10:51:15 -0500
From: "Chuck Lever" <cel@kernel.org>
To: Leo <i@hardrain980.com>
Cc: kernel-tls-handshake@lists.linux.dev
Message-Id: <25810403-3810-41a3-aa8e-83ee6145633f@slotpi15m67>
In-Reply-To: <20261208134857.102401-1-i@hardrain980.com>
References: <20261208134857.102401-1-i@hardrain980.com>
Subject: Re: [PATCH] bugfix: src/tlshd/ktls.c miscategorized
 GNUTLS_CIPHER_CHACHA20_POLY1305 as sha384 which should be sha256, besides it
 lack of AES_128_CCM_8 cipher support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Leo,

Thanks for the report.

> 		if (ciphers[i] == GNUTLS_CIPHER_CHACHA20_POLY1305)
> -			skip_sha256 = true;
> +			skip_sha384 = true;

The TLS 1.3 suite is TLS_CHACHA20_POLY1305_SHA256 (RFC 8446,
Appendix B.4), so CHACHA20-POLY1305 does belong in the SHA-256
list. The AES-128-CCM-8 line is correct for the same reason.

But your patch moves the startup failure to a different set of
hosts instead of actually removing the failure. After your change,
AES-256-GCM is the only cipher that tlshd_gnutls_priority_init_list()
places in the SHA-384 list.

Consider a host whose system policy allows AES-128-GCM and
CHACHA20-POLY1305 but not AES-256-GCM, a reasonable choice on a
machine without AES-NI. The SHA-384 priority string then ends in
"-CIPHER-ALL:+DHE-PSK:+ECDHE-PSK" with no cipher in it. Then
gnutls_priority_init2() fails with -326, as it did on the SHA-256
string in your log. tlshd_gnutls_priority_init() returns -EIO and
tlshd exits, so x.509 handshakes stop working along with PSK.
Before the patch, the same host started: AES-128-GCM went into the
SHA-256 list and CHACHA20-POLY1305 into the SHA-384 list.

I'd like you to re-spin. IMO your fix needs to handle an empty
per-hash list. When the SHA-256 or SHA-384 list holds no ciphers,
tlshd_gnutls_priority_init_list() can skip building that priority
cache and leave it NULL. tlshd_gnutls_priority_set() then fails
only a PSK handshake whose key length selects the missing cache,
rather than passing a NULL cache to gnutls_priority_set().
tlshd_gnutls_priority_deinit() should use a similar NULL check.


-- 
Chuck Lever
