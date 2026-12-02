Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172509;
	b=CTN4rlLn4Nt2eaToTL4upuSIJsMUMvCIc+saNkzgqwzJj4vjs1o/AiGBBKSX1oP84RgN
	 8JQMxf/0QYZcP+0X1m4siPO4Izk9mFRibUpwgNcWrM6VO4Q61B1mXs3FRuJZiMpqU9B9v
	 V0NEy1k2L5fjmbfEQo3OT8pX92P9qAwmysbrgrCPwID01m2VRdMyL+W3kr1D5g+4iPzW9
	 FanF2PD/B3mAeL9eYNfaEpZtewb0WU8jWGHh9pVgD2G41c3C0dGgky/hxRoqiB2dfKqS8
	 /vKx8ZtwEmtdpUJokWsDgXIdDQ6dPybdv9OVGCyJyryNWl81M59VMUgNYdvm++Zc6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172509;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=r2ERS5JYlNdYgYmCs5oL5oJKd1t70ivu5w388jYf9Es=;
	b=zyJ01fD+1RR/S/AhwTnZf3ix4cnHrREnIPbUtNv06OGOsxWvB5zP2Z8Dh8TuRRYqqu8x
	 hSIHaeFspsf5+Q3kkkeDUJruVx6NOPyJNTch8661wYouwbKxdbvaPp5U+CrumMAe8Eqfb
	 AYNrq5X3VCNTtCjfnVf72fzOuPLRK6LlL59Qh/QmZ9TyFM+3A7akfKrRV2oyjz6nqHrav
	 8/nqPw6TTpMrBZ3bfDHl1MgsU86ZAfEOB0QvJBXb7O+0EYUblQL2cZ5MY3iNDuHiUOmgn
	 K12NdZPwul+yC0suP4++9vmrzajwK3P2WMIbc/DZRvuqdnYwsNCnXDNJ5X9tnq3ldiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=MxpNM9u4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HDUolcd6;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A28606A322
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 00:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=MxpNM9u4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HDUolcd6
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 9DBEC7A00DD
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 19:48:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 19:48:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796172508;
	 x=1796258908; bh=r2ERS5JYlNdYgYmCs5oL5oJKd1t70ivu5w388jYf9Es=; b=
	MxpNM9u4DloCcMIMglZHCxu9+1Lx5OWyZUADLPsFNSOBZUZS3/w7mMrXJGj9kIJj
	BB4uMtOL8F79RgucuGXayOfVy5R51VwUICfbzzR35sBQb0LBkJqcsR4/6JD9FsDH
	fF/uM0KZM/1R4ESHQqqFIwWIXkm4crGgGsWbOaNGa8NuADyTJibL7E8YDN+/yrQZ
	8iToFrOs16TTOdVswlUpmZLdwW9MfpsT4xn7VZ9YNL2PLzg4iTgl44Gc3GhFc7jJ
	OnmtRQ4ZVN8dDmzI/JRZlQTcwyXU7UFRQn1xmBzTTnuwgCoGEEtQLzuMgJUXHebi
	hpeMd6f7KcG6C8bbsP909Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796172508; x=1796258908; bh=r
	2ERS5JYlNdYgYmCs5oL5oJKd1t70ivu5w388jYf9Es=; b=HDUolcd6SxIzNqBhE
	f2B4KXv3CHfezqb8dgjPganM9TinDoMH0qAYQslC07A/25vWD4VAx3kBtvOHru2K
	5iiRykwpS/NSrn52eAqR1SMzQkfu3IFT0m4nReSX53R1vKi2ppjC6IpW3Ari2QKj
	H1WQIblyvUkiEdfJdYyiHgAYad7HeeCqG7REVQeuKKM8FQjPNhD3oB2bF8MYw7Mb
	9rjd7aYm0QZfJdd5vqYomAFzAI/usZM6dZG7XXsXYfw4eZxg40hkGtSWI6pVAXQo
	Oy8cS08+AR2ZDca+mIzxavKRZoox26hcIs4I9HsFQhHidCsoITPPm4iwxSPeCDgj
	3/trg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796172508; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:GpTilOMdW+1KgTueAHrepRwINdPDomQ0iBcgbnFe+AGVUix
	tzyroSUf2S8ztNSBjqIBSJLsKdBfvr3xsybwBtQKu81wzTGQM68FFgP0k9WZRmSt
	l7G2SfGNnA3MsJhIW0Qvy3pCElfqhi0CmBOUZnD/NHUW1iM9qfWEPJGhYj9SFwaq
	fh2cu1RXFF7tp3+4Ux6WcDBdTnDPRegZD8M4XH+hrsoifmIUpm57juXoeLVM6vaJ
	vsjRybOTFWOpPGxb1dh6+UcXfh8nqCG+2/HTTnBsZ2TpoAKc8kw7xHX7isldEx1o
	Aw8eUh5b/1OwnV1pNce2i77gRgu/2z+aRy3f0ZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:GwodmK5AZsJjVPHdg/8+6onOSF6KxpmfXm8JLdFvEA8=:r2ERS5JYlNdYgYmCs5oL5oJKd1t70ivu5w388jYf9Es=;
X-ME-Sender: <xms:3GoPawy5fVxH63nC3d7fFhDbb5nQrj36v-lacMRbzf7BHMSUWpUCrA>
    <xme:3GoPa6QxbC0_gOUNvVOqIhC4qOjwDfhkPWkzZJ5F3RsgzvDunapmSxk6-lNRnzeBc
    OtUqvgbipEAq2WL9K8wUpQ_WCcBPpTHi_4H2cof4ZlWZSsnPWAMmtqO>
X-ME-Received: <xmr:3GoPa_9wI7tNw-CNLDzBLPvAeZnvRsBix_btRZfmsbdLYdMW-SSphF3M8NfUvZ-koxXQSlhIjPkm1cE2YqsBq9KXWEc>
X-ME-Proxy-Cause: dmFkZTEhi2NOdw9ulzko5Fqs7ww1OHeXa83onXjWuvsZNkgn8n76yoU3U9tqVPG369WvzN
    Wph9qdXSt/LzdicemeIJyRjSFUsFQmbtSVS7+QCW/g3VYMnQXn2tuaO6q9nnXHxYT/H+iq
    MYC9wSgQFv7Vzn8ikAO8ggBvCOz8p9isTNo6e2t/rvEmLIlNG9rfHs57ZdyZ2slHrg22Tt
    IaEaPeDbIFShVd93dS1kWwkfb9OY+1Kp2F9O0JK9b+m9Npc1wVjIywM5DNR0KLe/Hzg4Vc
    ZFRbU0otoL9UCMQKV5WjeXytUX8Yj19oBv4aK0hNS09emMcAw3T32QWp7YTkLfkII7dqAo
    DiHQJIZ82a8jUY7q/3PRkD16vsgrrLXt4PorEtk6eMbKYlIg/NGb210eGLrbOai2L0qM1M
    KDjWxnVSX+C7WNxLGHfmWDI9+DY6nm7GA2qF97WQGWq3kx06BtaAJylbmEztVeInGrkM32
    FAPGpLIrqRf3Qcl1W7/WePVUWBVcTJmYAHuMLYlfplLsWTyFdnBgzzM0w81iAh9omax1c1
    RjT31PUSbqkUQrMG4CmgSJGhKG32wRueVM4wIIMH5kRdSZR5dukrN8vVcH0AgO98GdT1hX
    1erXEPaW/P5rvOEzpq60shJjBPdIUKP6fBE8850LIkwH+KCMIBcu8DRBYZaw
X-ME-Proxy: <xmx:3GoPa5p_ivqEHJ8fkSU9S8JmZUJXme3S6G1ip-Riudpfk14UO_9mtQ>
    <xmx:3GoPa0kuWzNLI2HSLnH_Cju6iwctwLuoYtjhOddlUqE38k1rI1ekdA>
    <xmx:3GoPa4I2TGB09MgvlFRWHqt3OZDBsezP0tvSl4M5CNJTCJxehtwpDg>
    <xmx:3GoPaxy02FBolxnmk9jO7sE3eHijnIbHahEu9XnxK70vfe5biBBWmg>
    <xmx:3GoPazlfLqPqacGnYv3f2bR9wP45dxBiXCSvzeLP1cWf5GpifnZPwzoO>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 19:48:27 -0500 (EST)
Message-ID: <8bdaff56c9ada635585c178b8a41cf24a1f914f0.camel@alistair23.me>
Subject: Re: [PATCH v1 5/9] tlshd: Match session tags only after the client
 certificate verifies
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 10:48:25 +1000
In-Reply-To: <20261201214249.296675-6-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-6-cel@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (by Flathub.org) 
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 16:42 -0500, Chuck Lever wrote:
> tlshd_tls13_server_x509_handshake() calls tlshd_tags_match_session()
> after every handshake. The server only requests a client certificate,
> so a client may complete the handshake without one. Every filter then
> fails to match, because there is no certificate to examine, and a tag
> whose filters are all negated, or that has no filters at all, is
> marked as matched. tls-session-tags(7) describes tags as the server's
> recognition of a peer whose certificate is trusted, but an anonymous
> client receives them.
>=20
> Match tags only when the handshake succeeded and the verify function
> recorded a peer ID, which it does only for a verified certificate.
>=20
> Fixes: f11519ab4a45 ("tlshd: Match ingress certificates with defined
> TLS session tags")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/server.c | 4 +++-
> =C2=A01 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/src/tlshd/server.c b/src/tlshd/server.c
> index ab6d7b3b93c2..206fb9a45401 100644
> --- a/src/tlshd/server.c
> +++ b/src/tlshd/server.c
> @@ -487,7 +487,9 @@ static void
> tlshd_tls13_server_x509_handshake(struct tlshd_handshake_parms *parm
> =C2=A0=09=09}
> =C2=A0=09}
> =C2=A0
> -=09tlshd_tags_match_session(session);
> +=09/* Assign tags only to a peer whose certificate was verified
> */
> +=09if (!parms->session_status && parms->remote_peerids->len)
> +=09=09tlshd_tags_match_session(session);
> =C2=A0
> =C2=A0out_deinit_session:
> =C2=A0=09gnutls_deinit(session);
