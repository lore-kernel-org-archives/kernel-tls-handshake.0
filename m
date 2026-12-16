Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429235;
	b=Y07Dw7RuhQXWrxRqxaH6Dcph/1UbAk3BRJc1x3Yr4SgQCh3ubJ692sACu5hipET6/d1R
	 8pfRJvdtqI3ZFoCNVUfUchGcYU2YzVWlmtgsSbgSjtF7rSkwnO1Jvs1+wQkagSr+lzuUh
	 5wL9WfD6ppRubuEhJdkOy7ZVXr4oA+NoX2fB0AHPFtMCzgms3OARSjCCwhlTIMQgSflN6
	 shvciqFsUKPJYl0czy1SEWuTG0PoKVVNoOayvTfC1pS2NFAjsLJ6jptRhqkL6H1KJutj+
	 d2pOJxscbtickNJBjus3+qmcu11BVdG4HpRrkXvntD3yPcn1PdaM96B/Zyp+WKfGf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
	b=avl43eT08EFRI6/C3eYoKDTBBxsTR/751wgP44uwCndDHVjC3+bH085lqgDDQg+wrhRZ
	 ulU+Q8lKnXlYJES4NBm6WYJXqp0Rsflml1ivz1gQhcGxNUi+wmgIKYLX/jSgdcCpaYN2C
	 UhATzYO1OEwAi+nXaEPzKDlYTtarrBdt49pCf9NJrxMIlYNL4Tez3lzym+ohy87opG0VS
	 N4YORvNFtoAInCrgewDVSj6Uv9g9wszsBqz441cmUFfBMXZ6Y+ehIFZYMhdRsKUQU525i
	 jWz+N1SMRHcDrX9UqzKSmgFSNYeTP3l/xWSle0jO4jwTBgavYW/xEt9568SM9JJntvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L1od9gKX;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72732606A327
	for <kernel-tls-handshake@lists.linux.dev>; Wed, 16 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72732606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L1od9gKX
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso3604083c88.0
        for <kernel-tls-handshake@lists.linux.dev>; Wed, 16 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797429233; x=1798034033; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=L1od9gKXiTYWcCyNO8Ga5sCdKSRGyTyi+rObErUjGTxLyzfVJKM1e25tpZPIBkKFzX
         /K78TUXaN3//D7/Z3iXxagOcSD+9jk9BRppKfI8JKj3/GujETJGwNqXP2n9YDtxp/Rez
         qiOqI3LUS8MFtvg6aOcMNJorsqKZi2S3v3f1hcLMAOEabiNVxhgfhQeBkKz+hUfa5b/i
         zjxaqIEGS9QRO1J33YT22kSXBcCzdjOF4y1iAdlHJYNE4GkNFikHPQyZIo4HOd+ZI3Vk
         matj24xvqW7HMrwkCX31p5d7Zso3kEr1go7eERej87KDTyu2qHXcG+0olhGzpfZNb/hP
         R1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429233; x=1798034033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=DVkC5Hw3ZFpXEXg7F9d6E7s0gpgWme9HXC22JwYtupMcZcMw9uh5sqp2VahZPpBq/y
         oDLEslWHqkgTLhC5GJa2xt3lVMAe9FIQJfAhQmVSlXteksCyakQrUgmyelbFFx+oLeay
         wY8uCuTq04Eq7mp7Rx6FXpRJCbF903e6CqW4F/wzLY1MDBRWIYqe5SGKoiT63lh2lqNk
         tzKFXRzFmOOFeH+Pzt0ZuXDwCbZ9GOZ8QVKAAI0/XldhcBuFZOAJFln1fuYxh5VYWh/A
         HfqwAXoUE46iHTnxmVzRA8nQtRMYrieuiuCVbCdmsQRRye/9xCaOxX5mtmBO5llUIqSN
         7lBg==
X-Forwarded-Encrypted: i=1; AL+hErHqhEbo+LG7E2GOyoGuRp1Rz01bjM6S6xYhlK5DL2oWvLuTBgG5LHAk8ncXo+LtOdd0EbSR4WeGQqQUm7P96M/uKOd/hw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGiRFic1syi6TwDT/X+1SH5JbDdEiOW8do6esvlSpatCVMAz6we
	nYBiq2+LOu5tzIWUFOWBdRxbGyleXPldTqOO96ihP+ShbydEhzEIzjE9AHuDBJmpF2A=
X-Gm-Gg: AZFdTZdjYISxxB2oLg8o99SHYBDAwll5mpJJyoG/sZWKAfmmZyqvfXsICaAQlOEr2Da
	pLRYIwJk579WofLuaehRfRd5c7SfO5v4RyqjS6Lwtve9P7EtuiUUX04lAIQ6Xb6PcZevxP79Yo+
	bj64X4bXhYtV5Y9OdJnAXCGiu+jRfHOWseDx0vZeYgOG1Un1tG4zmzk3x6r+nAZwZ5M7QtNTA07
	lxR92rFC6DdPC58J6yLGmtoZo5KMsFNPgEXSlSpMc5qKJdHLoePHSAwkuWFnNaDPLnAwB/nNNm4
	etD9jt3LG5nFAn5D2jyVwOd2LaE/AmjCsOSRXUkJIPclE4wO5rFFKLyEI+5jBnGUjyl+O4wIdfp
	rDztjQWkk7F1QGiatRA6L0RnQI4ia3rt98PIP5THdhYInkhtFS6AYdBV7VLexCGvm89CKWd3C9M
	UrRPdbjG3fEpkX/+g7UNjWHh4/qTdjfxMwggqMl+/5F5ab0qIfZMpswRE2UzC3QK6ujAQaj7TiV
	A3nQCPv0fLiXFcH2R9123Y+9M69wYoF7+ugtJf3+v+VXvtDsJ0aO27d0FmA7m/Za7HM8RGehNP3
	RB1N5oBl00D2QZx+do9LYzsqEFwFv2v7E2ibUcrFoQ2KBxSSzAvCHTG9dxKsxKfOhQThfNkV/v0
	rU1uo6D8ET4GL2dmar9wo1Rynjhic4cEjlFHy4UzQaKpKRwdsveQkGV1lwiyD9dBkFCva8w==
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr2933793c88.24.1797429233401;
        Wed, 16 Dec 2026 05:53:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm11214073c88.7.2026.12.16.05.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:53:52 -0800 (PST)
Message-ID: <f3de0730-41b5-4d61-9143-e99f032ba392@kernel.dk>
Date: Wed, 16 Dec 2026 06:53:51 -0700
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
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: Christoph Hellwig <hch@infradead.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
 <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 6:10 AM, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
>> Either way is fine, I'd probably prefer follow-up patches for issues in
>> the committed series, and then when you do v6 at some point we can
>> replace the series wholesale with you having folded in the fixes.
> 
> Eventual wholesale patches would be very useful to get a new full Sashiko
> review.  Right now it has so many complaints that looks valid that it's
> hard to track.

Right, but we get wholesale patches start of every cycle when the new
and updated batch goes in. Mid-cycle, follow-up patches are easier to
deal with for me, and easier on the mailing list too rather than get a
new big dump of patches.

-- 
Jens Axboe
