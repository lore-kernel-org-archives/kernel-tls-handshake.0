Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171941;
	b=4uSriqUAy42sZlpdj+La3dH2vIyHn5Yf7UiZScp/g1WGvHUQds/oC5MkyB//fy5Fr8i6
	 llWSsxXcoFEY6d5fq19qPanF8nHNu3LZYJGTbk4+1Cy60o9MMQjXYVWTjfRrr54NXfJfy
	 7Rq53Zx2T2PRgwmw4F1DD8vKu7zeRjLZf8/qMF77HsMaNF+IxiD/gqMb9r8FGYLF3BrpM
	 +e4oSR43kfMwGVxI5In1ojF/1jryZ1SmvlFbPIsa47T3nwNDuiD+rkOBUM6YTQXNKF4Lm
	 X+uCH3Hp/VTa0aBlwYcujOa6k3LCSioW4fP+ie7R3PQQ7bVCkvOUAx3e1VzFd9y9INA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171941;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=71DaRBRB2TttC8mNoYczeXzUHQ/JQUuMQLKRtTv5Zls=;
	b=3BO1iGjHLNyH+igmNg/p1fWS3MbSrqYaBVq90cpZNSXjvV99+m3XuxtwEziIUckNMoUM
	 ZBzI6txxwlupP35nD4AGlVQs6z3mTd5XfDhoMfQ/lqDm2Izy0e4qN6brv2CB9VfNnFBoD
	 u9CFiu+OdvBba1vGTDJJfrheTNrlLf5kgD4okIsxBNbI6vVCFm57c6IA2+H3YRHq0PZ3H
	 NLhf/EbmEmqfZN0aLHdgjwE/8NQmiZsXIarmJeigL6urkraCKVH5tJAKByaaI6Lk28wT+
	 uzUaE2BDHkGJOTqD83ziyI6czaircvwuO8b/f0jK19rnbnYl4/XjG0lkMXtew3d4P/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b="Vc6r8F/v";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oNMo9YpS;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEE3606A6A0
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 00:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEE3606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=Vc6r8F/v;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oNMo9YpS
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 473081D000C3
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 19:39:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 19:39:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796171939;
	 x=1796258339; bh=71DaRBRB2TttC8mNoYczeXzUHQ/JQUuMQLKRtTv5Zls=; b=
	Vc6r8F/vxi4MMDqKXUP3njYcHWl0f5buHub0ryp9kBjkw8qdEQUyJ97EFZBn0dic
	I3LX4pal8FoqhZpsMb8KV5KUL2BFJohldpgcl09/+KjsrgGeguDpoSKdA6VvMQHG
	zs4xxFfBI+Pum4k+KxiCqGvIWFCovticaPt6OUF9n3bXAqMfR7wn5LmvSWCePuwT
	QRxlCu6OtThaEQ6B1M2vU3lX0yOJ+5zm+KLGYJslSoNoF0YIHPayboDyRyzlEKB2
	Q+7GRMBnM5KIjdsuMLYSIQTIuVz0RF3UTWymlSMh7iPLmCx0M95X1Z/1t8TybhSX
	2ZvCKSt9eCrdlf2gkuxKBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796171939; x=1796258339; bh=7
	1DaRBRB2TttC8mNoYczeXzUHQ/JQUuMQLKRtTv5Zls=; b=oNMo9YpSS6yUOlDNs
	X/h5ilFfPsuP5BOzP3v9TE6j+n89JCNdgtrUv70/pNC4AGCra3FXGc5MuxcFVfYr
	wzNazJ5BQUgJir8QzgTaHJNtH6yhORRweAeX9tDIczPA/1c+/WuIaVG4Rb04fveq
	YZvVycAS2UMDk3OwgGkCszyUfmA1e22DoMJ58U6kIGVTydRCZ98gIUiu0DJKr8dV
	2aPNHNiJ98y2CRWViYkk4L3rzZed2pEqp27Au6meT/Y58GT+8FCDVuYy1Gw7DU34
	drPsDtAl9lF9G2YqfsH33ItQ2lq05CAC49xCPJCWSdYpqAdWu7gZUscS4AmDM0wh
	67G/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796171939; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:WV7KltxZLy9B2Sk3m39Bwfwtz2PE09reoSqddSvYat8rtIS
	fDPMeBpvAloP4Qy8RKmCR8KBPM0qLe9rhsFZswDR//xKZsrAVjZ1JTHAQill8qfI
	vDlwaa52RQdKxfoqZB/nHZvC7JLJlggoPvtABI0BWmvMz/uWv6y6MXtEnf8LAdLb
	cjjJP0MCBCrGJgVjbyM5w5LqKGGDOXL9MJRAsCY3VOfViUnocI+0ybSIKLaCUukS
	UcntFPsXB65EasxvTKas2ESfo0kMzzPDCvXZizxfV15O/HePYduSCgzRr8AKuKvo
	s9NiH5tcL7qr3679a9yAPYPgIhDV1Z9N3Sozlrw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:Whz2ZEeSAW5Izk5rnAOd3yPBSNafaMwFczUVFzV6mjE=:71DaRBRB2TttC8mNoYczeXzUHQ/JQUuMQLKRtTv5Zls=;
X-ME-Sender: <xms:o2gPa6oVkAsxWwVYqyMAzR39N5fIutlj49W22vVcOV53o4ZASoQpwA>
    <xme:o2gPa-qUG50k-uB_Z_7u-T2r3Ph0Q04gTSjzuHVuNpgdkR_4loHvJnuz7ryRMHMew
    k3wtcHqaUchBmW-RYqkRDzgxghmMtoVFjkLjL4RXfTgBhSh6B5YrV8>
X-ME-Received: <xmr:o2gPa82ZiRQ21lvk-CTMwbNHp3Miw3jNJ7zvdIQ87KLP2ZLLsROzx2odzGs61iy6fS5C6XcVdTXfrtvKsTt73ZJhaew>
X-ME-Proxy-Cause: dmFkZTGkupYH2Xnae74ax3J7kJ+2C568MBVWb/87/wy9JKSNq/G4evgBxIa/47HyS6UTmJ
    Ba78uw3IBV+52Vtn2cNQE+k/SQOgarFSRrVK4MkPrdT+m1HQRMuilTP6pRyj8VKY+L9TXV
    fyNLSmO16I60PKjXyJOVA2JArI4QYvvVOlNeu2nYwkC140ajh7Vlo3YiI0vMzKwPQr7fUy
    nO8wK2BU5Sxe9FEZOah55vExJc8EHjebupRk+g0PZ4JbuIl6YKyzoiXhU5hT1QPLcbvt+9
    nav85LKmPJUGagN6mWt5V0l0h6U/PSflT6HlL3/S/pXZWv95cc3wN0T9kYti8FzIKUxsKu
    VN2d72Ee2izWZYEHT5mV8KauZTsTaCXPvryspDZEDniav3Ea31s5sQDT6yZS2Kc815IRbO
    2i2UFbUjHxra1UmLkOAYE4zvzokF5PV3o7rBnwBJbZ/JoIDrXAeoanQeHxBU555r61AYoR
    0Doqo1KenB80Sos1rZqLsO+IM10SInVc8Aluk01pUw3QoVD/9S3NEmS35VzWfCNJVE8MFs
    SardpdJuAYXLBJPBszyuZFdwP7jcgDQP22suDZa3hU0XN1YGWeu+RAAG0IYdx8ExfRz8ti
    G0G+oRYBeIutCejpA6/RJpIhw7ECiZxztNIu+jAmkHFcSHFAo39mXGwDZOcA
X-ME-Proxy: <xmx:o2gPa1DzmhXCivOCHh7I4dcSIbs1v9jr-hXfrElrrqu1kNp40Kn3ww>
    <xmx:o2gPa8f2GQE4K0rvmLBpFs6pMyUgeEyZawuVNo60OOYWx-whJ0SHkg>
    <xmx:o2gPayjI0Ho3DjJwLpXA3tbxvTYfoh7qK8T5zXvsoTJa1XxAzd_W4A>
    <xmx:o2gPa8rbLe9DI_UPeF9LjpBlRYIIioy3u2Ql8uYTki54gimScAtl1w>
    <xmx:o2gPa-f1RhtYM3-0FOZunQf_ULTvT5Y4L3gok38eOnCXCece1gry_UtN>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 19:38:58 -0500 (EST)
Message-ID: <6fa2bcf1c6bb0373fd6da035c197d65edb993e0e.camel@alistair23.me>
Subject: Re: [PATCH v1 1/9] tlshd: Require the clientAuth key purpose on
 client certificates
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 10:38:56 +1000
In-Reply-To: <20261201214249.296675-2-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-2-cel@kernel.org>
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
> tlshd_server_x509_verify_function() checks a client's certificate
> chain with gnutls_certificate_verify_peers3(). With a NULL hostname,
> that call hands GnuTLS no typed data at all, so GnuTLS does not check
> the extended key usage of the end-entity certificate. A certificate
> issued only for TLS server authentication passes, and tlshd reports
> the peer to the kernel as authenticated. When no server trust store
> is configured, the trust anchors are the system's public CAs, which
> now issue serverAuth-only certificates. Any holder of such a
> certificate is then accepted as an mTLS client by NFSD.
>=20
> Pass GNUTLS_KP_TLS_WWW_CLIENT to gnutls_certificate_verify_peers().
> GnuTLS then rejects an end-entity certificate whose extended key
> usage extension omits clientAuth and anyPurpose. A certificate that
> carries no extended key usage extension is still accepted, as RFC
> 5280 Section 4.2.1.12 permits.
>=20
> Fixes: 9d1b6a30d57c ("tlshd: Basic support for ServerHello")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/server.c | 10 +++++-----
> =C2=A01 file changed, 5 insertions(+), 5 deletions(-)
>=20
> diff --git a/src/tlshd/server.c b/src/tlshd/server.c
> index 10a63c2a6a63..4cb97b03c4a1 100644
> --- a/src/tlshd/server.c
> +++ b/src/tlshd/server.c
> @@ -330,11 +330,15 @@ static int
> tlshd_server_get_truststore(gnutls_certificate_credentials_t cred)
> =C2=A0static int tlshd_server_x509_verify_function(gnutls_session_t
> session,
> =C2=A0=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0 struct
> tlshd_handshake_parms *parms)
> =C2=A0{
> +=09gnutls_typed_vdata_st data =3D {
> +=09=09.type=09=3D GNUTLS_DT_KEY_PURPOSE_OID,
> +=09=09.data=09=3D (void *)GNUTLS_KP_TLS_WWW_CLIENT,
> +=09};
> =C2=A0=09const gnutls_datum_t *peercerts;
> =C2=A0=09unsigned int i, status, num_peercerts;
> =C2=A0=09int ret;
> =C2=A0
> -=09ret =3D gnutls_certificate_verify_peers3(session, NULL,
> &status);
> +=09ret =3D gnutls_certificate_verify_peers(session, &data, 1,
> &status);
> =C2=A0=09switch (ret) {
> =C2=A0=09case GNUTLS_E_SUCCESS:
> =C2=A0=09=09break;
> @@ -350,10 +354,6 @@ static int
> tlshd_server_x509_verify_function(gnutls_session_t session,
> =C2=A0=09=09goto certificate_error;
> =C2=A0=09}
> =C2=A0
> -=09/* To do: Examine extended key usage information here, if we
> want
> -=09 * to get picky. Kernel would have to tell us what to look
> for
> -=09 * via a netlink attribute. */
> -
> =C2=A0=09peercerts =3D gnutls_certificate_get_peers(session,
> &num_peercerts);
> =C2=A0=09if (!peercerts || num_peercerts =3D=3D 0) {
> =C2=A0=09=09tlshd_log_debug("The peer cert list is empty.");
