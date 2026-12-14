Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220892;
	b=zdb6XaLhvqeMrvnMjyH+6o4Q7a9sO3PmETDvfIs56AW54hkOPqqQQUXbRaEUKSkYjLoc
	 6gAX++d9GAsp6nxvz8b7eeDr3+dm48LvXmqTxAzIlWH/kxoACykPZ45XDdk9P7WUX81gn
	 O6CXvYo9S8R0W/OWNbgKJBDhW4hoFHFteFqBwUfdF9pXF07BGUjKMkvV43VvR/dnkX5TR
	 dEAmpgNEieiVVvNOMDK64roAKMI2bLTyOa+EmapQrWxt5NNqJiBRkE5X46jhZGig3hhG3
	 1yKtFzh06ThuHNpkvf8lstYMzFTXdOQrm7QRFBVOLNDQiKdd5bNYY2WR7kABkCdbcBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oxoFM3emY3BdwW8U1ecW01OSKiYQvQUj4wBYypXiItk=;
	b=Z5AUMjVVTG9eBLngPhDqAz2GtnJPoORlu5D8twf8MRsx410ICXgepUB+rAyAGz/P/xUL
	 yckkWd+9wgDRMGCYuTFuSMC07D/6wTcdkiMTNBbJj711xIU2hspWxYi0gac/iGFkOJDiN
	 vjGJs5owTz71Ts28bYyhjUQG3+WDZR/AECJeCqVhktSeDwayHOzz6DWTjiKBBV7i9oFRy
	 fhkX3DT9AJ7Z077xFBdjldOnn4lwXB+dLHyIczfZY+AQk9jsZsEmkESqn1VlK/osgwvNM
	 d66QRFfVaGvG9+kAgFsB6ud076HnWlI2vlcOYUkxGwvFJ5cSvaLELQc9qopIO2lKZtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phzpxt0o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C79D606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Mon, 14 Dec 2026 04:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C79D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phzpxt0o
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55b2b09e44so431771366b.0
        for <kernel-tls-handshake@lists.linux.dev>; Sun, 13 Dec 2026 20:01:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797220890; cv=none;
        d=google.com; s=arc-20260327;
        b=nQRBEI8gMdqgsgxToDv1yQIGlDjFSO2eCEXFNulGF4dQIsz2AglMUWt0vfk1ELrSfB
         3r5ht+yPnpbBLE1r4NcMR3QJSx5FQISpS8LueXKxJLNEare3cK/1BjI8t9yA7cfG7ipx
         ah0S5kgLFSq2Jmdyc/hWwXI19XWn+pdarDbFkOIw/B9ATVakuAFe5GhRhi3ee1VjeE34
         WWUBIhPBIRRH0Iab2yVnhGlYTmCU6LqowKAQLfmcmF2PmJrQkj4OUANRGa10bfoEzdRy
         1gp05mmF00Y5hLP9DdlZ20bMfOW2hz/iRavwpZcXv4fkeewX8DzEfHvC54J90nZAPsSg
         wV7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oxoFM3emY3BdwW8U1ecW01OSKiYQvQUj4wBYypXiItk=;
        fh=I/AGgyruP3aIIYsBMcpZN3bDsE2/1aGekEMaX/D7PXc=;
        b=YxjeouUPEh+6gf5c0UXLnFPAFJx1jyTn5zwGSXKlcgP1M8CQr+BoLFLT+Kzdr+my3m
         2Dqz31iXYj4lYNxbqemyMJ05b6Tgl7R3mz/23OkHjt9dWxSLdho/Oirr73F1/2osO/Sr
         G695oDd8d3SNFLpZvh2DNZiExSDWM+gkOfZOxvls+wqnzzYUiud0f6l0Ao8iZpQN1IYj
         AtfHjsqNpodPXgPxh+sMy5xhAR9utzX0tKVvUKKwPcBzgti4Zl5Mtj5TdEFD9DI7Eial
         dcufPvkDfZlOZcZ7WrdYxtkcv0kr4QbvNsGycTLxt9UrJhncYg3hAvAthPYVcAX4xk5v
         aZZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220890; x=1797825690; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oxoFM3emY3BdwW8U1ecW01OSKiYQvQUj4wBYypXiItk=;
        b=phzpxt0oBH+A2DYyFFmbthkoU/M6e+9SpuwIC+FRwgHM7E1Itb2sSB7FQoYX9jttuw
         hs1zQ8Gn0LLWlC3MJsCwdFLOdHjJmDruSniN+8wTdYCrrbASvnBogpU9kz/tyR6eXCXg
         VyF4lEd6ziqdGZYK4LjZ6bMJlcI7ga2rFFHTlXRGdbrY2qtOPepJneEstkdjtgCPkEa+
         TWrE8he1uSO1c/mav9NV62nidDkLhGzl7/auPUvboyJ02Rt3vnQ9rB8h0k9Ele6EKSal
         wi+znbxgKnHnJChVwciylL2wq4u9TYdmHA3VbMHMpi6AuCRV6zgASSwlG8vIy6KI/dR6
         Sq5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220890; x=1797825690;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oxoFM3emY3BdwW8U1ecW01OSKiYQvQUj4wBYypXiItk=;
        b=HVd7z6NVtUASegJgSW8nWfrWRo1N2znHgxhW4b9hEFEXu25E+jlPiXqjixWn7XVAov
         +ZL3XEaLMGLxGQgX4en2HkAqR/LLVH584SFdtw4HgIcRWsolh739bRkITjSzDayy+Dp3
         0VEWzwCZ4O0zsaPCS6myPHY2+BujE/fiwJZOmNA9Z4cTAd/MwSjnnxdh26L60DMKgKZt
         ksvKbABsGQ75bfjyv7JHr+2FICj2IuNy9/xvATcWQWV2awgZgfvpjnWk08yyM8rVSJKn
         SmkDiqMBzrI8yFpCIlNtTGKjhmliK6IgX4C/kqauTv3eJNnHpJIjJxkwGgSz2FMMvSfb
         DumA==
X-Forwarded-Encrypted: i=1; AL+hErFy3sHKFRAvV9Hj2HdbEsTTfZ3V7SPf8p4W6zDhLI5m42dYgWRBlJmYhw+zQNEKM8hLjP689inKn4ehgdqcGs/8ITn/Aw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHuFHoQhCA7zfrsp+yYw2wK4G6ZftTRtHlmkEnejSeRQa4+K3Ap
	MvTLDqnagO1WxM9bAxw6QvZRej1MDVhI3fy9aG/wr0NH9fl3g1CsT3bWs+m1Vk51BKZN7Omc/Xa
	tWcuyT8ibR2aiNrbgzSb6R6SzbOxwnFA=
X-Gm-Gg: AZFdTZcqEcr6KBYPu7P7OyHOMk06HeSav2+T94lLOI0gPtKdcuEJ9eCRyg+BfkBq6VE
	axC3VMET6gwPzUsIns9/Vwje+QmH2VvgR7vVoDRWIDejKChUK8y5XEa1B4DySgre6C81VqWn7d+
	Aa7uq/hPXdfWRCkO2Ht98Q9qpVq6NqiHJ020D5WbpDvop1w2zUDsudq30X+KPI0GJ89Wlw1n89l
	NyAzOkUJjqNbtvNYmDCtQw2Z8DLBvOvXgYAhMwaF75AVxyhnWCSAQkhsSf11U4n4v0TjZNUc87F
	DDC9PpIfLolZ8cu2xRdWERp4wm/x3m6uZ4KjVMeC3kKcjkBEZy6maENIfLhUBfKmQksgZRfH3Wp
	5K5Rg2WWjWnG+oeFvsulrp77e7Eoypmj+EBhVsg==
X-Received: by 2002:a17:907:86a0:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c55f3a7bde1mr278588566b.16.1797220889649; Sun, 13 Dec 2026
 20:01:29 -0800 (PST)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210222957.983775-1-cel@kernel.org> <20261210222957.983775-2-cel@kernel.org>
In-Reply-To: <20261210222957.983775-2-cel@kernel.org>
From: Alistair Francis <alistair23@gmail.com>
Date: Mon, 14 Dec 2026 14:01:03 +1000
X-Gm-Features: Aa3M54q2vEzWjOpu-JH7T8M9-uX7kIYaSsuGOfiEOUQnoKiiA-A3gmiMc6-pO80
Message-ID: <CAKmqyKND-twds9SjAbGTZSHEQ2NF4ZwQMWi2jAkx5EdLeRO+Xw@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] tlshd: Select the PSK cipher list by hash, not key length
To: Chuck Lever <cel@kernel.org>
Cc: Leo <i@hardrain980.com>, Hannes Reinecke <hare@kernel.org>, 
	Alistair Francis <alistair.francis@wdc.com>, kernel-tls-handshake@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:30=E2=80=AFAM Chuck Lever <cel@kernel.org> wrote:
>
> TLS 1.3 associates each external PSK with one hash algorithm, which
> defaults to SHA-256 when the PSK does not define one (RFC 9846, Section
> 4.3.11). The tlshd client follows that rule when it sets up the PSK
> credentials. It uses SHA-384 only when an NVMe identity specifies
> SHA-384.
>
> tlshd_gnutls_priority_set() instead infers the hash from the key length.
> A 48-byte key without an NVMe identity has a SHA-256 credential but gets
> the SHA-384 cipher list. The handshake succeeds today only because
> CHACHA20-POLY1305, a SHA-256 cipher, is wrongly in the SHA-384 list. The
> handshake fails when the system policy disables CHACHA20-POLY1305.
>
> Pass the credential's hash to tlshd_gnutls_priority_set() in place of the
> key length. Return an error when the selected priority cache does not
> exist, so that tlshd can leave a cache unbuilt when no enabled cipher
> uses its hash.
>
> Fixes: c3923f76ec7b ("Rework priority string setting for PSK")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
>  src/tlshd/client.c |  8 +++-----
>  src/tlshd/ktls.c   | 11 +++++++----
>  src/tlshd/server.c |  4 ++--
>  src/tlshd/tlshd.h  |  2 +-
>  4 files changed, 13 insertions(+), 12 deletions(-)
>
> diff --git a/src/tlshd/client.c b/src/tlshd/client.c
> index eb4f9eacdda0..0c3900421c6d 100644
> --- a/src/tlshd/client.c
> +++ b/src/tlshd/client.c
> @@ -142,7 +142,7 @@ static void tlshd_tls13_client_anon_handshake(struct =
tlshd_handshake_parms *parm
>                 goto out_free_creds;
>         }
>
> -       ret =3D tlshd_gnutls_priority_set(session, parms, 0);
> +       ret =3D tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKN=
OWN);
>         if (ret !=3D GNUTLS_E_SUCCESS) {
>                 tlshd_log_gnutls_error(ret);
>                 goto out_free_creds;
> @@ -540,7 +540,7 @@ static void tlshd_tls13_client_x509_handshake(struct =
tlshd_handshake_parms *parm
>                 tlshd_log_gnutls_error(ret);
>                 goto out_free_certs;
>         }
> -       ret =3D tlshd_gnutls_priority_set(session, parms, 0);
> +       ret =3D tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKN=
OWN);
>         if (ret !=3D GNUTLS_E_SUCCESS) {
>                 tlshd_log_gnutls_error(ret);
>                 goto out_free_certs;
> @@ -568,9 +568,7 @@ out_free_creds:
>  static void tlshd_tls13_client_psk_handshake_one(struct tlshd_handshake_=
parms *parms,
>                                                  key_serial_t peerid)
>  {
> -#ifdef HAVE_GNUTLS_PSK_ALLOCATE_CREDENTIALS2
>         gnutls_mac_algorithm_t mac =3D GNUTLS_MAC_SHA256;
> -#endif
>         gnutls_psk_client_credentials_t psk_cred;
>         gnutls_session_t session;
>  #ifdef HAVE_GNUTLS_PSK_ALLOCATE_CREDENTIALS2
> @@ -637,7 +635,7 @@ static void tlshd_tls13_client_psk_handshake_one(stru=
ct tlshd_handshake_parms *p
>         gnutls_session_set_ptr(session, parms);
>         gnutls_credentials_set(session, GNUTLS_CRD_PSK, psk_cred);
>
> -       ret =3D tlshd_gnutls_priority_set(session, parms, key.size);
> +       ret =3D tlshd_gnutls_priority_set(session, parms, mac);
>         if (ret !=3D GNUTLS_E_SUCCESS) {
>                 tlshd_log_gnutls_error(ret);
>                 goto out_free_creds;
> diff --git a/src/tlshd/ktls.c b/src/tlshd/ktls.c
> index 92a5aa4c21f6..8da84c7cc353 100644
> --- a/src/tlshd/ktls.c
> +++ b/src/tlshd/ktls.c
> @@ -706,24 +706,27 @@ out:
>   * @brief Select GnuTLS priority cache to use for "session"
>   * @param[in]     session  Session to initialize
>   * @param[in]     parms    Handshake parameters
> - * @param[in]     psk_len  Size of pre-shared key in bytes, or zero
> + * @param[in]     psk_mac  Hash associated with the pre-shared key, or
> + *                         GNUTLS_MAC_UNKNOWN if not yet known
>   *
>   * @returns GNUTLS_E_SUCCESS on success, otherwise an error code.
>   */
>  int tlshd_gnutls_priority_set(gnutls_session_t session,
>                               const struct tlshd_handshake_parms *parms,
> -                             unsigned int psk_len)
> +                             gnutls_mac_algorithm_t psk_mac)
>  {
>         gnutls_priority_t priority =3D tlshd_gnutls_priority_x509;
>
>         if (parms->auth_mode =3D=3D HANDSHAKE_AUTH_PSK) {
> -               if (psk_len =3D=3D 32)
> +               if (psk_mac =3D=3D GNUTLS_MAC_SHA256)
>                         priority =3D tlshd_gnutls_priority_psk_sha256;
> -               else if (psk_len =3D=3D 48)
> +               else if (psk_mac =3D=3D GNUTLS_MAC_SHA384)
>                         priority =3D tlshd_gnutls_priority_psk_sha384;
>                 else
>                         priority =3D tlshd_gnutls_priority_psk;
>         }
> +       if (!priority)
> +               return GNUTLS_E_NO_PRIORITIES_WERE_SET;
>
>         return gnutls_priority_set(session, priority);
>  }
> diff --git a/src/tlshd/server.c b/src/tlshd/server.c
> index 19266054999c..752b9aa82d45 100644
> --- a/src/tlshd/server.c
> +++ b/src/tlshd/server.c
> @@ -421,7 +421,7 @@ static void tlshd_tls13_server_x509_handshake(struct =
tlshd_handshake_parms *parm
>         gnutls_transport_set_int(session, parms->sockfd);
>         gnutls_session_set_ptr(session, parms);
>
> -       ret =3D tlshd_gnutls_priority_set(session, parms, 0);
> +       ret =3D tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKN=
OWN);
>         if (ret) {
>                 tlshd_log_gnutls_error(ret);
>                 gnutls_deinit(session);
> @@ -601,7 +601,7 @@ static void tlshd_tls13_server_psk_handshake(struct t=
lshd_handshake_parms *parms
>
>         gnutls_credentials_set(session, GNUTLS_CRD_PSK, psk_cred);
>
> -       ret =3D tlshd_gnutls_priority_set(session, parms, 0);
> +       ret =3D tlshd_gnutls_priority_set(session, parms, GNUTLS_MAC_UNKN=
OWN);
>         if (ret) {
>                 tlshd_log_gnutls_error(ret);
>                 goto out_free_creds;
> diff --git a/src/tlshd/tlshd.h b/src/tlshd/tlshd.h
> index 28c0c44f3bf1..80677c67397a 100644
> --- a/src/tlshd/tlshd.h
> +++ b/src/tlshd/tlshd.h
> @@ -118,7 +118,7 @@ extern unsigned int tlshd_initialize_ktls(gnutls_sess=
ion_t session);
>  extern int tlshd_gnutls_priority_init(void);
>  extern int tlshd_gnutls_priority_set(gnutls_session_t session,
>                                      const struct tlshd_handshake_parms *=
parms,
> -                                    unsigned int psk_len);
> +                                    gnutls_mac_algorithm_t psk_mac);
>  extern bool tlshd_gnutls_priority_have_sign(unsigned int sign);
>  extern void tlshd_gnutls_priority_deinit(void);
>
> --
> 2.56.0
>
>
