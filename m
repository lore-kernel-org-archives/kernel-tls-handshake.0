Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791556;
	b=MBL8eQaWclwYlfUkDlUcRtRfyKYHVetwK0UxULpyAUWgPuiWYNJWQ1Qz1/XpLYhOTe5q
	 GvZU3rmUTWG1Vj55vOuzgRAwDnAjtePHn3xDV/xg3eWRO2S+NY94/9twBvotD8TGv8Es/
	 4+OxluzYVrM0s12J2ad4DwwGRRijmYctj8CMZvm3lFAzyf19WRxMI2kD1kPWcF5I0e7Z/
	 MRAr9zhwbZBB/hOoYTIE1MyfWpJ/IpZRlOlUGvQbsTeD05kezBRXyO31Dvs6UCzuioMFN
	 gaCgRgN+2R5wUJELESYq6a4wup4XqDeQL6+GghsDZM0CD5NJNR+HTJ9seFcpWzX5JFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=817WId0REwJfM04Yc69DK0/X/PzWgGFq/dsTP27xZfg=;
	b=Toaq5bXuBIKQ2ebrdvFgMuLskm4jsDZJdgxZPCe62pHAhQwtKJrOzCWoPw0KV0I1NgVm
	 Kd0EEHoNm4I6556NQ2zqrnL0xyJD1olBcYMFmO0oItaglg+H2ozwJscal2igIOXm1PVbg
	 PfReOAi4UX69Zb69tluZNzDuymfO6Atylo4zwuQsnVzzd9x+WxMkxV1mpYlWG7M0MCFz9
	 TG66xD31GRxVoDndWfLekvl5pNS0gC0Kv9rpOFjGCn83v1drobNFF7y2+OkFTKcjZcY7E
	 37haPxZAlZmOhyLbmvWdw5IhliUXoNLmfHv4gVe/tNMM7v5cFOzBMRVvMO7Ubf2sSeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nP47W/Pq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAA2606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  9 Dec 2026 04:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP47W/Pq
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso655554a12.3
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 08 Dec 2026 20:45:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791554; cv=none;
        d=google.com; s=arc-20260327;
        b=fV20+5N/jvPsGZiqjv41Woi7GpXksq31gPKeojFPNxIBx/gsz92xqeJq7WhTBv1I/8
         9AefV66X8wW+SkoyAMFXt6xfWBKOzGIB9J+DB6uDGDiJNaqswPSHs81LDRgX3PzgiWRW
         08dmQZqA/6vIsT/bfhNI8QNXUN6fCxMtr+h42MPDKPuFHKXO30x8SfgZ1rRc9+07ppyh
         7LmO6jOnNQxqemnVj7xrR5CPfst4hy6wyQEDm015hMKzmTwXEgwp6FLYb5iDyU2u1Zuz
         yKrFKzmD5cxt/zon3xyr2PVCsFNynebzal1QyLpEwr2NQnnm54CFH1ndusmFSJtNNqhr
         VLeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=817WId0REwJfM04Yc69DK0/X/PzWgGFq/dsTP27xZfg=;
        fh=ZG6W+VVXhoR0aTiv4HviFLOGC2UHmRfkO0mDGxPj1pI=;
        b=FEyB4hshsf3s64NabEXM/YBa1zFUNKLL3+c0nseeour+Z0qsiN2PpHjb65cVh1VJ8b
         WOGuBBqKf6JHnWt7AcqgyXLL6KK9RDNNmAvHSkWkHg0Ikp+UCT3AG0sCA/LVeBH2bKmK
         shflw2IdCZcxO1mBXzTrVpeNvjsPrE0+ZlTPbboPZH85EMrDS0lImEEKa5fdfGeVKk93
         TOmHlMQWb6aeJcZqzHqeZRgoYkqvX8hemfumP9bxeNN9BLL0FOE1uxQXfZPjbjSiY2kj
         Akqb9uEXh8xwdOxsT55WRTwGc9Ex0lCMdmitkbrmzg+qAJpigPgt8Ew7Qit31WQXh8zu
         IYHg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791554; x=1797396354; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=817WId0REwJfM04Yc69DK0/X/PzWgGFq/dsTP27xZfg=;
        b=nP47W/PqwpmbRaVqPh16yo1AxscJmTVBeKXnt+OdFXf1IQW98bdT8MzK3YX2dLbqC2
         B6+ANURNhfeoQnGq0e4qddz3e2vSlJLWszjNv4sau/ahIOyRJdSmn7IuiErbk6EMTYQ/
         HwC5bmhazvPmKxu9nsuR6jW36fVq40DRtU+FSPN/8nTN7HQcSmrxqb3iXU7RD/tSh0t4
         6kBgIcu3xnwJ/tmOl8GUXM7ZJwSoECh2wecUyQ9qqw0Qd0Pmu7a0UV1S8isnpqi+nRHk
         CI69AvdX/0C5oAOfQw0puztG3t8Jc+xOQQL3s+ru4KI/3lHiuiQMkkb3sC1UL5Z5j7D0
         x3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791554; x=1797396354;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=817WId0REwJfM04Yc69DK0/X/PzWgGFq/dsTP27xZfg=;
        b=f1NutbM1eFgpTHxg8WPK5TV5VaWaVG9hGUQ7Gj9emK2w/M/Ee1ZsoxADto/Iylr8ee
         WQ7EcNsuQjfTP9Xt3zV/rILHZAS10JujP2dlnQEoS6UNRp8Jkoam20qYXNo/dUo8znkW
         HcWefS2x0EVy80VcvhA5qCFvf67VRI9KolgOGjQesGIQGwVe0I2dw0hggNL2WEwPrLUU
         pxHzJRKOLaaQLDij2C+h24HBvl66OonGue3Z6M5g8upDJPd4zaMD2V93ND3E0BZgYlTK
         KrkNTrp2geQi4EagscY4lhrR1F2LJAbzAY71SklrL+4dCaejdA7ZImk0XWZX8pPIStY3
         ubLw==
X-Gm-Message-State: AB4q+uFQJIK+a0lesfl4IBSoVtPRzPGh/hU1TSbku3utSVdoM72uoq/+
	i7bCO0oZ84GdipSc26rBEHMHjo84CAvq29HZtg+WR0fD8YtJcDAAIh98XsGgl1dBGnes8wk5i0c
	Xi3wAD4MtvyHdZyQWV7ObrkVylhZ5dgGyuvuo
X-Gm-Gg: AZFdTZcCV+LhX3JVAzTR+NiNsL4ZY28vEqWY2ukoksqUpP/oc4j5D0PL+2Ypx4Ai9+2
	lHBI6Sc9xjeXuXx2h+TRcKlJ3mIp4XWLZvZ9HEgcbVLneSw+qK7LuEZt8N/4W3S6vzZngveb0Ly
	F2EReWE50yb1pnDbzeAeRew6oBOlAA1/HyrhySOGGh5B5pjVgpfO48KLSlwboEETDKLg5sOHcEr
	dIYVksnpmuQWN42RkbnoYjhsBvQJ/VR/3Qg2nw1a5oMB9f1AfLqILCBXJfKumm3/JTmPq6fkVwo
	CnitHlOSQ7KEbKWxJzoxHpvJjx6f4wm+GX1zbSusnS3AUrHN+UnlBJChKyZai6SVaISOvoAk9ue
	Cwbt6tVPog6ngdoYZByrp+DTV0OEHOH1aIR/mdg==
X-Received: by 2002:a05:6402:440d:b0:6b7:8444:a44e with SMTP id
 4fb4d7f45d1cf-6be5d693d49mr777984a12.4.1796791554023; Tue, 08 Dec 2026
 20:45:54 -0800 (PST)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205182743.79220-1-cel@kernel.org> <20261205182743.79220-3-cel@kernel.org>
In-Reply-To: <20261205182743.79220-3-cel@kernel.org>
From: Alistair Francis <alistair23@gmail.com>
Date: Wed, 9 Dec 2026 14:45:27 +1000
X-Gm-Features: Aa3M54oHeoNZkhV30dBTyWBP8hT43z4kchtJwMA50Iq5-hqVvWVap3BwIvIFJ80
Message-ID: <CAKmqyKN-DQKQ85vVbGSmaRiWU41XVmWO+_4pcVL=7uo=Dh0RCw@mail.gmail.com>
Subject: Re: [PATCH 2/8] tlshd: Escape client PSK identities before logging them
To: Chuck Lever <cel@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 4:27=E2=80=AFAM Chuck Lever <cel@kernel.org> wrote:
>
> The PSK identity in a ClientHello is chosen by the remote client and
> arrives before any authentication. When no key matches it, both
> server PSK callbacks pass the identity unmodified to syslog at
> LOG_ERR in the LOG_AUTH facility. A client can embed newlines or
> terminal escape sequences in the identity to add what look like
> separate records to the authentication log, or to disturb a terminal
> that displays the log.
>
> Pass the identity through g_strescape() before logging it.
>
> Fixes: 4632eb9bba64 ("tlshd: improve error logging for tlshd_server_psk_c=
b()")
> Fixes: 43a15fed2f33 ("tlshd: add support for quic handshake")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
>  src/tlshd/server.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/src/tlshd/server.c b/src/tlshd/server.c
> index 206fb9a45401..34965b0b036b 100644
> --- a/src/tlshd/server.c
> +++ b/src/tlshd/server.c
> @@ -543,8 +543,11 @@ static int tlshd_server_psk_cb(gnutls_session_t sess=
ion,
>
>         ret =3D tlshd_server_psk_search(TLS_DEFAULT_PSK_TYPE, username);
>         if (ret < 0) {
> +               gchar *identity =3D g_strescape(username, NULL);
> +
>                 tlshd_log_error("failed to search '%s' key '%s'",
> -                               TLS_DEFAULT_PSK_TYPE, username);
> +                               TLS_DEFAULT_PSK_TYPE, identity);
> +               g_free(identity);
>                 return -1;
>         }
>
> @@ -731,7 +734,11 @@ static int tlshd_quic_server_psk_cb(gnutls_session_t=
 session, const char *userna
>
>         ret =3D tlshd_server_psk_search(TLS_DEFAULT_PSK_TYPE, username);
>         if (ret < 0) {
> -               tlshd_log_error("key search error %d %s", errno, username=
);
> +               int err =3D errno;
> +               gchar *identity =3D g_strescape(username, NULL);
> +
> +               tlshd_log_error("key search error %d %s", err, identity);
> +               g_free(identity);
>                 return -1;
>         }
>
> --
> 2.56.0
>
>
