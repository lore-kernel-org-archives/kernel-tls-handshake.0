Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173360;
	b=obLEOsgNpyftwia6TK22BwT/DA8CpJ1tqPF22KYRXsI5dg2aK6ZfKW8LF9k/YqLuBJwi
	 UMrdn1R+tbpvu/PyU/k4CKSrRH7asrpnjNwWacC2T5KYuwoMpAosaxrx1NFAa7clG999o
	 6Zr0sSrG92MtpwgPyAgoxJxlzzJKvUWqR+MxI6EOm9vfTObmRvy06gKDbZLGAhra1wk3P
	 a2/GkAOdQOgb1AC5eKfnwRBa/uBXVfpdVv+C+6k9chJXWWZLB2+Klis5mOT+F+/am/7cO
	 Vk42J2QlY3GYyGMSLQqbAL5+x1/u4n8P/ppHKsMrsWm2lLdpkhKXRVEPsNkeXbKW8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173360;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=2lS4ftziRwimKWJy7Gt47ZJBSRlL+FBy7Mm3ARaUd/E=;
	b=DVdi2MSxTFBbh66vP/06xV4iuDViJzro3Ks4f2SwvYz4Xzr57pXJvOjfe9V4Q01vRx20
	 F79hR5OS3sGt4zwRUmmCCEJ/oZOdlITotfPh050xn78krLb3+5e7LmFWjKgfUPcP9wkW0
	 D5gL0eVnsP5Yymu0dihHwHHTPQZB7jaWUEnYH59mnEcH2ezc08tKEUDhWaY7Fkwl3d8/k
	 oEMX685/o6HdkzxAtbGQo8nn3uk0ZiGrEu+74KQXmepU4D6iZO7835nEg+lSExlLuAtXo
	 dOv6OBR44+YezV0yzL9CQkeTBX2Aa++0Ur3/XDGEfwlUP777sBr4Xge+CbMI1DdOXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=Yv3zWySq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HNXvAJPk;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552CC606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 01:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=Yv3zWySq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=HNXvAJPk
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 976DA7A009F
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 20:02:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Tue, 01 Dec 2026 20:02:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796173359;
	 x=1796259759; bh=2lS4ftziRwimKWJy7Gt47ZJBSRlL+FBy7Mm3ARaUd/E=; b=
	Yv3zWySqW1iTsFGBKL4sJ+REH5IkxM0KV21NQdk5u3zTIbMv81OUq4GZ/U82D7CM
	O8uDKu2h0RrTeij9TYArKxKTJ56GwkbHA7aB+2q6TJvnBfwY92bBeY8RBf5fayNt
	tPV01myMFOt+BXm/C5AQKKHbhIeIa/znSeobI2ughxpQU/9Oi+hzHXu/aPppd8oO
	isMYfDbUq1QUMyz8XmnAryBilwqlXwS5OxW+vqWyQ2IQIGKVhBsXngBUszfuPoV4
	Jd20pE9bPRzaN0cMKgUjuCd9fMmZ437mpCBiaec9xIfEUFAc2tPiCH68ZTYgdNGj
	8HyxAeDb0jQDp8PfpmS+cA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796173359; x=1796259759; bh=2
	lS4ftziRwimKWJy7Gt47ZJBSRlL+FBy7Mm3ARaUd/E=; b=HNXvAJPkZK2vu8Qrp
	eiYoj65VqprtrT9nrDXrOyxNVF/3PrsQceoJ/1xYiZKgOeT/jhdDGw50WYKZpZsp
	wTa8082IrwWdORoDdn7mmEZg/dOyOIzLxP5XoRsxpXSTQCtN/5i1D9eN74dz7pQ4
	MBtLX1OiW0Aru5pu7LcBwZtuBzjwygrwfyRYC4kq8tVPjIR14SKQMETCo+bcq92e
	V/3JD1MerddxLSMHCFVMD6Yq+NFn9zT31nByQ9Qt2KOiFmisI0QYsjcJVOhLJBEz
	zzT8saqF+jjwvR8M8Dgj0S0NgAQesqixiUcpsiSwJRxzDQGaYTiaifQ5XBdwMDH2
	7vJYA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796173359; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:biq0aay8Jr6J3t89ogWmPbSlLrAIeQvPWPxml6yH804bUti
	OtPK6azv/qKF3ptPxNddZXirPae4GNi1nb8+S+rwzDyIHwOxj2rIr+rQq+sZ5zio
	eHpgqId59SQnn/HDJ1W0Ez8V32TSd7KczMU9/Ie2mmu2QuOjJiIRbdNjvC+3rCKF
	gdlqFfZu10BuJ5o5TF3GfNP1d19FOnz1O6ZKbIdqSYbYmvpWCpW32byJrjXrxLkw
	TaHWOrFF0EKIPphpi2gWGatG0W0zZlWPjNUJyAOLDA2CxO4eghBg2iwS/zTb8sM/
	16Vs2vBmC8p+q3/DxLZh5viC7GslpHTMbM4Y3qg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:cZbMuoGRDf35B8kdFi4JVenB/6MFjRIHf7ZHv41Wk1g=:2lS4ftziRwimKWJy7Gt47ZJBSRlL+FBy7Mm3ARaUd/E=;
X-ME-Sender: <xms:L24PazC7jGltopfLxxk2Xjnj7aBRBDsRCtY9kXNLufb5L_rud19PKA>
    <xme:L24Pa_hy7GmvnuZpeOxzPM_RzIXhYRsuD2FwK5cJoxA2AkSQBzqpcDxyTSM2y9e1b
    Vjax_hPvy3lC42nnntTIGg4u9Jm4UrfXcUdDD6Ur2e8IdNTvy4qy8uN>
X-ME-Received: <xmr:L24Pa8O54MmAto9mu2fc3n3OmTELN3USs7X2VgZUr76KwSqtrdixUlfLzv-3LXZ5dxFs-OJLAJRRzMoQAcxRl1gXa1Y>
X-ME-Proxy-Cause: dmFkZTF2YF6ZIicmdNNlCFBm25bF8K0U3h6bWh3azFLScxsTSd2BUiAIQ7eD18DdnFdq+I
    sda7WoYyBxw0QcC561TxsXA5aAtAtZZARbNVZ2YRFYqJjfpdsAUu6hUcUIrjm8GTZreGNp
    LjaVgATUqD40t40kbLqXWwy2+wEKdGKFgK/+M5SSWNt/Cux5awPJPdrMTb6yyWRocUK7HO
    9CGVFN00bN9rxDGA9gTSeDG5I8bu38mabrqT0badglHkSi5O6KxiqS4j/oz62sRyuERjGX
    fiNHtCffLuE9RkavFdU0rxulavjCUEycnn9mpMpPpe9tlequJGH3KWbwv1q82Ws0MOaNEa
    HjUb/DVBR9og0BaI+iGQ5LXw5ErgRBeRGrnh7iiJGu29ptSmSG5zbXvyNOhZzSu/zXCZE/
    qFCgruAad7EGwt8Pq29Ku7NJzB86UZJr4zr7xRBRp6xoiLjeR6rIiu3v5PgYawviw09Euv
    HMGrUyOOsvhYwKs18uoMYPl2q+232uQYmuHzeWh1g5QhQ6IXyWCG3lQ+B1wJp50Ra/bi9D
    csQ/tjF7+EMQoTn8Zxrun+nyUNraBqFrLrJJLtQa3s0ksU0nZEFR31qnP3OeVBBX/jkVtA
    Euzj//iPq+a7hljR/9TfsxtdST20GE5yywnOgbVt1rVm5SBcTMM9EBMrNJkQ
X-ME-Proxy: <xmx:L24Paw6TMl0lRXeO5S0cO25uJL4kiVbj4gWJS-mQUu5zrJ72yoXBdg>
    <xmx:L24Pa62uVb1rHtICJaNc2tvOH8JXRyEUAJG2elFX3REYFD_t1f7FtQ>
    <xmx:L24Paxa5fkOwX8Rt0Ljk1ljhwVQPwrHMkUlk2BW3GCYrWz1r2KYFnw>
    <xmx:L24PayBFGycTkGM9EZ5FNhulzZrHVdQR_TH5R2OiXbtEBGPQG62QyA>
    <xmx:L24Pa8GfJ9D2lOs9NZ2K2PDgKJve6K9W5ND-NWVt9NUMeU59atrebh0e>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:02:38 -0500 (EST)
Message-ID: <2c20bd65233d603bcc5ec74819cfdcade1e5d315.camel@alistair23.me>
Subject: Re: [PATCH v1 7/9] tlshd: Re-arm select() on each pass of the QUIC
 handshake loop
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 11:02:36 +1000
In-Reply-To: <20261201214249.296675-8-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-8-cel@kernel.org>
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

ZOn Tue, 2026-12-01 at 16:42 -0500, Chuck Lever wrote:
> tlshd_quic_start_handshake() initializes readfds and tv once, before
> its receive loop. On Linux, select() overwrites tv with the time
> remaining and clears the socket from readfds when it times out. Once
> a total of one second has elapsed waiting for the peer, every later
> call has an empty set and a zero timeout and returns at once. The
> loop then spins on EAGAIN from recvmsg() until the handshake timer
> fires or the socket fails, so a peer that stalls mid-handshake keeps
> a tlshd child at 100% CPU.
>=20
> Reset readfds and tv before each call to select().
>=20
> Fixes: 43a15fed2f33 ("tlshd: add support for quic handshake")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/quic.c | 10 ++++++----
> =C2=A01 file changed, 6 insertions(+), 4 deletions(-)
>=20
> diff --git a/src/tlshd/quic.c b/src/tlshd/quic.c
> index 25813e7385bd..f845b21540f6 100644
> --- a/src/tlshd/quic.c
> +++ b/src/tlshd/quic.c
> @@ -741,13 +741,10 @@ static void
> tlshd_quic_recv_session_ticket(struct tlshd_quic_conn *conn)
> =C2=A0void tlshd_quic_start_handshake(struct tlshd_quic_conn *conn)
> =C2=A0{
> =C2=A0=09int ret, sockfd =3D conn->parms->sockfd;
> -=09struct timeval tv =3D {1, 0};
> =C2=A0=09struct tlshd_quic_msg *msg;
> +=09struct timeval tv;
> =C2=A0=09fd_set readfds;
> =C2=A0
> -=09FD_ZERO(&readfds);
> -=09FD_SET(sockfd, &readfds);
> -
> =C2=A0=09if (tlshd_quic_session_configure(conn)) {
> =C2=A0=09=09conn->errcode =3D EACCES;
> =C2=A0=09=09return;
> @@ -775,6 +772,11 @@ void tlshd_quic_start_handshake(struct
> tlshd_quic_conn *conn)
> =C2=A0=09}
> =C2=A0
> =C2=A0=09while (!quic_handshake_completed(conn)) {
> +=09=09/* select() modifies readfds and tv on return */
> +=09=09FD_ZERO(&readfds);
> +=09=09FD_SET(sockfd, &readfds);
> +=09=09tv.tv_sec =3D 1;
> +=09=09tv.tv_usec =3D 0;
> =C2=A0=09=09ret =3D select(sockfd + 1, &readfds, NULL,=C2=A0 NULL,
> &tv);
> =C2=A0=09=09if (ret < 0) {
> =C2=A0=09=09=09conn->errcode =3D errno;
