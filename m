Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173496;
	b=mKl//vL0SQZZVWfjWFiiJDRazQkZi4Yw/zK/xXbMqFAt7mEDb084r3JHgDsjPaDm9EhM
	 oFA0CKv5G40MWAH/lEeKlOwy1AW+CqNbQ3hfZxuyVInbkhwKxUJjKcW3v9sNwyHCzZs4e
	 DkBQok4nTQHNq+cBZhpc+fflS/9RFeZkqrQ6mXtY4wrBhVkBakw+qPbvr4LocOY5A176q
	 vJA6kGH2r4KQytW98jEYtQxcBTpiANWpSyp94wx+Z2/OjLY0PbzQmSgjBfBK5MqniiL5D
	 FpcKh94mMjLdeHYly6w7sCXJFh9ldIk3s7B72i1oMUHK1zh6ieioaKsg/rwb4OfyO9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=qJA1IIfeWtqxPrHTBhlTMiqvTnQ625uP1N9m+oxIEZ8=;
	b=ooBk/ZUQq9R55crbCVxHMeJt6LKIRWi2Lf//Wu3orORv/LvImh28rCAu0zxWYdBKlFql
	 nCfK+ECX3AvW/nskvr3tJag7zsbrO6trSgNSxUAfbEfxhqtuTENKSpllN8tDmDGu4thFI
	 cK8cQ6YV335iIWpwVTF8iNGwUTgZAzbvj9r7bNmzJ2npjQsfMI4CGefEcBZseimSkNSLd
	 0wYeqZzM/AreP1pSiJJpOlDUBunnpo091KfxZgpT8Hl4TnFnCkxcszFygcI2eMKCc6HAB
	 uKlBCinJYdUFpfZcDcBCxzsOqzQAlZQPDr8+45ghmVWS/5Ml9wlzvca/fMEqmSnRlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=qS0jXzfo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=p7qIRE9C;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22813606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 01:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22813606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=qS0jXzfo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=p7qIRE9C
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 7B2511D000B4
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 20:04:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Tue, 01 Dec 2026 20:04:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796173495;
	 x=1796259895; bh=qJA1IIfeWtqxPrHTBhlTMiqvTnQ625uP1N9m+oxIEZ8=; b=
	qS0jXzfofydp9lPsPDKYob5s+pj1ZmHZo0tIzw7Ljevg8rx6H6NCuO/BMU11/0xS
	NgHZx+h3BJqzb5Lg4RiC5eDbUQ6vf0CsRmYI+JaOTIWsvw7tWFoWrVRyKLq6EygC
	+KoNFgg99WJnf2tpVc2zeOpzowQ+7MvO+d3S8v5wGwF93FoU6UWPkYfYoA6WJPZk
	VQtpXwMLvjVr+8SRJcbcLvu3WRg4OvTkkrLpQWHq35u32vrPtAvkjXmnd2nQHzsi
	EJ8wEqHrmYdvDH9+PPlKFChVXMLzqz2Y/wt6WVAT6oluX3KYD3FBQU/bGmO12lGk
	uwmMOp8iOzQ9KrmxvDxYPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796173495; x=1796259895; bh=q
	JA1IIfeWtqxPrHTBhlTMiqvTnQ625uP1N9m+oxIEZ8=; b=p7qIRE9CSjNpq35ik
	Ztf/yPCpKECLhF1xrf8bVfw/8rd40GTTILKrtcw/na78k3aCHjZIfgEmMUAznhv4
	CDXQgD3JB+XPyNyVETJG1kQa1Pbj7hbcAwy5UjqlucfYt9hstEkEOrJt2/CYmE4s
	5pDZ0Sx/n9pkvOEoHQPfgpauDtrwCpJKfE9quqiQQ50IBHau1v+5lL7m1E4W+/9P
	IKwzWqHvq1x+ftGx4+MjPjAXS39OHVoYCTA1wXvUy2X64U5wROeeDMStWUWf5vJR
	wlKEHnIcZ9390TGRSs2yTxqK3dNnz3UMRoFyk6gZocNKxD+HXe907+aSQZislyFF
	2tKwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796173495; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:Dj0TggY+5vfFW2ncw18USxcjFhoY909Gb+Ryuo1cB5Eiktd
	Q8tYxPNElverb4Jexwd9LwvtvRchh+df5It1Tq7BBW1K7oPzYc9pmeV+YynyEQ2y
	oE9rH1hDg7u3K+wT9fyeaqP5cQ73kij6B0ASpf+EmHA34cBYvSu3lEIBlfufqs57
	fMLgRdCIyYvaT4hjCosCpnVKMqTqQfqccyGHdeIPRcnvuDWoFYSKraq3KH4CCMjY
	PnV31O00a48u810WJNtaHYNjUvSWFoETMTfFQMFFeFtnrKAav683n9h06DuqL8tN
	ZOhSxhFYRtH92kZGi7HoFEjfEmeetaAO9A9ixlQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:lVmRGefpTMu2s/whdO3PYjvVZKxEDPKmVWKpPQljCQE=:qJA1IIfeWtqxPrHTBhlTMiqvTnQ625uP1N9m+oxIEZ8=;
X-ME-Sender: <xms:t24Pa4Kp9UV4ogApTfxn0S0ukDOt5zMZIQsDmndeEjF5C8NyZqKr2w>
    <xme:t24Pa-KXT1gZb_0Hcd-rfvogqlPxxzLvx1GtxYP2BcHUYPMEU9kXR_3fhSzcIpWrs
    KLXxLcGIkiI550II7TWFyVWrNDxOW1N-a9OaI2VwnjKjW7gwIDy2J9T>
X-ME-Received: <xmr:t24Pa2Wt-VBut4uzOYy23u7nYthHErqVXcvFRS1wio0f3sVWY6y8VnMTcha1eYLwhNivQlIOUJ-ovarYk2-2hHyD9_Y>
X-ME-Proxy-Cause: dmFkZTF2YF6ZIicmdNNlCFBm25bF8K0U3h6bWh3azFLScxsTSd2BUiAIQ7eD18DdnFdq+I
    sda7WoYyBxw0QcC561TxsXA5aAtAtZZARbNVZ2YRFYqJjfpdsAUu6hUcUIrjm8GTZreGNp
    LjaVgATUqD40t40kbLqXWwy2+wEKdGKFgK/+M5SSWNt/Cux5awPJPdrMTb6yyWRocUK7HO
    9CGVFN00bN9rxDGA9gTSeDG5I8bu38mabrqT0badglHkSi5O6KxiqS4j/oz62sRyuERjGX
    fiNHtCffLuE9RkavFdU0rxulavjCUEycnn9mpMpPpe9tlequJGH3KWbwv1q82Ws0MOaNfc
    GWNmSrXKqWdGW+I0pc3mPcL1km/M9PGCQshIs9IAFs0epvubHvc4i2a1F07bGqlIdbnmTO
    tzGRAT6qa9uC/CInei3rDp0uvlY0cvcUHh2WLSChFGhj3/ke743Zc0OHIblukeqtyf5cpr
    lYdi5RWWxVv2k2JPGw1v52QUK4oghRE83UiUsGojbJsVsbBK8IHBPxhWVZRyOUewJECa8/
    m7vITRYVllt7PAPGcsG4Whro/eeEStUSLvFv2oELnozJu93Uq9/9q2Flg17RH/PGYzetDr
    RSx63R04l32MC4krH/g34YiBEVontrkIVbUbvokd1y7X2BBjkDCG+YC15KMQ
X-ME-Proxy: <xmx:t24PawjbDWN2nk8hck6vWJmqXZxyXMNqCQCsgOXY7WUryQ6ZmYtm4Q>
    <xmx:t24Pax_w1WQqNsj_7iBp-iWxdDFKU5k7pODgQCBIbm62E0QgQcBBYA>
    <xmx:t24Pa6AC_wD9kbfKfeosgjO7itpCEFI-RGwhSPmRMNxv49lJ_cZERQ>
    <xmx:t24Pa-KQBJCjfqKA7_mJvdpM8jEEUx77lyniB9gyjhTmdNzX-qK0IA>
    <xmx:t24Pa_8W1oSefdpzAdODX8ZIyaSWDE_01xeuV7qUhD-2VTC225QXgNEQ>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:04:53 -0500 (EST)
Message-ID: <e383bab5fb624d652d7bb9e3753dd6af14fb7781.camel@alistair23.me>
Subject: Re: [PATCH v1 9/9] tlshd: Validate DN strings as UTF-8 before glob
 matching
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 11:04:52 +1000
In-Reply-To: <20261201214249.296675-10-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-10-cel@kernel.org>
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
> The subject and issuer filters pass the DN that
> gnutls_x509_crt_get_dn3() renders straight to
> g_pattern_spec_match(), which takes a UTF-8 string. GnuTLS copies
> the bytes of a UTF8String or PrintableString attribute through
> without validating them, so a certificate can present a DN that ends
> in the lead byte of a multibyte sequence.
>=20
> GLib advances through the string by the length that each lead byte
> declares. For a pattern with wildcards at both ends, such as
> "*,OU=3DExample,*", g_utf8_next_char() steps over the terminating NUL
> and the matcher reads past the end of the DN buffer. For a pattern
> whose last wildcard is nearer the end, such as "CN=3D*,O=3DExample",
> g_pattern_spec_match() first reverses the DN with
> g_utf8_strreverse(). That function fails an assertion and aborts the
> process, or, in a GLib built with G_DISABLE_ASSERT, writes up to five
> bytes before the start of its result buffer.
>=20
> Treat a DN that is not valid UTF-8 as not matching the filter.
>=20
> Fixes: f11519ab4a45 ("tlshd: Match ingress certificates with defined
> TLS session tags")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/tags.c | 12 ++++++++++++
> =C2=A01 file changed, 12 insertions(+)
>=20
> diff --git a/src/tlshd/tags.c b/src/tlshd/tags.c
> index cd0004fce4f8..1863f4b34510 100644
> --- a/src/tlshd/tags.c
> +++ b/src/tlshd/tags.c
> @@ -1515,6 +1515,12 @@
> tlshd_tags_filter_type_match_x509_tbs_issuer(struct tlshd_tags_filter
> *filter,
> =C2=A0=09=09tlshd_log_gnutls_error(ret);
> =C2=A0=09=09goto deinit;
> =C2=A0=09}
> +=09if (!g_utf8_validate((const gchar *)dn.data, dn.size, NULL))
> {
> +=09=09tlshd_log_debug("Filter '%s' did not match: issuer
> is not valid UTF-8",
> +=09=09=09=09filter->fi_name);
> +=09=09gnutls_free(dn.data);
> +=09=09goto deinit;
> +=09}
> =C2=A0
> =C2=A0#ifdef HAVE_GLIB_G_PATTERN_SPEC_MATCH
> =C2=A0=09res =3D g_pattern_spec_match(filter->fi_pattern_spec, dn.size,
> @@ -1631,6 +1637,12 @@
> tlshd_tags_filter_type_match_x509_tbs_subject(struct
> tlshd_tags_filter *filter,
> =C2=A0=09=09tlshd_log_gnutls_error(ret);
> =C2=A0=09=09goto deinit;
> =C2=A0=09}
> +=09if (!g_utf8_validate((const gchar *)dn.data, dn.size, NULL))
> {
> +=09=09tlshd_log_debug("Filter '%s' did not match: subject
> is not valid UTF-8",
> +=09=09=09=09filter->fi_name);
> +=09=09gnutls_free(dn.data);
> +=09=09goto deinit;
> +=09}
> =C2=A0
> =C2=A0#ifdef HAVE_GLIB_G_PATTERN_SPEC_MATCH
> =C2=A0=09res =3D g_pattern_spec_match(filter->fi_pattern_spec, dn.size,
