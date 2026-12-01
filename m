Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125687;
	b=Y/HIrhCG/YZpMOUXaS60vsYL4VFBa9lTgu7D7Om57fGxo+P5uvgnJ00uNkRDaAu654wg
	 qSags6P3V4wMvmqrE1ESalng9BpDUzCicJ1F5QOg44SA8rDMfUinjtW6agbbi9FKQpu5Y
	 1PnBdIgUCBsLLTUZNFK3q8KxwO6If6pl83+Z6FtHe0cpslw0oaeIHTK5FkJcLjraCKxX7
	 n5OqxTOxCVr2DDlnJ1UJdL2ZpG6WxOQ7qS/thKC61dc2WcWcpag1yPfgcDUlGC2Cg4vwb
	 g+ZRCVQ6XZm8OY5ozpvcqtUpcUfBE5fRt4n6icQYkTqvDhE0+uX49CyHPZc3/GAJEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
	b=DQ2oAGtMzjNgX7qWIdIMygNbyNGx6lhnFecwpttR+2b1vQs+uSU+7fexlBVc9VZkonmD
	 gKSayzROnt7YTt2lxMk79P1Lq+2dJaLgicjnH3fgaHyc9ePA0M0rvXbXBl7oNOMRwO+kv
	 I/p7Kbm5gCn+Ph49L5urt1CCy6l+/Tzgx4WckwOpG9OARLBmno+OwdqiLFdi2G0HXJY8X
	 uRfMbzMKoIfa17pa06A8DKvK4UiDN9YgI9iDoSaam1jtvdX50NzByV0m3zcBEZd1dKRCh
	 lQ7mBs00vl3vr55sZ6odlPhnasHxlPPFL70iBsW83/0HINa6YGeHkB6FhqWNhde0l9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HumNcz3m;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BAF606A329
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 11:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BAF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HumNcz3m
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67eb1a27e56so33296d50.0
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 01 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125686; x=1796730486; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
        b=HumNcz3mxyvi7umeIKbeD3JEnUVMPSzrxcXFWk6sabkTc37DMr177LQ5jriAs83x81
         lpTSiogRiMPpNo5sSZVWmZJkCMICH8g4ylGMDeD44MrpMa+F/appzcGK5s7EdSK3NsrD
         Lh5vNom8uOq9yq7Feug5x2rgOBExURayHN1R/x7rO8XJ4MfFcK9A4c3gOEz6XoKajOQZ
         wZCVN7jq5a2nPhiL2ezOfYthYFqyb9pltoPecTImA0xsxlaCl2arZl+FHIGvgmb0frN5
         fng7hJv1lUoU3A0wVXoveXhMvmU+WrRGRKFMr7WwQ+NtWQTJ2f0lPglgTXRdKAZKLF/J
         uJmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125686; x=1796730486;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
        b=QmngPydsoXnTde72EPBWtard2cHOF+aBdwD2H4mtcxnCq9GQWgNeEH3/nPikrsgdtv
         sSELxMBtbJtEiTUHTaAYo4DR6I0yTPbaAK/NacX9zs5jWySuXPe3ZP2mD9tTJQmFrH+E
         X8DoTrYGSbVfMARu8hv+XL5ZAEGQWzpWhqJSe5ngPSgJN++IRpNNZP3PL9GFoo+b19WA
         SA2PdaLCfMt2DehipR2bhJVUJQ8osweHqn5bJJ/CZQzj0XvX+vS37yk+qUKEbWzeeEya
         Pw/JosyTWJdgB9Fqn3xi0IasU2wUUemaPCZRR/2flm098sCG61Sb24gLrm+ZLJEJxw4R
         /ojg==
X-Forwarded-Encrypted: i=1; AL+hErGB6inq0e7y7mvJEPD6bxzbtuRdd1viDTNF11PzroP0kCu/gTyGV/Nf57vxB2D9076IKGpPdJlWPIvlOomsFoRsLSi4+g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9vrs0zSSi9kY0UDp71zWTRIeGYUU004AnNKlaGmecb01C/4tmz
	c+IE6glPbgEdnFOHJSOE0GelVCga8AolYD8jU5cuwP5OxZ3WL2Lcz/e2YYjhAakT
X-Gm-Gg: AZFdTZdNzLNh5aLVFy5F9KzB+gncti/3RQkzs+VYGB9lRBRF/0QFnhvZRQF7efoc3D5
	QWxOkh2NPf0L14OxkpUgaFk55gVGskFhrSgAQ5wbJamzcrR4CxP08GB07l06W0dst9lxzyo/XFQ
	7TrLXUtToYi0j3Z6Wop0Ezmg2z3mww0dk/GzK8oFtFLdRfUUYsk6zVSTsiM/YV/sRwIv7ZrDKzc
	96tn2rzX3NVqzf59ywONMgbREA3g7c42DUTBVTAC7d11d47KPsdsJZ7I39fBRYixL/pC5ksOyn1
	4HQwBe1xiIiMjI0UP2KBO0UWGczr8svsxvmaoiePXk+OAJO6EzUsF7I0u1I7xZ/XCpOX4FUNBPQ
	gBkzgHSTDvxempeEUiFCvX30tqYtwpovuWoZQR8LhyyPFwe5p8GUXyAuBRQY0Aoh4TduzYn1ekY
	Irk6jO0r6HBOX9UpOfFz6Ev6NzpPU7LTVsTfdhjSnnDyHDPWolHtXl07TsjvhJyJLNoMkYoz98Z
	u21Kt/DumN4wVAHkwBJFQ2cSRpCtFjM+YUXLzOdPI0xYhMvcFgrsKHhvtlkaHr1zx+TxdeRRhtg
	Kjh49UG9V480LIsrByDmBL2zWZ6TEXF9eg==
X-Received: by 2002:a05:690e:4393:b0:67d:c305:ca20 with SMTP id 956f58d0204a3-67df441f410mr12118865d50.45.1796125686626;
        Tue, 01 Dec 2026 03:48:06 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm15845495d50.14.2026.12.01.03.48.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:48:06 -0800 (PST)
Message-ID: <2228d9a4-4c13-49e9-a29c-cc89e2734de0@gmail.com>
Date: Tue, 1 Dec 2026 06:48:05 -0500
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
From: Martin Belanger <martin.nvme.dev@gmail.com>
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
Content-Language: en-US
In-Reply-To: <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sabrina,

I hope you are feeling better.

When you have time, could you say whether the case in my reply above
changes your view on KeyUpdate in kTLS?

The series is not only for kernel consumers. User-space libraries
benefit as well. A library above kTLS cannot count records
precisely, because the kernel splits and merges the bytes it writes.
It also cannot place a KeyUpdate at an exact point in the record
stream. With the series, GnuTLS or OpenSSL can register the traffic
secrets when they install the kTLS keys. The kernel then handles
KeyUpdate in both directions, also for sendfile() and splice().
Without the secrets, nothing changes.

If the direction is acceptable, I would like to post v7 before
net-next closes for the 7.5 merge window. v7 drops TLS_TX_KEY_UPDATE
and addresses the Sashiko findings on v6. If you still have doubts,
I will wait for your review and not post v7.

Thanks,
Martin
