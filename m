Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738812;
	b=zJD3fQxVqIRcqeIybWzc/Uxa3z9Rjkw2JyNax1lmoDkd8zj45QimuAL3B4TCL67St+GP
	 m0Vh5ZGPmDkuoGe0LkMMEsUwnJ3FN1rojjPHJLa1PsQXvo3KQvltcV2di2RNfw/sNbgkC
	 c3kEpR8zvWiAdLxpDVLH5MRqp91rYU5TX4ceD+oSLwkey2A1k7CzjWLKCUHftJDQeXBDT
	 kJ7vMqMzLLG1/LVByEsUqX9b7LQS8zCl8UDplWM8n0tI3Iy1kfmagUJWoo/dFzQ68HWlu
	 +QjIlxBIEd3MJZvrDtJdC0NF7nDZavVKf3vcGTPCXAszsn5tqq8z//iGkWc/lTVCrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
	b=2e5hZF26IRIEOdFTuGpd5CICtHUMic/DLiHTJOVt5q/jUm0BEsC9O9XygvPMQV086g4P
	 M+GkIiD8vuRTl2nhUBWK3VC5rNW2Ue8ommFwrfS5jCOq6wYGEpjH+RfxXpvJMdHkO5LFu
	 M+o5vb0q6IS/8kk6RwfEs7N/uVLygFYAyMYEXqcWp8h+85Shm5kKxDJQ9wxEKDLkYePq3
	 sU5ql8sUrbKkCI0aXnyiBBayjsXAHYEm70+lTZJ6OdZF13sawtEYfFGx1jxzzXV2CNway
	 T+Q9gTcCG5XTgKAWiJxBEIYx2m7VCILpeoMbdnH6U5yrRfrHS/9QaQ5xLJ5Ck2bwi4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGT8AcUO;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0201A606A6A7
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  8 Dec 2026 14:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0201A606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGT8AcUO
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so4900783eec.1
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 08 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738810; x=1797343610; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=JGT8AcUOQp6NatEOQtpf2Fp7HoWyTMMujfsS4RWygoYor3bp/n/+YUqICto+APi/n0
         ysEWQLwqIYR4iO5GjZX97QJpXla+PenAJPZyieYOg3TQYWdKSSQKNeYFFCvswiJKQ7xV
         W+vOLJUaygZAz4g6wNRvko/BK+NP77mcfVu6lOiJVl7bsbQiFUPqd3EUkvrii2gYN9Ef
         QKXmqN+sTCzUDZq1lpjX7z1eI5TScWp4wyoPFvA/E+71W8y1eaKbBHPKn9YqbsGQp0SA
         tQOUbvjUk3yutmjFJmH1E2HZ+MHu+k3bmK5UG9XJ7VfjzhFcAlFeKQyUrjsa7HEuxKdK
         Qqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738810; x=1797343610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=ZNSr5p4t0cfGkq/RRjP3l19W9Z2WwuHh5ZdRW5djBlmAqgJ0qcztkQ+pwl6fh78R59
         lPZA7PXZMKz0v3MfHrPPO4chCysma9Rn3U4nrGyyI6fvJx6re9Hmft8YIo1PgfLW77AB
         WoBUnhl8eYIsz9L16gTzAx6tqONkBKf1cqblEjsrHdiZRn0YBDj9um+eIXMF33bt4V05
         nQEiE2PriiMIqoR15+nH9Mx6uFNygMM7jWEkODYJ6h/sUllFUYpHkjcYqC7/6AerMjtw
         cdhxcMLqPxN1t7FJLd6BbW7APscc0e1TQ77jw7Mu9L8/JkE/nr4B0cwXyc1XwEwTdVXw
         cEkQ==
X-Forwarded-Encrypted: i=1; AL+hErEkegCZBrLK+dgs5nm+bTd5K40l/wwVp5S++9gMnU6wXrPogShnX+qr0Y/RcFFvGn8vMoBDi5vIRAK8WYUJhhL9oeI28w==@lists.linux.dev
X-Gm-Message-State: AB4q+uELpJS8xuii894uZBlF2U+kkWOTar8R6x7sDwgJYzp65w806iqK
	f404HPSDvQV3CYQ6kclXiYlS1fnYKzfAte5Yk31sXNzTRDhoYnM5JkL4StisQYOjmo0=
X-Gm-Gg: AZFdTZftzDvcqQhpmjFTSgGJZRC2QeKMEEkMRABpYEIDiq17ow4rhVLh6AIFIlkNCnj
	g2KxhsxLIZNR59JAPe5LOyMmQm2HvSMgxrIuA9eX7aYwIcFW2A32y+vIrTUVKPTOWnjJWMAujPV
	4zKyb8BnVwdO+pLNNPFmXUhTFuLRP1TndC2TdKAo6rkoYeqC0AeItBEZyTtZKDtCY/m9InKUzri
	uH/+KqfFDIBhZcw1rNss2FmN6Pf0JuxAd7UzYyuIYtRTN45OuB0BNBkwFja7k3VeYvwYWC11aZa
	SdiQN2IvKF5uvoyxa0v48AZoBs4mbG596PU0zuaPAa3VCVJM90AxXyt285zRvXOdS65MauTT+7T
	g3nxrgvje0epCpKiCNfe6999r1dHNV7YDUftCoZvCLx6x8Yv9HFrudOCdzwCQxFWA4bNQNYJ+hn
	Zqi2rM52m05Nw2dJhi6QMZH1m97zfF0x1Fa80PivK2FigeXmziOUACoGapbPBIEJMJkcFY7ZYpN
	aYbbpLCFbz/8uBbOOceWRygArNRgkqiSzRVUv+0ptO9waISSrzNsstFBpUpSJ3VkWB+Y/FMUSA1
	JE6zwgIYXho1MKWr56EMqIrX7XDRevTGkjLp3UKqz7C8Tz/ANGj9pSl2iFearlUbI5QyshQNu3m
	4+F4jPpGLD4h/WK9UkjCy6XwO5pdnpoQdRxTq063NLP2Y1vCqrSa4hB3HpV9WGQzOkr/q
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr14684551eec.11.1796738809893;
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm54974293eec.5.2026.12.08.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Message-ID: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
Date: Tue, 8 Dec 2026 07:06:48 -0700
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
To: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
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
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axgM71ja7qe_czQG@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:02 AM, Christoph B?hmwalder wrote:
> On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>>
>> On Mon, 07 Dec 2026 00:39:20 +0100, Christoph B?hmwalder wrote:
>>> As discussed in [0], this is the DRBD 9 rework series, for
>>> for-7.x/drbd and linux-next, and later the block tree.
>>>
>>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>>> replication, a transport abstraction with a TCP transport, the new
>>> state machine and meta-data format, and an optional DRBD 8.4
>>> compatibility layer. The patches are grouped by topic. Some of them are
>>> large, because they replace most of a file.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
> 
> Thanks Jens!
> 
> Just to make sure we're on the same page on how to proceed: can I
> infer from the naming scheme (for-7.5/drbd) that you plan to include
> this in the 7.5 merge window? Originally, I think the plan was to only
> let these patches sit in -next for a while so they could get some
> exposure, but I'm obviously also fine with it landing in 7.5 ;)

You can't infer anything from where that goes, I just wanted it to get
some exposure in linux-next. No current plans on including it, I'm going
to let bug reports and you guys drive when it should land.

> Second question that ties into the first point: do you want fixes as
> follow-up patches with Fixes: tags for the above, or should I continue
> to send respins (v6+) if any findings show up?

Either way is fine, I'd probably prefer follow-up patches for issues in
the committed series, and then when you do v6 at some point we can
replace the series wholesale with you having folded in the fixes.


-- 
Jens Axboe
