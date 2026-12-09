Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791665;
	b=38llE9Wyt+8cZRXlJfb3jzRhmWg5TQW8VxIxWpznSTYh/APZ5nDd7jhMajdoH8g53DRD
	 Op1WkCC480mctvT9JmspggPX173e3on/YSb9dn/Uqn4n6IAwt+82O3X99ER+sO/xaebAG
	 ay77gKHw59ci5TX8SmT+Cc8Mt1DYGeBy1xUOUhgsuJ53/ilQrW3PGj73LttwJViWLt50f
	 y1ApD2ZpTW8SpT2qhpU6CwbiwTYyXbiJz82eulEm4VHGwbVztyzPhzunOoOeh/PUAXDA+
	 uPSKCTosej5sdZBa9VSmxMH66J/+V5kzgDPdtSmkzpTZ/hkOx6GDgKR3Pl8lydR3mug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kLJwpx64atnpbJ3ORWtW2+2dRsQqT4EE6G9w5qqZz1Q=;
	b=fFSeDM8bu/71hlXdg8zGsxHfsHQ18OoKFkuzrZDd88u7teMheGdpkZbOcQfs8zSHA4+h
	 8djVOfDfdWV+9WRsQ80I9mrAyTRn5q57GoLoyJOAoHZJW6Nqmo0TxwsUbRJ/NfNd8JRMD
	 342Hjoymn400ZLMu2yhgq+LRTL2bEMN9Dv2MBZ0hKaMg31wzv9fxSPaC0tu2RKQJhRjZn
	 C9zvDna0NfQR571MesgNblJoq03Trhfg/la5K9k4mZ0H57AI3bDu0jnHb7JgVxpt5ayUY
	 yuy+SzD/ui5MhjS4EVZ06+6EVtTjZNJQet4BBBtdl+dcjyYNLmZmQJQ+XiRkb3uVWTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om13ugT2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5A5606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  9 Dec 2026 04:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om13ugT2
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so25673866b.3
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 08 Dec 2026 20:47:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791664; cv=none;
        d=google.com; s=arc-20260327;
        b=ogv8AlHwf3tITTM17jBkR4Z6KXf86KaIgk+xNKBRKUWBYWZGH4QBvWx/CCXZSzWT3O
         lIMLsdnqINZwAOOJ6S69D4s4kFYGO7cbGAjfOOoaOt1CE3BlWxmAxmQmJIDvhDfz8/NJ
         hVScugfFvEW4952zVYLhtWo5+3WS/eAiVfDkILy+pLvAEv5HZUfdcp3q0gFeZPfHbcaf
         GpRHhgY8KnZFr7WiZHLwOuPPciqL/2A6aH1YlKGJsVoLG4kYJXz+DpfCNo0nCQWtLQeU
         7EyTp+iC2QuQekuYyNS+8CnoqASvPfuYKupkBott2Y8vTeThicCmLdiYM0Dd8bLjYnBv
         L3ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kLJwpx64atnpbJ3ORWtW2+2dRsQqT4EE6G9w5qqZz1Q=;
        fh=ZG6W+VVXhoR0aTiv4HviFLOGC2UHmRfkO0mDGxPj1pI=;
        b=PKtdhFBLrzDo1dyupWsLIEYYEZa67OkplxsHuHlb55GsDqIlRKzJwpL3t6zSTCSEef
         ABKyKlgu9RbZq0NATbbVAgBRwHGPKyyEv1WbWUj6gNGryz40UfmbyzbK+inR3x6I5b+u
         u7kx712k1OPGExILyAR7OArZHjMynVh089DyG86rtWeZQBh6lpFfj8WhKlnZmp0lUF/Z
         n+1wNCx5hyW076Z8uv3SX6gHxVmauxlZn+R04ZLPsIk8RvngjTIbAmbwkZq7e01q9YiK
         Pe0gYnilU9n4ZvVZk27UH8qST72Zl+WQwN0sk9XF5ar1CK3RwEJ10nrNyfNlwNseQfYv
         IZSg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791664; x=1797396464; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kLJwpx64atnpbJ3ORWtW2+2dRsQqT4EE6G9w5qqZz1Q=;
        b=om13ugT21dMQf75Ix1FQhoT0ng21c7KeefF1qI54ePmq1hQ1BID6hdKXByE+wzP/ua
         Q+Ba7x+ZXm950UWT9H+rb9TNT5r01W6jQVySS2isPftzgbtr36/Abw1i/P04FppqLouf
         LcHtKdRpfpljGHk8MoulelVpVl7/T6euS2Jnh71b01F9FLYB/Scb4S9cCJ97dxSitzfA
         s1LLuY0ly2KZ8rbW9M7edCqO/dkD9lYw8mjVT+LRvc81oNTUw6V99VuvcpY/52CheHPS
         qvgoD1pPAruR1e9d4zwV1AjIp1hX3ZIUgVD0erNmUS2TDKWyjs1/tM5CuQViscXjtWDo
         ZMbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791664; x=1797396464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLJwpx64atnpbJ3ORWtW2+2dRsQqT4EE6G9w5qqZz1Q=;
        b=Z3Y+z5BpwWRk7FyFR8/7AwNSDpfQAdXKtcOrO99gYUy+bjTJeX9MuLOEMMxEVAsYrX
         RozVpTv5xGgz9t7DIGVq7RnFN1qg60clwuygWUmfqK6BcQuZ0Zb+Wi2mr+MhIxFWn3uo
         IYQ33wg5JPDGuaOHHX9qQGzo7wUmAGb6di12F6kQwraVaw2P1rOVytnVchfMOb0MZq/U
         5ogzJid3kIjVgzIg5RnAJ4v/14i8nHBnf5dNj+rmfLuRZF/FOM0XE4OcB0Edax/Z8CIu
         CB7og0Sk/gidFnMjkzKeTG1ofK4kdX+7D/lQJAOeMKhNoiUdvN3/tN8bKm5Qfbz2kWNW
         B7Xw==
X-Gm-Message-State: APuU4Z+B5CBAPtOqJssz9G0KbHUm1ETrF3GwCQBs//hRHrpAQqeRVMJv
	0x9F+9mEk35IC3z4gFrGlY9KzIvsifFiXA1LqhWdBmqVcLZRz1jvjfLB+nvJMLvhcZTnSrsuyM7
	49bLkjKr6XYP6CW/9GCOJqlOyPWvpyN/VBXhU
X-Gm-Gg: AZFdTZeveXTJqvBQ9ruDUtcj+956Ke8hBPF4f++iITWNMqn5qafTl490UCIWrKTjZA6
	GVp4gb1sukvaZhJX1f5lHYYbhi05fvJJXoiXWD04mDMa/mc6KbhC5su+JyeFCSNQqqfJvwabjst
	bQf9YKOKCEk/2aYbWWhGwqhEMWVEr6QepKMF0ehvZ8oRtbaWCPDAsmbabBiyznyGraG5EYneuNu
	iFQeC7QhnBTXI17vHkqPRe8Bx10MthyGYSeqb/MkRtIezLng6XVCEPg0iK3IC3X06tBgkq3Ilfi
	kMJI74NSv874EeUHyScEkYhcVzXQAlI8thQNQgNZR7SfsCBVjTdoEqT8Yb4NHlbairreIAQNlul
	BxDZGpjYW1Nw8Mg0AInmJ8/Rk3+squMlfh9XqvXipMD0r/EWJ3OHz+V2BWFU=
X-Received: by 2002:a17:907:7b94:b0:c51:2497:c64a with SMTP id
 a640c23a62f3a-c5596240707mr113008066b.48.1796791663580; Tue, 08 Dec 2026
 20:47:43 -0800 (PST)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205182743.79220-1-cel@kernel.org> <20261205182743.79220-4-cel@kernel.org>
In-Reply-To: <20261205182743.79220-4-cel@kernel.org>
From: Alistair Francis <alistair23@gmail.com>
Date: Wed, 9 Dec 2026 14:47:16 +1000
X-Gm-Features: Aa3M54p5SjqfeY6e2PZwSAePe6uOw-LvXnrIHCVKIcpE7SKA-yKQVl-pgYZTLHQ
Message-ID: <CAKmqyKM04pZ9n=qM3B+x=ZZeriC+na8ZAQQNp2mtZL0KaSNRZQ@mail.gmail.com>
Subject: Re: [PATCH 3/8] tlshd: Escape the client certificate description
 before logging it
To: Chuck Lever <cel@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 4:27=E2=80=AFAM Chuck Lever <cel@kernel.org> wrote:
>
> When the debug loglevel is nonzero, tlshd_tls13_server_x509_handshake()
> logs the one-line description of each certificate the client presented,
> including certificates that failed verification. The subject and
> issuer names in that description are chosen by whoever created the
> certificate, and any network client can present a self-signed one. A
> newline or terminal escape sequence in a name reaches the LOG_AUTH
> facility unmodified, where it can look like a separate authentication
> record.
>
> Pass the description through g_strescape() before logging it. As a
> side effect, non-ASCII characters in a name appear as octal escapes,
> and the backslashes of RFC 4514 escaping appear doubled.
>
> Fixes: 2f68c313c9a9 ("tlshd: Show ingress certificate on successful hands=
hake")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
>  src/tlshd/server.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/src/tlshd/server.c b/src/tlshd/server.c
> index 34965b0b036b..19266054999c 100644
> --- a/src/tlshd/server.c
> +++ b/src/tlshd/server.c
> @@ -480,7 +480,12 @@ static void tlshd_tls13_server_x509_handshake(struct=
 tlshd_handshake_parms *parm
>                                                GNUTLS_X509_FMT_DER);
>                         if (gnutls_x509_crt_print(cert, GNUTLS_CRT_PRINT_=
ONELINE,
>                                                   &cinfo) =3D=3D 0) {
> -                               tlshd_log_debug("Peer certificate: %s", c=
info.data);
> +                               gchar *desc;
> +
> +                               desc =3D g_strescape((const gchar *)cinfo=
.data,
> +                                                  NULL);
> +                               tlshd_log_debug("Peer certificate: %s", d=
esc);
> +                               g_free(desc);
>                                 gnutls_free(cinfo.data);
>                         }
>                         gnutls_x509_crt_deinit(cert);
> --
> 2.56.0
>
>
