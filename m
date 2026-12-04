Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413643;
	b=unLzfW4NbMCh/L+Ik4W8MLTp8MgYvMM+euZnVQWZo285l/bTo0CmfEf5RUB5eq4rXUmU
	 /IRKRKpkkZlT0hPSjD5tuRy36Be4bWuM5NXvHbsZwfPpn2dRU0pEddkWlzbWqzQ8VkFdg
	 XU6VYaEpQga9MSzpzStOuTgyTMEMUgMQlBWSYUCwyHe3cwADk+EJum43M+ctqIgEsIKp0
	 POHwA0Px9vQEYmFaONSHGazpxjvEf9sxgSsAVavL67DwBVzmfXAvRv96Bb/0SSnzXMO8K
	 6zJmkaZSGSME/fPb99sqJc2Z48SEmiJv1j1jBq3MIQEG/QxHaTs7mMO11oTFN+8qLCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
	b=BzDUqzZnBNrh/dVPQVNnS7Fv9uh9j5sQWwMSoaTsjPKhsREw1e+nMQfuZymSJxYJTLO7
	 FyTx1b1SljL3zgnnotOpNF9I5cwfrUdHnmd+yr08rEZTPg5aMGfKEFwzUmbxM2acqVUB9
	 aM2j0m5rYPiF5rKMXfwcUoiAFb1xMbjsxKWl9KteTxrQi62QEsHNlSGh+0jTZVuhuN5+N
	 wKLEyWh6pWRsFiCOYFOwcF46QMwBnxU6TwdBKiPNlFZT0KWn3i4YvVrAYlRFpfR3mF+V3
	 RdAzj7g2yN//UFrTjOl8qYmKPAYRUmBPtPnoMjPYMSFaAaJ6futni27AuDimJAy51zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvsbSTIJ;
	arc=none smtp.remote-ip=209.85.160.194
Received: from mail-qt1-f194.google.com (mail-qt1-f194.google.com [209.85.160.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7964B606A32F
	for <kernel-tls-handshake@lists.linux.dev>; Fri,  4 Dec 2026 19:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7964B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvsbSTIJ
Received: by mail-qt1-f194.google.com with SMTP id d75a77b69052e-53639b8903bso15198341cf.0
        for <kernel-tls-handshake@lists.linux.dev>; Fri, 04 Dec 2026 11:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413642; x=1797018442; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=cvsbSTIJv6NPhjztU1c6qSvkdnb3zJihc30iqFF8Z4E9hkWNtI4Aa9pFx7B7OsBGx5
         1YnYF7oHXXKIkwxSKI6uXBijpgoYtxa8fB6nZ6H+3y1QJJDReGZepng72NEKvGzaEqhm
         JHY1hERRV/S4XuKORy7UNFHU0eubp7mAVGwEy5QghvOXKbHljwju0erwKBV8Rpu7yUmC
         v25j1wmLnTXGIkrK8Xw435GSigHGuzp+wi3hLBAEzLfq1X+zutg8EP7iTT7DE9vdLhO8
         Yq5wSaPJyqnb33veQ0sKPEJhmijlZg/7uuhdEpBCmT6BBNXjfJ4RAFQldv2yZgLc9qN1
         lgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413642; x=1797018442;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=TgozoKW38yZF2VrKGj1Y7dP2/KJ6LTf7XJOmdbN55/fI2NQ/eEmenJ99Y6fyrxqQcr
         8oW5SnbRGFxE6jjjC0U7MxKmKkx++7AQZ536iKHFEH6xJMvMhCUrvNzV6q8t5pJt3grE
         sWoMD0JuGdkrUIjVtVuH3o9sEZYNfqXQTCfMpw6QvtPEvreJVd6CVUY2bFJSey5re98D
         wkYBwuc2BCJoy3nAkh4DGboWWFcjhVuUev0S0mq33KQwUYXlAte55k6I8eFj8aKxO06I
         vPH2QrzDGrE+N+AfbDnSzeGmsGQ9DbR6RbhNXllOZw13JyJ2Z54s1hXJa7Wjxrg+Wnjg
         35IQ==
X-Forwarded-Encrypted: i=1; AL+hErFRgI7XpWpOG1FhL7HmCj/3JAq4vmGLucLbJSlB+pJMtvmV3N6y7zJhroTz58KmclbNS2dk4pGHYlUPmuJX5siaWkk68Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+yE7uhxHt/dCH/Q/zT/jZ3Ie+l3bqxNiFFQlD9tb8ulhZNOdKn
	3bfiLHef1rKm89e/ku35U196ZqBIe0/dsXP7ehpMDiyL6xtDY7q++ryB
X-Gm-Gg: AZFdTZdEyWsdFQiruDA3jzbw4ROxYMua/dILEd0VjKRrSj0aG5aNYs9qQWnUuoIzXvO
	sFZC5qUX75Vo5bKJcHroswcAJLhOFMI4/UAWDZD6GGGwCblSM0HcpBxceq4YWNLZLc27i56VWsm
	yl5IfXy6gJEPDgCYiDiiMuk8o5ts0moUlM/Rv/XP4iNTR7YqlkV6YS3YT0/MT9sv2zs2Iq4Q4nP
	YqgwFMCF2Y0LL1ahJHxyyVf0HLsvemnsMWj+wGVHbMZaCTvxB6Cq5FqA5XykAQC92zIrxO1fzHD
	10E1Kt9kVHd4t8AL9iRRf6fuTFOC9H8he8ujFHUhx910d4nmThr1sRJieDHDWPQC6jPkfpoRaT9
	xt4dy+8yrv3ms7cf9NQLBq83iJmDs9r1qpTL6TVqK9tDwEmAZE1s5alZkAULTaMO/Fd69GwtUai
	razbvU1bXgWPCwRUwqzhIouxAEGWPHcu9ilNTtTF+gtR8KosJnKfy8un5CdbA0XdxBHKcuwPdPg
	UPPrhS/cfkOSiemuJ7FZrbqX0rOF2SSRa1XRjYrnVWH+zo9RQG0afXshtYbf+raZLCJ2LoTBQUt
	Av84NRbaKw9R1JfG4LK9jt1+rEB/DKsDdFg=
X-Received: by 2002:a05:622a:c01:b0:547:9b43:b1b1 with SMTP id d75a77b69052e-55e28256518mr101596481cf.12.1796413642257;
        Fri, 04 Dec 2026 11:47:22 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366710d8sm27347851cf.21.2026.12.04.11.47.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:47:21 -0800 (PST)
Message-ID: <53800e01-0902-4dd2-b609-12e797734c55@gmail.com>
Date: Fri, 4 Dec 2026 14:47:20 -0500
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
Cc: Chuck Lever <cel@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, kernel-tls-handshake@lists.linux.dev,
 linux-nvme@lists.infradead.org, Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
 <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com> <axL2iyuw7WxHz3Zp@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2iyuw7WxHz3Zp@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sabrina,

On 12/4/26 12:21, Sabrina Dubroca wrote:
> This is in (slow) progress, and includes KeyUpdate support, which is
> quite complex:
>
https://lore.kernel.org/all/20260917224355.2288021-1-rjethwani@purestorage.com/
>
> Since TLS offload is currently transparent to users, we want it to
> also be transparent for 1.3.

Thank you, I had missed this series. It corrects what I wrote to
Chuck: the device path does not need a new driver op. In v17 the
rekey goes through the TLS_TX/TLS_RX setsockopt update, and the
device code installs the key.

The in-kernel KeyUpdate will install its keys through the same path
as that update, instead of calling tls_set_sw_offload() directly.
Then an offloaded socket gets KeyUpdate without extra code, and
offload stays transparent.

> If you have time, you could run some tests using those patches.

I do not have a NIC with TLS offload at the moment. If I get access
to one, I will test the series.

Martin
