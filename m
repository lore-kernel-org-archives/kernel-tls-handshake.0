Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002809;
	b=0ifsxDuye68TPD/jnYpn8ZWGcZsDYNXlNmO1Hy8LP4zK/Bgugo1O4lDifJaw2KxmXZIp
	 oGRyCQ1QzHcauQdwECeg0pL7YNqEInxoG7v3kDCE+bzL1KSxO1swMg2Hael87h11mEWRR
	 Fc/X1g1W0uwbb5L79mkE4eT2lItJKEc49FmEz7dqX+XPyYn5WN16eBHF+1nb+sD5HoBzS
	 Ch/hibLgByvt+6nhm3UxRAgG00DCvxCEav68aReTZLSxjpqPUxYSShhpOAcVUevENeHzC
	 WzclHt4iX7drNH5/R/XJm4R9Zr3hGoyUSqYSNR84DBDvphFTUKdxpoQLcQ71cc8Y4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
	b=P2h/iGTwZJIs0xaoLfHfV1Fkhgo2bPXJq8Pfk2vw6Z/7AXpZKJWpQNK3iEBhJeFyYtZ7
	 nCGyoAFz+OlyuM0yunKX8tAxXOPGjdkUjusmfL3blcPgruraWiqYmT7BpK6+Y76QfP/Hj
	 jRXulxMPvEs9x98b1Q29vk6Dd1zZXV72joxFXp6R1GDV6P4Ol1SoJMrUzHWNGvutYwh1z
	 1eOp+bZm1l+xGZAnYqCsVdZQBo3Ch19asZ33T7lRjClPV3pWJFoZ3F71BpUk7Xr0l2uFu
	 Eeh+T4DellAiux7OAs5Fpin2P2qSln4ZId9DYPG22PXYAvZz1JpaLV85LG2S+HiSzvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxQzPkxf;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075D0606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxQzPkxf
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso428721d50.0
        for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002808; x=1797607608; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=YxQzPkxfzwW00gFlu+9x604+cpn27+1yyny3sD1vk+SnMan8NLxUbCyxXFvYHwdDrH
         VMpZr0k5imAex9dpTyA6zj/TayOmML83S3Zw2XMPW8P57WyXg6VIG/Xm0dousOsMy3Q2
         GrPgMJp2haW0EgwAzIyqfN/5w7gL5EF73ILyH98TjsyxmBjSJ9gP9WIb8L4FCUfPJu00
         vu+iYQI2XYsRJzZut/wcWqHNHNcLnWUlPTmyMKbPp898euyUBuK6wL0jTsjdwYPM7GuH
         Nx7Caf6RoX/4ebmiR1Q9jSlqMkCJGj6yek005vssgfImaYc7DnwgM0LqgxDB9kff4SGN
         gnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002808; x=1797607608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=VlweZC45UKkO7Xndmeck4PNXFwSHlxdPUclMEVNZJR5HGKypIftij5PXAw+5PJqyVG
         D/E5GeYdE1L/S3/375W1pVOIMy39TG9v4G1H8vy/z6YZZ2e7W/JqWcVeMLdVRxP0T3Uo
         9zI1siI1zMxfZAmQh4qrp9o5VFanovxuYwqGbATJyDN4WBRQDdH/8UIrV4f9dL4pa5li
         Cj1yo5weRBm1P7v9iQpyp2l7gi4SMpym2KT7VNJWnk1Wm7xz0lv8d5F3G5iRsuLbLOGZ
         YOGQ3NDOGdv+xvzAqtQi+znvFOOkry7XoOFRmLmcYzayh64H9l+l5ME5Jwxf9KOGoGci
         /Cnw==
X-Forwarded-Encrypted: i=1; AL+hErFFgraIM9pFmkv+TVDsPQOYvSmZyfBL6n85SSxhOusI0nHzjnB6okyFyrC77IbAPwBLhkdHk2YqP6u11OOZp6qjm5z59w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGTv3wxFwHsN5or3sQILScLYw9iisdTl9CqICC6rggwBK77qNil
	u8Cyup58JRjg/lkulyguV0z9bwG5d7etItGqpSPdUxI11WWmAQXJ613y
X-Gm-Gg: AZFdTZc0dudQXg7I0YU920wxBJgqsvqrIUeI0FcE6hVa5oASzeucer2Zw4Yr0szlyZ+
	5otPa4wBCrP/P4wBbg6i0sY3w6UJTyzPP7bwEb9UEsKaQfuETvjiB3xLubdxUersYgHV9+Bm5lA
	zCUsy1mFuydpF+wgbzQC0rqhk0YdwYXBjt49y9Nx0BS3p0h7Vut34a6kUL8FG7BsRJfK1ShOnfn
	OV9uQUpR0sVRiUKp4n1EVi9ATdhudVCquFBmuvG/P95GxCP4+eoiAnfkD8Mo389SfRN0Klbv6nX
	JdEW3jZMwpffi1HH5O/MCk6kxWHxnMl3+rcMsa1huqRiP70OQKoQEEXuVwZ/hk9DFtwjCGlR9CF
	tCKjfZJaweOVZepveYstzcOy4m880iWrbsHTNdstce8aMYuRS8l3Y0Qmlncr/XevHcGrDXErWLl
	3rpNoleXUbAhDyswjMV76JdTzAJQK1njtUMhRX08kpA4BZVktEHoDC4viEWbNswYujaVeooHTL2
	8JnFm8FufLDyXuwRFYHbe38tRJfaCnd1vpnxJiN+nZ9SMNRL848Q04cGEZCO/DkZtFL5cfB+hSJ
	XsLegP5wBv9bB3245z4D7XSq953YkhIL9SCN+GXsXoOOiw6n9PimhuxW
X-Received: by 2002:a05:690e:4797:10b0:679:f97f:fdf6 with SMTP id 956f58d0204a3-680501036f7mr1163989d50.66.1797002808031;
        Fri, 11 Dec 2026 07:26:48 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebd31fbsm11847187b3.30.2026.12.11.07.26.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:26:47 -0800 (PST)
Message-ID: <d66f2e9e-e29c-4238-8e96-b9be01ded28a@gmail.com>
Date: Fri, 11 Dec 2026 10:26:46 -0500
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
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
To: David Laight <david.laight.linux@gmail.com>,
 Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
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
 <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
 <20261211151111.4f0c9007@pumpkin>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211151111.4f0c9007@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 10:11, David Laight wrote:
Hi David,

Thank you for the review.

> I also think you could kill the 'update' flag by making the caller pass
> crypto_info == NULL (or have I misread the code?).

You read it correctly. The helper uses crypto_info only for
tls_set_sw_offload(), which already takes NULL for the first install.
RFC v2 will drop the 'update' argument: the caller passes NULL for the
first install and the new key for an update. This also removes the
int/bool mix.

> This line isn't long enough to need splitting.

On one line it is 84 columns. The block moved unchanged from
do_tls_setsockopt_conf(). Without 'update ? :' it will fit on one line
in RFC v2.

> That code could go inside the other 'if'.

Agreed. RFC v2 will set tx_conf and rx_conf inside the tx and rx
branches.

Martin
