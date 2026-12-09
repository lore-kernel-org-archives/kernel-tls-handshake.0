Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791806;
	b=ru1bxOSGi4KCtakMws/4Y4DSCp3A1KTHFgo9FA31ROVwWjDBi/ZaOg2klpj/UQjaRS36
	 3Y5ZjN73w1dJyxeRVBd0tmRrt0hKX8GrN2wHmEyi9xDfDhiwL8TUHISM61mjt57U/7CAj
	 qYLjHelvUbSNoecKxEmFz2orYp5YC40xf7MHaBcmyASBo8JbeepEW2+ZHWlEOIt5Htxzk
	 nCR4xQx0YyoLMLRJR4iJpVIb56GdjJ7lJLzoy3Wp1E+OwRFIBO1UBprSvK4L3VGa4Z40Y
	 RDaGDJE47WY5X+OyPxT2gfj3+dUXmXs8HK3C0+VQ01h3zroBI1jlRFkA+0kS3ulQScw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=g9p9F9eR2r36VBgISw3NkEpAPRj7lB+HPba99WwBcU0=;
	b=gIPDf86NteH9wFQSSiDDpt3azY3IxBLaqKfa9tX4kXX05ecavZMjApfRyEwGFGGo8prD
	 X8m4uFUg5AJnJ8SFwFIgwFe78k9t7kwtO8f3LD9D3zay8+DD+MuVPh2RC1bxyh5tnASZw
	 XLT3B4K/IVl7vpEC7mAmtL2/AyOJgdLMPJj0rzSsDwjsVIFSeyNM+//EKpvXb/bGT+aY5
	 cynMXvUWzPSvLx4QBUO/zwYGlyEUGjI6OLNPsVAV7S4ktH1MySJDMPa01uutlXPdb822Y
	 7NpVyzzcfsb8iE0NCSg9har6Z4Ki1n3X9IBRPqsw7Y/RB2iUIZLqqznGpI6YcxBAs8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otmeT8b3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985B6606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  9 Dec 2026 04:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otmeT8b3
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55995a9ca3so36325066b.1
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 08 Dec 2026 20:50:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791804; cv=none;
        d=google.com; s=arc-20260327;
        b=L1C/iIw7QbHk7g9B2zKSrGsatQx35Fd9cRIs57Xl0oK5LJU5x1IV155KpS+S066Rne
         cgA4CVu4wL7dlLuNmL7glzASlEDVlM5+on+4b39FSkvJoeLvIdTW3uuNR4rYwSENOCDv
         vqynVcEoKqHz+oDAY5Afvdc9p2IiusIcSc/MtYoSXz9YN8UDUTbeEBck+kk0x3UPJlnw
         5+KV0+bOgJKjuo21m1o/zG34q/rDoN/vtAX8+rmxDncrnJhCcI56tIBybx4ZZ3xfnhoC
         Dz2SgQsq3phNTRdIvBkdkpN+5knuoHplj0+CaMG2KD3J9dRei2HYC137DHVP66NYYuDw
         nvLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g9p9F9eR2r36VBgISw3NkEpAPRj7lB+HPba99WwBcU0=;
        fh=ZG6W+VVXhoR0aTiv4HviFLOGC2UHmRfkO0mDGxPj1pI=;
        b=ddOe0lo1YNaFAbWwRr2bZcQ0IrnNV4bc+3wF116LmGl2d84KMvu1/WYAMLRJTutRGf
         /lVt+aAybVwZW641gP3uaYBNqAjFpy54lLoFLDZ03YmLSifoXPH8qkPXBnRYxS8pwcjB
         hqGYS7bybzr2uPS4jRVRmD9w+EnqlKyOsbQLS/29jtmbdRLPMUkQTFj2UY/s41DrYaDC
         E+c3LMnAVFXH7OrGAQ2MoyCR/K/Flq8va7JyGTastzVmWH6emHhVmA7nvslEl8TZtXJJ
         JCnU2sIW/Xt3KuF2TZ+C7GwqreZ8c3B5NfjhCrKH+lOVSUlLyzx+/MXD5HmWJ1EoIXa9
         da8A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791804; x=1797396604; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g9p9F9eR2r36VBgISw3NkEpAPRj7lB+HPba99WwBcU0=;
        b=otmeT8b391VkACVj3eeLIKqtLf81ZtW4d5emwShdN/2DbqmYU9SaTsJoEFfAgzmydp
         8JThg+/IABlJAoFoj8yJ+lIR1c4DBFF7NR/cBtnwwLA3lG2V1n1wi6pLB+UezaOL+ngY
         YQtWzs6VN9t8ph+fVKwdgMblD7iLqo77E6f/8qJyUi0ApGq+9vSYP11TyJo0DUkqB/5b
         eZUpYDNnjLTmuHQwy0iMDbCcdNM5jNMWLP9Ep+Tiu1Ohl2+iAlTVEr7h5mig6nfQV/gP
         Qs8PFat+Sl7Qy7Ny8JCHG3/n7AD5YS5vqPxBkkcr+csprEQoR7fk5GamDC9k7Kgd/qW/
         cDfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791804; x=1797396604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9p9F9eR2r36VBgISw3NkEpAPRj7lB+HPba99WwBcU0=;
        b=NmmEEr0ndHH0CSwPaBKxc6B7JMXou9XoUcuZMXdFra8SUd/d/SgeeKNx+bhyG3BFOF
         d3bDlbl70RAZuCU3ITjRaHLlSmZFg+/eF2Si+HCGqWzq7kn4RLo+RvszxlU41N6YQzlh
         Rr6W+6ElPPBiW8/By237+CE3R/PCBYuQdvtLvvGFnNhigvRv4GtJPKX4EKjVararhQdM
         7nqWaeh0P3IC7uMxbLnx1AIu091QjtTmlskLvPYqHqy7gyI9hYB9WUvfqJ55yvemMZTc
         +tU4HRr+c/ijQwJsbSU+P4E1v+gx6DDwkc/8Jib/CJDPbd30qpGmLzCXEYv0Wf/U8Qyj
         NBAw==
X-Gm-Message-State: AB4q+uFvafP/Z5kUqwlSBbbv5OO6epHPj13J1110gVagm5Ob1+Ug8ShB
	q+E2jkZ3hUmN7m45f/HeNdA+i1T3Etgq39EfpJFkbJzTWSDPb2sYoaPQOpTPKcczkTgSbZSRM+G
	CEQOU2MRB3ts/biyCux9B1gJCW0weHICszxSl
X-Gm-Gg: AZFdTZeeFwfXNUmH7OkifXo25d8EouvYXpYEoq7oKZclENlPizH2OJY7/g0d1IOo4nZ
	U460T874l7CjW4U2rbho+61j32+8UxKbgqylQS0Z536R2eNgJh95fQuJCSIu+PTHMNsh3S1YIZ3
	s5NlbnFqHzo/Qb76Rexf6kNaJzrqtVbGm6Iu77o9G6T1GHbbuaZAXU8xItTbBpx/UygDb0DEke3
	HdBz6clLXg9ch33tqgM4SzwKQFA05+aDS9DdCYbQpsB30QDa+G5GyLUu5PXEihZqKmMIQTnEGIY
	MyYvJWF9WZ4jqi/dbU+AhUDmfYE26fB271XJTmmx9oUvXFLbJdfNQmZN56WKNVKQjHeIpyjeoBp
	I+vPsnbGvY2rZu4qf7T/YLPvlrmPKNExhIIRDddahZg0oGzqnxWoMvjWCy8c=
X-Received: by 2002:a17:906:7314:b0:c55:6b54:d327 with SMTP id
 a640c23a62f3a-c559645ea48mr110029366b.24.1796791803902; Tue, 08 Dec 2026
 20:50:03 -0800 (PST)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205182743.79220-1-cel@kernel.org> <20261205182743.79220-9-cel@kernel.org>
In-Reply-To: <20261205182743.79220-9-cel@kernel.org>
From: Alistair Francis <alistair23@gmail.com>
Date: Wed, 9 Dec 2026 14:49:37 +1000
X-Gm-Features: Aa3M54qXSGGUSdQ1UhccslXLZCEFJPLAgDJ_O-b2705W9ZcWjlLUraw90xpKrnY
Message-ID: <CAKmqyKPgba+hSa3CKihO5sfAr+zXQmWPJ0ptoybWWmWSUrVQ-g@mail.gmail.com>
Subject: Re: [PATCH 8/8] tlshd: Skip the session ticket after a failed QUIC handshake
To: Chuck Lever <cel@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 4:27=E2=80=AFAM Chuck Lever <cel@kernel.org> wrote:
>
> The handshake loop in tlshd_quic_start_handshake() exits on completion
> and also when conn->errcode has been set. After a failure, a client
> configured to receive a session ticket still waits for one, which
> delays the report of the failure. An error while fetching or
> processing a ticket also replaces the original value of
> conn->errcode.
>
> Return from tlshd_quic_recv_session_ticket() at once when the
> handshake has failed.
>
> Fixes: 22e0f96d059f ("tlshd: receive new session ticket msg after complet=
ing quic handshake")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
>  src/tlshd/quic.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/src/tlshd/quic.c b/src/tlshd/quic.c
> index 801a7d777a94..454c68855d2e 100644
> --- a/src/tlshd/quic.c
> +++ b/src/tlshd/quic.c
> @@ -677,7 +677,7 @@ static void tlshd_quic_recv_session_ticket(struct tls=
hd_quic_conn *conn)
>         unsigned int len;
>         size_t size;
>
> -       if (conn->is_serv || !conn->recv_ticket)
> +       if (conn->errcode || conn->is_serv || !conn->recv_ticket)
>                 return;
>
>         for (i =3D 0; i < 10 * conn->recv_ticket; i++) { /* wait and try =
for conn->recv_ticket secs */
> --
> 2.56.0
>
>
