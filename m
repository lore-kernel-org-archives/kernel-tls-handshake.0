Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990910;
	b=3MO6ifRjPnXxliBUra6A2DRc6fRwVLdWNmyVS6CTlH0M3hnNrfpRssf0aOcHk07yEkt/
	 LaJV/onSx/E4FS8LQlR92Ql0tReX5wBqbAhxHWwMAGMs7kgAr2CROMc8LCFAMVUIj46bd
	 OxwuMDYk6jm5sTUDeThUAe9DDXZawaX8f2xuKfu0vOJ9EnBPVK0YqD0fDwkSDwrDUNTbB
	 6hT9av0s2Jf1WzPNLuLg8nOOrLetTw8hDpqBkZQjJiTw7gqNUSEMQiToWVS1mxSPB5+f/
	 bZL8RW2tlMiF2zFNO9M4CetluYs4gAr+dbioG3+exkjvANEu9CGGL/a59aHcB+hOuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
	b=yq5EfgehzFhp8VxHoevcyakv4X27Zks8cS1GDVR8P69JbB7vWRZE0EFWGF2K7vEb3a8s
	 iYL4rSrBTxUGh70yQg7JxQcd/8feuxjF4nhRKShZ3v/yPnvFG7AShTIhTOm7xLregxmzT
	 VXZaYZZ4oWP7/vxb6mxyTMSgLfFffcvCEkpSpKbsLy7cp3rXXPbncZYrAljk5CojOfYV3
	 ANGFeCFAU9682A6bWUu0qJfvYo+RhEMEAh0AYaolNqxL1q++66F5wBIg3/E0WnejisiqC
	 4nVWpUXHN+KDK908n8M51a3TAqaWSmMDyjupLJ6CwzjhVmxm8PO1VSbLmk9MyE+IlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQtbI+2G;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1E7606A327
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 12:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQtbI+2G
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dc3b0f2cdso279613d50.0
        for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 04:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990908; x=1797595708; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=kQtbI+2GJ+3N4SCTr0EoXG/RTF7FyJwwBaBVLpqgW+FsgJyeVtYr4RS05/7acdofAJ
         VIw1IDPj28SZH7OKlqL029Z5/n0Z2LH0KqhYJlXjrW6zJopHRbVKFqFUYURnyu4F0T1Y
         mYCsBAR1c87Q/lQFHrC0VrkoYcYBr6690KViTRmaAjrQF43L3SHKlfin0QyYf52gNDLQ
         3/Zb3C8suYSitVpkzluywqO+NjS4rh64VkHI5aoURGeE7Db6PRl3IR7gxiDMvc7X/1bi
         V/M+tpl3egIC8Lqk2vCWZAbJdjbWtxWK9CmqiVZfiKcvRrsylGTwy/2h3Yn2xsrtsoqq
         VmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990909; x=1797595709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=SLTpLnEb5BEoUq7Hufa/behL+vUMOLe2/rmlzUdc1DO9wJH49MLhx1Fg0Ka1kJ6wxm
         fKWwrq1uxxM9LwE3ZeuFkmdcAINCRx+14Lax0SxICkHZQ0Dzz7JktfJzYvm9VQ7GEpmM
         BXOTS/I3VL2txDdy7SXbHp9GviQVh3VQRWPsPfBmY91RJ8CequmkFnW8yij1jO1z6GWV
         L4CEPQ9mBVsRSCza9brvKIf+m/79o4gLOC707D1DOdK93UvPYcl2So3K6w5RpmeP5aqe
         As0400Vo75/NgHEigkZh3820FCe1VVBhjub25YkE/knqAPYXL5/5FCutuP09SIl/55xS
         GXIw==
X-Forwarded-Encrypted: i=1; AL+hErFWqxcsc5uEvYSZj066xEyLojlkc+Bl+q/0VHUdmsjczMF0zfti4iKThK9ZS9NF8WC8STswJ9t5cNwhCs+SX1EHUynZTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPIQs9CUx59qBjOVQnhkGZ3KfsjfqXa+XdeazluF/pWhzqaOQK
	kpRymaOBQVIIJ/t6f+hiTQIUq1/EImdmS8boyAyx7pUfjvXhYISRMZCx
X-Gm-Gg: AZFdTZe/epdiicV368U4FVI1ovzDeTMo2LwRIuUgcVjps+O/QA1kr/y50ygqReQJmxX
	J8Q9ewfo7au5gOx6CP01RC4kOlR1BrbLmQg1gZRVKA2e2SyHi66/KyrC/1SDSAtysy+ANj3l8rH
	Fl3scPEllMZzhw7vzP1bc1QwOPiTqaWEbGKVpB+USpk5e8ct/WIvK+zW00dIae2+KIz8+hGv5O3
	SDWY5W9gaWJgTzRCW9JrLpzZEF39rsoKk42rorGJQ+ZFOZ3gVzW3YRgGguZX9jFffYmCkNA4+AI
	bmgfYGvBkPco7/EytAuUJFrU3HurfNUJJNyFzRqlpxafuqV3HTqTOJBaUuzxXGYEBcUZ5bxae68
	yy1GX1LQO13EHTpIVeBkl1jWFS1hgmaWLHbMe8VeDY/OUW7aKz2Qa1hi1rZBipn9iB7gBKuvtID
	c/2ev8AUnHIeYVCT8olkD6UFsFzTFEMHX+Fv/Z5oEJXxWd3E76dm6+Hf+7pvN+DBkipwUdCZJ6u
	NUmSXVBJbGHOXJKiFc3YmbnFWQmFKaj7q4iv5t8mZwNq9FHsl4uor5xPC8inpydQxjSrtr321lA
	ivqF5+2nIM1Dc+3cJoquWxkakCgNfRraiUXCk7bzFZnJvBidOP+iS1Y1vA==
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr10862437b3.12.1796990908500;
        Fri, 11 Dec 2026 04:08:28 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebffd57sm9270707b3.38.2026.12.11.04.08.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:08:27 -0800 (PST)
Message-ID: <9c3f0b58-1c9d-48b4-8aca-59b80dad5196@gmail.com>
Date: Fri, 11 Dec 2026 07:08:26 -0500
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
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
To: Hannes Reinecke <hare@suse.de>, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 06:39, Hannes Reinecke wrote:
>> +    buf[0] = TLS_HANDSHAKE_KEYUPDATE;
>> +    buf[1] = 0;
>> +    buf[2] = 0;
>> +    buf[3] = 1;
>> +    buf[4] = request;
> memzero()?

All 5 bytes of the message are written here, and only these 5 bytes
are sent (the function returns HS_KU_MSG_SIZE). So no byte of the
buffer goes out uninitialized.

>> +    u8 next[HS_KU_MAX_SECRET];
>> +    int rc;
>> +
> memzero(next) before use?

The first HKDF call writes next[] before it is read, and the
function wipes it with memzero_explicit() before it returns. If the
first call fails, next[] is not read at all. I will add "= {}" in the
next version.

About max-len 48 on 3/4: the netlink policy is static, so it can only
give the upper bound (SHA-384). But you are right that the length
should follow the cipher: handshake_keyupdate_attach() accepts 32 or
48 bytes for any cipher today. v2 will check the length against the
negotiated cipher (48 only for AES-256-GCM, 32 for the others).

Thanks for the review.

Martin
