Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738534;
	b=oR/LGfg17PNSSjHadkUvSU99nSCWnwp9uzSaUFRzgbSAEsZ/8wRK91YiPGZA9WA1DyCW
	 LkvVusIzEW3G4RPUtVDpfvzrVr9zf+KlBk6RAJ6jKY9YWLZFMzFyUAJIQM1j9dIz6/4Lr
	 NdD1i9PbZMUY28YgNAlE/s/h24a7JcUoCHqGVj0A6Iw1cfCbZ/jhyGR/UV6u8d5BONMog
	 a9rMrKslZpeCY7CzYHXU2tfeSMn1+3FlelIo3cllB0zHf2+I7SdsSSldoWre0iAw38EE0
	 GQ46HF/ZwtnsE7WWe8bqPwbf46b8M3OloobYL98Ov9vgGjER0SiJDv/MGBrNJypSBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
	b=Wdp4tURMW7yiD4HbBUqqhuZ8SW95DCgkFYLfCMwcih+vvzPqZ1M+H4Kqgj6pnPHHovb4
	 FTMUzd5jkpjoNN8D+HritXCi4zYO/MdNP1FOhHoCknKrfmGumI2uDo+uVUURtWku/Cdua
	 uGtLNhdmVKJSQWZqeA3TaZW7npOePfOtkLX7GQbf5CUfJKs9qvaPGHjNrbAWh/bN2qTS1
	 evcx+5fmiftyHy80xX9JyD9BdOsfoq1NB73CEckDINA4t2gDYTRZvtHdpRkEfpe89HUm7
	 N64mAewCocvbIpSoSBRGPDi3wZv1VRWn4xeNKK3Xv5AdlFARXusJ4Nymw1oS8t53ajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RSBQSHZ2;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089EE606A681
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  8 Dec 2026 14:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089EE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RSBQSHZ2
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c54f99933e8so439197466b.0
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 08 Dec 2026 06:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796738532; x=1797343332; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=RSBQSHZ2i+C3fSF2sUdBYowTUsq0AGi1j1oiZv6+jY5w/5V2nBlPWS04QfQkAKztGA
         R9Gxy2czkzJ8C3ayHUB65Nl46YLCalaGSMtqI9jBCoF5mfn9oCESbdrSSTJSQ8mj/fe0
         Q+otG2F/CvARexJBd++V4icR/j+wUQ+19oe8viFpmbvC7Z5zPY3dT092f5Ap+J9eDV0U
         0Akw3jJWAkMLgg80WC5qrcKpQKQhqhL2V9uex0uUUKGk1ejcQczNoHL2w+Hnr8N0rh56
         KDG+kYAjKub/eUe1WueySkQFW9JDqIdRWIseYHZneVjB5XPtC1s4MCMGjmakrnOJ166j
         cOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738532; x=1797343332;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=z5c+/q/AMazEaeZKZBnzLcgHR4OcVFAX2Es6csfJDNCnqZSoFDdkVdwmmugCRsilf2
         Tu18wFeGxC74Xv31djYhABXQRo7yc7SOs6Ch9y9UhWKqjIckI7jCUPEHLsG/LB1mFeZP
         vQa3SBVLGWvrj0ARKMIIs0wcqq6Yx8OzHMbxCedfEtq3zgkM1U+jIBGNG8wZvep3fnNo
         NCw20eF+ZXd17PbUkzsZg1DGu/2eNZXoHoUQB4lDIDgLOJez7oY4Tv+4AXqOXaevxlhV
         SktMporpu4bJvpBz6Pj0lJzDrD5egSjAQ/ycHAYhH3a8iaEmaHZF45IerDU+tyELEt8k
         Riuw==
X-Forwarded-Encrypted: i=1; AL+hErEizxwzkqbs2su0Q8AICaleOvilQKjD48pbxzr+5I3XBpzQfTSaefhR/ixX1RIMT+XAbt9ET5wVr3ddU5fYtkQp/ne1xg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9CfejySpA/0BSmmmv92PIoszyeq/5wFOsbrlky6HZX25rrHReI
	LXdr7v5dJpz2K/lay7rKicDpN0irN5DulVO6uWeHFhN91Ztojrw/8SzhbmbhXfOI1B8=
X-Gm-Gg: AZFdTZcgAOy3W7KDUUVAqcUCTxztA0dH2tA+pmQeKqJlN54goK1EDytQvUJm0pgr5mL
	AVe5sJfhlv/bgTBPtVb17+T0WyBgyx8bdTadkCV4T4gsJ2OLQxUkovNsm21W/VxvoLXS9S2HHHX
	sITPBBidY8gU/7P6nAWsdkcbZkPZP/pgMIMxPYMEUwzGw2sASEgIurMzmYo/YlDufDPUx99s7Qj
	kVG0jPVR43r+nQ93BjOHz5fkNXi+y4qUfUqZsgSFQmUmLGHvzheHbYqrJY+HqKJkzg1oPto4/vK
	Odm/c9Q8LmzOVWrodTM1pk1exQzYHh2NK2OFqNIiq/OW7TN19yvP9ukaWEZEtj84mkF4SfHS8ks
	OutsCCeeEKJVuFvUSnbbkh7tidJOEWhcfq6ZszAFnPwgh0AwJCjb9kwOk+jDrD4M8lXPSeK98J3
	3iOBSZdFti2U6PW5UENKLt/beXol3Vp1EheaX12YjLx1+nldYYr9+ogS6yelJbwwFXMJuvEAChd
	yc7/UUb9Dvihhb/GGZjP2esIBfxQF6JSCo9tKAvFGMYwN9AorUhtuHuWrpE6g5QySsLIU9Qpgaz
	kfnBWyKjIwF2ELSL7R84hKQ5934lZ9j+4iG1XvtLt68q9PDev9VN8XkNkndFps/D2+g8M64=
X-Received: by 2002:a17:907:3e20:b0:c55:8c17:377e with SMTP id a640c23a62f3a-c558c173d8dmr99183466b.6.1796738532157;
        Tue, 08 Dec 2026 06:02:12 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm31304520f8f.27.2026.12.08.06.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:02:11 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:10 +0100
From: Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
	Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
	kernel-tls-handshake@lists.linux.dev, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <axgM71ja7qe_czQG@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179666322281.13885.3137418719651229732.b4-ty@b4>

On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>
>On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
>> As discussed in [0], this is the DRBD 9 rework series, for
>> for-7.x/drbd and linux-next, and later the block tree.
>>
>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>> replication, a transport abstraction with a TCP transport, the new
>> state machine and meta-data format, and an optional DRBD 8.4
>> compatibility layer. The patches are grouped by topic. Some of them are
>> large, because they replace most of a file.
>>
>> [...]
>
>Applied, thanks!
>

Thanks Jens!

Just to make sure we're on the same page on how to proceed: can I infer
from the naming scheme (for-7.5/drbd) that you plan to include this in
the 7.5 merge window? Originally, I think the plan was to only let these
patches sit in -next for a while so they could get some exposure, but
I'm obviously also fine with it landing in 7.5 ;)

Second question that ties into the first point: do you want fixes as 
follow-up patches with Fixes: tags for the above, or should I continue 
to send respins (v6+) if any findings show up?

Thanks,
Christoph
