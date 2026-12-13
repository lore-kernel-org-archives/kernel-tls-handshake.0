Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120373;
	b=mNm2Ay+FhIrZ4CKm56xszCCN7q8VWeR1Nj9Eem8u//IPXI+v5/uJRBpcruk/iUxZ8m82
	 KMZ9G5tSPioNIL9L9esnP/LngN/AiCvWrwf1rOrmPU8UOth7HNttH6EV13R2YOOlOUb1c
	 l3NIi3b29G33UNx8VckH1tA4Lt7NHRFVd+si0PC+ppDjEDkju/EJ/rmy5tF4Pzbz7DdoH
	 hhYECHXLVnvWYhPRQjV7AOYs5YFrfah751E4bjEiZS9Wg2FLR9rdbWdNVYLCxaNBXOj7f
	 Prd5CP9MfTbzcXXt0G5U3W9pGrNqooMCLAO68HzgmXcXlsbp3fIkopPTrZLAW1so2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
	b=gEH9GRl0l5FlEP6SBTrdKHO6st6YXpaHHMVP6CsADND9qUj3t757xlFSXUa+bTB7xwKh
	 qbfrpaFKnUJW9yA1L3LiQLoQlu8iD5i9JrH5mwnRAT7PuR6rW0/PnfuGOMZ3V0igya0io
	 084sx9P6rMzJxvNpkZYHdNDWZ/FWoRoTnWHc9j12cbxV2G0Sfa0EVGJcwgCo0xb65QLux
	 ahhCKo0NXnK2wmDCt6dp/FE7VmQNavwpBp+f7Jx7M+rn3wAdtTTGzL1MScrgj/lg3rcED
	 wXq7aaCF8GL+eImy/hQd8jW8edN5yUdmxEsJb60BB8BSNFsNk36Dapm3kKqSKWTP7PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yzxl15Rd;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703D6606A33E
	for <kernel-tls-handshake@lists.linux.dev>; Sun, 13 Dec 2026 00:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703D6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yzxl15Rd
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94962d80d34so139364485a.2
        for <kernel-tls-handshake@lists.linux.dev>; Sat, 12 Dec 2026 16:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120372; x=1797725172; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
        b=Yzxl15RdhmFAO/74npQ85PuX3MqCDHJuufcGWaz66UkfBVRYAlPVTcgQXmQDIVT8gY
         JmDPXV8TKYcVVRADQXxrnauBTsbFoM9Oy8x08vSH+GQnLsmEpEcoLqNJzO2PWEXDEYcy
         nLWO8HV1FaeowPe3B93QYVArzmwxverBTZOyWt9g5ZH/j7vL/8WkNUB2M2eRO8QNz/Ze
         r9sVLskqrAEN3A6Xe20c8xrZbrAFMghTNsQ0/OIQTLA+wjt2+jvEl37tAUuGxf2jPvdX
         kPoNNK2OxPSXgcvanxKb9Kqovn7Mf3rsqkvkpLd6/YQbnJw7YTdOL+y6uCibQRnT6aDn
         6q0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120372; x=1797725172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
        b=kSpZeyVVulLayCDvt/Wn2tA9qJSvjz1uwcsanozNM6ROWA1jo0nfiNVrH7iIB0yfC1
         UZJ2XL2Ygx65cd52VJZt2r8BktlgBZwd9EhIS6WWvV65tPTOOtNG602mX0loz3GCIYTX
         FNNbSzF4e5PJ+52aVvm5rwcwSnEpkRLfsGNa/ODXwbYhBE7Uqhj63uKnaHfQGdi8pTpe
         fZxcghGIhAWIY4bP6Ur/D5DmllCctyszJqsVzTEpxafHhwMAQfQSLzH/0z56ROTjr8iL
         DD3DUerzIvX2s22ZF1RZnRh0tSohphIGVMzr7kIqtfcC4EtorCWXp0c/vKxo+BjCJWoZ
         +E8Q==
X-Forwarded-Encrypted: i=1; AL+hErE76+tOnvukXYnId5E4X6nS4UgzIpOajSPUhmG54duaRxGGTJRIAQYlOpJbtj4bc1OUUZFplmylD13GWiB7+c2zv5m/1g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Un7cWkBigczCVpxkBlNKgh1XmgyWSh5TfCrGg+zp1/3L8c8tK
	elB++6Ardg7g14L/GbWCi1oiq6+eThUmhRfK+MK0AYDE3w+TE9PWI79x
X-Gm-Gg: AZFdTZdzwD20UUe93ErgIluw0BMV8Se9uHUnIu/XaR8u6ssi45LQem7xZcO3gegE5+a
	WIV0CHW/Vlcks8TCqqaZAWPk31uwQXik3f17bgbL9fxnOMqvmc9mPdlZ3WPAcLNZ7SPvAClAmJz
	0ssSQZbS4cZeytlY1sU3XUPKar8WwgUvUjHZeR3U+evnqcUeobZ6jovgYax+B+23EhOLsH9OwwX
	ZXzRPMvpQr83iKCNFt+M2zA8DSvvV+2SYNTr5iTYsmnNgoWY/kMAgX66UlkdR37KeGq4OJTnnle
	rtJjwOn6nOmSBH6dmTw6swLlEwiJOgL+gYJYNur3JhzPGEmwOjfwKConQaLvNO1FQG7mFhVwgFQ
	bH6oB4XBXDprYYEyi+jsUaV2Uuwa6Swz1Yj68q7SiRT+OBlRRDLcIpG+ZCCghP0G5S1JpmxUaz2
	8m1gksOux4AH4ovtaQRggOj2Dj6lCeYlYR0YzgvV/w828uEDg1szazRlQvDLSF6ZQLO4F+ONgi0
	WJnwLdbN+8DIXVVJZu8O/BUAnQw/kKFGSRRZX4FDCtQ26x4R3CPvUAt4iy96pOqbLJlLFWOSNyR
	dEjRRUY/pfrnIOcoL3bCdxRP47jca2iLREFhxxwnvz2zAk1+SBpr/EHEymKyXgnOD2lCmhUAFsA
	frK24B6Gs0GI/lcTjcSCKrF7EuiC1AkbjB7dvRkbq2kw3P5qQwrb8+5VkdkIi5PwZ5/rJ/s36
X-Received: by 2002:a05:620a:171f:b0:93f:2cf4:e6dd with SMTP id af79cd13be357-94b0027e5f5mr387169685a.51.1797120372282;
        Sat, 12 Dec 2026 16:06:12 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:10 -0800 (PST)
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
Subject: [PATCH net-next 15/15] Documentation: describe QUIC protocol interface in quic.rst
Date: Sat, 12 Dec 2026 19:04:00 -0500
Message-ID: <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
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

This commit adds quic.rst to the documentation directory, providing
comprehensive information about the QUIC protocol. This new file
serves as a reference for users and developers seeking details on
QUIC implementation and usage.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
---
Sashiko:
  - Ignore the concern about the example's call sequence. The diagram
    illustrates the high-level API call order, not the asynchronous
    handshake completion or callback handling details. It is not
    intended to be a complete implementation example.

  - Ignore the concern about the STREAM_STOP label. The diagram uses it
    as a high-level description of stream operations, not as the exact
    socket option name. The actual UAPI option is
    QUIC_SOCKOPT_STREAM_STOP_SENDING.
---
 Documentation/networking/index.rst |   1 +
 Documentation/networking/quic.rst  | 194 +++++++++++++++++++++++++++++
 MAINTAINERS                        |   1 +
 3 files changed, 196 insertions(+)
 create mode 100644 Documentation/networking/quic.rst

diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..59cdfccc1f27 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -100,6 +100,7 @@ Contents:
    proc_net_tcp
    pse-pd/index
    psp
+   quic
    radiotap-headers
    rds
    regulatory
diff --git a/Documentation/networking/quic.rst b/Documentation/networking/quic.rst
new file mode 100644
index 000000000000..eff827698874
--- /dev/null
+++ b/Documentation/networking/quic.rst
@@ -0,0 +1,194 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================
+Linux Kernel QUIC
+=================
+
+Introduction
+============
+
+The QUIC protocol, defined in RFC 9000, is a secure, multiplexed transport
+built on top of UDP. It enables low-latency connection establishment,
+stream-based communication with flow control, and supports connection
+migration across network paths, while ensuring confidentiality, integrity,
+and availability.
+
+This implementation introduces QUIC support in Linux Kernel, offering
+several key advantages:
+
+- **In-Kernel QUIC Support for Subsystems**: Enables kernel subsystems
+  such as SMB and NFS to operate over QUIC with minimal changes. Once the
+  handshake is complete via the net/handshake APIs, data exchange proceeds
+  over standard in-kernel transport interfaces.
+
+- **Standard Socket API Semantics**: Implements core socket operations
+  (listen(), accept(), connect(), sendmsg(), recvmsg(), close(),
+  getsockopt(), setsockopt(), getsockname(), and getpeername()),
+  allowing user space to interact with QUIC sockets in a familiar,
+  POSIX-compliant way.
+
+- **ALPN-Based Connection Dispatching**: Supports in-kernel ALPN
+  (Application-Layer Protocol Negotiation) routing, allowing demultiplexing
+  of QUIC connections across different user-space processes based
+  on the ALPN identifiers.
+
+- **Performance Enhancements**: Handles all control messages in-kernel
+  to reduce syscall overhead, supports sendfile() to avoid the extra
+  user-space copy of file data, and is structured to support future
+  enhancements such as a fully zero-copy data path and crypto hardware
+  offloads.
+
+This implementation offers fundamental support for the following RFCs:
+
+- RFC9000 - QUIC: A UDP-Based Multiplexed and Secure Transport
+- RFC9001 - Using TLS to Secure QUIC
+- RFC9002 - QUIC Loss Detection and Congestion Control
+- RFC9221 - An Unreliable Datagram Extension to QUIC
+- RFC9287 - Greasing the QUIC Bit
+- RFC9368 - Compatible Version Negotiation for QUIC
+- RFC9369 - QUIC Version 2
+
+The socket APIs for QUIC follow the RFC draft [1]_:
+
+- The Sockets API Extensions for In-kernel QUIC Implementations
+
+Implementation
+==============
+
+The central design is to implement QUIC within the kernel while delegating
+the handshake to userspace.
+
+Only the processing and creation of raw TLS Handshake Messages are handled
+in userspace, facilitated by a TLS library like GnuTLS. These messages are
+exchanged between kernel and userspace via sendmsg() and recvmsg(), with
+cryptographic details conveyed through control messages (cmsg).
+
+The entire QUIC protocol, aside from the TLS Handshake Messages processing
+and creation, is managed in the kernel. Rather than using an Upper Layer
+Protocol (ULP) layer, this implementation establishes a socket of type
+IPPROTO_QUIC (similar to IPPROTO_MPTCP), operating over UDP tunnels.
+
+For kernel consumers, they can initiate a handshake request from the kernel
+to userspace using the existing net/handshake netlink. The userspace
+component, such as tlshd service [2]_, then manages the processing
+of the QUIC handshake request.
+
+Handshake Architecture
+----------------------
+
+::
+
+  ┌──────┐  ┌──────┐
+  │ APP1 │  │ APP2 │ ...
+  └──────┘  └──────┘
+  ┌──────────────────────────────────────────┐
+  │     {quic_client/server_handshake()}     │<─────────────┐
+  └──────────────────────────────────────────┘       ┌─────────────┐
+   {send/recvmsg()}      {set/getsockopt()}          │    tlshd    │
+   [CMSG handshake_info] [SOCKOPT_CRYPTO_SECRET]     └─────────────┘
+                         [SOCKOPT_TRANSPORT_PARAM_EXT]    │   ^
+                │ ^                  │ ^                  │   │
+  Userspace     │ │                  │ │                  │   │
+  ──────────────│─│──────────────────│─│──────────────────│───│───────
+  Kernel        │ │                  │ │                  │   │
+                v │                  v │                  v   │
+  ┌──────────────────┬───────────────────────┐       ┌─────────────┐
+  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐   │ handshake   │
+  │                  ├───────────────────────┤   │   │netlink APIs │
+  │ common, family,  │ outqueue  |  inqueue  │   │   └─────────────┘
+  │                  ├───────────────────────┤   │      │       │
+  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
+  └──────────────────┴───────────────────────┘   └──────┴───────┘
+
+User Data Architecture
+----------------------
+
+::
+
+  ┌──────┐  ┌──────┐
+  │ APP1 │  │ APP2 │ ...
+  └──────┘  └──────┘
+   {send/recvmsg()}   {set/getsockopt()}              {recvmsg()}
+   [CMSG stream_info] [SOCKOPT_KEY_UPDATE]            [EVENT conn update]
+                      [SOCKOPT_CONNECTION_MIGRATION]  [EVENT stream update]
+                      [SOCKOPT_STREAM_OPEN/RESET/STOP]
+                │ ^               │ ^                     ^
+  Userspace     │ │               │ │                     │
+  ──────────────│─│───────────────│─│─────────────────────│───────────
+  Kernel        │ │               │ │                     │
+                v │               v │  ┌──────────────────┘
+  ┌──────────────────┬───────────────────────┐
+  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐{kernel_send/recvmsg()}
+  │                  ├───────────────────────┤   │{kernel_set/getsockopt()}
+  │ common, family,  │ outqueue  |  inqueue  │   │{kernel_recvmsg()}
+  │                  ├───────────────────────┤   │
+  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
+  └──────────────────┴───────────────────────┘   └──────┴───────┘
+
+Interface
+=========
+
+This implementation supports a mapping of QUIC into sockets APIs. Similar
+to TCP and SCTP, a typical Server and Client use the following system call
+sequence to communicate:
+
+::
+
+    Client                             Server
+  ──────────────────────────────────────────────────────────────────────
+  sockfd = socket(IPPROTO_QUIC)      listenfd = socket(IPPROTO_QUIC)
+  bind(sockfd)                       bind(listenfd)
+                                     listen(listenfd)
+  connect(sockfd)
+  quic_client_handshake(sockfd)
+                                     sockfd = accept(listenfd)
+                                     quic_server_handshake(sockfd, cert)
+
+  sendmsg(sockfd)                    recvmsg(sockfd)
+  close(sockfd)                      close(sockfd)
+                                     close(listenfd)
+
+Please note that quic_client_handshake() and quic_server_handshake()
+functions are currently sourced from libquic [3]_. These functions are
+responsible for receiving and processing the raw TLS handshake messages
+until the completion of the handshake process.
+
+For utilization by kernel consumers, it is essential to have tlshd
+service [2]_ installed and running in userspace. This service receives
+and manages kernel handshake requests for kernel sockets. In the kernel,
+the APIs closely resemble those used in userspace:
+
+::
+
+    Client                             Server
+  ────────────────────────────────────────────────────────────────────────
+  __sock_create(IPPROTO_QUIC, &sock)  __sock_create(IPPROTO_QUIC, &sock)
+  kernel_bind(sock)                   kernel_bind(sock)
+                                      kernel_listen(sock)
+  kernel_connect(sock)
+  tls_client_hello_x509(args:{sock})
+                                      kernel_accept(sock, &newsock)
+                                      tls_server_hello_x509(args:{newsock})
+
+  kernel_sendmsg(sock)                kernel_recvmsg(newsock)
+  sock_release(sock)                  sock_release(newsock)
+                                      sock_release(sock)
+
+Please be aware that tls_client_hello_x509() and tls_server_hello_x509()
+are APIs from net/handshake/. They are used to dispatch the handshake
+request to the userspace tlshd service and subsequently block until the
+handshake process is completed.
+
+The QUIC module is currently labeled as "EXPERIMENTAL".
+
+.. [1] https://datatracker.ietf.org/doc/html/draft-lxin-quic-socket-apis
+.. [2] https://github.com/oracle/ktls-utils
+.. [3] https://github.com/lxin/quic
diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..c1ca132ff055 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23347,6 +23347,7 @@ M:	Xin Long <lucien.xin@gmail.com>
 L:	quic@lists.linux.dev
 S:	Maintained
 W:	https://github.com/lxin/quic
+F:	Documentation/networking/quic.rst
 F:	include/linux/quic.h
 F:	include/uapi/linux/quic.h
 F:	net/quic/
-- 
2.47.1

