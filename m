Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136524;
	b=EsIj8jABiDDViMyhi1jxbe+qdnsIsNAp4lqmZjbs2nEJlzjTnSxqmwta+UxnvfcSazVb
	 F4PK46bCvJKNRWEJ21aIrCzI8DuYqnbOJnRnSORdsJkSRBbmPpQikKTK3bXmphiSiC2hT
	 D6ZKRe2cDe6OYMyRuUy2XCAP64L0CECQf9b/QB+P3e9VRKi74RCgQiQhQwPse2y+SFOe9
	 hs126iMmJrdMfczGQKh6BNXnbGyhwpfjUlXWR3AIdLxaJWrhHzGCpJmziA4oU3YGTfPdf
	 cvodLL9rvSYJ6YBFd2+06IV1L6gwtKHPF5c1VDZpBURrjXqdc2dTFJUD4enk1XnlYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
	b=ScNH8up045R07wOWdVrcXuoAnYIQvW1tBaXpfLCBaApvLzsCQRCJxSKXi5zxmLz/vaf4
	 Jtu9GRs7KsrYazojCQEzOMi1ODWGKO9SnMeGPDkIXA8lgCRCvuVK4ZW95nIgeafkctmAD
	 gOYsaJ/FRrO7wOw8N9KdGU3OeLnOJugTZQJPfvOT8Ufcx1D8hUTWR16PPwu6afNrN7TTC
	 zCg3CJtUI3EoKCzJffuqkxYO8XLq+/tF6IsTRhbb0OveBMcvVQNBTT0Pb2KPs1Be/7x/k
	 rVkTyMaLZQodnU6EP1Xqjx5o8TiNsz36Risw/bL9upPcalbAh4OkywaPgxyQk73TlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R1aAUZ7X;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B947606A31F
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 24 Dec 2026 18:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B947606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R1aAUZ7X
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-51ac98da823so2459344fac.0
        for <kernel-tls-handshake@lists.linux.dev>; Thu, 24 Dec 2026 10:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798136523; x=1798741323; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
        b=R1aAUZ7XYRtNpJA7ozZx7WHzaFr8skaD0rZ5HZLYAP8sVdT9BgJaSoXDO2qYpTmLlQ
         mSmHXHzhWpjHEwUbmXyGmJ5ToEhJoqjCQ8YHkDfAdmB7A1xDtigZ8D/DGP4SHZdH1C98
         u+m2UaeLtZnceVfYEWFXUoscCavG49a6YsT9qwXaemkwPMSK7D0tQKZ7/yugJKgtZdb1
         xyqGJeeAc+bVlEn59ebhwQckj46teBIt6YO/B+BTuLnasVS2eYi7cD97pd8+BdWqmUe+
         TctTSp6OZ6KR10P3nxAmGNcHi6BGO+qsZ92Tgwp8JFxjDAsrUJJiOui6pZrsWDjD5O68
         LEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136523; x=1798741323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oi7Rg545PLCI4PQ8PMU/EcNe0rSWa430PHh6yoeA+BA=;
        b=UQScXaHx+j5hUymhTlkjgZuAFDmcRl+SMsZEM6ypNzj9SA9td1mHloFpPNOEkY8ayD
         15ft9QTU6eHzsyxKOmuWBjWLJaAbZwmce6ehsoUrLM30rk6QQu2Q3nIcSapa0KevBLkz
         /WEFCXhOiIDHsEFq8UjXuxryn1y+3CRAe6R6gJtxDSMGIPgIEuWnGyaJhfCGtgk29asG
         s028TCDFKhQzL8ikAbHzL8x7TcY1krucGQgULPFssXPTZE8IXoJgV2vOdwTcBBo/ngLn
         RGDKG92Pz+2uU4roEeONB1/qzsStumgtJOzECj7MOFTGVDw9O5Xd7nHBmqQwVKdG2wen
         kJZQ==
X-Forwarded-Encrypted: i=1; AL+hErGub0JqmIQEb5BpSOejbNg4zcB8zvUb211Xuv4znM9UmRUsHzI+bN2RtpBwKI4y2n+ELwb0aZWh1YIh9u8I6/aAlpZc4A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHK9di1RFtf7gvwBxgnGUhPdsz9wn8OV2T38QVGzuL1Y+YrJ2ob
	yyljnUIUPZkyugw46nj7HxuM6fd2sGUWK9qlF4sv0kYlSL8FPfKI4aoJ7EFagvCnamJl
X-Gm-Gg: AZFdTZemvKEuCCj4TA+nAHMsa48cm9R2pH7Gab+0E0keBAXzgI85kN2ue1JpkjJNswk
	dwFR72efzTZEdzw6il+w/gXNUBOS/hUmcAJlf3DKNczHQ02omTcxeJOFXKdnJkgHFpBd7cqFUtk
	MaK2GEGhBjTIVqEPdOapEXQONRe3LCemR/VezxAidqxGKwGL4iFB3kFiBDYrQAxlOmxgJWmnXhM
	c7GYwpcAml6B0UOiKYa5Ldqf8gjuQO8Wwy2jUOBjX3KptE9OkZ11afcQNu3A/7i2Z8EtDunJs07
	MCCvqUNG3MmChOdFldeD/4JkzR0jj+s+PUQm+ZpQlMtoQc3HizWtU0fMuNbT+Dz1Wpr/7zBDnJZ
	e29TNr7mzT74X3neNA9OwUsszN8LWzQwkvUj/OnPrIX5MSc4pZFGyxD/li5ag5s4PlTXqiRjTN9
	jLICMSIwnKEFDaOiC9CwBK39MMUBTfPxtx9uyDJC7IbzXO5PymCGp4QlLb5UMtzNa5KUJSRY5X9
	7hMdVcqWb8kIJMiE5XTZiGi7p8gT/ufXwDX4YlN06Di7FYoiG7/U79NTti0EviOlFGeIh47D+SA
	2JgLjiSG4onL9D2so+i6e6N3obfYDojEIijeRPHvHxyqvQbo9bPTBHVg3nKRWLUo/2MIWzntATx
	iWjbNHmL3idzVjoM=
X-Received: by 2002:a05:6870:3189:b0:4e1:9e43:ba52 with SMTP id 586e51a60fabf-51a77bf6c80mr6782316fac.22.1798136522713;
        Thu, 24 Dec 2026 10:22:02 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm8843146fac.11.2026.12.24.10.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:22:01 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: netdev@vger.kernel.org
Cc: cel@kernel.org,
	kernel-tls-handshake@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH net] net/handshake: require CAP_NET_ADMIN to join the tlshd multicast group
Date: Thu, 24 Dec 2026 12:21:47 -0600
Message-ID: <20261224182148.3562938-1-security@opensec.in>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Any local user can join the "tlshd" multicast group. The kernel takes
any listener on this group as a sign that a handshake agent is running,
and then waits for that agent to answer.

On an NFS server without tlshd, each AUTH_TLS call then holds an nfsd
thread for 5 seconds instead of failing at once. If the server has few
nfsd threads, a few calls per second slow down NFS for all clients.

ACCEPT and DONE already need CAP_NET_ADMIN, so a listener without it can
never act as an agent. Require CAP_NET_ADMIN to join the group as well.
l2tp got the same change in commit 41055751bb7b ("l2tp: require
CAP_NET_ADMIN to join the l2tp multicast group").

genl.c is generated from the netlink spec, but ynl_gen_c ignores flags
on multicast groups. Add the flag to the spec and teach ynl_gen_c to
emit it.

Reproduced on an unmodified mainline kernel with 8 nfsd threads and no
tlshd. uid 1000 joined the group and made 4 AUTH_TLS calls per second,
while another client ran GETATTR in a loop:

                     nfsd threads waiting   slowest GETATTR
  before this patch  8 of 8                 3.5 s
  with this patch    0 of 8                 0.02 s

With 16 nfsd threads on the same machine only 8 were waiting, and the
other client saw no delay.

With this patch, joining the group as uid 1000 fails with EPERM. tlshd
running as root still works, and a mount with xprtsec=tls succeeds. The
handshake KUnit tests were not run for this change.

Fixes: 3b3009ea8abb ("net/handshake: Create a NETLINK service for handling handshake requests")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 Documentation/netlink/specs/handshake.yaml | 1 +
 net/handshake/genl.c                       | 2 +-
 tools/net/ynl/pyynl/ynl_gen_c.py           | 5 ++++-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/netlink/specs/handshake.yaml
index 0498ada2dd97..6c55e5b8a42a 100644
--- a/Documentation/netlink/specs/handshake.yaml
+++ b/Documentation/netlink/specs/handshake.yaml
@@ -140,3 +140,4 @@ mcast-groups:
       name: none
     -
       name: tlshd
+      flags: [uns-admin-perm]
diff --git a/net/handshake/genl.c b/net/handshake/genl.c
index 26e3efec64ca..9b7576b0d515 100644
--- a/net/handshake/genl.c
+++ b/net/handshake/genl.c
@@ -44,7 +44,7 @@ static const struct genl_split_ops handshake_nl_ops[] = {
 
 static const struct genl_multicast_group handshake_nl_mcgrps[] = {
 	[HANDSHAKE_NLGRP_NONE] = { "none", },
-	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", },
+	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", .flags = GENL_MCAST_CAP_NET_ADMIN, },
 };
 
 struct genl_family handshake_nl_family __ro_after_init = {
diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
index 3fdf5efb618a..cc9579e23a7e 100755
--- a/tools/net/ynl/pyynl/ynl_gen_c.py
+++ b/tools/net/ynl/pyynl/ynl_gen_c.py
@@ -3140,7 +3140,10 @@ def print_kernel_mcgrp_src(family, cw):
     for grp in family.mcgrps['list']:
         name = grp['name']
         grp_id = c_upper(f"{family.ident_name}-nlgrp-{name}")
-        cw.p('[' + grp_id + '] = { "' + name + '", },')
+        flags = ''
+        if 'uns-admin-perm' in grp.get('flags', []):
+            flags = ' .flags = GENL_MCAST_CAP_NET_ADMIN,'
+        cw.p('[' + grp_id + '] = { "' + name + '",' + flags + ' },')
     cw.block_end(';')
     cw.nl()
 

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

