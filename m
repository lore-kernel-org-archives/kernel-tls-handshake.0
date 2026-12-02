Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172417;
	b=CTac9OEdQoFbxqC1MCaEvoEH6fEgnSYuTw8aj9i2SZl4QQvGc4T2G1iOzPB7X5HZ7jks
	 bHyaVVzNS+lrMEg9ZfJSLYz1LYTAWyqpetFj8SwfKUaP0gHLEs0d4MrteAh2Sb73kMr+0
	 0sB8R8rgA/8yR7J00vSb8Bd+DmkkMwtjaZJrXCE+mYp0YHjq/o8TIRrxJZFWOqN0FSkv5
	 i89bdVsR1NvFhZUT7q5bd4KdDzzX6oDuJviTkIadsKlYck9kayjwzPZjwg+EJD+jcCzDY
	 9bcKiAJZRNqUBDegN4G611u974N57Y9Qte84Y73HUJXnnldgHF2SVxN9x7P48nAjCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172417;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=HRscJVBDmvTaThdgQ8dN0A90dNcxu8oIeS3yi5skI7A=;
	b=Nc7UXQltZggOXQQX+PMubMDAG4W3ZAoQyN/zeSNKjW8cyGl8olCAEakHm079LjYMD1pP
	 sWzaL3k33rEEwxGSAUJ6XO3Mw+NEFU1ryNrMv/4TUc/QkiU/4hsWpLUd4h8i7KNWA4nob
	 nQVnGySKFSV8jtS/pqhJVIKYpGH6F1iLSjyUyDAo4/i7FrZyqprVf35fy6nXlEr/ieiWg
	 HFJBc5PNaxbOFa45t5v2pah3FKDjeFauEvqUXToMH74BSlq4AWoD0YKcoblYYDOm7o7z0
	 muB+jNtR4KMyS5A/hcuC2E1wdvZdTf2+YhJjdENQqgKpqgO1xEmr75ew1cNqiPi8D8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=agmEkmzm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kftupbqz;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25538606A32F
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 00:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25538606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=agmEkmzm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kftupbqz
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 4A81C1D000E1
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 19:46:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Tue, 01 Dec 2026 19:46:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796172415;
	 x=1796258815; bh=HRscJVBDmvTaThdgQ8dN0A90dNcxu8oIeS3yi5skI7A=; b=
	agmEkmzmLnLkyhbyG4nDYQ+8aGBpO0xGIKrVOdaZVD4JdRPCUgwQRKWm0Wsoevv3
	rz+kH3ys1WHfPWPzdgSQHNDq7xjNKrGWNo7MMUj+FwvGNPx+v37UV4kHPdueBIPs
	ZG/Hy8L1nsWfUYC6NMNma4EATP7SelZOsLoEzfrexEzd86aCjQU/nby1GxzXF7fl
	1qqtfGIqqxUSME4suSRLeG8EGmctgSf6CmFPX3WiK23b4jgGWWEjr6+uvjVTlSt3
	Qqv/B5Bvz4u46kbBSoawtEDkBvE4AG70eZOa+vWMhyS6q8t+h+D5vdfRSorxh0rR
	TE6U7FJbvZ68RBcQPeVM7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796172415; x=1796258815; bh=H
	RscJVBDmvTaThdgQ8dN0A90dNcxu8oIeS3yi5skI7A=; b=kftupbqzpDqqSUEkB
	+EHNsDPINNX8ZSllaaIdneEQqZPVFPbRzmHoxnHoR3XwudzcZt56oimyJqR/D5YO
	bANmKmxEeYVUOJEEi8FcbvkqbsiSFhCWuT90Qn6fE0U6p3iTbqCZVFo+cqfppXtS
	dgUwe7X2glMQsHiof3F8fmauXqddYFXYIaVe004FDT6uzW6qopmy4bLiA/7ZG3uX
	g2ONglcoX+ToxcJsrS0Ecxa7LIxLoWYhEo9w/JInKk063OvDNtaYk26o5NtO6RoU
	YJIpRvn408o+znniploBOdiDY1SRCacZd0lvXzsoYn5UGoeHUlJqxNPxyB8OlakZ
	fFdvw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796172415; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:aayoHIA2OYRkbF8ayRYCB1/z/qDB1nsPSBvTuoJ33CJRkY7
	JEPGbBE1C1pOKl3TDqtMHUyz2QoRS+sGveAgN03bTtdz0S9bYDirhUlKDAWF22nA
	1lhtNIqWgjhk5+F1I3wFLDE1tQZU2Gn4UohowBzDjFJ0Ss/vLcZiq/Uog+U0e1Mo
	3US4cSsgB1tHhWTk5JMyZ7sxIC5eL+WXJfOrPGHqPt9BQsTdAPO3wONGtrPmQ9/o
	hg5S2epvAgBStc3ivuKYVvHrlNxOHk+RuKBGFrrbj1eZyezmMZgrPUCv5FoSQHr5
	52gr9g4POYikNnJjHWmr+q8Tm4U9XAk29GqcRLw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:6TnZ4G5ZQjYo1TvYKYd/Gih9lBPRw7GCZ5PMbB8IyQA=:HRscJVBDmvTaThdgQ8dN0A90dNcxu8oIeS3yi5skI7A=;
X-ME-Sender: <xms:f2oPa7pVgI9r80eMJSZBpLwoVMeoxT4tOHCt0zqBYuTq2twvLF49hA>
    <xme:f2oPa7o7tZK63k4cvFek22zUBMC9CKZBuvixqucc2xIK9u67mbiCV24DdRFdRiHuS
    Lfr1RmZMGzbO9xxKrDVbzC0m5kGl2Ii38wK0a8zoY9cM4s9jK5O9uiB>
X-ME-Received: <xmr:f2oPa12AlNqWwXXmCUjAbcqTvMSm8YMnkgnRfz-Jt4naCQ8NClDvmudYavv5ZJQH8cKcWUaBaM82XPtiZKBiBCeL5SA>
X-ME-Proxy-Cause: dmFkZTEhi2NOdw9ulzko5Fqs7ww1OHeXa83onXjWuvsZNkgn8n76yoU3U9tqVPG369WvzN
    Wph9qdXSt/LzdicemeIJyRjSFUsFQmbtSVS7+QCW/g3VYMnQXn2tuaO6q9nnXHxYT/H+iq
    MYC9wSgQFv7Vzn8ikAO8ggBvCOz8p9isTNo6e2t/rvEmLIlNG9rfHs57ZdyZ2slHrg22Tt
    IaEaPeDbIFShVd93dS1kWwkfb9OY+1Kp2F9O0JK9b+m9Npc1wVjIywM5DNR0KLe/Hzg4Vc
    ZFRbU0otoL9UCMQKV5WjeXytUX8Yj19oBv4aK0hNS09emMcAw3T32QWp7YTkLfkII7dqSe
    DTjjn5DrP7kXzwfJjyMjWrblnaB1s+aGkTlSU5VyBk/5EtThIBliZ/8qee+epzSwb4F/Wt
    lViMHX0J1vubIDu0MIjTqzkYeLcPiuXG7MN5h/1bV0XeLdEWZD4cXEGzObOsNf+p2OaNfk
    XpNGMP1yEE26+5NP3tV1bdY0JdhdNJTy4OdUwZCN73uUoophHTd9uBeE7LcFCCC+D1c7i0
    U5N/QlTtrhjKsUB9quJumUDNv+TLG5W9UQ/2o/QJ6BuI9sdzBNKJ3Udige+RF1SDxPtyiG
    /GRvHVHqXkp1przu4fTb/wFdrlefAHdd5fBHMIC199KpXeKlKL8bTohzzD5Q
X-ME-Proxy: <xmx:f2oPa6B-JKBV3F65Img9YUYt6-W_J3d_Ht9jOzLJZT4W7GOTnwsHAw>
    <xmx:f2oPa9cnlF5L8qTZFhbblQVVH57MzE69ZeayrvNP5AhKJKHmfAmzow>
    <xmx:f2oPa_gLrCpq8JiwvM9fz31gcFTkfs7TFqndkqqX_8zUIfv8Aq6VSQ>
    <xmx:f2oPa1qbNrJpEzM1Beukkj2jBjpA3QyLr2f8tSwr5z5VQVI7rTHtNQ>
    <xmx:f2oPa3e99glgQTUgIi3zh1btfV13G-EYpfzukN8QYSeTbnnHic1wbVeH>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 19:46:54 -0500 (EST)
Message-ID: <b88faecf65f8e51c79f9ec59224a11692152d44f.camel@alistair23.me>
Subject: Re: [PATCH v1 4/9] tlshd: Accept only "psk" keys in the QUIC server
 PSK callback
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 10:46:52 +1000
In-Reply-To: <20261201214249.296675-5-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-5-cel@kernel.org>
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
> When no "psk" key matches the identity a QUIC client offers,
> tlshd_quic_server_psk_cb() searches for a "user" key with that
> description and uses its payload as the PSK. Keys of type "user" are
> not provisioned as PSKs, and some of them carry public data.
> nfstlskey stores each certificate as a "user" key named
> "<identity>:cert", and systemd puts an "invocation_id" key in the
> session keyring of every service it starts. A client that offers one
> of those descriptions as its identity, with the public payload as the
> key, completes the handshake, and tlshd reports the key's serial
> number to the kernel as the authenticated peer.
>=20
> Search only for keys of type TLS_DEFAULT_PSK_TYPE, as
> tlshd_server_psk_cb() already does on the TCP path.
>=20
> Fixes: 43a15fed2f33 ("tlshd: add support for quic handshake")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/server.c | 7 +------
> =C2=A01 file changed, 1 insertion(+), 6 deletions(-)
>=20
> diff --git a/src/tlshd/server.c b/src/tlshd/server.c
> index 341b047cc894..ab6d7b3b93c2 100644
> --- a/src/tlshd/server.c
> +++ b/src/tlshd/server.c
> @@ -727,17 +727,12 @@ static int
> tlshd_quic_server_psk_cb(gnutls_session_t session, const char *userna
> =C2=A0=09key_serial_t psk;
> =C2=A0=09long ret;
> =C2=A0
> -=09ret =3D tlshd_server_psk_search("psk", username);
> -=09if (ret >=3D 0)
> -=09=09goto found;
> -
> -=09ret =3D tlshd_server_psk_search("user", username);
> +=09ret =3D tlshd_server_psk_search(TLS_DEFAULT_PSK_TYPE,
> username);
> =C2=A0=09if (ret < 0) {
> =C2=A0=09=09tlshd_log_error("key search error %d %s", errno,
> username);
> =C2=A0=09=09return -1;
> =C2=A0=09}
> =C2=A0
> -found:
> =C2=A0=09psk =3D (key_serial_t)ret;
> =C2=A0=09if (!tlshd_keyring_get_psk_key(psk, key)) {
> =C2=A0=09=09tlshd_log_error("key load error %d", errno);
