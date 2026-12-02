Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173163;
	b=UAYlHgP3bVxKCVkeK5ai9qV80skLxGPi4c0tIiFhh2D9X3+i0dBIqrFJVXejdT5jhMhl
	 5YF+zOe3Mn3Ut3/u0ycoZ5ItL0xYLmCpRdiiM+YHZI2C9wUIG6jNpFEp4F8P8hcizJMhU
	 fOntyexbB2cTYdqwYczaq28B9oi22u2LLAhJWrjc/xqAGTy/DH0gI4pON+S8d1MUpIGB5
	 s+8tpKIYiaK4X+FpnkMtTmzL4fZpw5s063KuaQQApWucN2esY6zwYwKSyn6o3ay0pZ/qK
	 Pq6DIp55hgnpNw9XBWSQAmP660iKuhK0iF/ekoI4o3K9tsgSTvWWG7QTHDbkLvyxQmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173163;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+sNDoLyFVWiWUGcA1fTaCEl2BKIucf2hAnG5g4fzPD8=;
	b=nK8M3vB6B5j8ZGDQrBiGqFRIFk3glgpux9OUcb85xDG8OmGuexRiPEwaUOscwmFCX3ev
	 8w6X6ynA6AOspsy0Kbb5RQB1E0RZCjMxB5g7C6fEV9qnGOkfioNWEAYSc2dWeT6VBJuL9
	 nqL5I/cufv6eHZ18Ek1jKMd8IaFsjCdcrHObCyDvQ1DuGc0fAna5hNNGdhwxFqzO9RjIs
	 HsOejgi/ko+7PQOehJYp7BEFHK0k0VlQTcxlkdpe310GoN4svUQ4uO0XuVpApAhObEqnz
	 5e//Bdn5Y6X6CWDfR9xb4NvajSuU3X9luYCilXSDpOKcyBCcRP55W8kkcpTfhwbVQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=Fe6yjr8Y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Vzfvl64D;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352A7606A322
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 00:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=Fe6yjr8Y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Vzfvl64D
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 5027B1D000DE
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 19:59:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 19:59:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796173162;
	 x=1796259562; bh=+sNDoLyFVWiWUGcA1fTaCEl2BKIucf2hAnG5g4fzPD8=; b=
	Fe6yjr8YEaILSW39jeXGOBh8MANoru+AhnT5oX19Q9Z3b+rIu+N1JMpscSzhyq32
	gpJOZmabFQ/wbXds0NVHtph+3A2zGs4gJ37MocnILHMO1g9ncMh0DxWBlRPNrn/j
	nmzhIRdRggh/bOvdGiKXLZKyOjLPBpANPf8ZZwznPa1OIxyQ8Q1kNdGk7UIRGBK4
	PenOc5iOtmoFcI/WKtDqQAVuor5me6LLuVbPwQnlmGA3Akts5B+ynhp+au0MA0Z3
	OX93Dt/rVzGIuYYuUePeYruqPymXsfXgg55e4bTkbfrjUfxrIvO4uIvHEJPpq9lm
	e8S+uputhZPYtTCAnzhmxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796173162; x=1796259562; bh=+
	sNDoLyFVWiWUGcA1fTaCEl2BKIucf2hAnG5g4fzPD8=; b=Vzfvl64Dqup5OYcYp
	jqhUOIeqF73DdHAe2WjmBMsan44U6Y0an/W7gS/rp0zQ+MqiFh6XFjCm75i7DE+Q
	OjKa/LsINZGc4U6BxMJfcsiC06hztIOMJnuphmEQ4U3x1iPZiz8EDZ4TbPQ+RRMt
	ep9z+RLxZGAfetvfhpr1Eq79KdrTA2ojplEukcGoC0wv2XSjqP48Ou+po/KeuERV
	TJ085P57KlRPLZusvY6951br3nA6NQWo3ZOCHKhqmGTj63nokqMjAduIDqholDyL
	tnJX0x8w05WbGJn/LpRbU4dicuMGoAeMhTzP2sqpI8z7K+wmepB/z7dBjJFzUp6o
	t7x9w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796173162; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:mvqtmzWQBij+jCTc1GLm0el6u/jaVDZdSv11BX7xZ8GeVTN
	bJpyy5Wdfy6+S9s2o+Ta9JIIf6ktxC3m0lMw54dV5Q7oiWmDedXGdGVpX6t6u+JZ
	NEIy5lOJRX/hOkYUyNCN3P4OxIO/OTiiSK1CaIMQKcFC0DbxVYtCkkYam1t4Zwp7
	oRBzHWUy2C9ktj+aerPuX0hAspICCBWm3eUohseNpCX7jPrWQT2HCY6jgNByzbqb
	8A+PUAv1B+73K3LWfMSx5lyr3+VQIyOxA4cCRVxZAkUifaj6PTiY5wufWzwbCUv9
	+GHdJJxzQ/1nbutcyNP1r5jwxx9qCLR5REp6Rvw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:nD4O7zaLPTh8Z/s/gGB1GPPeeoxlEbEebk3iorljADU=:+sNDoLyFVWiWUGcA1fTaCEl2BKIucf2hAnG5g4fzPD8=;
X-ME-Sender: <xms:aW0PawCKsf_sdISAqWRKkeAu6Gt50V1xZvyaj-t7gGysWsJAUe5kQw>
    <xme:aW0Pa4hhJ3GBVjq-so7rOxP-4R4IGZ0yGhTVR_50qLd1Vl05RwJoPDbnL9QN4Hw1K
    zXco4TVpu2UiYKVil9XzZxCLcL-F9ioRq8rsFh0IhJ7SAEfbLciMyBx6g>
X-ME-Received: <xmr:aW0PaxOtDZ1RyjQhT-Fn7dC3T8Ovw2y4tUOEgokviVqBjETAKpS1hZhxGkUmZ4UgzXj8HejVjz7K5Q6tKKoR_wzGkxs>
X-ME-Proxy-Cause: dmFkZTFTim22c790v+1LsW3dTUvbNy7f8pGf9ZD6R6vkY5atuTIeh5iBKaTn1Fy9bdqnpS
    0/sMEp07xFKaHYi+AcAZ+pZ1bjor1RP8BNmFH0ch2fHXr/uYF+KlhP8gINE5tSYjMJ78cw
    H++lt4KbkpqPJI65yeoZ5qvwWsNBXmg6kMfgY/s/49nn0Q3DxOT1TSrbN8A3Yf8sZ1FLqQ
    6yneRR72dk3fBZVOfXSYXKPGHnZ0Jcs9zbab3DeWyb+GWZtu868hITiXInEE75EoenxIyw
    AbljpnWe50V5/6iL5PGzN/StbO4MHq1eCyS4zDwmw3K072aeRdTU9jsxVMKuDxVJjjaQjF
    9u6HzDv255bJ574rNAq/FqImQlGCMprlXxMoDsZ/o8YpRgHhFXqOJmnJmaOzumeHCcBUCh
    PgFMFdzIFeBWT4ro8wB0vw7KAzYNvs1bqntVcosW6JVQUNARdRhdCQbM2Lg9TPzQHcXF7c
    eRxCHiDjq1rrU+u5ldqPkcqAbljeNz/34XMYycIa2i/vM+rvUwtded5mRYaDeQ6VqDk6vm
    AoNyeu2hICudZrkXsenZxXijsnWmDTpHGgq1wHwXlg0z4kIyFmu0ZHwzJ9c9yMaf+5TEOm
    f+vfc3dZLzURcFV6/nwkxaTbNNJx2WQSy1vDMRUDVE80AInKUgIg7uc+2iSw
X-ME-Proxy: <xmx:aW0Pax4MsFe-xEbROYa5ZihJO_LZGGjzTJd-lrCO5EeTdhzIjn6GZA>
    <xmx:aW0Pa32aRppXWOcN28E99Lb8pyTwZGWXfPNa35Oan0b8v7X3S_UQVQ>
    <xmx:aW0Pa6YAsI34XJ9vb-u6CMurwnebMqtlR7nTp-qobO4p0o5hyfXEXQ>
    <xmx:aW0Pa3AdIt0B6HVVY1vlE9lnc4LSCARDFTmZsPwQZ5U-CSWbgmYXkQ>
    <xmx:am0Pa40CK9uGxP2e-1bGVGU7jXEr_wmTAWpst2xhJ84pGMHHzDm39Nak>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 19:59:20 -0500 (EST)
Message-ID: <6277253ee2c82599edc21eda6a932bb6909cffbb.camel@alistair23.me>
Subject: Re: [PATCH v1 6/9] tlshd: Fix the direction of the certificate
 validity filters
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 10:59:18 +1000
In-Reply-To: <20261201214249.296675-7-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-7-cel@kernel.org>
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
> tls-session-tags(7) documents that an x509.tbs.validity.notBefore
> filter matches when the certificate's activation time is equal to or
> later than the threshold, and that an x509.tbs.validity.notAfter
> filter matches when the expiration time is equal to or earlier than
> the threshold. Both match functions compare in the opposite
> direction. A notBefore filter written to admit only certificates
> issued after a CA key rotation instead admits only those issued
> before it, and a notAfter filter meant to admit short-lived
> certificates admits only long-lived ones.
>=20
> Reverse both comparisons to match the documented behavior.
>=20
> Fixes: f11519ab4a45 ("tlshd: Match ingress certificates with defined
> TLS session tags")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/tags.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/src/tlshd/tags.c b/src/tlshd/tags.c
> index 0491ca62b0d7..cd0004fce4f8 100644
> --- a/src/tlshd/tags.c
> +++ b/src/tlshd/tags.c
> @@ -1559,7 +1559,7 @@
> tlshd_tags_filter_type_match_x509_tbs_validity_notbefore(struct
> tlshd_tags_filte
> =C2=A0=09=09goto deinit;
> =C2=A0=09}
> =C2=A0
> -=09res =3D (filter->fi_time >=3D activation_time);
> +=09res =3D (activation_time >=3D filter->fi_time);
> =C2=A0
> =C2=A0=09tlshd_log_debug("Filter '%s' %s validity.notBefore '%s'",
> =C2=A0=09=09=09filter->fi_name,
> @@ -1595,7 +1595,7 @@
> tlshd_tags_filter_type_match_x509_tbs_validity_notafter(struct
> tlshd_tags_filter
> =C2=A0=09=09goto deinit;
> =C2=A0=09}
> =C2=A0
> -=09res =3D (filter->fi_time <=3D expiration_time);
> +=09res =3D (expiration_time <=3D filter->fi_time);
> =C2=A0
> =C2=A0=09tlshd_log_debug("Filter '%s' %s validity.notAfter '%s'",
> =C2=A0=09=09=09filter->fi_name,
