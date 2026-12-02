Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172052;
	b=2tlshRNui8LgALCT7umFYPpgTYEfOASpBZaznM2c1+1eIcreTtEOHYQKie1Nj57xbxP8
	 IWSo8BRvvWwj8wclrmnCjCK15S7TPM4VYwlZcSN7BESx8xCJH47nfJDDngwrY0qcVvfBI
	 kH/qbwXeo5UidR2jY5KOIRrFlHLFyDJxS9Wh0jd3vUB23a9LHTrcz/CFtKvdwY9TTe3bW
	 JuAbauuEbwkCt25xiwP4DYyf8cjr5kgHIfgVr8VsOsT9Pm00BWgHFwCfc+bKoep8rvWFS
	 8KdkWq5a8J7mzGJgR4R+ele3SNBi6juBipqUS1Px2iz4m88NKZbDTk9yz+NQqDJycEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172052;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=V817NkcIi2+a+GqIAa/LMpJV5OfT+DH5DHehvBDy/QA=;
	b=U80oS5KPkv3SJjWP03rdTw17y/EeWI08nBFCVWoqOmlMlnRqeqYJMntd6WEvx7HjL9GV
	 RbN51a0kdKJMZC05E94LBqrLQnFoz7C55uZNZBE9evW3hn0cOlO9NfR4fvysG0wGgZRek
	 WG1s/05XgyXNMiGOe9pay07BbgympFMH+h93isVhk4dFYQsE3tURHBPDEm5GbpO6TLEZh
	 QhHFH9CcDeSlJ1n3sVwx7HdQigLpvXxY2UwJDxAoFGkOH9ju3MFTV+Jicz+BWiNJAYb+t
	 mBWN7m3OYrbzLnXYwdr5B+ksZDGKnKQ0Q3Iee8KABgKnnh9UP5C94dtozByRnen6Xuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b="F/ChoIMl";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=sWzrZU0O;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD0B606A339
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 00:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD0B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=F/ChoIMl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=sWzrZU0O
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 452BF7A00BE
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 19:40:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 19:40:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796172050;
	 x=1796258450; bh=V817NkcIi2+a+GqIAa/LMpJV5OfT+DH5DHehvBDy/QA=; b=
	F/ChoIMlREEvzqsHh0cWqJoBM8qN2OOC67IxAqag3NzEy0fOZ/d22fIVO35koqrc
	Bs7qkobswov3ykKWlhKZZDWs8txCC/cl1TICMhtjk9MwiHDxR5EEigjn4LtboNJM
	mZIa4zMYjpylnH5U6+5Iz2ySkozrTbD3I9SRblZCDj/+FI2WwGVipDpzq3X1r5cU
	RyMtBXyj8w0NFbDcEIEbELSUcF/zMR/CUBcNdyPzHQzvSKLnsbNLHaI3K5quIVc/
	hf1mDahdJxK3T7dmPcEMLCho89Eb7SAZf3h1lSCWzwgNfLWd+fuKwhpsgqKjjQhf
	V7GcAJLFydqib95qVJ8VJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796172050; x=1796258450; bh=V
	817NkcIi2+a+GqIAa/LMpJV5OfT+DH5DHehvBDy/QA=; b=sWzrZU0Om/EVB0BBj
	vp2drLC2SpriZBiHebo+sWfCOUddlwepkxskTzYL1aCzFWufF7P5Wx8RWTPJWz1P
	TV2icZY+TTsBF/3hCOF43PBIXj3rJVM+qlSBV/a8WQw+Dx7KB76LYnqcOtw1IKja
	1jYgISIrws6CTIamuBZbUs8ClZ79Z2hnt9hJpk0Jz9G6+05J2v/NHzGwWpsFtFT8
	/bldVf9mgJlM+hffun1xZAxBa0fgCrPkn928OrU1CGiusDEYhvUQdYHmp/TNnhDA
	RM8CvrpU+pHvYrR1/sMu35hwJstWYdFRB5MgQv6/ks7pcmAfvR7P/b6dAMWZyW+n
	XQrpA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796172050; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:VuvR4Py6SELBfhraxUgrVTiF01FZVk6KZsYGHeduz7KSdCr
	+mmu9rfmtlcLdwZPYS0kXCBrshUjZr579jUG8HWzCt6n1GqsjmfYE1n6OLNyBBnm
	pR28sjuAe9wLmIm6oOAKbeH9Llb+R6KX6zrMYei5l5AAh6jgBLA90rHQljElMyqP
	IFkVJICqC0nU3vQdCHuHUkZKd++kw0/jM+2BlgKfhK4Zi7re2HvBv87P74Ypm6xW
	DAi6JfuEKLpC8XbZiE+N3rSofVcQdxmhe+D6h4ixjI57eTdx30roxNKoSepPR8qS
	2udcnlz5HE+vKcbGdT3SQx+p8afSoj6YqqRE3ow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:X3qd4jJOQyi4NMGi1XMoGNl4F2ogor8LFObOGk5ZD+k=:V817NkcIi2+a+GqIAa/LMpJV5OfT+DH5DHehvBDy/QA=;
X-ME-Sender: <xms:EmkPaxV6Ct_pe6WWxMto5byasSaejP8Qr7OYvYmgCBo9YJOpCkSXsQ>
    <xme:EmkPa3l4FPvZMY6eK3xG_GrnRH7suaJqzUOdJJV4FB_lAySlUnITq62D9DJRW2106
    0TBJBZCi4JVXbhBIzNW7YutxkI7-yiWEHu0Ikxu1CO8GZXY_64DxZj->
X-ME-Received: <xmr:EmkPa7D3yH0bSmYJKDmCopfwoM4DnKaAKEAFnqHA8H3JSgOv2OCMzL-mkpCBN171ymLUDtZkBpZ9GADIfugiiJE2KQI>
X-ME-Proxy-Cause: dmFkZTGROl2EocgvQwkebmq/nWW7yrUPzjo/ryb5BTSQ5q45BihjrPHm7hz5wxR+S/G6Ls
    581QAIURfIMAcblswvBIoBCR5ZNth9jEeAWmVIgg9RJ52nGvPIPJu9hr2NQphGqirFP2tR
    4rG/U+szXBNeI9OruRYz+2YGBZty5x4fFDLC0HCg6oASYsIrLf1MVxpOk8z0PuctX1c7rK
    2XFYLxgV8V/c6Nnc3ckerPa0oAyV2RYMapddPrkPRcqCbhpfXbsU0QkveiD13q+RHooSJa
    IaMaJg7dtlf6KkOSIPYwOHTJkyIICrGGOuYGiXso57jZ19ryxpVh+08ZoyQXPLPDiPkqoz
    isyN623dLIttWhLyT42gtevjpqYXylGgNFqsqhYCvVTH5O9RyNxxWdlMZ4R78CEO9hEFBL
    4Lm9YA0q0zQd76AxjjnNm5HUPtQvDAKBYLBadWSOqawKlks7aVfnFLrAqDCS1/6GONFaYz
    gpyDRRiC6Zeo9gAIE7LKjSaqd98IX4KF1B6BLMz6kbX3A6CSaf72wnSXUuhU3TU46/7GYq
    JEzDqyiw6UiOJGd9CQ72MkwmqwGNbQhPHvfJwCc0u9pPumacdUWxzKCtuMUOMlz5swfnSA
    PZ/AP2mjHzuh5uk7o2Fodm5qtRe1YFXU80iOOlNHYGdo89JySO/DwEh4QCiA
X-ME-Proxy: <xmx:EmkPa_feMzuODWDnY3aByaTQISNOQuKM-B3rqOW5azLqYbQ-bvBjpw>
    <xmx:EmkPa-JW4nZt4EMoZTBdkt94bo0lhbwSHD0cjFpkpf0l1cUtEFjXfQ>
    <xmx:EmkPa6f1Xao-y7VAMXyJVnyQ7r5ERgx1a8GgUuC90l8D1yIkHoP9NA>
    <xmx:EmkPa91UPhhA8UqQQ958bnllkeWUHXTmpbgi8XOMjEJ6cC7mEchGmw>
    <xmx:EmkPa3p0oCrx56szLAzIusESeXIUCOc2utAZCH_Pimpayhu0XL8tBai8>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 19:40:49 -0500 (EST)
Message-ID: <42588d7065133134d79be67b1f549c7470f490a7.camel@alistair23.me>
Subject: Re: [PATCH v1 2/9] tlshd: Require the serverAuth key purpose on
 server certificates
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 10:40:47 +1000
In-Reply-To: <20261201214249.296675-3-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-3-cel@kernel.org>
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
> tlshd_client_verify_peer() checks the server's certificate chain with
> gnutls_certificate_verify_peers3(), which passes GnuTLS the peer's
> hostname and nothing else. GnuTLS therefore does not check the
> extended key usage of the end-entity certificate, and a certificate
> issued only for TLS client authentication is accepted as a server
> certificate for a name it covers.
>=20
> Pass GNUTLS_KP_TLS_WWW_SERVER alongside the hostname. GnuTLS then
> rejects an end-entity certificate whose extended key usage extension
> omits serverAuth and anyPurpose. A certificate that carries no
> extended key usage extension is still accepted.
>=20
> Fixes: 26b539227f24 ("tlshd: Add client-side certificate
> verification")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/client.c | 14 ++++++++++++--
> =C2=A01 file changed, 12 insertions(+), 2 deletions(-)
>=20
> diff --git a/src/tlshd/client.c b/src/tlshd/client.c
> index b85b54c77269..eb4f9eacdda0 100644
> --- a/src/tlshd/client.c
> +++ b/src/tlshd/client.c
> @@ -368,6 +368,16 @@ tlshd_x509_retrieve_key_cb(gnutls_session_t
> session,
> =C2=A0static int tlshd_client_verify_peer(gnutls_session_t session,
> =C2=A0=09=09=09=09=C2=A0=C2=A0=C2=A0 struct tlshd_handshake_parms
> *parms)
> =C2=A0{
> +=09gnutls_typed_vdata_st data[2] =3D {
> +=09=09{
> +=09=09=09.type=09=3D GNUTLS_DT_KEY_PURPOSE_OID,
> +=09=09=09.data=09=3D (void *)GNUTLS_KP_TLS_WWW_SERVER,
> +=09=09},
> +=09=09{
> +=09=09=09.type=09=3D GNUTLS_DT_DNS_HOSTNAME,
> +=09=09=09.data=09=3D (void *)parms->peername,
> +=09=09},
> +=09};
> =C2=A0=09unsigned int status;
> =C2=A0=09int ret, dane;
> =C2=A0
> @@ -377,8 +387,8 @@ static int
> tlshd_client_verify_peer(gnutls_session_t session,
> =C2=A0=09if (dane > 0)
> =C2=A0=09=09return GNUTLS_E_SUCCESS;
> =C2=A0
> -=09ret =3D gnutls_certificate_verify_peers3(session, parms-
> >peername,
> -=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &status);
> +=09ret =3D gnutls_certificate_verify_peers(session, data,
> +=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 parms->peername ? 2 :
> 1, &status);
> =C2=A0=09if (ret !=3D GNUTLS_E_SUCCESS) {
> =C2=A0=09=09tlshd_log_gnutls_error(ret);
> =C2=A0=09=09return GNUTLS_E_CERTIFICATE_ERROR;
