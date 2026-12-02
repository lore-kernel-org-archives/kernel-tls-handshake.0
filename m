Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173441;
	b=fNZChL9VcmcoCVj9bZGlQU8SI4roUspnqMI4E7jSyv+57bz8LiqftiiRBxxtx9kl2ZnV
	 GqvkBoJyJjPPSHg9pXxxIe2s1J5QGD7hnPAqZX1IOTcXUn12yb+pCXBHUEYHL7RHva3Bm
	 MvKW3ES32nt1hRtUag3UJx9jUb22nLHPbJlQLcuBXqUNQdlNcnKrTmr9EE/UO77W7rJnd
	 n4DY2ECrT9FGmKcZtI72qFdQZMWpxS3oy0WfYi357JxqZfxW7gkZo/o6kb4ixZoq2u4vD
	 aOEKrVPY52Jqn5hbV9VcAZbiFppH05Tf1tbeUmXZnGSo5chCJ+H2bjzwZ8+GHh78d1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173441;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8JTqMs0etOLdHt3yXk7qHs3WTVRi+SZ2cKip+WjGQ4g=;
	b=sEYVI/ScscbcBCmqUpesNADk0gKK7Rd7vQNCsAoCqASyn4ybo4fXwW247xBjPLhf0GXZ
	 KV1pj9TDJ1aKXQTkfXhh4ecOp5eLGodkE/vzQd1zGdBqdXXjTz11r58ZR/8k/Dvg8nu37
	 nk9BnJfVpaKTHjAkeEPTkxvMWs5/7hbBg+7lS3ITfj6WFOKs+VcYZoPfHmV9Y3RSkfxfk
	 S+yLZarUhb0uhdJRJ7p6/C8NV188yYfLQfVR6mRuwLWt19bB3e6hnNypkQXHw1PEqG8wt
	 nwHi0KuAmnu94sYi2fmON+V9LvN2zNDAADvXvXEBX33kX3zDhod+EtzFtMVuJK40qww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=buzbGmDm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=EtFPP7n6;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F0E606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 01:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm3 header.b=buzbGmDm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=EtFPP7n6
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id C9A861D000D2
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 20:04:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 20:04:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796173440;
	 x=1796259840; bh=8JTqMs0etOLdHt3yXk7qHs3WTVRi+SZ2cKip+WjGQ4g=; b=
	buzbGmDmZcIij0b9f0gdkh4joPak2MKInrId576K/CgwEIT9wSjnrnhal1Z4Wwq9
	c5mSbZxAi9IiFXhhDxHfHpsNKpOcC7Ms5wJNV4LaDj8/Ts+Veka8nIp94+uSLBYz
	l3r4XVodNIsGqddnxj/RuNmyjyHi2QhL/dY51Tc117/eDfdBMQ2EXwV9HscvWa1Q
	JjkPrF/0F0mchNI5sSuLqLj0KOu/N3lkdO3yULVeTXUOqoeAQNpRzWe54CtI9Ae1
	a1soup7d87AvPC+y7LwetqQttiq2VKKUYthkRrVv1ftKXpd6HlwM6mqiWsOmQG8Y
	W/gu6N7OXzPE2U3659eoqQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796173440; x=1796259840; bh=8
	JTqMs0etOLdHt3yXk7qHs3WTVRi+SZ2cKip+WjGQ4g=; b=EtFPP7n6oZfo2RpZ1
	YqkVbTr2HjaFbKXQqPuRnSwRP+DoLvCts0UijMWy6a/gh2GhAaRBwT7p7a3z2KKZ
	OW8HEzNKnxALFJ3kGht5wiAomfgyiyJY2VyhCYeThbFhDo7gGQ8/DeDMfeJ95dTi
	bpFiU2Yt7NL+ba3XWCLp2rjC7Cwf31itRoJiE1oqHt2YQ5oeI5buf4eaw6TOxR4l
	sbg74VfNg7HGwZV8oTYttO6zitGezR73ZnmrokoNuG9rVfYIHJ/hHdpXiAC2gMyN
	reELJ0uvEy4NQY0+e/nkILrqYeAJTY8IYQof7YCWOSctDEzcEvdCYRfAFgGGwLS+
	YGvAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796173440; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:hfTq6W57NpuzVQIrIeOGLKv8KOiGcMCMwCigK96SPu4gAWL
	W5BSa+1IXn+vckI9nZUKirxsyrfpMQmAW/u1MuHDsuZN2qZjJ7Gpf8Tfw7VIN3Sx
	GRzqxxaTTcoNUtaRuuHmoDtiGrNQluVlYgFLaQwP8YrIBk6PUKLMj79V56b3NV2c
	ojrabsTU9TTbsSW+KzV0WjSngrKzVYQgCLk419LyWKsJcagH72kTcmqQNdje5X0n
	JiN4VizcKE5bkLNp1ZZXXTtZKlgBFXzpmQ3nHfJqfUmNJnXnQSmkcutDmekUTvp6
	EI+0EJY0XEbh0LnJfcJhbQdGQ7WULNF0IYXY31w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:vXDGoAUCKdmB/odX9zx1/pDyAN4h/w+G4W/ShBiprXE=:8JTqMs0etOLdHt3yXk7qHs3WTVRi+SZ2cKip+WjGQ4g=;
X-ME-Sender: <xms:gG4Pa5uhXZ1PTB6uUWaeRz6K7yyE6yuUf3LvNqADiYZkrkNqXiKQSA>
    <xme:gG4Pa4ewhl1DMiQsprcGbWnYSyenV8GH7Rimdz1_oPCTlniXQKRzfzKmb20Mqx6b4
    9zFBWMYPJJds9oyvC2NTl4OO13SYYDWtHUPzJeqMqeAOPgkMM7lvgMG>
X-ME-Received: <xmr:gG4Pa6Zpr9c3MMhVccTcpG8Wu68q6EBJMULITD4JvhtmOFCZvw5zqd6D-qqvZlSH7-5cjfuEVaBjdChbbWn_aTc_TAE>
X-ME-Proxy-Cause: dmFkZTF2YF6ZIicmdNNlCFBm25bF8K0U3h6bWh3azFLScxsTSd2BUiAIQ7eD18DdnFdq+I
    sda7WoYyBxw0QcC561TxsXA5aAtAtZZARbNVZ2YRFYqJjfpdsAUu6hUcUIrjm8GTZreGNp
    LjaVgATUqD40t40kbLqXWwy2+wEKdGKFgK/+M5SSWNt/Cux5awPJPdrMTb6yyWRocUK7HO
    9CGVFN00bN9rxDGA9gTSeDG5I8bu38mabrqT0badglHkSi5O6KxiqS4j/oz62sRyuERjGX
    fiNHtCffLuE9RkavFdU0rxulavjCUEycnn9mpMpPpe9tlequJGH3KWbwv1q82Ws0MOaNM0
    S4eQPUOodkQoN4QX5h1dSwO/Mj1S1QBOgsz92mCIL2krHjsdiqtvXft0G7qXYATJzHwCEY
    NTfLhifbhXDR+kAyRrwSbXgay3ONUP134iWrGBL7G1PwLVDZ7g+nPr/QP8UtFAwl7rqv/Y
    MGI22+pdpuLDl/UnEQBWimgjdJ3qe+Qxzy0kHx7gmy72esvnqlFf9G8/itNQosONulmyDM
    o3AGaUcvz8mUhi7gzV1+zSifgA6QGv4xlDRdxnFRrVr4hucdHwbLiPH7xGGmTNwoYuBPWE
    OvyJ6vu1yPminX4mL0T8fUOPYFVORej1EugPqn6QqttCIc20gVciiURMul8w
X-ME-Proxy: <xmx:gG4Pa7Vofe-1aXy0DXQKoQ6IhNAdBD0UyIKNrrlv3bcfZvrvg4i4xQ>
    <xmx:gG4Pa8iwGgs6AMVqayTObzhP4FpQ0OseelRanFup3_lFFW72UIOmLw>
    <xmx:gG4Pa5XgKLtOicLKYk-tMLcpd87CGM5E9dxFi1ZiiLO3RXeY3ocVfg>
    <xmx:gG4PazMwHoXCAMv8oR21c7AOD12R76topZjj3g-OoZI66L5UuLHVaw>
    <xmx:gG4Pa9CyLm_l1TQlrrTJX2BcqUzKizL7ZX27fLQfKpJ8-RO-RzmZWWvH>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:03:59 -0500 (EST)
Message-ID: <fc8d01c43f940b28a1babe6d08674328752aba50.camel@alistair23.me>
Subject: Re: [PATCH v1 8/9] tlshd: Link a configured keyring only when root
 owns it
From: Alistair <alistair@alistair23.me>
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
Date: Wed, 02 Dec 2026 11:03:57 +1000
In-Reply-To: <20261201214249.296675-9-cel@kernel.org>
References: <20261201214249.296675-1-cel@kernel.org>
	 <20261201214249.296675-9-cel@kernel.org>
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
> tlshd_keyring_link() looks up each keyring named by the keyrings
> option in [authenticate] by type and description, then links the
> result into the session keyring that every handshake child shares.
> find_key_by_type_and_desc() falls back to scanning /proc/keys, and
> any local user can create a keyring with a chosen description and
> grant others permission to link it. If tlshd's own keyrings do not
> reach the administrator's keyring, the scan can return the local
> user's keyring instead. The server PSK callbacks then search that
> keyring for the identity a client offers, so a PSK planted there
> authenticates a remote peer.
>=20
> Refuse to link a keyring that uid 0 does not own. Keyrings whose
> names start with '.' skip the check, because add_key() and
> keyctl_join_session_keyring() refuse such names from user space. The
> kernel creates .nfs with the owner of the network namespace's user
> namespace as its owner, and tlshd does not always see that owner as
> uid 0.
>=20
> Fixes: a70f14354543 ("keyring: merge keyring lookup in
> tlshd_keyring_link_session()")
> Signed-off-by: Chuck Lever <cel@kernel.org>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0src/tlshd/keyring.c | 34 ++++++++++++++++++++++++++++++++++
> =C2=A01 file changed, 34 insertions(+)
>=20
> diff --git a/src/tlshd/keyring.c b/src/tlshd/keyring.c
> index dd65d0c5b178..570540b43eeb 100644
> --- a/src/tlshd/keyring.c
> +++ b/src/tlshd/keyring.c
> @@ -245,6 +245,34 @@ out:
> =C2=A0=09return serial;
> =C2=A0}
> =C2=A0
> +/**
> + * @brief Check that root owns a key
> + * @param[in]=C2=A0=C2=A0=C2=A0=C2=A0 serial=C2=A0 serial number of the =
key to check
> + *
> + * Any user can create a keyring with a given description, so a
> + * keyring found by name is trusted only when root owns it.
> + *
> + * @retval true=C2=A0=C2=A0 The key is owned by uid 0
> + * @retval false=C2=A0 The key is owned by another user, or the check
> failed
> + */
> +static bool tlshd_keyring_owned_by_root(key_serial_t serial)
> +{
> +=09unsigned long uid;
> +=09char *desc, *p;
> +=09bool ret =3D false;
> +
> +=09/* The description has the form
> "type;uid;gid;perm;description" */
> +=09if (keyctl_describe_alloc(serial, &desc) < 0)
> +=09=09return false;
> +=09p =3D strchr(desc, ';');
> +=09if (p) {
> +=09=09uid =3D strtoul(p + 1, &p, 10);
> +=09=09ret =3D (*p =3D=3D ';' && uid =3D=3D 0);
> +=09}
> +=09free(desc);
> +=09return ret;
> +}
> +
> =C2=A0/**
> =C2=A0 * @brief Link a named keyring into one of the caller's keyrings
> =C2=A0 * @param[in]=C2=A0=C2=A0=C2=A0=C2=A0 keyring=C2=A0 name of the key=
ring to be linked
> @@ -272,6 +300,12 @@ int tlshd_keyring_link(const char *keyring,
> key_serial_t dest)
> =C2=A0=09=09tlshd_log_debug("Failed to find keyring '%s'\n",
> keyring);
> =C2=A0=09=09return -1;
> =C2=A0=09}
> +=09/* User space cannot create a keyring whose name starts with
> '.' */
> +=09if (keyring[0] !=3D '.' &&
> !tlshd_keyring_owned_by_root(serial)) {
> +=09=09tlshd_log_error("Keyring '%s' (%lx) is not owned by
> root\n",
> +=09=09=09=09keyring, serial);
> +=09=09return -1;
> +=09}
> =C2=A0
> =C2=A0=09ret =3D keyctl_link(serial, dest);
> =C2=A0=09if (ret < 0) {
