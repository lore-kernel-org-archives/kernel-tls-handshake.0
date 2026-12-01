Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088458;
	b=4ftG/XvY2PZgz6RUWy8qKJzB0mO63BmkoRvkQHfHG1T4lpdpmwuHn1B6PnEbrlLAbuyS
	 Pt/+5xlHtXTfB80N3KW/NwfC4nnPeJDCUnGaWWI0PstsWCmiQNbT7nDB2yk/j/ffr6q8G
	 tNM6ZGC3cwi249MwEJ6vxqo84Y5kievZ60IObO4gUOg8h1MbWSOMqLYdD4HQ9DOlZrWb5
	 +q8waI4t+qP6xladgx+EO/a7hsCr8xMT9CpueTmMsDlWCM3CEE+1eZdQkb27G2EN6hcNc
	 JMGY1PXa+G00eXLeGURuenzSUtR6eu+0DvSFb+9fktYXrRlTmiKoxluD6bezpFA2j7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088458;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=g0gbtWWyVSzfj5/4xVbNBbNwGk5nIthdy9bidAdM7LU=;
	b=Rx+P8tltLxLbQwNgiH6XmvChAyPmaWG0c4gUA1DeuEqgq+sE7SDzpbpEFD1Gp+Kz88bu
	 DPgme04DXxntgenAgOejinRM1aqZP3tkihc+CiNuOneOJGC7KzGHe/v4RT/lo7Ok5ngtN
	 Q3X0f/qPDBVR6a/v2EKoYal9f4KNiJfk1vBSDSy/+fNdJsN1g28C70fsi8WrC4jwKxztw
	 +ux5lMlIjOYHD2m1rrPAfUG4XdLbet9WI3gL39vk0lFZH5nsvBeZqqHWtkJE9JVtygUlQ
	 QfWp2DGTLPob19vaEq64lg8BDwQXdxX/JoM0Q9pVqHj5wXXfFgX+D6wRO1XlUYkjaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b="Yhl5Vi4/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=uyg0Htea;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A1B606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 01:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=Yhl5Vi4/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=uyg0Htea
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 072137A048D
	for <kernel-tls-handshake@lists.linux.dev>; Mon, 30 Nov 2026 20:27:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 30 Nov 2026 20:27:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796088456; x=1796174856; bh=g0gbtWWyVSzfj5/4xVbNBbNwGk5nIthd
	y9bidAdM7LU=; b=Yhl5Vi4/ks+GGUkQN+wzzu9JYXDAjksfgFTbyGJnL/Ac2fWu
	cTBMGjlzZsIjoRTE4wG6ujggS0+DT4MplP5Rf4PVjl4Qe0mw6SaBhZw+bXj86Dcz
	vxU8beOPsOXV3K5ifpWo1SMZ+6GCIYiyADx0Fs3jPvyPIVC+nEqzKocsKDFXosOL
	XjXPbPtzkXbIoLRnJ/oxlUv14Z/VgOP2H/sYxwp5h4Zmqa8IlvDEqhGkn0E+w+bv
	AhBgO4nhT/NsBekItO+lZaYHNHIjYaF+rMtu1AR/Onjj8mBzrijfmSIDXFpORnVv
	2m86avHcnnxYh9Zs/mVAZ5h/4+dZwu/YztJ9ZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796088456; x=
	1796174856; bh=g0gbtWWyVSzfj5/4xVbNBbNwGk5nIthdy9bidAdM7LU=; b=u
	yg0HteaR9d+0VqKHs+PlzmP4mPvbOA61GVLK7U9AZRxHWxt64fjSuOLAcms5BpiH
	C+LrRZrvWT0QdQZZvJzQ3cV5e7s/JgZG0zgsFEtU+X1sZ+EQXnWu5y/lNYNEzKcU
	voQJxo9kei0T6PcG4Qss5aysaQtRPyne3E0tSU36x5GcZ1TgKcFUxvssebLBu8Dw
	t/CHdDFXeRBPRo31N28GJWbA0pB4hLQd4sY8boxlsbvNJq83JV0FzrBxvEWZ7+VO
	aDVS8u1D4MwF3E0cUr2wzbkJz+jmMk1Vg6soPRycucySAjDip/SoMC13s7SZNkAs
	PSVxkmMxIBiceHe3xZizg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796088456; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:YLDXLDJv/pNjrfiINHoHSHPecNQ6PsHFvOMOKxPowEnnjcq
	1ScoOIIioiN5KWLXeerMF8i1wxcItVuHV4OfKeUt1p1cnwGNjPMVdodWskJ9Ku/S
	4wNFRWnF5rWAdHKqSmgwylQByXZKmwChmGafunO4g+5VT5M6/q2+SO0utF1puc53
	jUgWHHQ74xbC2eGwXQV59jFrk3ISuPq6OswFtuqCPEAQLXKX7Vao2HCZlnd1WQVI
	DfpktMek+cVcDY96yyWxU4K51rtNruYmkYGVoZA0ouahZAo9J3BtTg/omn3C8+dw
	QkfxPyRBijUqe0Q5jmWx3barg36/SO5c1r+tweA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:928uMzwVkD/DwAGbhBzlNVVfxFidBNu+Oe4DI3+Ivuw=:g0gbtWWyVSzfj5/4xVbNBbNwGk5nIthdy9bidAdM7LU=;
X-ME-Sender: <xms:iCIOa8hIVXj534cz5bDsbva7qYEk7D0oaqL2zNpo7Dn6VQZO65Z1BA>
    <xme:iCIOa8BtQseexpzJZiiEhsL-O1Xle0ahD10YuexRnh_xDOO0YffGX3Z3i3MBpXdd1
    zbMAZgMRws1eFcN3fWnecdmraDTE5aBAiykx0RJ2S8uE0AePm9DQnaK>
X-ME-Received: <xmr:iCIOa5FIzaA3JeOmUd16MlrrmPJlTfVowH8o0IpiWgVPBw-LMJ8FjjRlb-LQE6aL5QPAzV6SAMht3EHwoAj_i02hcAc>
X-ME-Proxy-Cause: dmFkZTESjIzVpWLC79JPKCR4JRRwS29aBxpmFt/fXwjczQAgRYcSlQdHucGJp1ih71QNUQ
    wpTgS/HNx0hPOMznhI5P4kmBPcxDe0ewfBVJ8AF8f+pHR8wvr35jCKN8qxfwoGgmd95o7i
    1IPHB1Pvj1onDuyAyqVxqPXofTs+LqH7Sfrb3rc3AYSOCUsSzMYq1JfWafFrGJAL+/mXqR
    a6/oljqQ1Wfhu9fX5xay96UnH38xG642EK638udjQ1FAb5MYn+7/8zreAus2RBfkUgbSCE
    WK/XazPVWhQtg5oOpIQAur7rOw8sPnkILJqAYmO0sRP5lDW28/JNhaeezCBN1NpFXJN+cT
    q4xz1BjexGWGe+q0UMsdDT1wBlVkf8A8SCydgGUyzGJWJJu+8Zw400CwCV7Q3ZUUuLStaH
    jiMdokPFNWN2GxUUF+F9KDnryKSandVdu0ZTF0MkPcrR+ciT+W64BRfT/EpPeDUiabN+lg
    YPk4xksAtzMDhzNHDwgsuSMGaNupMEtOCF/IxMrwGe87Lfa4RAnMKz3TwdYnU4QdJsYyd1
    vLhSJzwLxkaGftZrB/pmjWWBROmG6SHaZaKGzeu9KyeYh/n8XuZ2rDjgPJGaFqE9NBPHXF
    iVKvfDwe97qj1E9se4EB9CwA/6z+2yCsQdNxeZ8fR+ecuZC4iZKHdyLgB9Xg
X-ME-Proxy: <xmx:iCIOa8I5ZmP7hDS7CRDIjA6MNQZkPFvLr29xRsKw3S8Lt-HryZvOVw>
    <xmx:iCIOa1kZhFK_jhOwz6ewiahEL72SCuge91BFtXeqIfpJJIu378GsFA>
    <xmx:iCIOa8QOp6sodOo2mKibd5TtR5yX_VMKGmIkeCPQ1-0BsFSveMmS5Q>
    <xmx:iCIOa_J0AEpVsKCtfP8gg0_1zQT9NUx2jth3UofKi9e7C1-vrOHqdw>
    <xmx:iCIOa6akmXVg62MV3XXVkJXVuofL9zAR_68Vi7exEjlKMZ43ruULw_3R>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 20:27:34 -0500 (EST)
Message-ID: <d3bae2f2f80c7ea61f89f9d1fb6d0219a019b624.camel@alistair23.me>
Subject: Re: [PATCH] tlshd: allow kernels without TLS_TX_MAX_PAYLOAD_LEN
From: Alistair <alistair@alistair23.me>
To: martin.nvme.dev@gmail.com, kernel-tls-handshake@lists.linux.dev
Cc: Chuck Lever <cel@kernel.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>
Date: Tue, 01 Dec 2026 11:27:32 +1000
In-Reply-To: <20261130-tx-payload-len-fallback-v1-1-b52dcfb18f15@gmail.com>
References: <20261130-tx-payload-len-fallback-v1-1-b52dcfb18f15@gmail.com>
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

On Mon, 2026-11-30 at 06:32 -0500, Martin Belanger via B4 Relay wrote:
> From: Martin Belanger <martin.belanger@dell.com>
>=20
> configure detects TLS_TX_MAX_PAYLOAD_LEN in the installed kernel
> headers. A kernel older than 6.19 rejects the option with
> ENOPROTOOPT, and tlshd then fails every handshake. Distributions
> often ship newer headers than the running kernel.

Do they? Doesn't that break lots of things?

What distros do that?

>=20
> Ignore ENOPROTOOPT when the peer did not negotiate a record size
> limit below 2^14 bytes. The kernel then sends records of at most
> 2^14 bytes, which the peer accepts. If the peer asked for smaller
> records, the error stays fatal.
>=20
> Fixes: c1610edc2f08 ("tlshd: support setting the record size limit")
> Link: https://github.com/linux-nfs/ktls-utils/issues/63
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> Tested in a VM with nvme-tcp TLS to a loopback nvmet target, tlshd
> built against 7.x kernel headers:
> - 6.18.63: without the patch, the handshake fails ("setsockopt
> =C2=A0 (TLS_TX_MAX_PAYLOAD_LEN): Protocol not available"). With the patch=
,
> =C2=A0 the connect succeeds.
> - 7.3.4: with the patch, the option is set and the connect succeeds.
> Not tested: a peer that negotiates a smaller record_size_limit on an
> old kernel. That case still fails, as intended.
> ---
> =C2=A0src/tlshd/ktls.c | 16 ++++++++++++++--
> =C2=A01 file changed, 14 insertions(+), 2 deletions(-)
>=20
> diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
> index 07651bc..2251753 100644
> --- a/src/tlshd/ktls.c
> +++ b/src/tlshd/ktls.c
> @@ -348,18 +348,30 @@ static bool
> tlshd_set_chacha20_poly1305_info(gnutls_session_t session, int sock,
> =C2=A0#endif
> =C2=A0
> =C2=A0#if defined(HAVE_GNUTLS_RECORD_GET_MAX_SEND_SIZE) &&
> defined(HAVE_TLS_TX_MAX_PAYLOAD_LEN)
> +/* RFC 8446, Section 5.1: largest TLSPlaintext.fragment */
> +#define TLSHD_MAX_PLAINTEXT=0916384
> +
> =C2=A0static int tlshd_set_record_size(gnutls_session_t session)
> =C2=A0{
> -=09uint16_t max_send_size;
> +=09size_t limit =3D gnutls_record_get_max_send_size(session);
> +=09uint16_t max_send_size =3D limit;
> =C2=A0=09int ret;
> =C2=A0
> -=09max_send_size =3D gnutls_record_get_max_send_size(session);
> =C2=A0=09/* For TLS 1.3 kernel expects us to account for the
> ContentType */
> =C2=A0=09if (gnutls_protocol_get_version(session) =3D=3D GNUTLS_TLS1_3)
> =C2=A0=09=09max_send_size -=3D 1;
> =C2=A0
> =C2=A0=09ret =3D setsockopt(gnutls_transport_get_int(session), SOL_TLS,
> =C2=A0=09=09=09 TLS_TX_MAX_PAYLOAD_LEN, &max_send_size,
> sizeof(max_send_size));
> +=09if (ret < 0 && errno =3D=3D ENOPROTOOPT && limit >=3D
> TLSHD_MAX_PLAINTEXT) {
> +=09=09/*
> +=09=09 * The kernel predates TLS_TX_MAX_PAYLOAD_LEN. It
> sends
> +=09=09 * records of up to 2^14 bytes, which the peer
> accepts
> +=09=09 * because it did not ask for a smaller record size
> limit.
> +=09=09 */
> +=09=09tlshd_log_debug("kernel does not support
> TLS_TX_MAX_PAYLOAD_LEN");
> +=09=09return 0;
> +=09}
> =C2=A0=09if (ret < 0)
> =C2=A0=09=09tlshd_log_perror("setsockopt
> (TLS_TX_MAX_PAYLOAD_LEN)");
> =C2=A0
>=20
> ---
> base-commit: e957590189ea88663dee97348dd42a5dceb4a6ef
> change-id: 20261130-tx-payload-len-fallback-190b51565c57
>=20
> Best regards,
> --=C2=A0=20
> Martin Belanger <martin.nvme.dev@gmail.com>
>=20
>=20
