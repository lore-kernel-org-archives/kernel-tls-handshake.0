Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011528;
	b=S8ubTgwMXTF+IZj4t7LXaXhRKVslUVNYVw3AEp3/+GAJXdMVh4gUCaKgg2JGv40hN5Nu
	 ntl46P18PIJqcTv0L4eJJ0wtSEAzWNWj4vG9lOPuL2twvMHMuhCmrC/qshwn3ZqQfrWPn
	 2F3nl7Quc4x3SqqNgr8eCrs7UzpZBA0w+FjbAFCetsYnw3uy9zLHRSfK6Etb0zItT7nh+
	 LzA4BaCVEfaxaGCKeOzxwu1icFDuoN7kKXvEDFswz+8BAlImP44QZfnxKzEZ4m7ySv0Nu
	 b/0UWFYGK3rQ4nSwld51cyjMjNO30F1rCenMY4dVWd6gU2gz3HFczLcsl6eRDo7EVfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
	b=baBkNsRDSqPzsYXouRbuNRn0mQeYjiad1cmxrEvji9NTJkGF0iKek7mhBp1qMZTjpm7z
	 07/L2haelG9HlWMTfGmSstUFo+Epz6aT7qVI1+XQyNPTrGutNosdt/zvmBBcm2d9iVp7I
	 MELg01/ClAJG/ZDEX5tG8n/OLwLkLM2e+yJWkg7O22xwxhyBM30rzM7Q+MaHJs1g6d1nb
	 6GO9BQbn0oEgPm56AHl3l8QcoP6OOHotEcNEtdj8Cm6WyD7bUcCchoXkwl9gzm3OlzkoC
	 NYAuOcxng3eOvwUNxYKz5rFjuO/0Q85QWQn1ePKeQQczIzgzlhyfOLXPcyqNHoxm0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=vTOTLApa;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE4160A2624
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 17:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE4160A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=vTOTLApa
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc20334795so11415735e9.3
        for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011526; x=1797616326; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=vTOTLApa34TQZfhgGacs1jV1DMhbIxG8pjN2SSM2CmQAIGEs2bD/glaQomIL50B5Gc
         1ZF9aQLUJlKEoKrPAFLaknVDBPrQp682jHTPYIjrhruMlrJ/+lP5EA6P+oH00zsSSHHN
         yN41ETLTMkdugX1A7SCTtXWaS1dcCsMjk09EjUEHN8MT/qaoB/P/ezfhq6toxFgEUxRz
         x0SobMk7InrIKICDXXd9cVqJQEo1AyXKTUwThsRJUhWm7dJXCi6Lpo/2W5f8LqIzE35h
         3q9jcMOeGEO7MSqlLJYPJO30+XbJC2UjMrJk4HjMeNV0duyVAGAj1P+785VjcsQ44uNF
         7sFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011526; x=1797616326;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=ofmQorspLdYePibz8mWg5z1eAJF7q3MORn9IjOmAvORlJwmta0CTJryQ0JKoQMuTAv
         L9mR5TFIY8RUPMEDgEa94cUmGvv5fHSje+e85IUo3sDkMYRQTXkN0QPWpf526fZLVVji
         7cCWwFgFh+T9A8TEYXZZEx6E40dj0vVUPchHpF5lMvpzTwaB1hEB6fB9+ooL8yLZygDO
         XY4rr2FHNNXhyCm5t6f2IdLdezxoOlRmf2/5uvLDG6YsEd/znFAJ8OecAgHCWfTz6pp+
         QS+j3A03A1V8ktiYZICODY+CZGip/SKC1xUIv/88ndiW6UFOF9f0DcZvSTw3QpyF5cqL
         CyTQ==
X-Forwarded-Encrypted: i=1; AL+hErGDkhNkybqhtOudTMHc8PdiyYAJOMwrfTXTGbgf1QmcqyHrxsmeKMfrLy5R0zpmiX6kVa/joro13vZmN+84/gp99Lf/zw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8UNs6crPfz8p+HuyxeJbSUJ8Y8wlLh9WZqlFPbdBCJzf25WIR/
	v+xX9FnLNx/Fe57UrAGyddH9FVMcs6UbDP0SQ5SZEWmTy7Y5KuKuoEMsjsgqBGNu2j0=
X-Gm-Gg: AZFdTZcaemUFZcxVkjD64QttC4T5yxxS99AJVXUonOQg955QcxQC/1f7hjLuRk1kqg5
	J6sX/vjtsMNLc74L5hS7DQxTSQtohR2Y+Qv1/MHCAKJUESr8h93BRlUiJM2XkRFw82FdMLsgyR4
	U7jbYCBM1T/VXXH3/Tay1f2kUnm3OzSp94EyRg1fbJbZPOELCkzQ3hFWHBizTN0Z1U/LyLmMaWu
	Rwk/Wq+MNKqpkOV/I/yJUGCMyiFLgSC8t/2DITu1nwHyFBfm716ntF1hvwvBDgFUPy5sVmxaA6c
	4Oc1GwSc8Fe6IySZkMPRm+R//gAngxa0XH3BR6Ncjmc1fNvezOTcZTH85HIyiCuvKPSCHWozFCC
	1lYp02FAMW+Hb05uCVJ3LxMnUO6GvZ05mnMibeU9Ut5Ro02uaRE/zx8m2WmSYV9+VgLe7Z/co5z
	P0CPVri0MB6PN5BKGLXbGFp8ZSPt/leFWAKF2qMWFDqYtxkX0oZqfSRVoQDlHJ3YVlx2ecolCn2
	Cj9WojM1gLieTyiHjK8wMyc9xFiiTvRa4LsVL+fLbi+cP0x0uDjjSgTf4EVAPLDv2IahFOdJJ5q
	OLpXxfJGwwxWfCGdR+07z/5LUKnkpP5BZJ3Si2MgQWYQtkUeimJpLj5H1cN6d3QymeJwKtsFJQ=
	=
X-Received: by 2002:a05:600c:34c3:b0:4bc:696:ee71 with SMTP id 5b1f17b1804b1-4bc27b82c12mr63695795e9.23.1797011526178;
        Fri, 11 Dec 2026 09:52:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:05 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v6 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Fri, 11 Dec 2026 18:51:31 +0100
Message-ID: <20261211175147.688458-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-7-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

