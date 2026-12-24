Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136528;
	b=FTOIsciyMyefrPN/h6zn/R6v+zgX67gDkfC0i1p7gEVJhseWSgJAXipeB5M2qSe24o7Q
	 +HokYnlDZ+NgLQZfWhI/PgMH58GGIZzo34K6mTJcp0o57zoYFe1PqHpfcmSH9QSdNn+nh
	 ilfS3D0itGIu/QSJe1/Q8jUvAwRVZ6NFfZGWodBRwQ8k2ujXyohYjsTswlAL/Fs6ze2jo
	 KwyAuiSGwmurz+K7x/yKz8ARutAJMjVSgmp7BWfhqC424eUvUbU9LPw1d/bfDBtD5xrQ8
	 07trVM5OyConjfhHn2thcnw6nd65fPWSgrUo7aoYBId0AWv5M0mDUrVkBTHmJL8aAcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
	b=mqqk4AN2C5BYOdkQbCzAA59YgyLr7TKQvAGFGXwI0NwJWe9pM0X2ZitUXBTiDX2hWFAn
	 y+kQ/QbikFYFaLL/5/C3yX/GjmqmTMyGaEvGjAkJXxu1coK0N9GAyQU0YxU1PaYk4Jgc6
	 5C8s8n9gH7xNLDgAJ99a22cBCM/Kw16WhePY8J/k+mrJ7jfOurCBbDNpnvCoTi8SSBEjo
	 wYAiUApRR0qcrc8i1ppj4z1gq2dyPTtOoBBqPNLGS0Qi/ZlIcZWfn9TQ/P2FU0GjaM0z5
	 XsSMLvc7NM9TywNl37cXa4Cu6YZr94ytl2OnLjoPAbxsjNbwc8TWowPPPtVUiHLrQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HYieSd2a;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E77B606A320
	for <kernel-tls-handshake@lists.linux.dev>; Thu, 24 Dec 2026 18:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E77B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HYieSd2a
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-523fa40cc10so509400fac.2
        for <kernel-tls-handshake@lists.linux.dev>; Thu, 24 Dec 2026 10:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798136527; x=1798741327; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
        b=HYieSd2aNECfVSAoqLZzrXpNAp1t2PeDIrNX4AQcn37Kd+LYCdzx6+XTSbx+CtJts4
         EPfNKa3qCtrcrki+7b5xPoGLbHpBrCdRv6pzq5trk4MTE/GUlxDCpRHx4/ECDykuWTW5
         I7U/TeG7+aXk2GWcb3+6wdpfHnWBvkcc5gfwIn3wg6b/Zxe0MC/9T1jbkg99vsw0lPFx
         y3f4ssPMLsrcwcNkQ7w7623HC1cmTKN9I9J063S7gxI7eFBvKy0G8sa63kXslGQA0auZ
         l6Ha4mbVfHrmZqqJbTX23+Um9st0QA1UHBEKU7g+SJl/8eLDdOCK7xIsfVMLpzzwkvKv
         aVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136527; x=1798741327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
        b=JgG3A0zyqRtiKc3HDT0g6l0D2rCNCBPutGzROobqpxAmKSnOe/vn32O5YOrqx3kvTj
         FDIfKa66mSJzNPoba7eFQ2eYNI+AAFhXXdH98aTfp/q6ilDRkTmsHoeXAVeiMLKltW0H
         pHUZyfoGj4ECsb+yohB94ylkiERYyol0xyijbYtEa7AxFFkKL8vjHlQYWnzRpw2AIvsT
         pqlB0F07oo74qCNhVioDe7/BuuEdY7NKpOKbcK0Tm++ZmMAzfaZg076xjeC/xYlF52Tt
         3KtXInpn9+hwDbrcMxa78I8azp/JiZgocoxyrCcX/Z6+CL3GWx5ps09DfEi6/zaaEBXQ
         67aQ==
X-Forwarded-Encrypted: i=1; AL+hErGDYj0AtivPEqVgGO1NZf48RgO0uVEWQCKKId4PSo0mOKarB4vlev8LrDJbqDFU6vThMxIdo6Cj1ISjkR6hFtlcRkEbMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEg3UDuMDLreOTnsCWKReA9579fbInjcPFSM9w6ZuAnwP2s5VLy
	Hg/wSeEfv2QAHJpmKVLRDhR4cvAY+pfjz8OhkW4NSiD5xe6yCBSRf9qEXqx15r/1fj8v
X-Gm-Gg: AZFdTZc8qpQvAzmcNNLtRZurysV9vHJvw8gJkTU6FRewm70wqo+Xg6ZAMBlRGVaQ2k7
	9xdr1/dEqlylSRGxLdFaSTnk7t4UZqAWc3F/GNBfXwBs7cQ1KXbSKvbuY2ICORRjbuJKUHc3iHN
	DV0rHe93TVbYaukogrcBjhHVt7SEYQ7hDGA1H8ibtoDzHQG8k7M6uL8/J3mshCNZlPQcnIhLMVN
	1S4asFETOmCeROJTOkyssZEWfUiTd9tmBl6NaQgajtyzQGecDOEeUsfkXH+UwidsMOG0g9r3Wvd
	hGeg8CBp/KGdV1/A36o2kKpeQO/tmSILIc3t5veB7CXwTJ7QCvUAnc6bhVBo7/DrvoCbcTsjsjf
	MHZT9bqG+aHPMBfaKscf3ClYGanjFsnyoddx6PJ+uadzb3V/v+7s38v7O4VhHi8LBBp2G4EbSOc
	QSeZR0/k/xk2YWdpU1X0IaMM2p/IVXkGRH2eAQzarMLFXQzytEeIH2/srITDMSvh9B1S6WIVv1N
	tFa+kRF58lFp9hV/REMzReLJbTGJJlMpbCh+EE8RlIrz4z/00BC8zngHpBvEEAVeMmKG4XR1XdC
	0ji30B2kbd0iGglxk7rFx+5olNI+6SY/OaQbQOBNPp6JVOgOqc2GOAzF+6c/BdQ5IcnnB4pK3+5
	zOVTadFNqOffzUYs=
X-Received: by 2002:a05:6871:c313:b0:483:67d7:e045 with SMTP id 586e51a60fabf-51a7643f032mr9234273fac.17.1798136526675;
        Thu, 24 Dec 2026 10:22:06 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm8843146fac.11.2026.12.24.10.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:22:06 -0800 (PST)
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
Subject: [PATCH net] net/handshake: keep a copy of the peer name in the request
Date: Thu, 24 Dec 2026 12:21:48 -0600
Message-ID: <20261224182148.3562938-2-security@opensec.in>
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

A handshake request stores only a pointer to the peer name of its
caller. For an NFS mount with xprtsec=tls, SUNRPC owns that name and
frees it when the handshake times out after 10 seconds.

If the agent sends ACCEPT right at the timeout, tls_handshake_accept()
can still be building its reply and read the name after it was freed.

Keep a copy of the name in the request, and free it in a new hp_destroy
callback. handshake_req_submit() has early error paths that free the
request directly, so call hp_destroy there as well.

Reproducing this required a modified kernel. With a 2 second msleep()
before the name is copied into the reply, and an agent that waits 9.3
seconds before it sends ACCEPT, KASAN reports:

  BUG: KASAN: slab-use-after-free in strlen+0x85/0xa0
  Read of size 1
   strlen
   tls_handshake_accept
   handshake_nl_accept_doit

It was not triggered on an unmodified kernel.

With this patch and the same delay, KASAN reports nothing and the agent
gets the correct name. The handshake KUnit tests pass, and a normal
mount with xprtsec=tls and tlshd works.

Fixes: 26fb5480a27d ("net/handshake: Enable the SNI extension to work properly")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 net/handshake/request.c | 18 +++++++++++-------
 net/handshake/tlshd.c   | 42 +++++++++++++++++++++++++++++++++--------
 2 files changed, 45 insertions(+), 15 deletions(-)

diff --git a/net/handshake/request.c b/net/handshake/request.c
index ff739ee81cb8..ce487fde9c4d 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -255,16 +255,14 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 	struct net *net;
 	int ret;
 
-	if (!sock || !req || !sock->file) {
-		kfree(req);
+	if (!req)
 		return -EINVAL;
-	}
+	if (!sock || !sock->file)
+		goto out_free;
 
 	req->hr_sk = sock->sk;
-	if (!req->hr_sk) {
-		kfree(req);
-		return -EINVAL;
-	}
+	if (!req->hr_sk)
+		goto out_free;
 
 	/*
 	 * Pin sock->file for the lifetime of the request so the
@@ -318,6 +316,12 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 		handshake_req_destroy(req);
 	}
 	return ret;
+
+out_free:
+	if (req->hr_proto->hp_destroy)
+		req->hr_proto->hp_destroy(req);
+	kfree(req);
+	return -EINVAL;
 }
 EXPORT_SYMBOL(handshake_req_submit);
 
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150c2a4f..e19ebb5d86d0 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -32,7 +32,7 @@ struct tls_handshake_req {
 	int			th_type;
 	unsigned int		th_timeout_ms;
 	int			th_auth_mode;
-	const char		*th_peername;
+	char			*th_peername;
 	key_serial_t		th_keyring;
 	key_serial_t		th_certificate;
 	key_serial_t		th_privkey;
@@ -43,14 +43,22 @@ struct tls_handshake_req {
 
 static struct tls_handshake_req *
 tls_handshake_req_init(struct handshake_req *req,
-		       const struct tls_handshake_args *args)
+		       const struct tls_handshake_args *args, gfp_t flags)
 {
 	struct tls_handshake_req *treq = handshake_req_private(req);
 
+	/* The consumer may free its copy while the agent still uses ours. */
+	if (args->ta_peername) {
+		treq->th_peername = kstrdup(args->ta_peername, flags);
+		if (!treq->th_peername) {
+			kfree(req);
+			return NULL;
+		}
+	}
+
 	treq->th_timeout_ms = args->ta_timeout_ms;
 	treq->th_consumer_done = args->ta_done;
 	treq->th_consumer_data = args->ta_data;
-	treq->th_peername = args->ta_peername;
 	treq->th_keyring = args->ta_keyring;
 	treq->th_num_peerids = 0;
 	treq->th_certificate = TLS_NO_CERT;
@@ -264,6 +272,13 @@ static int tls_handshake_accept(struct handshake_req *req,
 	return ret;
 }
 
+static void tls_handshake_destroy(struct handshake_req *req)
+{
+	struct tls_handshake_req *treq = handshake_req_private(req);
+
+	kfree(treq->th_peername);
+}
+
 static const struct handshake_proto tls_handshake_proto = {
 	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
 	.hp_privsize		= sizeof(struct tls_handshake_req),
@@ -271,6 +286,7 @@ static const struct handshake_proto tls_handshake_proto = {
 
 	.hp_accept		= tls_handshake_accept,
 	.hp_done		= tls_handshake_done,
+	.hp_destroy		= tls_handshake_destroy,
 };
 
 /**
@@ -291,7 +307,9 @@ int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_UNAUTH;
 
@@ -317,7 +335,9 @@ int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_X509;
 	treq->th_certificate = args->ta_my_cert;
@@ -351,7 +371,9 @@ int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_PSK;
 	treq->th_num_peerids = args->ta_num_peerids;
@@ -380,7 +402,9 @@ int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_SERVERHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_X509;
 	treq->th_certificate = args->ta_my_cert;
@@ -408,7 +432,9 @@ int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_SERVERHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_PSK;
 	treq->th_num_peerids = 1;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

