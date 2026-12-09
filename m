Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791776;
	b=nca6OhNSHv60DVKSsAFKMWkndiTJejLq00rlrYGWDr8g5M1AL9rxkVwzKp7OGdCE1h42
	 nr3WxRQyuvLDeW6AiEzf4J4rG0mpnWWrrcAWstPw0aCVMNOBz9ScRzAfrq0kVuyiVmlXM
	 ZlVsU85pNn3Ycwb8VPYTXoVxxPW5WeZCVfGWYl9ewGKVKM7SamT4Mqnzj8VPCs8R/vUbV
	 NV/8We1kLwGp3Mu9Zvpk/r3jVSk0xv+n8G0ItT9wknryYgylVrd6eAJnvu3LiAaEfffIf
	 k3G9TEEhvR7NW4kqzzhmzrRRJnqph1UYPtSazvxaXxMVpb6IxVuMGuK+hVlcn3Dhwqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NKZ6NGVAaMlgdTPv4zfCyc1iG3QVwEwZbruazrmUK8s=;
	b=LzMKO/4Xg69dBoTe4KBbpJs3QrQucMuCaarIDm0aaez/OE4bxbuZvDf314fx0VM9kgZM
	 yx1eXiBivUnOGpcatII8rMgzpz+SY8jbKv7HYVb8BRywY3QnU/xVVocsiAcVvk1h6fMAy
	 yLBCsK6yiqCfGn6W+yuSuPpPgVQxxGN2DPfZMhmV3bqSe+L/O6HjOcR6yXf40tccPdQY9
	 KOQJrDXIu/ctzT+x8QLB8evBkDSxG2jLCjbyYCM/sXu0zbMyGIdylmKNWEMjo8YHXSmyb
	 +xYdA6beU76J2mHNz0yVRpV1Fs2/atimTPgvllazNWn8K5OdP+ZHSKr/4sTNspB/8ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNnVNxPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A0D606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  9 Dec 2026 04:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNnVNxPm
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so445165a12.2
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 08 Dec 2026 20:49:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791774; cv=none;
        d=google.com; s=arc-20260327;
        b=cTdZUcttEv0V9RKYOWp5e2SFSmBxe4neYKHbPpAQrXAGAau+Ew5jUcR3lpmC89rZ+I
         hYEI4YsPStrtkRugaE+DQhsIDXgfUHAtkdQJCmVmk/H3cIZFXnSW2cdQRYoi2P07w8S/
         n0GJjmq8HoP9feSOJ90t28JLQZENk3kSR5OUbYY87BcH/eSeyxMKQs2HQLdaCfQQ8hwk
         XDdjHS7Jh5cq3ue3A6mfnqYIhG6mPAkkGqHjTdaBlJDm2s9fPRs3G4qzObNOnFi0Xjne
         ViyCbQnJHJHs97f/e9Vsm5jhJz0d1bIiHYJVhvEcNd67qgfno4O4tRx4KHOEDGE+qbG7
         6BrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NKZ6NGVAaMlgdTPv4zfCyc1iG3QVwEwZbruazrmUK8s=;
        fh=ZG6W+VVXhoR0aTiv4HviFLOGC2UHmRfkO0mDGxPj1pI=;
        b=DrrXW+M9ijOagChOeCpLORZV72lvoMA3GuB2oh9lBKOG5hE916v2EWL/BzL8qclRS3
         CHTQ24IbVphi8rfRxGPs9JJU4C8g8jaDjmJrMNX6LaiA+p2oaWPZmaS7KhXLiIqP5zvJ
         DtdRmwdVC84wTA+FzjlV6VEOp6vtYh8j4PAzfUwZQZqIxfplN+8QriB4XVbxeEl/ple1
         ip5qOhp292lvN4Q49M19DHjxHagz2YhS9Kd77udka+c+iYHBgq83MVQ7d1+JmP6ZBo7D
         KBJtPmjoqb+WtmEDANHpuWFdmzhw+L/vQwTqdFL+nwpC50+rxVANHEonkdIkN4qaR4F7
         KtVQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791774; x=1797396574; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NKZ6NGVAaMlgdTPv4zfCyc1iG3QVwEwZbruazrmUK8s=;
        b=jNnVNxPmoa89pJroQLGPtTJHLa7OyzceYh2v0Bz61WUQ9OiFilz3rjXGYtzF/b6WtQ
         HCO9vwsvSYIq+xgMInnqJ1gOzQ0FUddH0NbD3hsJXV8xqF5VlL0IzMhTF2onx24Tipek
         WQ6zANMRAUNYonKbQ/Bu4Dkk9jDwUI+xwopkW0pVJvse8TIsZyfXPUsVqczdrPC/Xo0g
         zhKHbDhFboxTdwjO9OWxZbawwd7tIl1yNnYJKRA2R7b5Lfz6j6GlHZ8IrCSB7+RJWx+y
         ZmxtvcYqmqx9zQmRSFfneT/4acHdKsEBKd8K56bwAUGeKtdMHTDQcjdlzuffn4xVtzS3
         GOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791774; x=1797396574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NKZ6NGVAaMlgdTPv4zfCyc1iG3QVwEwZbruazrmUK8s=;
        b=VcVi7nZTN1FE/NqNmo+Y9lrbWotAlY/u46X/ZDc0rBkOJl7Oxwl/6T8Tk8S61fIFkn
         bnLiiwP+y9AUppYjWoAhjb+D7ogClVD9+KiS022RwngzQVSbT31V1y5f9fC4e1Jpdvwl
         1JAm4e4vR8dpkuzmhYlltaNM8CgmhfKTp7SVrAsmK+0nZqlis9WjUWX/RDpgAei8IyU7
         G4tD2yP95OH2aI/n8OTNTHBwbvm/emypbLS8HP4WHzDytG4NLgT7I/LyyzmdHmllFOKu
         mICv7M5dHTuCWZz3U7yy15+uGhFXAQhhNUw/0FVG1r/KjEqFKwtHW3pjW9A47Dt1Dqwk
         tZLw==
X-Gm-Message-State: AB4q+uFYrX0mb2uFKNkDwtJys3M1L9Ew59ks3Qgal2U4uL6sNw1fvTJT
	l4mVHCaXMiHgD4UI30I70N4IGsNcqG7heElPn52W67qTzPUv1rOKAML3p8Tv2eS/PaLVcW72Fbm
	DgDcoTxuFUPGpDarVXAjxex6+kAtn4XayGTBT
X-Gm-Gg: AZFdTZck3akyUp73RBUEYi5gU4NeCaLb6EUg2t6TA1DL+1u6A6CFL3hHC+13XOWm87N
	zjumh3k9BiP7cHCdjAnrfc4M0zTN4eg5boADFE2lBjvm01cvK7uoSUfPYKaSoMvkSPjYJw3p8Ne
	2QK20YmYzt+oX8f58myXJTalgf5M3cIDvIXjjN+9O0+zYNBwyluTLjwLKNnFxqy2VPONQjFYiBu
	fDaUXfx6S4QHRSUhlfYzC0kuL7DlDP9YcOCNnsgkEqI43EFqGBGJTTrzK0AgagDHWqRmBZbSSS6
	u9zSfIvaJhJIoQH2XFDcNprc2wRAWvfJ5qmQ8OmlWVubQvi1xZOtfmAYNrxFfNkTMl/cqLS+xj7
	pRAkOZpAtrRF/a7b7CpkPmTXrRfLoZy1xdrpf/TBJd8rDDI0Z/Y3mqP+VEwM=
X-Received: by 2002:a05:6402:4412:b0:6ba:39f2:9e43 with SMTP id
 4fb4d7f45d1cf-6be65f7ecefmr752749a12.28.1796791774200; Tue, 08 Dec 2026
 20:49:34 -0800 (PST)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205182743.79220-1-cel@kernel.org> <20261205182743.79220-8-cel@kernel.org>
In-Reply-To: <20261205182743.79220-8-cel@kernel.org>
From: Alistair Francis <alistair23@gmail.com>
Date: Wed, 9 Dec 2026 14:49:07 +1000
X-Gm-Features: Aa3M54rG4HDwEkL2YDOS-p29YRQIN0Wajeg9BftsTcDCrKTVnFhruVUm0eBNnL8
Message-ID: <CAKmqyKPo7ND7JTnYaWw=e6zPWJkaNpQUz0x+BtS-vhLZLN-Uyg@mail.gmail.com>
Subject: Re: [PATCH 7/8] tlshd: Escape certificate names before logging tag
 filter results
To: Chuck Lever <cel@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 4:27=E2=80=AFAM Chuck Lever <cel@kernel.org> wrote:
>
> When the debug loglevel is nonzero, the x.509 issuer and subject tag
> filters log the issuer or subject DN of the peer's certificate.
> Whoever created the certificate chose the names in both DNs.
> gnutls_x509_crt_get_dn3() and gnutls_x509_crt_get_issuer_dn3() can
> return a DN that contains a raw newline or escape character, and such
> a DN passes the UTF-8 check. A newline logged this way can make part
> of a name look like a separate log record.
>
> Pass each DN through g_strescape() before logging it. The filters
> still match against the unescaped DN. Non-ASCII characters in a logged
> name now appear as octal escapes, and the backslashes of RFC 4514
> escaping appear doubled.
>
> Fixes: f11519ab4a45 ("tlshd: Match ingress certificates with defined TLS =
session tags")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
>  src/tlshd/tags.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/src/tlshd/tags.c b/src/tlshd/tags.c
> index 1863f4b34510..ed83062433b1 100644
> --- a/src/tlshd/tags.c
> +++ b/src/tlshd/tags.c
> @@ -1505,6 +1505,7 @@ tlshd_tags_filter_type_match_x509_tbs_issuer(struct=
 tlshd_tags_filter *filter,
>         gnutls_x509_crt_t peercert;
>         gnutls_datum_t dn;
>         bool res =3D false;
> +       gchar *desc;
>         int ret;
>
>         if (!tlshd_tags_get_peer_x509_cert(session, &peercert))
> @@ -1530,10 +1531,12 @@ tlshd_tags_filter_type_match_x509_tbs_issuer(stru=
ct tlshd_tags_filter *filter,
>                               (const gchar *)dn.data, NULL);
>  #endif
>
> +       desc =3D g_strescape((const gchar *)dn.data, NULL);
>         tlshd_log_debug("Filter '%s' %s issuer '%s'",
>                         filter->fi_name,
>                         res ? "matched" : "did not match",
> -                       dn.data);
> +                       desc);
> +       g_free(desc);
>         gnutls_free(dn.data);
>  deinit:
>         gnutls_x509_crt_deinit(peercert);
> @@ -1627,6 +1630,7 @@ tlshd_tags_filter_type_match_x509_tbs_subject(struc=
t tlshd_tags_filter *filter,
>         gnutls_x509_crt_t peercert;
>         gnutls_datum_t dn;
>         bool res =3D false;
> +       gchar *desc;
>         int ret;
>
>         if (!tlshd_tags_get_peer_x509_cert(session, &peercert))
> @@ -1652,10 +1656,12 @@ tlshd_tags_filter_type_match_x509_tbs_subject(str=
uct tlshd_tags_filter *filter,
>                               (const gchar *)dn.data, NULL);
>  #endif
>
> +       desc =3D g_strescape((const gchar *)dn.data, NULL);
>         tlshd_log_debug("Filter '%s' %s subject '%s'",
>                         filter->fi_name,
>                         res ? "matched" : "did not match",
> -                       dn.data);
> +                       desc);
> +       g_free(desc);
>         gnutls_free(dn.data);
>  deinit:
>         gnutls_x509_crt_deinit(peercert);
> --
> 2.56.0
>
>
