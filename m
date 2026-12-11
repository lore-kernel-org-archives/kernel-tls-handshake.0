Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013109;
	b=CSsGNuAWKiF6VexORr2YwUz92PPenkt22PQwq5InjhEFrecSJVxtjWYqQcgj0VBNcALZ
	 XnmUGm/titKQ513T/eFh3jFff5n+EDZpIbV4fYa+TIkgAPFKB6XCKhDi5zo9WwqH65Q2d
	 S3knkL0i2c5GQZT1ymHXJ+vPeLFgZcQzvSyRQoCKCANHrUhpbtNx7H+pS3L3D5ysYhNQ5
	 iyy44sIjmbyPoNic+h2/K+WO0eU+S0A01rz+STbJxV/4DmEjNrDMrqJBJpQSGQ2eQrbbs
	 fwitjIRgjih8iko0qMbRjEkyPO2VP7+xZBnjXW48NYdnzWJ9ZJOdRApvCzPUdyOyDWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
	b=gxJosIeWuZy3y4ZpWXGbnQ1WdqZ5CtwLooxVe/LNR2tn/QpHUXNNH1PtQ0guj2BthMz7
	 wJKyMOlfC34yt9pPshDO8s7bVzyZpQXRUAMZ5z1Turdn0tYhj4qSn+tGy73gUY42esH9V
	 kBf9U7gvDhQA0X/IRBvIhMQqLqQ3q8WfMBfxOQXUnsIuD5l/eIUgmUehJwfGFJbIptCsO
	 KRcjAG9N2GZA7uQz0u8Yi/mdGKMcpeEC13g8CrLukGN7ou1VLXLPkJ1Nevc/Z1c1yAsle
	 dNkM674Y7tRVO0BOr5qPf92EqMpv/hiGmaB3VCwQOZe2HA8yA+wGzCO9uPDOzpf21Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hw6PnwCr;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE057606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE057606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hw6PnwCr
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e62bd929acso551627b3a.1
        for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 10:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797013107; x=1797617907; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=hw6PnwCrh+Guwe3pK70Cyccu0e3+2WnhYlwr15mugZbjh2KGljKJk+lwN0Jrn53+ao
         NdgtWPqorhpWQyr2h2JVgk6imPaDJjXbc28HhSnsappp1z+eOaDZLYDQ4HIvKYdaOUmN
         4op5pz2366gVy9qPjh6UMA7NzJ6e6hJMtdapZQGBJ5mvPl8ttcxQUqIXcqs8iitqiy9U
         pZTA2yt7Mzg8pimtW2jQKQHw7wQU9Qp3VObaLE6/yi4eeC69S8gwot+wkGbHhUzMkBOE
         DDXifRdLQalDk4pI4RmHlJnwOQFxDeg6sL/oHB5vLwYftZK8PXTsKtutM0ba5+QDWoJf
         LT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013107; x=1797617907;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=DU8qPyDkdNkl1WNJhmjQMsxS0EHmuFFfzCcd7eT0nMGqtVgUB29bpgEFrFVlbQRtQ/
         NbdoqpjDCurbRSNwKyzFa3FN9DojIyeKGDbVrX4EuZ9rpdKYPDzvCrT+/CnRnhBu0ckN
         55hi8mehz4ZrEwhy7CfQLSt6am0R6iQtBnSggAhURzhMe2+mYJ0TJxnGmv1zJcZVdwsI
         t59LAOrvqFhqfXyhekLo/Z9ToCBAxlIcHvfzQQAJoI9Ioq6nuVMkDqFRJlulKc7P3VRK
         Yu3HkB0F/Zt+v/5RPckIrCLPQ2UAeEG5GSGLZyWS0NdLsGISViFRY5oOnPjZNl5UR+yv
         Drow==
X-Forwarded-Encrypted: i=1; AL+hErHI0o07fvwyn/BM77MkWVYvSiroefoIkS6tM4ju0Vrb2ckV+RLOZDdt8wzWdRamfR6+mHaLxQtKEw4ZKbh6trOmkOiv0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLeuWaszbbGIn3PnVCQMg10QfCeAWKZgOB0CVAae2N5WBHXq1i
	rISjbdDCFa37eYg5f50e/4bMgwJXY9n6mrDfjVTbr2Q0SvPSjIogsEA8qzK6C9MrFO4=
X-Gm-Gg: AZFdTZfAZXT37GTi4fh33qGTcv+5/bicKyqcZcwUcxCtKBHCPr4UJaL+LdqJj2NTz35
	xKFbgH/cXyKnWdPIuJRJ0Xdtis7zShq4oKHJa0M9Gw7iu9/K00bizQCbJBUZUwpyOrHlHbobeaH
	4MHIvdt6II9ZopigLkKrWQrHxQDK0/D0DlQ8XrNnKJFjkRcFEc1d7a4n6Z3D61GIeWZicQ3Y8dq
	HKsw2bMU7QGXp66lLKiHA3zW3URSpoVPyWY8i+pJX8sGeU8K9xOkrVf1oCsvz40n7BnOaSzs/Xk
	Qvg8tVqiYlrIOYACyh+O9HLD9xJrQL89tQgFKe4kjlAmXuL6vf698rHHCrTIZ9ppBNA6HSMtNT/
	6c56pR1tEvqb165XFvQ5cK2SNdDx1546CDAvrc04cFkbfmEa1YdyupnMw+TmVgN5hPMK1bs84eU
	WOmD7gpitbC96gitqxIGTrpb4UOqby8AioCV26kdB2w5kCsw7oe1bPZtXGoJa9jLFhE5YOBu6lG
	8CJ8v5y+U5mwohgK7LBFleab/qqTgCpxTh5GtxPXyIBBmYlqtx2RGsVVRXFFE+T/9AcozsbT34J
	WGIBw92mLCm0a1WaiHjbTgJPaRLJC76yNz/5sOSLjbWGkDqrUlRvVVy7/Mmd67y7SerUQHDEGOA
	iWt6ErSUWvvpuC0bgdZzgeLq/zqce+AGU4QB9foUSscDsYP7J
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr3024328a91.40.1797013107081;
        Fri, 11 Dec 2026 10:18:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2983203a91.2.2026.12.11.10.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:18:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
 kernel-tls-handshake@lists.linux.dev, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 Donald Hunter <donald.hunter@gmail.com>
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH v6 00/21] drbd: DRBD 9 rework
Message-Id: <179701310545.224513.4553994912975101578.b4-ty@b4>
Date: Fri, 11 Dec 2026 11:18:25 -0700
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 18:51:25 +0100, Christoph Böhmwalder wrote:
> As discussed in [0], this is the DRBD 9 rework series, for
> for-7.x/drbd and linux-next, and later the block tree.
> 
> The in-tree driver is DRBD 8.4. Development has continued out of tree
> as DRBD 9 [1] for more than ten years, and the two have diverged a long
> way. This series brings the in-tree driver up to DRBD 9: multi-peer
> replication, a transport abstraction with a TCP transport, the new
> state machine and meta-data format, and an optional DRBD 8.4
> compatibility layer. The patches are grouped by topic. Some of them are
> large, because they replace most of a file.
> 
> [...]

Applied, thanks!

[01/21] drbd: mark as BROKEN during DRBD 9 rework
        commit: 894be69a45c91af298f126c713b9f61ba8ef3505
[02/21] drbd: extend wire protocol definitions for DRBD 9
        commit: 35ebcc2cdce61b940fb54a178f055fbdfe79a174
[03/21] drbd: introduce DRBD 9 on-disk metadata format
        commit: 6a6d50ffb66833017ba5cf7daad2977b7bb6841a
[04/21] drbd: add transport layer abstraction
        commit: b45a1a6de49aad806dbf91d81f74e89e13677dc1
[05/21] drbd: add TCP transport implementation
        commit: 51f6f616c5e0815adaf80949d063c9c62e63b984
[06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
        commit: a2a3e16f2b4298d2b33aa4ca64e30e3be84d82ca
[07/21] drbd: add DAX/PMEM support for metadata access
        commit: 4a24085dd66565ebdf65887cfb7e2486630eed4a
[08/21] drbd: add optional compatibility layer for DRBD 8.4
        commit: 1004a2b661ad003fadcae1578c3ecd988369043b
[09/21] drbd: add application/resync IO synchronization documentation
        commit: 3bca0312a83ba03c85b0a6e723d9a15047008be7
[10/21] drbd: rework sender for DRBD 9 multi-peer
        commit: 4412307386aeae6fdcc2f8246bad8021e9039a58
[11/21] drbd: replace per-device state model with multi-peer data structures
        commit: cd4fd315fbfa1b3918ab6e8aa4573a1cec9d646a
[12/21] drbd: rewrite state machine for DRBD 9 multi-peer clusters
        commit: 398e6c7c2c0ef7cd3a0afe3400ff43ceeb35e287
[13/21] drbd: rework activity log and bitmap for multi-peer replication
        commit: 466cdf600e8f687250cf0f0839839fa59f4528a3
[14/21] drbd: rework request processing for DRBD 9 multi-peer IO
        commit: 84026f05c0515223f161d20891e8a655e3f223f4
[15/21] drbd: rework module core for DRBD 9 transport and multi-peer
        commit: 0375d719bbc305ec56da236a3673dc6719f1b0a0
[16/21] drbd: rework receiver for DRBD 9 transport and multi-peer protocol
        commit: 51f1a95480b8f08c0f887bf02cef4a4be9d786cc
[17/21] drbd: rework the netlink core for DRBD 9
        commit: 4e54202c982ab38e927d14a2592dff07d364a2c8
[18/21] drbd: serve the "drbd" genl family at version 1 for existing userspace
        commit: d4a205c7379a7da8af6571c5f62a5b6b6e7bbf0b
[19/21] drbd: add the "drbd2" genl family
        commit: 1af33f80c430fa50587dc9bd885a5f8ac49bfea2
[20/21] drbd: update monitoring interfaces for multi-peer topology
        commit: b973b4ece519a2754767d53ffbb288dd1ac30fbc
[21/21] drbd: remove BROKEN for DRBD
        commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2

Best regards,
-- 
Jens Axboe



