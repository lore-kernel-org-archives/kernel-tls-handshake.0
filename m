Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120371;
	b=MkMoxyRkxBHKDL+oC4WHUPvwTaOs8syFBAO4cj2Pl/37LvRLue3ywNKZ+uFsl9MuzEeh
	 BlgxzOWGBsmUxk9ST0sDSubsn2hdtgLhBtqkGWSHrhUc40uGGiRzWvNlxaMQqvgrZBjsW
	 w/UVKoRIQ1lRshTFRQAlVjSwvqVZLIUdH+q6B3mV+pSHzKF/hrWTsacEhC1UMaOonQggq
	 Aq5BwODfltNSi4wokcta2HDyMQVZWw1el3ufe1onmJX2AnUxR2MOcETerNoStO+ybteGh
	 41VKF9tj2IBC4hqBgh/nVGlR/XdQj8wm0u37ihcFaBtioRGxmzirx+5SFAVy/h/2FSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WzpfabwanoB13fkXRpHHssHlG92gFvi55jvIcBqJb0A=;
	b=C7XfCqAyvGXMwRaHwFshvD2IyLd+QJ7wiGM16c6QdQEh/VM9WZmazrhRbxj/lriKiTdA
	 RA4kp0ROLUIYoMgXYBX8ddlbHhHloqlv4fyfO+OCKDuBmkiCTeYl1yF9T5WZGqbwMmUcI
	 RUPvSyWZZYv8FxCs+/nTumKPd7aBn5bxQ2qI6dPW6hxv2tH1ZwJZvI6F+GuvFKd0eLRSi
	 0a6XwHG+LmUr6fMzNG54YQ7zZlWe2b5mFJLd2GOdI9NZJgqzqreSHzEeuijfr8g+Q0Eny
	 +EkzFbmFkuzOeYIZ+/KoVvYuqiU5TaYpjjEDZrKOsgSZoaadQkY4eQIcwM6oy7JbKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y76W6Xyu;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C907606A330
	for <kernel-tls-handshake@lists.linux.dev>; Sun, 13 Dec 2026 00:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C907606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y76W6Xyu
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-930c0f9c1b1so202437285a.1
        for <kernel-tls-handshake@lists.linux.dev>; Sat, 12 Dec 2026 16:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120369; x=1797725169; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WzpfabwanoB13fkXRpHHssHlG92gFvi55jvIcBqJb0A=;
        b=y76W6XyuKNzo4goLndtN9Y9CWGF+Srav+yoLiNL6e+VJIIWrx7Gz/ezVuLqBPYMI8i
         gtOXikbAQn3G/CU2SoNUef7MvPgVdEJSer1V8xXXOt4zWq+e9a5nt7HZMs3n9e14GO9a
         mwvjgYgnEH+f3SkIA2pBVyIwBG9UUCPbFHi52K/VURBJ3MUW7xtKnHndxhlcKoEf/XAQ
         XmQJpuhJATH0BWqtnZg3NbwfnAc8KxsoRFgpFXV1z8EMauYMOpSxcp7JYdyYfdWf7vWF
         zqAOsIdUgVYumfFDNoVNDDAap3ULP3ec/5/KjHVyR0VMI99J7IQgmNG5nXu8yle7d19G
         hzNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120369; x=1797725169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WzpfabwanoB13fkXRpHHssHlG92gFvi55jvIcBqJb0A=;
        b=AN4RS4KIDQ8eP4GT4m3nkF4oTmYy8r17qajE4WrGoRcJwMDeBPwU+RJequZaFhRqdL
         5IBw8/fwCXAyQ/MTfMXU8wga+O9a505zLa8mlzEFJK5xerXP1Oszd6liFaCVf7i11uxj
         IAFZTkh3zykhK6IH4EoTIC152kG73WQxlOq30FBTHp0EPC0xzzzwmGTqH6EF8e0a/HNh
         rattopNbMRa/HeOvGaZQV0ol0c+LxsJlfG3c1Rv7zr6updqCZwpPVqzKpcFJ7hSRUakW
         Tgryo+lInCQbPmb5o+wiLqbNRYBAyOpJlB8z/YGDeDD7C/JHq/M4HPFYiMrFrGXS7LO3
         lYAQ==
X-Forwarded-Encrypted: i=1; AL+hErHpKeTIXyKrs+nvR8SvVOFactfDUt1aFAYp/Tce7ykWYeXSjisLd8TlK5sD/PCqgZl1335LRjJlpQlpiuDCxiF8tXLzmA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8QZRh3lo0NsuDb2iiX2XcRZ4AzPpXgEQUcHR0A4QYg71hu+dyZ
	heU9jZqO1K0+Kq30B+FFxpVKrlMMJLQqe6xOdoVqpdounBczK3G7tVew
X-Gm-Gg: AZFdTZeUvvGfRgOuQwTLpL9xxj+RXlwPsHjMx9zVU2ACr2upNnx4S3Yy4NHay9mcXCE
	8Jw+Xl0+pmipPzKHkgL6yCrwUq0KmL+hS5kvtYYkiWLa9fNHF7q5xeOCwkt0PUYqrZ9vXH1lWsY
	OPTxnT+takU0jmTSy54U3OGsosyCh6jjjtKN2ml+haIvugIkbFy+HZDs9yl77V7sPB7zbc9feH4
	VT/mKNxWEfL+7rDuQRrhuKcmLzYYkvU3AD0SkQgK/MPlcISND3GqE7AyoFoAy0ljmW8UriG2/Ac
	D8uimHDpbg99nFaKYdHHgtnIYfKHsGMWSzBcgHQDH9zkrbHDc/NCESPm1OWWhKTN2XqJ9ny4BVg
	c88g1LpPqRqGW2hm1wPZQ2aJwHWOKhUBtwmOzOYMUq/r8efYX63sR8i3Wssv6T3xyUh5FE1XkbY
	HiDp5mziDYOxnGLdW+arnRZOZr6VWI0c6N6zsXb+zlK4JqM/8KoU7mvjF6PzEiJDobvFKWq6FDc
	yLnDkqkJQPxZAstOrP6YDv0Oi/Xz/8zGhKbvdd0wpJrBtyJv8x5cAMN1X0kWN/yjKQFLuIwQXPE
	kBQr7EIOpat6/1YRvoKWMvi25bddykzemlBXp7SrMDklKmoAl3mbXXhTMF2op4Mkuzcac3O9eIo
	GB82AM+O347XtuC6Po5z/OjBpysJkxbM880tAI/t/3r2mbnpZPcWoNdywf5A/tvJc1kE2dBA=
X-Received: by 2002:a05:620a:40c3:b0:945:fcd7:7823 with SMTP id af79cd13be357-94afdf28d58mr507633485a.63.1797120369148;
        Sat, 12 Dec 2026 16:06:09 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:08 -0800 (PST)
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
Subject: [PATCH net-next 14/15] quic: support socket ioctls and socket dump via procfs
Date: Sat, 12 Dec 2026 19:03:59 -0500
Message-ID: <eaeb938c1d0c8aab518a834896cd2de0c7a4e523.1797120240.git.lucien.xin@gmail.com>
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
Content-Transfer-Encoding: 8bit

This patch adds two key features to enhance QUIC socket observability
and management:

1. socket ioctls

It implements standard ioctl() commands on QUIC sockets to query buffer
states:

- SIOCINQ: bytes available in the receive queue

- SIOCOUTQ: bytes in the send queue (written but not acknowledged)

- SIOCOUTQNSD: unsent bytes (written but not yet transmitted)

These ioctls provide behavior consistent with TCP sockets when a single
stream is used for bidirectional communication after handshake
completion, improving compatibility and userspace observability.

2. socket dump via procfs

It introduces a new procfs interface at /proc/net/quic/conns to dump QUIC
socket states per network namespace. The output includes:

- Local, remote, and UDP addresses

- Socket state

- Window size, MSS

- In-flight data, transmit and receive queue sizes

- Send and receive buffer sizes

The state dump is organized per network namespace (netns) and appears
in the following format:

LOCAL_ADDRESS	REMOTE_ADDRESS	UDP_ADDRESS	STATE	WINDOW	MSS   ...
127.0.0.1:1234	127.0.0.1:43019	0.0.0.0:1234	1	131926	65491
0.0.0.0:1234	0.0.0.0:0	0.0.0.0:1234	10	0	0
127.0.0.1:43019	127.0.0.1:1234	127.0.0.1:43019	1	132351	65491

It also introduces /proc/net/quic/eps to dump listen sockets.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
---
Sashiko:
  - Ignore the concern about the %llu format specifier in
    quic_conns_seq_show() and quic_eps_seq_show(). sock_i_ino() returns
    u64, so %llu correctly matches the argument type and does not require
    an explicit cast.

  - Ignore the concern about using read_seqcount_begin() when reading path
    addresses in quic_conns_seq_show() and quic_eps_seq_show(). The QUIC
    proc entries are intended for debugging only and do not require fully
    consistent or race-free path information.

  - Ignore the concern about validating the nulls marker in
    quic_get_bucket_sock() and quic_get_next_sock(). The QUIC proc entries
    are intended for debugging only, so these concurrent hash-table
    modifications do not need to be handled to provide a perfectly
    consistent dump.

  - Ignore the concern about returning -EINVAL for listening sockets in
    quic_ioctl(). This matches the existing tcp_ioctl() behavior, which
    also returns -EINVAL for listening sockets. QUIC intentionally follows
    the same semantics.

  - Ignore the concern about using procfs for the new QUIC state dumps.
    These /proc entries are intended as simple debugging interfaces,
    consistent with existing protocol state dumps. We will introduce
    sock_diag support when needed.
---
 net/quic/family.c   |  18 ++++
 net/quic/family.h   |   1 +
 net/quic/protocol.c | 211 ++++++++++++++++++++++++++++++++++++++++++++
 net/quic/socket.c   |  40 +++++++++
 4 files changed, 270 insertions(+)

diff --git a/net/quic/family.c b/net/quic/family.c
index c4d06deabd4a..75673760a438 100644
--- a/net/quic/family.c
+++ b/net/quic/family.c
@@ -27,6 +27,18 @@ static bool quic_v6_is_any_addr(union quic_addr *addr)
 	return ipv6_addr_any(&addr->v6.sin6_addr);
 }
 
+static void quic_v4_seq_dump_addr(struct seq_file *seq, union quic_addr *addr)
+{
+	seq_printf(seq, "%pI4:%d\t", &addr->v4.sin_addr.s_addr,
+		   ntohs(addr->v4.sin_port));
+}
+
+static void quic_v6_seq_dump_addr(struct seq_file *seq, union quic_addr *addr)
+{
+	seq_printf(seq, "%pI6c:%d\t", &addr->v6.sin6_addr,
+		   ntohs(addr->v6.sin6_port));
+}
+
 static void quic_v4_udp_conf_init(struct sock *sk, struct udp_port_cfg *conf,
 				  union quic_addr *a)
 {
@@ -594,6 +606,12 @@ bool quic_is_any_addr(union quic_addr *a)
 				 quic_v6_is_any_addr(a);
 }
 
+void quic_seq_dump_addr(struct seq_file *seq, union quic_addr *addr)
+{
+	quic_af_ipv4(addr) ? quic_v4_seq_dump_addr(seq, addr) :
+			     quic_v6_seq_dump_addr(seq, addr);
+}
+
 void quic_udp_conf_init(struct sock *sk, struct udp_port_cfg *conf,
 			union quic_addr *a)
 {
diff --git a/net/quic/family.h b/net/quic/family.h
index b018712dcec8..90ab78e430ec 100644
--- a/net/quic/family.h
+++ b/net/quic/family.h
@@ -19,6 +19,7 @@
 #define quic_pf_ipv4(sk)	((sk)->sk_family == PF_INET)
 #define quic_af_ipv4(a)		((a)->sa.sa_family == AF_INET)
 
+void quic_seq_dump_addr(struct seq_file *seq, union quic_addr *addr);
 bool quic_is_any_addr(union quic_addr *a);
 u32 quic_encap_len(union quic_addr *a);
 
diff --git a/net/quic/protocol.c b/net/quic/protocol.c
index 1643dcb12d2b..8b215fa0e06d 100644
--- a/net/quic/protocol.c
+++ b/net/quic/protocol.c
@@ -197,6 +197,196 @@ struct quic_net *quic_net(struct net *net)
 }
 
 #if IS_ENABLED(CONFIG_PROC_FS)
+struct quic_iter_state {
+	struct seq_net_private p;
+	u32 bucket;
+};
+
+static struct sock *quic_get_bucket_sock(struct seq_file *seq, bool listen)
+{
+	struct quic_iter_state *st = seq->private;
+	struct net *net = seq_file_net(seq);
+	struct hlist_nulls_node *node;
+	struct quic_shash_head *head;
+	struct sock *sk;
+	u32 size;
+
+	size = listen ? quic_listen_sock_hash_size() : quic_sock_hash_size();
+	for (; st->bucket < size; st->bucket++) {
+		head = listen ? quic_listen_sock_head(st->bucket) :
+				quic_sock_head(st->bucket);
+		sk_nulls_for_each_rcu(sk, node, &head->head) {
+			if (net == sock_net(sk) &&
+			    likely(refcount_inc_not_zero(&sk->sk_refcnt)))
+				return sk;
+		}
+	}
+	return NULL;
+}
+
+static struct sock *quic_get_first_sock(struct seq_file *seq, bool listen)
+{
+	struct quic_iter_state *st = seq->private;
+
+	st->bucket = 0;
+	return quic_get_bucket_sock(seq, listen);
+}
+
+static struct sock *quic_get_next_sock(struct seq_file *seq, struct sock *sk,
+				       bool listen)
+{
+	struct quic_iter_state *st = seq->private;
+	struct net *net = seq_file_net(seq);
+	struct hlist_nulls_node *node;
+	struct sock *nsk;
+
+	node = rcu_dereference_raw(sk->sk_nulls_node.next);
+	sock_put(sk);
+
+	while (!is_a_nulls(node)) {
+		nsk = hlist_nulls_entry(node, struct sock, sk_nulls_node);
+		if (net == sock_net(nsk) &&
+		    likely(refcount_inc_not_zero(&nsk->sk_refcnt)))
+			return nsk;
+		node = rcu_dereference_raw(node->next);
+	}
+
+	st->bucket++;
+	return quic_get_bucket_sock(seq, listen);
+}
+
+static struct sock *quic_get_idx_sock(struct seq_file *seq, loff_t pos,
+				      bool listen)
+{
+	struct sock *sk = quic_get_first_sock(seq, listen);
+
+	while (sk && pos--)
+		sk = quic_get_next_sock(seq, sk, listen);
+	return sk;
+}
+
+static int quic_conns_seq_show(struct seq_file *seq, void *v)
+{
+	struct quic_path_group *paths;
+	struct quic_outqueue *outq;
+	struct sock *sk = v;
+	struct net *net;
+	uid_t uid;
+
+	if (v == SEQ_START_TOKEN) {
+		seq_printf(seq, "SOCK\tSTATE\tLOCAL_ADDRESS\tREMOTE_ADDRESS\t"
+				"UDP_ADDRESS\tWINDOW\tMSS\tIN_FLIGHT\t"
+				"TX_QUEUE\tRX_QUEUE\tSNDBUF\tRCVBUF\t"
+				"UID\tINODE\n");
+		return 0;
+	}
+
+	net = seq_file_net(seq);
+	seq_printf(seq, "%pK\t%d\t", sk, sk->sk_state);
+
+	paths = quic_paths(sk);
+	quic_seq_dump_addr(seq, quic_path_saddr(paths, 0));
+	quic_seq_dump_addr(seq, quic_path_daddr(paths, 0));
+	quic_seq_dump_addr(seq, quic_path_uaddr(paths, 0));
+
+	outq = quic_outq(sk);
+	seq_printf(seq, "%u\t%u\t%u\t%u\t%u\t%u\t%u\t", outq->window,
+		   quic_packet_mss(quic_packet(sk)), outq->inflight,
+		   READ_ONCE(sk->sk_wmem_queued), sk_rmem_alloc_get(sk),
+		   READ_ONCE(sk->sk_sndbuf), READ_ONCE(sk->sk_rcvbuf));
+
+	uid = from_kuid_munged(seq_user_ns(seq), sock_net_uid(net, sk));
+	seq_printf(seq, "%u\t%llu\n", uid, sock_i_ino(sk));
+
+	return 0;
+}
+
+static void *quic_conns_seq_start(struct seq_file *seq, loff_t *pos)
+{
+	rcu_read_lock();
+
+	if (!*pos)
+		return SEQ_START_TOKEN;
+
+	return quic_get_idx_sock(seq, *pos - 1, false);
+}
+
+static void *quic_conns_seq_next(struct seq_file *seq, void *v, loff_t *pos)
+{
+	struct sock *sk;
+
+	++*pos;
+	if (v == SEQ_START_TOKEN)
+		sk = quic_get_first_sock(seq, false);
+	else
+		sk = quic_get_next_sock(seq, v, false);
+	return sk;
+}
+
+static void quic_conns_seq_stop(struct seq_file *seq, void *v)
+{
+	if (v && v != SEQ_START_TOKEN)
+		sock_put((struct sock *)v);
+
+	rcu_read_unlock();
+}
+
+static int quic_eps_seq_show(struct seq_file *seq, void *v)
+{
+	struct quic_path_group *paths;
+	struct sock *sk = v;
+	struct net *net;
+	uid_t uid;
+
+	if (v == SEQ_START_TOKEN) {
+		seq_printf(seq, "SOCK\tSTATE\tLOCAL_ADDRESS\tUDP_ADDRESS\t"
+				"UID\tINODE\n");
+		return 0;
+	}
+
+	net = seq_file_net(seq);
+	seq_printf(seq, "%pK\t%d\t", sk, sk->sk_state);
+
+	paths = quic_paths(sk);
+	quic_seq_dump_addr(seq, quic_path_saddr(paths, 0));
+	quic_seq_dump_addr(seq, quic_path_uaddr(paths, 0));
+
+	uid = from_kuid_munged(seq_user_ns(seq), sock_net_uid(net, sk));
+	seq_printf(seq, "%u\t%llu\n", uid, sock_i_ino(sk));
+
+	return 0;
+}
+
+static void *quic_eps_seq_start(struct seq_file *seq, loff_t *pos)
+{
+	rcu_read_lock();
+
+	if (!*pos)
+		return SEQ_START_TOKEN;
+
+	return quic_get_idx_sock(seq, *pos - 1, true);
+}
+
+static void *quic_eps_seq_next(struct seq_file *seq, void *v, loff_t *pos)
+{
+	struct sock *sk;
+
+	++*pos;
+	if (v == SEQ_START_TOKEN)
+		sk = quic_get_first_sock(seq, true);
+	else
+		sk = quic_get_next_sock(seq, v, true);
+	return sk;
+}
+
+static void quic_eps_seq_stop(struct seq_file *seq, void *v)
+{
+	if (v && v != SEQ_START_TOKEN)
+		sock_put((struct sock *)v);
+
+	rcu_read_unlock();
+}
+
 static const struct snmp_mib quic_snmp_list[] = {
 	SNMP_MIB_ITEM("QuicConnCurrentEstabs", QUIC_MIB_CONN_CURRENTESTABS),
 	SNMP_MIB_ITEM("QuicConnPassiveEstabs", QUIC_MIB_CONN_PASSIVEESTABS),
@@ -237,6 +427,20 @@ static int quic_snmp_seq_show(struct seq_file *seq, void *v)
 	return 0;
 }
 
+static const struct seq_operations quic_conns_seq_ops = {
+	.show		= quic_conns_seq_show,
+	.start		= quic_conns_seq_start,
+	.next		= quic_conns_seq_next,
+	.stop		= quic_conns_seq_stop,
+};
+
+static const struct seq_operations quic_eps_seq_ops = {
+	.show		= quic_eps_seq_show,
+	.start		= quic_eps_seq_start,
+	.next		= quic_eps_seq_next,
+	.stop		= quic_eps_seq_stop,
+};
+
 static int quic_net_proc_init(struct net *net)
 {
 	quic_net(net)->proc_net = proc_net_mkdir(net, "quic", net->proc_net);
@@ -246,6 +450,13 @@ static int quic_net_proc_init(struct net *net)
 	if (!proc_create_net_single("snmp", 0444, quic_net(net)->proc_net,
 				    quic_snmp_seq_show, NULL))
 		goto free;
+	if (!proc_create_net("conns", 0444, quic_net(net)->proc_net,
+			     &quic_conns_seq_ops,
+			     sizeof(struct quic_iter_state)))
+		goto free;
+	if (!proc_create_net("eps", 0444, quic_net(net)->proc_net,
+			     &quic_eps_seq_ops, sizeof(struct quic_iter_state)))
+		goto free;
 	return 0;
 free:
 	remove_proc_subtree("quic", net->proc_net);
diff --git a/net/quic/socket.c b/net/quic/socket.c
index 8b94432d08e2..ed9ff63f0407 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -11,6 +11,7 @@
  */
 
 #include <net/inet_common.h>
+#include <asm/ioctls.h>
 #include <net/tls.h>
 
 #include "socket.h"
@@ -404,6 +405,43 @@ static void quic_sock_fetch_transport_param(struct sock *sk,
 	quic_stream_get_param(quic_streams(sk), p);
 }
 
+static int quic_ioctl(struct sock *sk, int cmd, int *karg)
+{
+	int err = 0;
+
+	lock_sock(sk);
+
+	switch (cmd) {
+	case SIOCINQ:
+		if (quic_is_listen(sk)) {
+			err = -EINVAL;
+			break;
+		}
+		*karg = quic_inq(sk)->unread_bytes;
+		break;
+	case SIOCOUTQ:
+		if (quic_is_listen(sk)) {
+			err = -EINVAL;
+			break;
+		}
+		*karg = quic_outq(sk)->unacked_bytes;
+		break;
+	case SIOCOUTQNSD:
+		if (quic_is_listen(sk)) {
+			err = -EINVAL;
+			break;
+		}
+		*karg = quic_outq(sk)->unsent_bytes;
+		break;
+	default:
+		err = -ENOIOCTLCMD;
+		break;
+	}
+
+	release_sock(sk);
+	return err;
+}
+
 static void quic_crypto_free_work(struct work_struct *w)
 {
 	struct quic_crypto *crypto = container_of(w, struct quic_crypto, work);
@@ -3027,6 +3065,7 @@ static int quic_backlog_rcv(struct sock *sk, struct sk_buff *skb)
 struct proto quic_prot = {
 	.name		=  "QUIC",
 	.owner		=  THIS_MODULE,
+	.ioctl		=  quic_ioctl,
 	.init		=  quic_init_sock,
 	.destroy	=  quic_destroy_sock,
 	.shutdown	=  quic_shutdown,
@@ -3058,6 +3097,7 @@ struct proto quic_prot = {
 struct proto quicv6_prot = {
 	.name		=  "QUICv6",
 	.owner		=  THIS_MODULE,
+	.ioctl		=  quic_ioctl,
 	.init		=  quic_init_sock,
 	.destroy	=  quic_destroy_sock,
 	.shutdown	=  quic_shutdown,
-- 
2.47.1

