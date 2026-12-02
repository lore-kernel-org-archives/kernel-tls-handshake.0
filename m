Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172178;
	b=pmVSUB3guYsVLW4zzSaUOU4fBohHVAlEQicsueudhI1XZ7TO1CkZ6DUUmj6tw2U0eDv8
	 ogvAICEOa49w2YcJRRBx4NCkENbviIXzb5KN/bZvswMg/E7L1LU2+m6xlkCLvNUgwlq/g
	 0SXg3sljf1iWzwB4bztp3n2AD+IBepJUEIX9k9zgP1gLT8Pf2Fpu0wWfSeb/DZgOXvVF4
	 dMuMviiHn4Gc55pu0gUeVG/huPqgH4FHPecyUaZEkUBXoBMYuWSnTRiZXXl8vFamk0rbo
	 /FhsT2E9dXzgFzUtkP/YtGG0WKczdNIwqhYVG0wxQcNzTi1jvHcZSx1Q3nopu1bEPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172178;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0X47vT9TL5VrdgjTvHFcvISkMDIpr/aCBJW8r3Jamjw=;
	b=ou/Z9RG47fOz+S/9QT8npePS/+NDkF8t8m707PIbE4AdKapKQsuAW0QDyCJ0Su22nhT+
	 BYXF0Mxg5VXDSqb1qw1oupQrGV5CUTbFxfW52GkxK9HSJHAtIue5Buc08srZx2dSozMdZ
	 b0z4NBeeiJ+Kgg/gQjDgGy+X8eR14Cc3QxOC47ZlJ+MpyI5aeqMW4dC+kyfUaqbHURbxi
	 eT8fLjp5bUBvAw+ergK4IS30LPOmvoA/DGk4rEk2cBDfy92GODSO258H69d85oLLB/0Aw
	 fzOu3UYSA6Lr7JqsiOewHXHe2inE1PeR1V//atS5elo8OrS7xw+u2fbZN9tnPa7o4lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=JQ7eO3Q1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MVyxuqM5;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9113E606A329
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 00:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9113E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=JQ7eO3Q1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MVyxuqM5
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DBD807A005F
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 19:42:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 19:42:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796172176;
	 x=1796258576; bh=0X47vT9TL5VrdgjTvHFcvISkMDIpr/aCBJW8r3Jamjw=; b=
	JQ7eO3Q1zUNEnCsTBG6FjWhMbBlOkS/I6jSGDUBdfAgQR/yB/WCGEBSnNNvQo+Kz
	/NylIhtSWsvwt4xy1TQ/pQ1RD0vH8EqCamHdwsN8a3UiGkoz+ltxWSdgyTHR1ZDc
	6E1d/ZSONW6513XZoEN+Y2yMaSL8XR/WKQKABDfRE2QRhHRudKRQW6ZBSYTyvOE4
	NtvRFdQvXFkxN4oLkAXAy6f2jOKozrAHAnRH1EZlPrDWpAfBQRDQy6rjSqfErfVV
	lDOoVF9Wd9LicK2AnIHszwcmtfUqXvcLohfPHozmzwcAvRI2U152H2t+WuzWIDTU
	irfsHhm7pPuM2FvIzI/aBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796172176; x=1796258576; bh=0
	X47vT9TL5VrdgjTvHFcvISkMDIpr/aCBJW8r3Jamjw=; b=MVyxuqM52GQ0rfczI
	LcLWJ19m7fVwBRJhh3EplrSrJbY8fmNXz0K4DQ6NGO7y2IReOpRRvKCJrWq6af2Q
	mMqHVd58vNWxR/zhrmzI/MLSlirePdnyDPAol+2sTgnGn1ru0e0xtpfzCmAO883g
	cNS1M1z/QCzL4FE5no2E1PynLm9FIsBnrRDB3R0hgKeymqH7+J0gPy/5tRdA0yMC
	szx8UlrTN5Cr26H9ZHE0bOukssX28CKX20hQ1v84j2E/SxNWOsF8TXQ/EamjKIHm
	ezWJcAwcBCD6wp2Oe1HTPMChSIQS+aMa+1grRrGcVHy145I5rhD+R0hkwHjD7Oxl
	rVgeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796172176; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:k7twrqYEQzsJJ83GqiktP3YPKlujyyLnNVYmB6OQrfsqQ5M
	qPkWG1x/9rw02hlf37j9AM3Z1sAQYEFEdrgCCzFvcvWjfx5q3dTuOtZV7B8p7lB2
	eukCcCIpheEp/tPbw8wPTTKNkFUVBC4tpW6Iy7C2Qgek80zcb1vVUaabR9CW8u+P
	EKbGI0CSBZkqCxVzy3JEsIIwYkv6ew61FGe9bs46AyCY64g8kOI9ukO/fiZKccil
	yzAM6z3awgp2DN0Ylw0+772MEbnholVyUkbuHvFUoRPXI+SFS8WvnHa3noauatkf
	HW5Rr2X7xdecWt6hEAd0vOOn3ARg1GTVXX3BKxA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:yZ14YkLbqKawF3FBG3wEnja6VmzYjdyNC1VploBF2Kc=:0X47vT9TL5VrdgjTvHFcvISkMDIpr/aCBJW8r3Jamjw=;
X-ME-Sender: <xms:kGkPa4bLkTX5yaMf05Tw4DuRc6WTq8J7yavqzof_diRGgxn5WSR3kg>
    <xme:kGkPa5arCXh8bvdXenrwGZf0vbYkjDWrzk-6Qf3WZD0y-RH3GawsMi0pNvQ2T5eY6
    pC59N82vVFqStIPFAEHmNOWJT9D4Ki9NBuKcL2j1gmUdTY8OI_AIVll>
X-ME-Received: <xmr:kGkPawnJ10Ku0u-0kDYwOS7eUDMBJse7594zn-dbPMs-gSN0KYrn2pSi7YEzYfHAcHL7tT9QNv1q2cuYereqsdykfy0>
X-ME-Proxy-Cause: dmFkZTEhi2NOdw9ulzko5Fqs7ww1OHeXa83onXjWuvsZNkgn8n76yoU3U9tqVPG369WvzN
    Wph9qdXSt/LzdicemeIJyRjSFUsFQmbtSVS7+QCW/g3VYMnQXn2tuaO6q9nnXHxYT/H+iq
    MYC9wSgQFv7Vzn8ikAO8ggBvCOz8p9isTNo6e2t/rvEmLIlNG9rfHs57ZdyZ2slHrg22Tt
    IaEaPeDbIFShVd93dS1kWwkfb9OY+1Kp2F9O0JK9b+m9Npc1wVjIywM5DNR0KLe/Hzg4Vc
    ZFRbU0otoL9UCMQKV5WjeXytUX8Yj19oBv4aK0hNS09emMcAw3T32QWp7YTkLfkII7dqn0
    WAPnP0KteUPnV76QE311XNZN9qoP2Ng2vNYXLlZWIbjgm3BygwWvIjFiPdPlLbGkAaHGkA
    aYixCcQrrR2OT5SQ6LoobPk2QrIUdiBjtaheVS/dNgxhCqMb7m6pDieMcybaIHB1J9ipzy
    vc8Wh3QywtE6YynhwZEmCwVTdLWbsFuBg8zYPWIK6ZyS+vWvWOWbQRJaXb87wThRbvTR9h
    RNv3vBIb5VzIikbCq22sEs5++Ut2jjgt4YIV2hJ0QxIF2voBs2Ojqualabn/5RKEIpyd/M
    SuHDDsaNurRd5pva/v5CcjWaCD+Ovxlbx3kte6rHiac5Vw78fIC58OkyHAhw
X-ME-Proxy: <xmx:kGkPa9z3pJ6UOLRFFia0R24XO5hW0we0ndLE2H7qOmsv-VLSHiYt8Q>
    <xmx:kGkPa2Oug_MotLZM7hInpRP_6SL1bo6kuWNp8Ef444Uo3D912tyfxQ>
    <xmx:kGkPa5QdmjidJaHg4Vb383T-szwU0xwlhnz2tcnpgyrvN4rP2IA54Q>
    <xmx:kGkPa8ZCNgi2R8xM3xz_GjKGQbgOB26bqsyn-tYGSGIkVRl2_WjXHw>
    <xmx:kGkPa-OK2o9GtOyIEmX8Wy8NHFphyPSBksxa-sdO_rSxlnITiXesr87Z>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 19:42:55 -0500 (EST)
Message-ID: <d22450b20a357bb81522926cccb8a1439176e7df.camel@alistair23.me>
Subject: Re: [PATCH v1 3/9] tlshd: Fail the handshake when a configured
 trust store is missing
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 10:42:53 +1000
In-Reply-To: <20261201214249.296675-4-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-4-cel@kernel.org>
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
> tlshd_config_get_truststore() returns false when the configured
> x509.truststore file does not exist, which is the same result it
> returns when the option is unset. Both callers then load the system
> trust store in its place. On the server side, a typo in the path or
> a file removed after configuration turns client authentication over
> to every public CA, and the only sign is a debug-level message.
> tlshd_config_get_crl() treats a missing x509.crl file the same way,
> so revocation checking stops without notice.
>=20
> Drop the access() checks so both functions return the configured
> pathname whether or not the file exists. GnuTLS then fails to load
> the missing file, and the handshake fails. Log that failure on the
> server side, as the client side already does. An unset option still
> selects the system trust store.
>=20
> Fixes: ad57063880e1 ("config: supply meaningful error for non-
> existing pathnames")
> Fixes: 88a93dc33f41 ("tlshd: Add server-side CRL checking")
> Fixes: 9ab34c1b1054 ("Add client-side CRL checking")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/config.c | 10 ----------
> =C2=A0src/tlshd/server.c |=C2=A0 4 +++-
> =C2=A02 files changed, 3 insertions(+), 11 deletions(-)
>=20
> diff --git a/src/tlshd/config.c b/src/tlshd/config.c
> index b1fdd0c0e1b2..e62830daec63 100644
> --- a/src/tlshd/config.c
> +++ b/src/tlshd/config.c
> @@ -465,11 +465,6 @@ bool tlshd_config_get_truststore(int peer_type,
> char **bundle)
> =C2=A0=09=09=09=09=09 "x509.truststore", NULL);
> =C2=A0=09if (!pathname)
> =C2=A0=09=09return false;
> -=09if (access(pathname, F_OK)) {
> -=09=09tlshd_log_debug("tlshd cannot access \"%s\"",
> pathname);
> -=09=09g_free(pathname);
> -=09=09return false;
> -=09}
> =C2=A0
> =C2=A0=09*bundle =3D strdup(pathname);
> =C2=A0=09g_free(pathname);
> @@ -502,11 +497,6 @@ bool tlshd_config_get_crl(int peer_type, char
> **result)
> =C2=A0=09=09=09=09=09 "x509.crl", NULL);
> =C2=A0=09if (!pathname)
> =C2=A0=09=09return false;
> -=09if (access(pathname, F_OK)) {
> -=09=09tlshd_log_debug("tlshd cannot access \"%s\"",
> pathname);
> -=09=09g_free(pathname);
> -=09=09return false;
> -=09}
> =C2=A0
> =C2=A0=09*result =3D strdup(pathname);
> =C2=A0=09g_free(pathname);
> diff --git a/src/tlshd/server.c b/src/tlshd/server.c
> index 4cb97b03c4a1..341b047cc894 100644
> --- a/src/tlshd/server.c
> +++ b/src/tlshd/server.c
> @@ -294,8 +294,10 @@ static int
> tlshd_server_get_truststore(gnutls_certificate_credentials_t cred)
> =C2=A0=09=09free(pathname);
> =C2=A0=09} else
> =C2=A0=09=09ret =3D
> gnutls_certificate_set_x509_system_trust(cred);
> -=09if (ret < 0)
> +=09if (ret < 0) {
> +=09=09tlshd_log_gnutls_error(ret);
> =C2=A0=09=09return ret;
> +=09}
> =C2=A0=09tlshd_log_debug("System trust: Loaded %d certificate(s).",
> ret);
> =C2=A0
> =C2=A0=09if (tlshd_config_get_crl(PEER_TYPE_SERVER, &pathname)) {
