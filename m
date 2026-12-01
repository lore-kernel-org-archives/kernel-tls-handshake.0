Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128284;
	b=Gv5nBlW+5blakTXzAtnkq+yuFruumDtINLEyTCT77LLIIcVxJL8uZlKtCLr4FPDn70wV
	 9IgmeZvNykytxr4oxmioTWQfTATGZme2kU3dkhqdLxCbMg94tlb+UlASngYyX4khqNUN+
	 dIqf14gFQJCVSXUmBVEs4O45EasO2641uArWFiagwJf+LuS7s6HDUKGrr89pJCKQ+AaoO
	 E7vLD2myTIBkTEMgY0QtnmDcgrfCyZbuaOSvHdi3Juk735qkzK0cJzUb6ianCMwe66MZO
	 dC0MZSitkLd/eXiH2ialwbOs9lgfeQESe5yMgjngk30aKlOjg24QwPTEIDOxJp0zKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mKpjYv855zpTKoJVZKahxP7KoZpRMUYCGuaEYEye0B0=;
	b=hHXtPc8agtCEj9dzb+hjB/QBCxBLA5sy0n8Un6wsCbXUqQGfkJad/rSIEnkib6h/xpT0
	 MO4Ad7xIacTXGGGMsm62XY4f1zda45SVF0dPOARPJw+lEFEHwTdUpIs6PafmmFw101YAR
	 C8KROt+0U9ANfTc8aWX69oiAY5YRpR6RIrtQS7fa61dwxYTsW7vWfBb9DxUpp0K1xeX5v
	 K0N0PX7Qn8wOjd8tLS7me+RdEeH1d2PMYvjh31wkMiPAl21O2HgSLUfjsPnb+MOyTaBB9
	 cl5ydfxfgdAA8JTf/X1Zfmyp96SCC+9/UODuzHIvHU9H5FIPxqvfyn/d/X2piztGPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm1 header.b=VZqTRwg4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=105lum6Z;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0942606A327
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 12:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0942606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm1 header.b=VZqTRwg4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=105lum6Z
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id CFD9F1380E54
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 07:31:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 07:31:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796128277; x=
	1796135477; bh=mKpjYv855zpTKoJVZKahxP7KoZpRMUYCGuaEYEye0B0=; b=V
	ZqTRwg4dIe98oTZTXROy4yElm/l2RCxTp2HH+FZvzJPv2Yzx6wP2CuCT+XUEEip2
	QC74mmasfoi0xVe/yTuncZ6J7nr9Y2qFZfjM46EKR094El30AaMdEB2oq+fYFrgE
	pnthQfbBUrf9T4PXXVbjxiFnGu5ng7GIHNtqiw7EudhNUDyz0d0mv4keSuM/lK00
	D1JLf5hXll3lOuAOwb63OuqD+nqRmW/hmX+PM6+Up2He02fliFMoo5LOPlsMMVsd
	ZMaDZSjfAjAuBaj3nZw3WMTG0eVdyNTBBwTvVZ3re3hMebsFcFF7ilWqlxgMfPbE
	aCblA/K210nfdKBaZzJdQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796128277; x=1796135477; bh=mKpjYv855zpTKoJVZKahxP7KoZpRMUYCGua
	EYEye0B0=; b=105lum6ZpvfQs/Q+CZapYqGwl0QtmZeGJg/iaQgC7wXdHNN+dAb
	QLmNwL/GxO4M6yvbBVBwNxbALeWmbJ1qGu+40208+zrQVkgldKc5jVxWpTiAuSSg
	jEl5CMQLzQy959fSMOkGJvOmsPy7f7ucT+mx2/3c5rnB9cdWTdToz/XkcJdSpnMT
	2ErwdbrIDwLJvznqZ/u+DMQ2jkK3K5OMekzkGeyjoT1lDyN0+Jye8vNJ8k7Eae7a
	8JwoVnfrpuuuDiYEEtbvbbtxX8t3JwPV/YXEbjAsg7cnG++xlkwSOx5IDDPAGDws
	938DHmNolVNMiyzBu0eHD3t5nyHf5qsz4NQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796128277; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:UYzSccGQOX1bQ7EPI2cOmNqrr45K9Uxc7XIMJ9FcfCfkZsI
	UHFUn7aDJWpBFokidzR3/h/NkO4z0KbNidD3vtcljKxeuZSoRG21BS3MITjlmE6O
	t7WJ3auXOzPibIPeBOlNIBkJ0Bp+W2NOhZoRvMUjMZzlNpraVesZqt+WnXEq0QMt
	21/OvW6VbMx4hqwv2fAv//ycH3WXUojFbWgJTTc7jbwONNgbgmzUybXo4Ea9HVG/
	qtqadtjOfIpK0vDRA3BxoPxnxqLCTL/tHcm0n+qSRbM82RFxtblQ17YOfWum1ABB
	0X55U+xHdxCcj6Tc3iYO7ZjbuKfhj1D78S3g6Iw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9KYBCXogruwFMu+WiS6SwN07w3d+sRa3GLR+00WwwYM=:We2jSTTWhsa3UnWy2oyA3Vx2lOoyJeYa0bTssdwnqD8=;
X-ME-Sender: <xms:Fb4OayPcXe6aTyu6nQt5fcoj0hrGNo4HeU31BCcagKSevlDD2e4Q2A>
    <xme:Fb4Oayk0yzF6pzQ55BceBvZHcGMOo7BbhESjL15WG9MS7nq02lf0emSKJkCuJzGS3
    ZxznZfcpua4O6kJ9_a1od7sYjRb94VTvRas7c6R_c1ni4o4hfeJEzts>
X-ME-Received: <xmr:Fb4Oa9Xw787lYwL563mzQY6gdIfIRwJjRWmrM7ze40_MooWHGDp8b0N-WCE>
X-ME-Proxy-Cause: dmFkZTFtMMYSM3THGm5plAUDtQJmZKCxc7W8H0ITdaBhowHxYW8eWvF1zIo6sP4nikvFa2
    3drIbQ5+vvHwjvACEZu4BkR2JnK1PqjDgO7ogMp0C6huXDlxhmZosi5qY9SsvrVUbsMVrv
    vP1pSV6OLTSV8bfA7+gmPBi40uQdN7JlWflP+OsauBVXYMIG6y0EyfWeXPVMAwrTTFH2AP
    +3gNpk/pSaxQktVA/pRJnCtU/9dSYcXbpq83aoeles4FWRl/kMQ76AJUR/e3ZXL26gOBb9
    M3DWz/yFm7qEx/voJvoDpOIBISaYQG1kxm3wyGNmYHHz2iTWC09KeTI8g9xQPIArHAdsdL
    CQkYpiOZan5LkB6OuWiHadUDquXgUcz8Miq//umd8mnSthLDf1j6Qv7SsEbtalHZdeGyEj
    kBq8EeCISFNgBngBYrlYFCXFaSghbJcCi8izCVUK0XcpfVz+/Ks2NUSzEBUl4OHzZKxgMY
    TAq439qceab6rEKkbSg5rz+OfGSF6Ry5QOiY9H+zy2w9Gtdz3rSzCiRoi9SOSSE9WMYGhx
    0npa9gAHDzu9ghA6oMfqciJH4JoOz5rcJLGCICYbfB0+ZVQe88bHGmghoQGAhiejvFy0mK
    wVr2DcD8udmcxHCXrJ0hSFeyCVJH7nlOpzjrwgEyGGk4O7u2s7FhKxQeQ/1w
X-ME-Proxy: <xmx:Fb4Oa5KP9i4LYxj83XtL-7ovfRcTP7UVsn4AAaZOAg_SfmU_x7iq4g>
    <xmx:Fb4Oa5bpikjWvJPXrxkSk8CepDZU8Q3Qe-CJxbfa02dTMb5IcB_fyQ>
    <xmx:Fb4Oa1Qsmx1oECCcECbRUXBZgxH3gW_N-nRgkzfj8jkn6IfUN2NEyA>
    <xmx:Fb4Oa5hogRJ3AIuylUphWvahQswFnYGvRxyrTykYce8zbG-URiUsIg>
    <xmx:Fb4Oa5VQc8HcOOVNVDa7119sXYs3F4LBaB530UjUJs1PTOOGE1jUw7-J>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 07:31:16 -0500 (EST)
Date: Tue, 1 Dec 2026 13:31:14 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	linux-nvme@lists.infradead.org,
	Alistair Francis <alistair.francis@wdc.com>,
	Martin Belanger <martin.belanger@dell.com>,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
Message-ID: <aw6-EhjhIh5TuHIt@krikkit>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit>
 <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>

2026-11-09, 07:14:01 -0500, Martin Belanger wrote:
> Hi Sabrina,
> 
> On 11/6/26 16:40, Sabrina Dubroca wrote:
> > I'm on a medical break so I won't be able to give this a proper review
> > for another week or two, but since it keeps landing in my inbox, I
> > want to make a comment.
> [...]
> > So this is kind of a "can we slow down until we agree that we
> > really want that?"
> 
> I am sorry to hear that. I hope you feel better soon. There is no
> hurry. I will not send a new version before we agree on the
> direction.

Thanks. I'm back now, I'm not fully caught up on everything but
getting there.


> >> kTLS does not currently handle TLS 1.3 KeyUpdate. It never sends a
> >> KeyUpdate.
> >
> > Because it isn't meant to handle any part of the handshake at all,
> > just the record layer.
> [...]
> > So what you're proposing is a very fundamental change to how kTLS
> > works, I'm not convinced we want to go this way.
> 
> KeyUpdate is a handshake message, but it changes only record layer
> state: the traffic key and the record sequence number. The new
> secret is one HKDF-Expand-Label of the current one. Nothing else from
> the handshake is needed.

"nothing else but change the keys" is already significant IMO, even if
recomputing them is quite simple.

> > If userspace libraries don't do the right thing, we can fix the
> > libraries.
> 
> I agree. The main users of this series are kernel consumers:
> NVMe/TCP (host and target) and sunrpc (client and nfsd). They have
> no user-space process above the socket. tlshd does the handshake,
> hands the keys to the kernel and exits.

Not a TLS expert (beyond what's in the kernel), but that feels wrong.

> > And that can't be handled with the existing handshake subsystem?
> 
> Not without new problems:
> 
> - A handshake daemon cannot write the KeyUpdate record to a kernel
>   socket. It has no file descriptor for it.

That sounds like something is missing in net/handshake.

> - NVMe/TCP sets sk_set_memalloc() on its sockets so that it can
>   write out pages under memory pressure. A daemon has no such
>   guarantee. With root or swap on NVMe/TCP, the daemon can wait for
>   a page-in from the queue that waits for the daemon. An upcall or a
>   reconnect every few minutes makes this deadlock possible every few
>   minutes.

Is swap on NVMe/TCP really a thing? This whole paragraph sounds
bonkers to me.

> - The traffic secrets must reach the kernel in any design. If each
>   consumer does the KeyUpdate itself, NVMe/TCP, nvmet-tcp, sunrpc,
>   nfsd and every future kTLS consumer need the same state machine.
>   In kTLS it is one implementation, which user-space applications
>   can use too.

I think almost all of it could be in net/handshake.

> >> the 2^24 limit can be reached in less than 10 minutes in many cases.
> >
> > My math says that's 28k records/second, it's a lot.
> 
> Storage traffic is different from HTTPS. The NVMe/TCP host sends one
> TLS record per command, and a 4 KiB read is a 72-byte record. The
> record count follows I/O operations, not bytes. 28k operations per
> second on one queue is normal for NVMe. I measured one queue reaching
> 2^24 records in about 80 seconds. Connections stay up as long as the

I know rekeys in 1.3 are pretty lightweight, but this feels kind of
silly.

> host does, so even at 1000 records per second the limit comes after
> about 4.7 hours.
> 
> Without KeyUpdate, the consumer must reconnect at the limit. For
> NVMe/TCP this tears down all queues of the controller, stops the I/O
> in flight and repeats every handshake. NVMe/TCP is storage for
> critical systems: databases for banking and stock trading, AI
> training data, and systems that hold personal data. These systems
> cannot reset their storage every few minutes.
> 
> > I'm not yet convinced this is a strong enough argument to justify
> > changing the model under which ktls operates
> 
> RFC 9846 4.7.3: after a KeyUpdate with update_requested, the receiver
> MUST send its own KeyUpdate "prior to sending its next Application
> Data record". If a sendmsg() or sendfile() is in progress on another
> thread, nothing above kTLS can stop it before its next record. kTLS
> checks before each record.

And the next paragraph says "oh well there may be some messages in
flight", so I don't understand what difference it makes to stop a few
records earlier.
"rekey ASAP" sure, anything else makes no sense to me.


[answering your new message here, since it arrived as I was finishing this:]
> The series is not only for kernel consumers. User-space libraries
> benefit as well.

Not much, since they can't rely on the new feature being present. So
they will still have to implement everything needed to handle rekeys
in userspace.

> A library above kTLS cannot count records
> precisely, because the kernel splits and merges the bytes it writes.

Yeah, you're not meant to do that, but you get getsockopt() and get
the recseq back.

> It also cannot place a KeyUpdate at an exact point in the record
> stream.

Why not?

> With the series, GnuTLS or OpenSSL can register the traffic
> secrets when they install the kTLS keys. The kernel then handles
> KeyUpdate in both directions, also for sendfile() and splice().
> Without the secrets, nothing changes.

Stealing handshake messages under a full TLS implementation's feet
doesn't seem right.

> If the direction is acceptable, I would like to post v7 before
> net-next closes for the 7.5 merge window. v7 drops TLS_TX_KEY_UPDATE
> and addresses the Sashiko findings on v6. If you still have doubts,
> I will wait for your review and not post v7.

I'm not convinced right now.

If we end up going further with this approach, please CC some crypto
folks on at least the first patch, so they can comment on that bit. At
least the maintainers of lib/crypto, maybe also Herbert Xu (crypto/).

-- 
Sabrina
