Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238744;
	b=kjwbS2VM79WFLweO1hDrF3c94FXxFDMkihoxteQrN45bBGfyZkp9gn7Jm8FOm2OUzmXP
	 Yiw4+ne5239OYMX+Ci6Bsoal5pzi4DOxGm8NQHJQ9kkgxsBnbV040RneHf2tLsrwpwDNY
	 OsdTAo0PyNLvF+i6/0/yj/iXNeBXIXbCf57fqXImc0jgyC4XC6wcwSC5adzrdFofKOHF+
	 V5VoyCS2gtMutL8wra3vYoEzuMQXtJ65C3kmAEgcUTHT9K6DDnUAMYuqyjo9rZ7siEsgm
	 HbaI/Ra75AXoMNvDVisA8tMzcKB55Igyb2g1d4IInTJfFHlT914goI9T7btIhazBCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uOPyX7xm5sFDJLwGQLGjOjWs+RQFDAIrCd5l4GVQfYs=;
	b=Rz1Z1+uXwFqnAiKfV/4gkfvabqJBvovBo5Dq6vUCMqAkO3TslbUK6s8Gzm9eE8QJd96n
	 igQbe/9gQw0JuuPDsp4qG9O2BBTRivwCSBRmHQoI3J2ZfkY/MKY5txyIrQqKT7sCM9WDW
	 q6ZthuSmRsvM/SMQivK+wqHc3OqmOiPEry7/Tw0S5qxpuJur9mFcVvA74+yt+RlsN4syZ
	 P4vthDm0t/B2fcrSGX67bHypsrbcpR0JUQVAZ1sj4w5sajkmURQwb6vrhLSsd9xwVh/yM
	 2d6kpdfnGpxw8xzEqjNC+1X3fyjzLA4tI8ie1LkzHwrzPpUV75TT5Ch+537Mg4t1URQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMchL3Xg;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9DE606A681
	for <kernel-tls-handshake@lists.linux.dev>; Wed,  2 Dec 2026 19:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9DE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMchL3Xg
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dadb25d08so5126717d50.0
        for <kernel-tls-handshake@lists.linux.dev>; Wed, 02 Dec 2026 11:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238743; x=1796843543; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOPyX7xm5sFDJLwGQLGjOjWs+RQFDAIrCd5l4GVQfYs=;
        b=nMchL3XgGKEYkClsFAp6YrSffAnlb6fu+Zl3Y2kmIV+ejgJw0+Tgx9GWOkDJKF3uec
         VbfgGxcIlGCn8z6+7cWTOIRzlfigPa1fdJs2MDtMLfm7rMpA9WTy02ljBs7e7ISQAcvS
         GhXvP1eCy6Uh/LePHbgWUPsU4V2BL3TGwMiobxEdrOw0vsOJH4aKtDba2bwaiN/rtQ6v
         y6a4aKdrR87S+lj1jS+sORyzSUbbr9gIAAFjK4Ndi3PbPyMKtm9razWkI4/6gLggaQgW
         ppaqxsJIwU4zt9E3PQe/UUI+VCMLoDCPHV4gWCAQZTcbTYy52gmNIJ58aI08pHmh+AzF
         zDVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238743; x=1796843543;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOPyX7xm5sFDJLwGQLGjOjWs+RQFDAIrCd5l4GVQfYs=;
        b=iTPLZW70A+yct13bb624Q7dNQoFHkJ2M490zh/NSf6ykJYVEUyEt3TGFFknG/k85Eh
         0SJ+jZaLFx5lkbbCu+iZJgUCaQ/t+dW0ytNq86H19auIG+c2h09Zr2JnJkdH4Pehu19G
         Vb1jKpVCZbyrQcKK1C62beBlmYBUatfKViguThOxYcAYJ2H4qN4W4E7iT87WblJcMSfD
         bzYzAwEpDc2eNulpB5nDrJ/azsART2C9uxSWUE9qf6ie6E+p7KVHIDU7LkGPu91KczN/
         SKvNBqDXY+GTa00NMMp2hGZB55ehl0Z2XpbEvE9V7PqIUx8jnIzHCeb8fc+ilX+anGuN
         iSqg==
X-Forwarded-Encrypted: i=1; AL+hErHMwO5M3YaxrZ3R1rM5+n1KtFIlCd4TKnqezorI+KTz5w9wLF40fwO7JU1Doox3PbH2OM6RI2L9BH1+b+k1AXbxD2fKTg==@lists.linux.dev
X-Gm-Message-State: APuU4Z89vMowxCLvkrzBSZjdYd20/CYQQwFpFaXjrHL0DloBD19UAa2g
	xM8iPvvwlo+F8uXZvMp4+8IcBxQSDZuZwxZNtrEp32tfmuuWOiLC4nKa
X-Gm-Gg: AZFdTZdqOZL/jjMI8sxZuwbXpC8xc6iGR/8ZyqougRDkuCrRbXzTB6aT5O6upW+khBS
	tz/3btnFlgwX6uklDBfTvg1B48YHE6SRkNR32ptG2I0IU8wTtbF31PNmsdK1zqA3ZJoJbSNgXUz
	5e76x+OeBH13MpsRhHhtitAb2K1Yw5F+NPyt2qUo0cp0veHlR4BKWYtEy4+QtoDyQRU0XYag7qY
	1uZ8UtXPyyjDKESE70lnRK2Yl3yhl4+TPyNl+qb49tQMYBOwWMLCKu+/y96HNUtP29WvYOtwyOj
	zqyLrgLLE2JU4gjIAS2fbW/WVYy5JQKAjonCTuYlzLhrRHFOE6ec2YZrZ3wyMfPHazbFu+Sx38I
	zHcDQ5Y2FM6Tt9ngnBI/Ge1wqjmngs+tczVtH9TtsbaX3IS6DU0L+4xwSe61BG0HPLPFUdKF1Vp
	jNBL+gV08DctWYze1IYUDVGjV4+S83Maz06o9IZIrlQK6yxGmVYg97PjnJeLCDoSfONeBVYKLdT
	Ccf544YRP7l0ACadFluxmUkStGgUSv9hgT2lCStda//EKdHyxqRaUoZ64ZTUxmlEBKhD7ZBZTDE
	++QAMoruXkq3YlnFpbaNOOG8uJJMMbsc3g==
X-Received: by 2002:a05:690c:9b13:b0:8b3:47fd:a021 with SMTP id 00721157ae682-8b5204dd365mr176033867b3.75.1796238742775;
        Wed, 02 Dec 2026 11:12:22 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201ba5absm163240967b3.4.2026.12.02.11.12.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:12:22 -0800 (PST)
Message-ID: <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com>
Date: Wed, 2 Dec 2026 14:12:21 -0500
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
To: Chuck Lever <cel@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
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
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chuck,

On 12/2/26 13:51, Chuck Lever wrote:
> Do you have a long-term plan for KeyUpdate for hardware offload?

Not yet. Today the device path supports only TLS 1.2
(tls_set_device_offload() rejects other versions), so a TLS 1.3
socket always uses the software path. KeyUpdate in hardware needs TLS
1.3 offload first. This does not affect the proposal: it works on the
software path today.

The proposal keeps the door open. net/handshake does not depend on
the record layer: it derives the next key and asks kTLS to install it
at a record boundary. For a device, kTLS would pass that key to the
driver instead of calling tls_set_sw_offload(). This needs a new
driver operation. I have not looked at what the NICs support.

> The only concern is about dealing with mismatched tlshd and kernel
> versions with regard to KeyUpdate support.

The prototype handles both cases:

- New tlshd, old kernel: tlshd checks the DONE policy of the kernel.
  If the new attributes are missing, it does not send the secrets.
- Old tlshd, new kernel: DONE has no secrets. net/handshake does not
  register with kTLS, and the socket behaves as today.

I will coordinate the attribute numbers with you. Attribute 4 stays
reserved for your DONE_TAG.

Martin
