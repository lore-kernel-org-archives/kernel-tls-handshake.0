Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220975;
	b=xWcsztDNzR+KoiBmk4WlhHHsWbWmIUCM60R/EPTdkOeoWduMQ6sTiKU7rIRLfHUhm1aF
	 wfD4M8BNu4gZjKMcKAa/bhR5N1IYaaIDunuhJRolKZRFGLMPzdo5KKP/HAJLVF1uZDgG4
	 cNt9aTl1IX3k2O9cWw4rcrIm+kdlExDRLGO0dO3JNjVLFRoaTSQDUSzlAHCMgJ9v+S/tK
	 fdaqi23lNKssE1geZL+9doWJwFdvmsjMZzx+HeBTZmoFqQ4nBqWZewoP3Z+hve5bsk2Q3
	 8xTvRWVxaatlyV6xK7MWmFqETljhIXN9//9oxWCaDBmD+4L6bXs70yqeX7dXnIERHuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ROaIzLhEVPpmLOPIPqbHGZ4Szx3JNW/yeBjiSV0m7eo=;
	b=OV/bvWl1h3iBWv2zesRfK9m40lgAqdsDLpyp2xkkcvzM/JrhCkL2mZ4NK/Jd9I4gmerZ
	 Bje9tBvVK+EPVle/nnn9xuji+mGlLSO3KffHdnwLgtXi79OzKyZEzKjL/CXMutEz2Fvvj
	 J1UjoQ5Tn4fvQazRnw3kN0cCt8+xWoZJKpZMG1dsRqN/jC0Ow/AGkhWKFnSFb49eDWq1f
	 G8OOXFuWrQ0QBGtyWLyKaSurfHLrH/EjKhfvQ4CMMNnPuTU8NmsWc8Mh5y3lBkUsPT+Gw
	 RaOMK1OFMhUBgf/2DY9Yx/amltUC92na2TwZFpIiMq10xN767OZaY/mvmDHWURZoZVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2IxkyRw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373F6606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Mon, 14 Dec 2026 04:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2IxkyRw
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55410acdb0so383647666b.1
        for <kernel-tls-handshake@lists.linux.dev>; Sun, 13 Dec 2026 20:02:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797220973; cv=none;
        d=google.com; s=arc-20260327;
        b=Jk3EGk0jPPHHKYEJaIeq+EUmLMbqZiOy5iv+VV4nFBZguq4p7uBfqt9titbzK04uYH
         WymuybmiRtZns+Dk4jpeEQoxcN/ejKM0PQAzeX3Pht9i0cUV8zfHkF8NAxJIJS6znwWs
         ltRyrde/+iWUTa6DCbBY0w2/Wx4rQynaojIvyU7fRYxlw1PHPI8I5ZJRH57L/oOill5b
         jcrLP/BrgCEBsPgtP/fwejWZfQH8gJ4wDmOHTnBBHKaaUEULUtgTuyH+M/HKz7vkF/gv
         P6CexMPWWn4vV2/iWAxTxuuIBqP95w0i3onWXk6ADAmXxu3bBCqJM/bTHXwLO9wvpka5
         TK7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ROaIzLhEVPpmLOPIPqbHGZ4Szx3JNW/yeBjiSV0m7eo=;
        fh=solpbZQNKPyfegyQKMNTrO5g22ZSNlQ+H6gFAL2FJG4=;
        b=bdUjdP0fSoENdPmrYYgxjwEHEVITaU1ugIY+wIz4HCNQoDPQdQ5StkVaEXpjxITiR/
         oqClrNKS1YIt3W8MIcSTYKgNF+vhoq8EV1h31cXgS8jMeTwr8AD8EnoQw/2YhLUJS8xM
         BYVDHimD4nP27Zj9QxoSxQ4P/q7rxfXiWmnTYqag2abWX9vLCq3WbE7SE/PG2ySSwEUS
         0knZBPOg9OoJZP+CpYCdqKHbLY/etXAICzu0910F/Y/YZkODgVFc8XTzwWFubAjS9P8L
         K3f0VzuleWW2jHp5+ezHG5Psz7lj8zq0354Qyim32er0QfmG3IYAczczi+MEsM+yII41
         CWdA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220973; x=1797825773; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ROaIzLhEVPpmLOPIPqbHGZ4Szx3JNW/yeBjiSV0m7eo=;
        b=E2IxkyRwHbSydSeqETX2Hp+bvUaeVW29drGd7Yl4MqJmlgdNf/57i74foQ43WK4m9O
         u5NNNKwawl/YuOnYa0lQM1c3EDpzEFYfWMHkbzybrx7TAhnb2t49bXBB5IwaQcNrsqws
         evJox5ZjgEyhlIuJ2GGc1QFHE3Np+7eBms+A8pfENvUTQpo5ob7A1+W9j6g0VCk5zJ11
         lU3kgEozZZ1kGTK+Cs3ByWt9cH4NkfzndzEDMG/HsGmnvAuDdvDw50gHJO1O/v981hiO
         ik4DBxmXJWEmlTmXEThMkEoUf+pdYWiKu52J+n2Ji5WCD59lgpm59CUplHbAkUlH663B
         TGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220973; x=1797825773;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROaIzLhEVPpmLOPIPqbHGZ4Szx3JNW/yeBjiSV0m7eo=;
        b=1Uu1gMnyjGa3U2B4J5shlBFSET9oQf1kqpzaBUtrR6R1Zt52aRXU11aIXou6NQNtJx
         te8cwPg0vkDusptbMQPWc2b/2PrhygjLSCqZdGHbqmMCz4LPlE912xI4vRT0K1tUJUXZ
         Eos7tFSGW6smi2baIE+C7l72YiUVBIBPoYbPGmFMECZGgr4AX4Gv5xCqHTrOchgoHQRK
         kIxMpaclTKU/XnJtSnZAahxjiwm+nlCA5zZWlLpfM9X/gNNX4Yti9a5aDWjph3zEureQ
         hiukuBEmFDvzz1hjB1DMjAx/iRVJQ45gNs3nwVlG+QibQrpXziVlWU6o9Nn6HNFJZeN7
         623Q==
X-Forwarded-Encrypted: i=1; AL+hErHZGtDO5YpW5X7ADeYFuwqSttW7dsM6FPiqB7Q+txuSkCvYGpvLOstXwDSzBD6iZiG8wO6kBYN7be3z40lceKvEgecOVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF5GWo7TVcFxKOexN87S4ftCXIcxMZVE+vuHjNDigT+75y1ApT+
	wExWE1dpFFIkGeCebEoAPS4XWy2KTv9ZDDLoiLxkVsMk3aytFZKmEWP9mgoDCf3b7rndGJYvqa9
	TKv5Vqm0XbABtUcvTazHcdd4P1Cc4mNw=
X-Gm-Gg: AZFdTZeoxwJswNYEBHqJj/KsLgW8slSZsvuru3VK8bZqVia6qI4yy4MX53wayi7whC5
	rpkZ7E8OfLOPhtUXd5zTYQXCkc1dVzZ3FzlgOt+TmRMc/6+C6E2wJTbvyyvVWc0NOnxErvXQRRi
	Z3aPJDYcXnUKnPqRkqA/rxmCI+pE6EBMgEfAqdrCOSx6zLW7pLwRGASnUJBMhIQv5bTeYoJ1pM5
	GDISOkfDYyDYbowDnX08N8Wv4l9HZqlfgQ5iab/vOkt+9B11X+49otX1K17qkTzG1Raq7y7zYvp
	qiGfRUDPyhVz+wCyIHRUhxVbn8gfnUc8JJOxkADJiSsKUcj/JLzgbDlrAd5MWyJFcfE8bvCb93d
	X9SqHceagyligs9bm/8xtc0jGOPprwPJpHGToMQ==
X-Received: by 2002:a17:907:7ba9:b0:c4d:31ad:f641 with SMTP id
 a640c23a62f3a-c55f3841e74mr263666266b.3.1797220973215; Sun, 13 Dec 2026
 20:02:53 -0800 (PST)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210222957.983775-1-cel@kernel.org> <20261210222957.983775-4-cel@kernel.org>
In-Reply-To: <20261210222957.983775-4-cel@kernel.org>
From: Alistair Francis <alistair23@gmail.com>
Date: Mon, 14 Dec 2026 14:02:26 +1000
X-Gm-Features: Aa3M54r0tkGLtnWJ-xhBdrKIBkmdIqpu2gOrjeO_AFgGbCMVX7W32CuyIW_pYTw
Message-ID: <CAKmqyKNO6BEU6B=c-gJ+BxMpDC-OggHhW6n6XStYTe5Rk8ECKA@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] tlshd: Free the priority string of an unused PSK hash
To: Chuck Lever <cel@kernel.org>
Cc: Leo <i@hardrain980.com>, Hannes Reinecke <hare@kernel.org>, 
	Alistair Francis <alistair.francis@wdc.com>, kernel-tls-handshake@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:30=E2=80=AFAM Chuck Lever <cel@kernel.org> wrote:
>
> tlshd_gnutls_priority_init_list() allocates a priority string for each
> PSK hash before it knows whether any enabled cipher uses that hash. The
> call to tlshd_string_concat() that frees the string is skipped when no
> such cipher is enabled, and the string is leaked.
>
> Free the string when its priority cache is not built.
>
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
>  src/tlshd/ktls.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
> index eae9987f1f82..a7a6edd7830c 100644
> --- a/src/tlshd/ktls.c
> +++ b/src/tlshd/ktls.c
> @@ -657,6 +657,7 @@ static int tlshd_gnutls_priority_init_list(const unsi=
gned int *ciphers,
>                 free(pstring);
>         } else {
>                 tlshd_log_debug("PSK SHA256 priority string not configure=
d, no such ciphers specified\n");
> +               free(pstring_sha256);
>                 tlshd_gnutls_priority_psk_sha256 =3D NULL;
>         }
>
> @@ -687,6 +688,7 @@ static int tlshd_gnutls_priority_init_list(const unsi=
gned int *ciphers,
>                 free(pstring);
>         } else {
>                 tlshd_log_debug("PSK SHA384 priority string not configure=
d, no such ciphers specified\n");
> +               free(pstring_sha384);
>                 tlshd_gnutls_priority_psk_sha384 =3D NULL;
>         }
>
> --
> 2.56.0
>
>
