Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120334;
	b=yTDTcHnYec2+kRVxkayDVYDQE9RT75SiUtYIyFZc7iMxT+d3nT1rEi3dgexwmb6WayhT
	 e5SqjB2b9TVx4pG7+kdho7VqbHDTrAw7BkiuP7HAxZpFVdhGP0BF1TJT51ftb5LOLmaMx
	 fRYw8G9MpLVcoilcAIx7S/vBVaJeYuSr/PkprBia5fnRSniBUNP4SVzhQEXD3w8pLkeCM
	 dH1DXxLzd6J9bCJn+Xh97TDymqmeVxkWPyqRZXD0x/I+q0XL5qPJo6MpoqS57ume5+v/G
	 kKQANkoNt40dSfdmRBfUnEVFKWfyov6HM1YLNBk44Bmk3tiIWyJY7o07aIxm4V2MYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
	b=NpNR8/9g8aiJQhp0ihEgcNq5tyLBTmIMNyKffc70omBXn7jQm8KbM/aF246TK+JzNY2v
	 kIZ4oP3grJP0saDrCKy3I8eZPfVKepwkXHIotcLlqYER1YBu0Lce5QXPDFExAhj2PsPLt
	 8AkVmh+6z+QSO0b00fMoC2VK7mEIa/GMmCFWLDViRdFFNq2H9HTFXSD77PeyxDVdjpRIK
	 SOQXnBI0LcuIU5EXq0abXp9lQx217/PmkeLx6t5/hsk9+hmn1RZgzTutOrrEkEXCSNBI8
	 p7enXON/ayeM3uHdTfiVVOkXPR6rldGI9F1pkjWdEN7P2vC4chPdI8PI+5cGALiQxEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1IuhuAl;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66F3606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Sun, 13 Dec 2026 00:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1IuhuAl
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-923e8a3a857so21961736d6.3
        for <kernel-tls-handshake@lists.linux.dev>; Sat, 12 Dec 2026 16:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120333; x=1797725133; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=r1IuhuAlmazT8ZCOLB+kKNAYFY9PHcBviSHuNiu8++umulG/XTWMdwQVopJZxbTCTO
         gTKmOKOynMPzcPq0A8vBJXREr54e5N/hygopx2/ezFzVd3Se3buaHwNholx5CmT/caWd
         auDd3p5+Dxg5FAUFB/wrqmuqYRtApyhEic2Rpo8c96ateFNaRKKU9UeP0ouC4pjqu5IQ
         TMp5cGzZ9iW0F/dOcuAxKQbJoOonXVwxVoDR+PLPkp7rPSqngqUcldxFkFofpqcY5qNK
         vpkpAu3GuVN/HQrnw8VdtsrsneNeYtCLRGrjmNu6vZZa7lhr65xPzhoaBDjKwkaHqOjo
         AD5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120333; x=1797725133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=A/Z05RCiA5VyGOyoxah8cIzaD4wBghN3ymMcxHliBV6iOpseKoMJP/+KYYgR6aTmHn
         K7JokM4EOzuDkaGf4z7jB61f43IMiM4pRyPiiruVL/LV18isgMJeejb2nGfMHXStu5Ow
         gDtLEhKqSWzIgfQePnG3mCCG7xuXXDM9hRdeKvOugIgbOD0U2TlZm9gN6kaPibIujXB1
         ZS4XBhVvY4lW72FbaiTtsIJeri+TGA+sXEgBer1Wv+8qRgzr4QSZ9pHpoeOg8XvAFBin
         /1DL5dI8GJ+pptQXGAhHmIjRgJevb32yVjGQHbY7ESOv/M1eWM+fgriBe7R6vfMgHXoG
         QPZA==
X-Forwarded-Encrypted: i=1; AL+hErGJt+T9G5cZYNTgV2qoP+hESwY7s3C+n7K2jgvfjZBcEJOQTeowQ6pEw0aHiA4M0gGfPoamMqnA8NCn2GVaO7BLQGVgyQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zFJrSP3z/pO62psbziKxTymdwPRIRS2e3iaVTv5IuygdG2xrg
	U8MUsRlPuo95XUDwtP27FiRpBihNwTco8XMZ66r3gCyQsGBUVjKaFW1k
X-Gm-Gg: AZFdTZcQcokEQe8CkIkSltQQH1aM3T2bW+Sukjt452tAvLf1Xk+CzQu6QFKT6lHxTGj
	8I/6BpHX+5SZpWPbgP2AkL5K0sgn4r4Kki6HqlbYoG8bdvGyCWXxGTWuLv0FMGnOUyEtDKFpKXy
	w5L/wBPMWxJEXVal4Y+PMmz6I/lGKwjBXLKtusoQ/gMD/XUpv46eEXq8PQHoxVSxxsEkgmzfo+0
	yxjlJkj/KWbS3LC0MBxqbR+Py8NcdQWl6WPhiVYqGGRX4vYtsf2wNk28qDRCn+s1uRpkZlBMeIx
	2UDTXJmZnzcLZEobJLPedAXXJOXSjMRP43LzHEedENwWa76/+8iHib/Jar1RN8ju2HwtqU8RHqp
	FOD81AgekPk3GJURFDqjQ2jhpWSL9uk71I3JhlPhEOUMoV3DxbyqQlcNs1UTxnWxtUXHDuovhtV
	TWOL7kmM8itDe0EYRk/zfgNstTySkbH3KbxfAImlLF3Q5J8Vt+ePn+VV4CPoZTckJuYWXkXc7WX
	VQl+3ZtfNctBH+Ouw4lcA422Fhyp4lriEykFJvWSTiEkJRT0iMkUXNc0uECogWUpqHM2jcsvv9/
	5NxvsWmxDcxfDrlmvdjNW10UXyho842RHm+He6SheUK/H5S9kqLdKQge6ferjQUtonUgUbAjEAH
	nDxeVgg8ivo102ASh7Ygd5ATTJkPNewZ9BqgDP9OvBkNcs5eJ7t2Pak2+0VauZNbHGP3LaLA=
X-Received: by 2002:a05:620a:44d4:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94b0037edc8mr414627885a.54.1797120332491;
        Sat, 12 Dec 2026 16:05:32 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:31 -0800 (PST)
From: Xin Long <lucien.xin@gmail.com>
To: network dev <netdev@vger.kernel.org>,
	quic@lists.linux.dev
Cc: davem@davemloft.net,
	kuba@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Stefan Metzmacher <metze@samba.org>,
	Moritz Buhl <mbuhl@openbsd.org>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Pengtao He <hepengtao@xiaomi.com>,
	Thomas Dreibholz <dreibh@simula.no>,
	Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yaroslav Syrytsia <me@ys.lc>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Hiroshi Ioka <hirochachacha@gmail.com>,
	Cristian Calin <cristian.calin@simplekube.ro>,
	Marc Blanchet <marc.blanchet@viagenie.ca>,
	Geliang Tang <geliang@kernel.org>,
	linux-cifs@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	Henrique Carvalho <henrique.carvalho@suse.com>,
	kernel-tls-handshake@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Steve Dickson <steved@redhat.com>,
	Hannes Reinecke <hare@suse.de>,
	Alexander Aring <aahringo@redhat.com>,
	David Howells <dhowells@redhat.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	John Ericson <mail@johnericson.me>,
	Cong Wang <xiyou.wangcong@gmail.com>,
	"D . Wythe" <alibuda@linux.alibaba.com>,
	Jason Baron <jbaron@akamai.com>,
	illiliti <illiliti@protonmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Daniel Stenberg <daniel@haxx.se>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	mef@scarletmail.rutgers.edu,
	paul@jakma.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next 00/15] net: implement QUIC data path, socket APIs, and documentation
Date: Sat, 12 Dec 2026 19:03:45 -0500
Message-ID: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a detailed introduction, architecture, interface, use cases, and test
coverage information, please refer to the cover letter of patchset [1].

Patches
=======

Note: This implementation is organized into five parts and submitted across
two patchsets for review. This patchset includes Parts 3–5, while Parts 1–2
were submitted in the patchset [1].

Due to the large size of patchset, selftests in Part 5 will be submitted
separately in a dedicated patchset.

1. Infrastructure (2):

  net: define IPPROTO_QUIC and SOL_QUIC constants
  net: build socket infrastructure for QUIC protocol

2. Subcomponents (13):

  quic: provide common utilities and data structures
  quic: provide family ops for address and protocol
  quic: provide quic.h header files for kernel and userspace
  quic: add stream management
  quic: add connection id management
  quic: add path management
  quic: add congestion control
  quic: add packet number space
  quic: add crypto key derivation and installation
  quic: add crypto packet encryption and decryption
  quic: add timer management
  quic: add packet builder base
  quic: add packet parser base

3. Data Processing (8):

  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions

4. Socket APIs (6):

  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs

5. Documentation and Selftests (3):

  Documentation: describe QUIC protocol interface in quic.rst
  quic: create sample test using handshake APIs for kernel consumers
  selftests: net: add tests for QUIC protocol

References
==========

[1] https://lore.kernel.org/netdev/cover.1795393690.git.lucien.xin@gmail.com/

Xin Long (15):
  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions
  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs
  Documentation: describe QUIC protocol interface in quic.rst

 Documentation/networking/index.rst |    1 +
 Documentation/networking/quic.rst  |  194 ++
 MAINTAINERS                        |    1 +
 net/quic/Makefile                  |    3 +-
 net/quic/connid.c                  |   64 +-
 net/quic/crypto.c                  |   18 +-
 net/quic/crypto.h                  |   13 +-
 net/quic/family.c                  |  316 ++-
 net/quic/family.h                  |   10 +
 net/quic/frame.c                   | 3578 ++++++++++++++++++++++++++++
 net/quic/frame.h                   |  231 ++
 net/quic/inqueue.c                 |  744 ++++++
 net/quic/inqueue.h                 |   66 +
 net/quic/outqueue.c                | 1640 +++++++++++++
 net/quic/outqueue.h                |  129 +
 net/quic/packet.c                  | 2149 ++++++++++++++++-
 net/quic/packet.h                  |   21 +-
 net/quic/path.c                    |   13 +
 net/quic/path.h                    |    4 +
 net/quic/pnspace.h                 |    6 +
 net/quic/protocol.c                |  377 ++-
 net/quic/protocol.h                |    2 +
 net/quic/socket.c                  | 2641 +++++++++++++++++++-
 net/quic/socket.h                  |   30 +-
 net/quic/stream.c                  |   46 +-
 net/quic/stream.h                  |    7 +-
 net/quic/timer.c                   |   74 +
 27 files changed, 12143 insertions(+), 235 deletions(-)
 create mode 100644 Documentation/networking/quic.rst
 create mode 100644 net/quic/frame.c
 create mode 100644 net/quic/frame.h
 create mode 100644 net/quic/inqueue.c
 create mode 100644 net/quic/inqueue.h
 create mode 100644 net/quic/outqueue.c
 create mode 100644 net/quic/outqueue.h

-- 
2.47.1

