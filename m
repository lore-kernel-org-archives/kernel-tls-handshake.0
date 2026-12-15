Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350941;
	b=wpguWodqekJbw+XZeRPksANu8S5hIJqPbFgAzQOODAza9mSD/cdKlTUztu+vQ12YH78v
	 3S+8g0HXDfw/s0Lf+L2qFV/hL3SpRo132wtJj8hW+BKKmJMFU8NbzKu10tYe0Zky+Wj5M
	 pUYHP9eplDM4gYQx7lOA3+vQJziL+Bpuzr4rcg0K/Se3Klxmyt++zFTu5Nf+6dPIGB8Y0
	 2NpxbNW6b38IJK6sK7+0v2+VlvkTikBBJo6kgVGwVFHkoiqqRqjIFxZdEvANEu2lBjqyD
	 1dIcYcuffKIS0cGr6N35wTaeQ4iX+EqlsW9iyK5snvwYSW3ZVeyDLsXcUzAW5NckIHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
	b=ql88bDjc4IADeRELYcvhZ8rZD3fX+CF+g9Vq/oU1vlo7C6bSVj+x4CJG9FgZKBq0C11o
	 PqnbJb1Tfb+4g+BQTLaZ5diRqeE8ajY8/soSGNmQn0ktredmAlkHsEhsF0w5ijXq3dhE2
	 mqXdgN67K+umgY21XovMw7NUiOvBlt7k2OLpTSbIK06nvda26iXo1AdcOEz3B7ezQvrhS
	 T0dFWhBF79HdEa36OluMK4YChbJ8mPwTd/pgZpZDZVoaDKLqgClvEdRNIhSZPWkSKqWqS
	 wWCChSrYiCiuCmkziNkQevhJdzv//LilXM6MZZRhFmqPRBEOYLeKVKh4/N6ljQA8hGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LCzhk58h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76926606A31F
	for <kernel-tls-handshake@lists.linux.dev>; Tue, 15 Dec 2026 16:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76926606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LCzhk58h
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso475689a91.2
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 15 Dec 2026 08:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797350941; cv=none;
        d=google.com; s=arc-20260327;
        b=Z5q4JRY0G0r03jdgPYOLl3gXZUByHLQtos1IXg5U/j6qi8vuSCgGV1gFS4si/ZFikH
         ixrU++0ggPhUC5A+JUty2dGeo3F2Uk4vdURm3j6FgNB3Uv++DtAWeUGZmmIYL9yUn/uh
         3B7cB5h9kMxOO8xrqStEMtKX+2JuLsuvdGuyv23rBfSjRLxpXecrPyxk7lfUqOq7Bv72
         rpQ7dpSHgh9HdlkkvQ/sn3uTEFJQZk8HdmtiEQXRDW72LsCx1+R3Qk+7vZAJ7yrVUnZA
         8aJJLp+vxssfHYcVSJFFWrq9/0M9RywBTHLJx25rdZezpDUu43X8dJptJscgF+VTyg8u
         HJgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        fh=63KcrhjCwWq+v4JIi6+5zStpIAI2EjID8lfsJq4BM6s=;
        b=Ujt0v6hol0uEsFsyh+KfNKrgwASTGiI6RJtYIGIMe0aEWik6gclwXOzKYwm5K2g8vJ
         iaCYHdsCCSpgUPIbjeqW8YACM2jvN1My4GU0TzRSu78EQu/zauOwc1U10VSIA6QLzSLm
         bexYYnc9hpzSev5vpwfCr5Xf8py4XrMbT9xGzIOftQDz4b4M+BtLl6RtQm3tR5sr9sR7
         oAYgDC1x8YBR5r4O5U5Jx12N51CUYG+jFx3jPBY5sRmcBomf90zkKFpDwznW0tg6xPIB
         8w84LA9k4dw2duBuxn/msJMoF/IbhjKDsi558urwKDfKohydd0Y9Xxn96K5frxRxtEGV
         OROg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350941; x=1797955741; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        b=LCzhk58hKzOPuugAkr7RJEPfARjqoY55Zj/8kx2vP5myGA6fNcSUIJT1QDhWZOsW6B
         a5hCMzUCiJhcPa6WYF3pXeqyoeWiS0X0TKneln03MTHjphIiby1dU2K1RyFFYNbHTDOG
         wEUumpY1QPAu24e3OTsbVov0wqzZFkYNr+4aUzHkenf592sMDIxBPAorfaTU/3+BjkMW
         Plsp19F/eWOlwqn/Mbi9iufIsa+pSkP9mz/DFK7nBQlJpQ5xwG4ajSvL5nC8aijgIor6
         cHywi8gRVdgj2l4lOQyyv38uqC1i92Mg7AvE1CFWHQ7ZGcxB3C3YE2y80ukqAAus+gJ7
         nMBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350941; x=1797955741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        b=pLkIZBQxu6V/AoUmd9VXzvRNkpDD2h3bs6sLqSy8gVmqbrqzNaQpFzAS5aDe5tELf/
         T0RAZwS4Miah0ibUXYyODltNHDg5DHBi3bpjGTalaRQyIHL4We4+lGRPO5fPq6mXN83F
         LnaIar7A6Yzgxc7AkAWP6Zcru9TzV63l7ZjIbGl68YuAvszHQSJNeHYTE0qVN1qp2RnF
         TrvEi4KxiAVFwxQ5EY9NSKlQIBHf2RkFKvbKrVLk1fEHXZFuDr4FvyHcUbIgbcmtPhuc
         zeS/Nw1/hhNAMOV3S1I2AAFmLt/xEUaoXRPSzhTOTTpbme3NK/hrY8OB3CjQRDFehrg/
         GGSg==
X-Forwarded-Encrypted: i=1; AL+hErGm4dZiPKDEDtZjc96ggwcSYoo5iESO8XMgbESXoAoQCDBL+xsS/kUhGBvpcRNBnnfKnEhYHZ9gx7i8CbIcwoQNVgbUaw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9miyZrp7iv/jQhEuO3L4MB4i7PETMC0uVTq0Xp49lX2J5zBA9
	oF5RDyBxMs79Jof559ZuqEuALRsRTUOL4z8WInCbXli6B7FNkdrxfWJmhQF0kK5V1VqlPmtkpT3
	97CbR2v8PpHHpql4SGMB/2TlLYDRzVLQ=
X-Gm-Gg: AZFdTZcpnkYDXcOdEDDsYJ2TDhJH2aFDsISBDp58d/oQ8NuOOXeziAOvf0EBwqn7+a1
	MRuEgdfWtmI9kUtd7qVZQkg+EAC0CJGqKIipop8vm2ycQvJo32eH6VsWvYDCQU5b5sgo9FWiURq
	muST+kPpDwDRMO3jfoJHFVCIRIcbG4bUBAns6S0dasevgPOMnX1GX1Jb9oxS4zXhzV+VlYmpfD/
	FnoOjx+/ytSFmO7sLM+/ljlKJLeRWtIMggtpTX0zaYeqQUSTd0Zsh3lUnYzd/6/bXtoqJ1TgQYf
	a2s2OdUp+glIam96dNjKiLjameVvwizw/TglqoYxqG/LfGKn7yjsWhxZoPDAQpUJjF+3amK+3JR
	w+W7N8qSJuXGFO2pfAK4Zrl29786Widdjybjo4gBaPWEpSZ9MJkVym1iRDm5kN3IaFHB13725Da
	z7ndID8gNa8tZgpxSSbBXf6JO23gvW6vsopmwqWWloYE0x80IOWFjz9st2i0SbxTJQ22Uoge0KO
	QeD3GMpj7z3etlmctA=
X-Received: by 2002:a17:90a:ec84:b0:3b3:b71e:b2f3 with SMTP id
 98e67ed59e1d1-3b8ea02f383mr8742358a91.45.1797350940618; Tue, 15 Dec 2026
 08:09:00 -0800 (PST)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797120240.git.lucien.xin@gmail.com>
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 15 Dec 2026 11:08:49 -0500
X-Gm-Features: Aa3M54qdG09Z7mnaZzbgv5M3rpo1elGCssWnAWgMmZb5mvXdCQC2ns94oOL4cQU
Message-ID: <CADvbK_fENGtQXvaxxWcEj=FXm=ajOLK1RE6eDtLaFNJyb=7R1g@mail.gmail.com>
Subject: Re: [PATCH net-next 00/15] net: implement QUIC data path, socket
 APIs, and documentation
To: network dev <netdev@vger.kernel.org>, quic@lists.linux.dev
Cc: davem@davemloft.net, kuba@kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Stefan Metzmacher <metze@samba.org>, Moritz Buhl <mbuhl@openbsd.org>, Tyler Fanelli <tfanelli@redhat.com>, 
	Pengtao He <hepengtao@xiaomi.com>, Thomas Dreibholz <dreibh@simula.no>, 
	Jamie Bainbridge <jamie.bainbridge@gmail.com>, =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>, 
	Yaroslav Syrytsia <me@ys.lc>, Shardul Bankar <shardul.b@mpiricsoftware.com>, 
	Hiroshi Ioka <hirochachacha@gmail.com>, Cristian Calin <cristian.calin@simplekube.ro>, 
	Marc Blanchet <marc.blanchet@viagenie.ca>, Geliang Tang <geliang@kernel.org>, 
	linux-cifs@vger.kernel.org, Paulo Alcantara <pc@manguebit.org>, 
	Namjae Jeon <linkinjeon@kernel.org>, Tom Talpey <tom@talpey.com>, 
	Henrique Carvalho <henrique.carvalho@suse.com>, kernel-tls-handshake@lists.linux.dev, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Steve Dickson <steved@redhat.com>, 
	Hannes Reinecke <hare@suse.de>, Alexander Aring <aahringo@redhat.com>, David Howells <dhowells@redhat.com>, 
	Matthieu Baerts <matttbe@kernel.org>, John Ericson <mail@johnericson.me>, 
	Cong Wang <xiyou.wangcong@gmail.com>, "D . Wythe" <alibuda@linux.alibaba.com>, 
	Jason Baron <jbaron@akamai.com>, illiliti <illiliti@protonmail.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Daniel Stenberg <daniel@haxx.se>, Andy Gospodarek <andrew.gospodarek@broadcom.com>, 
	mef@scarletmail.rutgers.edu, paul@jakma.org, 
	Kuniyuki Iwashima <kuniyu@google.com>, Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 7:05=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wro=
te:
>
> For a detailed introduction, architecture, interface, use cases, and test
> coverage information, please refer to the cover letter of patchset [1].
>
> Patches
> =3D=3D=3D=3D=3D=3D=3D
>
> Note: This implementation is organized into five parts and submitted acro=
ss
> two patchsets for review. This patchset includes Parts 3=E2=80=935, while=
 Parts 1=E2=80=932
> were submitted in the patchset [1].
>
> Due to the large size of patchset, selftests in Part 5 will be submitted
> separately in a dedicated patchset.
>
> 1. Infrastructure (2):
>
>   net: define IPPROTO_QUIC and SOL_QUIC constants
>   net: build socket infrastructure for QUIC protocol
>
> 2. Subcomponents (13):
>
>   quic: provide common utilities and data structures
>   quic: provide family ops for address and protocol
>   quic: provide quic.h header files for kernel and userspace
>   quic: add stream management
>   quic: add connection id management
>   quic: add path management
>   quic: add congestion control
>   quic: add packet number space
>   quic: add crypto key derivation and installation
>   quic: add crypto packet encryption and decryption
>   quic: add timer management
>   quic: add packet builder base
>   quic: add packet parser base
>
> 3. Data Processing (8):
>
>   quic: add frame encoder and decoder base
>   quic: implement outqueue transmission and flow control
>   quic: implement outqueue sack and retransmission
>   quic: implement inqueue receiving and flow control
>   quic: implement frame creation functions
>   quic: implement frame processing functions
>   quic: implement packet creation functions
>   quic: implement packet processing functions
>
> 4. Socket APIs (6):
>
>   quic: support bind/listen/connect/accept/close()
>   quic: support sendmsg() and recvmsg()
>   quic: support socket options related to interaction after handshake
>   quic: support socket options related to settings prior to handshake
>   quic: support socket options related to setup during handshake
>   quic: support socket ioctls and socket dump via procfs
>
> 5. Documentation and Selftests (3):
>
>   Documentation: describe QUIC protocol interface in quic.rst
>   quic: create sample test using handshake APIs for kernel consumers
>   selftests: net: add tests for QUIC protocol
>
> References
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [1] https://lore.kernel.org/netdev/cover.1795393690.git.lucien.xin@gmail.=
com/
>
> Xin Long (15):
>   quic: add frame encoder and decoder base
>   quic: implement outqueue transmission and flow control
>   quic: implement outqueue sack and retransmission
>   quic: implement inqueue receiving and flow control
>   quic: implement frame creation functions
>   quic: implement frame processing functions
>   quic: implement packet creation functions
>   quic: implement packet processing functions
>   quic: support bind/listen/connect/accept/close()
>   quic: support sendmsg() and recvmsg()
>   quic: support socket options related to interaction after handshake
>   quic: support socket options related to settings prior to handshake
>   quic: support socket options related to setup during handshake
>   quic: support socket ioctls and socket dump via procfs
>   Documentation: describe QUIC protocol interface in quic.rst
>
>  Documentation/networking/index.rst |    1 +
>  Documentation/networking/quic.rst  |  194 ++
>  MAINTAINERS                        |    1 +
>  net/quic/Makefile                  |    3 +-
>  net/quic/connid.c                  |   64 +-
>  net/quic/crypto.c                  |   18 +-
>  net/quic/crypto.h                  |   13 +-
>  net/quic/family.c                  |  316 ++-
>  net/quic/family.h                  |   10 +
>  net/quic/frame.c                   | 3578 ++++++++++++++++++++++++++++
>  net/quic/frame.h                   |  231 ++
>  net/quic/inqueue.c                 |  744 ++++++
>  net/quic/inqueue.h                 |   66 +
>  net/quic/outqueue.c                | 1640 +++++++++++++
>  net/quic/outqueue.h                |  129 +
>  net/quic/packet.c                  | 2149 ++++++++++++++++-
>  net/quic/packet.h                  |   21 +-
>  net/quic/path.c                    |   13 +
>  net/quic/path.h                    |    4 +
>  net/quic/pnspace.h                 |    6 +
>  net/quic/protocol.c                |  377 ++-
>  net/quic/protocol.h                |    2 +
>  net/quic/socket.c                  | 2641 +++++++++++++++++++-
>  net/quic/socket.h                  |   30 +-
>  net/quic/stream.c                  |   46 +-
>  net/quic/stream.h                  |    7 +-
>  net/quic/timer.c                   |   74 +
>  27 files changed, 12143 insertions(+), 235 deletions(-)
>  create mode 100644 Documentation/networking/quic.rst
>  create mode 100644 net/quic/frame.c
>  create mode 100644 net/quic/frame.h
>  create mode 100644 net/quic/inqueue.c
>  create mode 100644 net/quic/inqueue.h
>  create mode 100644 net/quic/outqueue.c
>  create mode 100644 net/quic/outqueue.h
>
> --
> 2.47.1
>

The Critical one finding in patch 08/15 from [1] looks valid. I'll post v2
to address it, along with any other valid findings, after completing the
review.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.gi=
t.lucien.xin%40gmail.com

Thanks.

pw-bot: cr
