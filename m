Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600408;
	b=1qEJmZS+/Gqhsso9Ey1pjQFU6T4bsw3KbGdr3NEPhs9MZbuf20FwdawyMNmtJLAVa6bB
	 5m6iMa/GhDuzsCabcTzVD6NEoWokWze9V/SmrjWPJ7yXLRUMqZd2gcCu3EUsaH/l1pSK1
	 fWxCXN/ayKyYsV8anoQQIbY+dYPY4SAXuqcZr5CFCqmxcK3DVKsX2hQRJVAk4T/C0giGC
	 xN7nreo757T5f4OO69lF+55tnr1cwpHU0f7neQaUkAOhx8PyvUeAmZfPn/Lzc7q0CnZs4
	 WBFDKUO8CdmLR6ouIB1uDVwAkxJLG8hE+iCRS8Y+bUXpPYPg2tgA3KZJOp1mlTlI2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
	b=wLFMKuS56DKHLcqElHtarpBTd6bwa3DECc6meQBGnS+fy0mZu4eaatVPDWc2+E7kZI6/
	 tZFkxFVsfCP+s1g/Td2kaaCOmfU5P6FA5sAJtQm7flqUmnelpRNgIm4Duz6eWKmuaVn4Z
	 yOFIRh0FHjC1I+Z5J3F684lTAhXDUT6urk4biZnuYByWnYGwvG8H7OycUwfvFHfSWuqJg
	 oWjAAwZAUUk1Vw4kSfYv+Q0BzHYYNSBBxUhQIThUu0ChPA4HU3vLcq6RlP0kZRo9DOqNU
	 x+mzHG/TKp9iUrQlVcKfrhui1mpwIZRrZJ9R/jGHHpjXuvGMnP9KsyPa7oSBlhP20Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OQygsPWC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0371B606A339
	for <kernel-tls-handshake@lists.linux.dev>; Sun,  6 Dec 2026 23:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0371B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OQygsPWC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so1439837f8f.3
        for <kernel-tls-handshake@lists.linux.dev>; Sun, 06 Dec 2026 15:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600406; x=1797205206; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=OQygsPWCxyKM5Jzb8zIOM4IEgnaFzuCYoawJKEtjnI/krs6vG1Q5j+s31x0jxCL8/A
         QLKl36TjvIqvdYuShb8s7lHLDkmLQEIZlKxMqEQIVnBdM0YHiSXK592gwpAyV/G41POW
         ZVkDvENIgEd0kOqVMbRMvpKJ8NWpqiupd/wQaUopK+wJrOBcH87EXYqsED0gm4kLdBMC
         ys2M5/uYzjLGojPxpLmS2sQQrwup6KUfiSTpg8P4LCJzRjs9Rc8zLoNo4/Vb1EQesBiV
         Qkj10uJIHPuYq8AovMje2hJLpVkKYdjuL7b1FgWF8D+v4ja7VjLgmHRSc9HZyGc9MU65
         RJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600406; x=1797205206;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=lOzc1dmYYUzEinq7K0YZ236iDC4wVhu1YkWE1pZPsrOIPIXeiTB68Z9Bj0COtevexE
         hrYC0ZFjSFtMgBBI2gdoY3tF/z1ebfTqtNJId8VIU+Gpu9eqTsS0+CLyY82wu5sv/63g
         PJvNc5TvO1LXaXZx8kfBmKJFA7CGvtOE3INjcsggmFyiGdYJl5wTQXQd7CHAZPg6UJ+P
         ENMDJYMDS4neUBfrpsBk7KDiZtPqs8g424ceCX7Khfut9X0SX1VMAf2qe2+9nsVmswlw
         iIwxAL2S7jtI24IfuGIc/cDQWkOgHe1KsWKQ9koSogbTsGoAlEVaPSpUkZ+QTiiFVWvt
         fmew==
X-Forwarded-Encrypted: i=1; AL+hErF4kRBvCGwfgUQ/kefC/XKZFKVEU/5laEz54kxutL09bX4GkYhMdBifWEa3+1Je5d5Xx91u93/+sUfTowfAsFi9HIE4JQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGzUU7ONGFWKfMMK/tSIL+JbqUYuxewV9hXO9HAqlG24gqm9nDv
	rH2xRLUf6hOjcFSKLFPaUIXLs41b9zyqPi6hhlmwRvxVPysfJ+Guhj5pAf6YrYexU6Y=
X-Gm-Gg: AZFdTZcULxAtN/3PgFLqMWCSvATyK5yalkGAwEv4Gs2ENDDBWQvv6O6/L/5igYdhBzJ
	pmXvIj3y363X2z4jVOP4zfSIuZCRXOCh6hbbg/wgY3LVKJXil2wB2ZGFH21Z/OLU5mYbK+L2klG
	RSuVquTgk2s1KRSKbjEEitz+G817ezeFappR1Dr2ISAFcb/I50XlE2f5WJQSDp+htN67GjLT1i/
	FdoXnLsi0ultMwcMKs+4TUFz5a1fFhsN9ItGDk9zUEFXQRb1Mpj52fATIzp2jMbLDpj51y2tdTb
	rZAjqetdvqQpWJs+J5/8+cwKiO10lUi9SqNrd1q0e5jaZmry2XM5zZkJUaCLcHogm6bN1Jb2uZ2
	aKfr4qzxhsUfpb+fAg4+pi3Y7EZAmi8ylvYiWkNF26F2dJYFViI0y3A1u5J6JZTh9Q6ugOj+IOY
	ycgHFb9XejVcABDn45MrEoV7mcvElS2D2Rq7SfaT9i1lMqZ/WE5H6MRFdvFYjZ3rmGB54XYBR8C
	OaA/t25dohSw7lmsrCSOWniXlj4A7YxuUcERmH+5SYFpAfb0NMq7S2fie3IhT5hn/LGqhBTVlgD
	j3/FRc7jCywZP38R9hbXqRbYah7EAxja1doFZFzRE6rh8VtCsfaWyqPsQryygVMVPlCmywx/hQ=
	=
X-Received: by 2002:a5d:5888:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4d1ec91ac6fmr17331908f8f.51.1796600406407;
        Sun, 06 Dec 2026 15:40:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:40:04 -0800 (PST)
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
Subject: [PATCH v5 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Mon,  7 Dec 2026 00:39:26 +0100
Message-ID: <20261206233942.344522-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

