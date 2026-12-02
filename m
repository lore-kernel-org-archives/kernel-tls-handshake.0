Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225838;
	b=miKH8ueAB/H6LgLsOkqFzNSbEO2w36+FYEj5l+wCVA+WKDSt615qAAqq7WDJNkbpW6Bu
	 bvYniypqBRdbPn2NWhUMvH4BSHgrk22Ubk6szqDTDRKL4cketeFMXX2EYUOoI/cfbjOeI
	 qnEsbsBF8XlePk5yWCA90m0B2JvvK6UT72zWHkHqkmufYMJGRc8Ees67o9ZAdIuBw+Ejt
	 5l7jEWH5EuhzkT2p2Pdmpyv8GX+24WLXfJEYE0hU037A0NjoQcRLun82pJKz0/fHFaJcA
	 C4cHQfu66kPtaMXGR87CxasZFvZ66i0quReUZQ8hc2JfhTkqgz9LUf5jIPqafDAr5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=F2wRZy+jfXwd1hOgae58aXsiZQ2tH0hmCreJWg5Q5XI=;
	b=wJcqw0yjXPhgZmKzaNt8SSneZJmr5nkncMwyT3/YaVk3pHLiy1UEU1rPPpePmB2ZYrCi
	 jzVvk6eXlZMsE4bUOHE1u0teG+4Ub3SIMU4DPf6wTPzIrCKltmEemKLGIrVGRVREIGbND
	 0DyMN96lZ8DT4bYGaH3XVBJC84r2VsAYhkdfDDhPeavmN4RM9EH9ug10BQgH1XFF23A5n
	 lN6W6xg2smN4/8bT/QVzXFvYuu7gahHDHRooybloKjiq9NsudinXEHm8rlqBWTcbPqkMp
	 PV9NwjZuF8cTVWWRwkl0yT1E8Y3Df5b/PObXu4jPfj5bsgREZflo7JkZzbRm1qWlS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voq97teT;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4A6606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 15:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voq97teT
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4d009162bso32959427b3.1
        for <kernel-tls-handshake@lists.linux.dev>; Wed, 02 Dec 2026 07:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225837; x=1796830637; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F2wRZy+jfXwd1hOgae58aXsiZQ2tH0hmCreJWg5Q5XI=;
        b=voq97teTlSUm6Z7EYGsXaXhOlF+h3spSjOE8PKjnjLAPjXtp3y85OuJ3RR/KJPFZzf
         Ir3DDaCpUN6LEFtwWHagEjk5JmoZntZsgMEE4kqBpHAeLlebg49ZQV3HLcxPCPrCOPIw
         tlMsJbfsj/MXtcYVFZYIHCesaqh/o5vVpbJ4vjm1DvYKe5imYX8Kdod291wn+btPjreZ
         TnwRUhH8yPSb1Ma3RifIApcS7ptq/j8kErP7t6b7+FsQ5EhRDKfb98OXYqfmXJTIXChO
         OgB3cS+N6VBTKeMsUZzk+LUMvaYzGuuNMnDDVWuWI5M4cikzU3BXkEVbipT7g3v0uyZ8
         +o4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225837; x=1796830637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F2wRZy+jfXwd1hOgae58aXsiZQ2tH0hmCreJWg5Q5XI=;
        b=OZ+v6qY0lFFEwfV1tjbCF0mMIB5lzVjIwx786/0Ttl0r9j5Xw1tvgfoBWQCZ6nvkly
         GIGzVaZgr41qjCYgcaf207NyFM1Rgls+KY1bzA4JGxefGxfMu8gUpHgD1WMNbmkY8mN1
         dcV0pyJB83okGF3bAocCweOWK+Rh6Kat47ZS2aqAwNZHmXhE/Ac6lq4M8hu0UUJm4HVo
         z7lUky5/L9mzZhKal1OKTqkJX29/Dki4gAPg8hesCjxIGj2TcnJ6YmavFwT0WoEviqYo
         lU+wZW2ZQMjAnQHWlXFnO2ZaET5fWxghl0d7PrYr2JdS6jy1u/KaTt1kRfezfO5+fb87
         jY/w==
X-Forwarded-Encrypted: i=1; AL+hErEFEQFiYDvGjHy5IVTvskfDCREPkVPqQwna8MwtOZE0On2PhkcR79UNrJrPAgwQL1LC61kiA0K6ut01XnIYj21kAaiXFQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z81SQN4WUJXoSXwlj/hGhgQKrXP1frAFxAMKW5A4CbOuG7ygab9
	AeYXpuxSsqwRFf585Tuw1gjPNpLYrs3JmkxXAjiZChpm+zv+Sad4lEKU
X-Gm-Gg: AZFdTZesXGi0Y33f8wK9DQ5doknJiadJj01tnir3CEwxepZuvmTN7GJ7dx8aUB0TNx9
	/T0xmTiuaWZ6Jd4KkeGkD71lRBu84KaQLMrHe9mKYmcg7artpQGl2F2urPD5VZZ5P/rwvG/wnhq
	3r+PL+QhFtQDDZGCU30a3Y/e+VwqHzIPbtOHQuF43QebgImEfW62anbOX4y76pVM/GA0pS5K3dF
	QPOU9/AGBYjWU+9KqTYJjZO16iD5mU9PT5HRBHJNtTQia3/6ZPTc2w/BRO4cARSF4+MUgRYR9sQ
	2HV+1xvcugZgQsNqL/zvgBJ9DA9pd3ITEkmsmG0iYllME5KzrBvABffNGAg3g92gwjzNeRKi/WB
	UrN7iCByVcLrVK/9xOTUKRJzR6CZhytmK2eLUkg6uIsw01rkwLojDzir13Dmt4Z9Sx4cs5iKL3s
	c9FnOuE0b9OqnGTpUMUBPWx8hnMgznu25H1kbzWogqfhXIGZx+dyhCqZ7SHS9jewpLyoXrQsDfd
	JFJxqfeyoufiZQQplRoSfFcou33+ezOxu1kv5f12Lw71790FGGsVE+STBw5FddTvKaOECSNAK5Q
	wWlMKvxUhuY4Q/RqOtNi2OMKPYgoClCXQg==
X-Received: by 2002:a05:690c:9a05:b0:8b4:dc54:1d3a with SMTP id 00721157ae682-8b520329966mr181774257b3.8.1796225837330;
        Wed, 02 Dec 2026 07:37:17 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201b8cdbsm156599847b3.1.2026.12.02.07.37.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:37:16 -0800 (PST)
Message-ID: <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
Date: Wed, 2 Dec 2026 10:37:16 -0500
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <aw6-EhjhIh5TuHIt@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sabrina,

Welcome back, and thank you for the review.


On 12/1/26 07:31, Sabrina Dubroca wrote:
> I think almost all of it could be in net/handshake.

I agree. Here is a proposal along that line. I would like your view
before I post patches.

> Stealing handshake messages under a full TLS implementation's feet
> doesn't seem right.

No new socket options. TLS_TX_TRAFFIC_SECRET, TLS_RX_TRAFFIC_SECRET
and TLS_TX_KEY_UPDATE go away. User space cannot give secrets to kTLS,
so kTLS never takes KeyUpdate away from a TLS library. Libraries keep
the rekey support you added.

This is less than v6 offered. Only kernel consumers (nvme-tcp,
nvmet-tcp, sunrpc) get KeyUpdate in the kernel. User-space TLS
libraries such as GnuTLS and OpenSSL get nothing new from this. They
keep doing KeyUpdate themselves, as today.

KeyUpdate moves to net/handshake. tlshd passes the traffic secrets in
the DONE command. net/handshake keeps them and does all the TLS 1.3
parts: HKDF-Expand-Label, the KeyUpdate message, the update_requested
state, and the choice of the record limit. The consumers (nvme-tcp,
nvmet-tcp, sunrpc) do not change.

kTLS gives three record layer services to net/handshake.
net/handshake registers for them on the socket when the handshake
completes:

1. kTLS shows each received handshake record to net/handshake.
   net/handshake consumes a KeyUpdate. Any other handshake message
   goes to the consumer as today.
2. Before the next data record, kTLS sends a KeyUpdate from
   net/handshake, with the current key. kTLS does this when a reply is
   pending (net/handshake set this flag when it processed the received
   KeyUpdate) or when rec_seq reaches a limit that net/handshake set.
   Both are plain checks in kTLS: there is no call into net/handshake
   for each record.
3. At a record boundary, kTLS installs the next key that net/handshake
   derives, through tls_set_sw_offload(), the same path as your
   rekey. The sequence number restarts at 0.

kTLS has no secrets, no HKDF and no KeyUpdate logic. As in v6, this is
for the software path only.

I have a working prototype. kTLS gets about 210 lines of code, instead
of about 400 in v6. net/handshake gets about 230. I tested NVMe/TCP
host and target with AES-128-GCM and AES-256-GCM, with and without
update_requested, and with a KeyUpdate every 20000 records to make
them frequent. The data read back matched the data written.

Testing: the v6 selftests register the secrets from user space. That
is not possible without the socket options. I plan KUnit tests in
net/handshake, which already has KUnit tests. I have not checked yet
how well KUnit can drive a kTLS socket pair. If you prefer another
way, please tell me.

> If we end up going further with this approach, please CC some crypto
> folks on at least the first patch

I will Cc the lib/crypto maintainers and Herbert Xu.

Chuck, this adds attributes to the DONE command and per-socket state
to net/handshake. Is that acceptable for you?

Thanks,
Martin
