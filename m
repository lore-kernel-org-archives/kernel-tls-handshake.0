Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404755;
	b=pskQvIbAJn6J06CSdi23aDTXP+EC/K8/aPh7dMu+oOR+8vbae5HaxC6gF++VH+FFNisE
	 vN0De38Rcm8EceU7Bo00qA45LPIT2SBX32hp9Tp8E0kfbKgX841i2ZmNeTwZsxWbBBOZC
	 FgW3lmI/yg98gAInULyBvdsbs6UKpXkVx9y9t4R679aNKHaIk/kHjMtZt3OM3GZOa7Q+g
	 oKkwdU12oN419oi/MFhRz6M08haxb0ycGSVv2jClxEd1SAdTrQf0IbkPa3XHw8+oEPMAG
	 oaoO3hTV5QglAobM6X4LaaO5lIci1qdOvih5Pyj5iXwFKpWUCf0rYAq5F46QGFzlfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404755;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JzfNV91ALuuVStAIoRd+BaBwUbslBxOJgwPIWEAtjQA=;
	b=JrHlkIxlj9d2ibl4zMHsCHuKDyzJ36PFI1nwlqdoZmOuBknq8wmpnUmzx7Vu1BfGbew7
	 Xt24g1rUEpcuSR9Y2j1zIwh6a7TKDYEyS56hxFS1vPjP3O6dY/JrOj+RS2VRUSvNXARTJ
	 ZrflJtnUaaSm2XcPovf/zXlclr6WGdA6X2Zf8LX4s7qtYvRG+Ai+UoTTfOchrPVSYuW/V
	 Va2Wyn75sak6F+lGniwmOyUDBhtEJbjLWcFndlFRIpCqRYSLkCzeFrEvTf/EDH0+J9+Qo
	 9kPa9MmjrZ8vuCaOEUBb831dywEtz+y8YQmH+DtIFGt30RJ7ipRC62fNycPqJJil3aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD96606A32F
	for <kernel-tls-handshake@lists.linux.dev>; Fri,  4 Dec 2026 17:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD96606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id 561D413801BB
	for <kernel-tls-handshake@lists.linux.dev>; Fri,  4 Dec 2026 12:19:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 12:19:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796404753; x=
	1796411953; bh=JzfNV91ALuuVStAIoRd+BaBwUbslBxOJgwPIWEAtjQA=; b=J
	kjmGO1NkXzDs7Dajlrv3ZKSGWiWHKB0Dt9BJD8kft73POgbagW3ufuQxmg95DuqA
	t1Wo/xhdxlke1IrYxkcdEAQWF1BQ1DhO8mVgwJQkbt5eMvCoMXRrEaxDFxQx27ge
	uNlSMwoh2c9dIgpcJSeConTZ/RxvoRQDNeothbDbCfQLYBPcCNEM1aaDxqaMAWfl
	zrTcKA0xo1ogWNJpjXIl/sBhDVckF487L0NE5fEa+jEiiwuMKcx3si2Ps8LXQrjs
	lUJqCGjdl3sG9SL8hR/St4h5Oe6RnMR7g8+CvGl2P1+o3M5LFk32nZsNxFqXLIsM
	aOgRMeVYB3GWkt/yonpWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796404753; x=1796411953; bh=JzfNV91ALuuVStAIoRd+BaBwUbslBxOJgwP
	IWEAtjQA=; b=sOTb6N+WqeewS0gIfaLKa+50/LRi3cqBS7Slfp4C+pL/d1L1/V0
	SJ1e9EYGJA17DUk7rr2dlbZ8qsjKYWjytKR/SVGi0/CqYkU2I8p7SXJz2ZOMYdGC
	iHoIN0PS6NHVTspH0idVvxo63eK5CkNXbOSgt3EVDguLtjsl8Kjs8pUkhShh8Fir
	oLW+ozO5kw7WHgcuz9a07oGWCBOuL1p8oL6/z7Aszx5SXFfi4udvtn9oAC0gr/dw
	FhOR0/OdKls9ia/OV7XOhFxJK1B0diPFFIQSRPVIfmnzxFTkonth67QzUi0qAZ3J
	/wosaFaMUBlTFYSKlmzc7dMuSHRj8uxwU9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796404753; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGtlcm5lbC10bHMtaGFuZHNoYWtlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm2:rsa-sha256:3P7lqda0XL2WpvyXxUL9cdjGwxbMhvIeVVuO2DssuDxleyX
	nD3rLN+MAZ7mXgmLfRMCiFBaW045qwRF5txp5ooyns0NfQ7AogM4TW8z2gqh6coB
	DEzSUK2YAPnHTueMqj8eQuBe5UDkvXrnBp3Wck5B6lv5k8jdo2F/iORTHeIApOT6
	ivMcmfeTph0HHAYz5F/FplkYqVStiknbg17pqCILoFLCdkoppDBLqu27MfxDivqL
	ekmLDHPzrKBgcD/6Wkra98go9EO+Hrao3alZ8aXadbfyhqpwKfWHw8DVN+elRGu1
	FTxn6dXzp5r/dVQ5UcSwb5xTQ8ea04i/7Ku8Mzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fnwxAIGxlspIdO/jpzGC3X0DH/aL7bbLHKmeIcoiL0A=:tK7APolDXrt/Nfs0X63mhdvGO7UADvlliXyvqBLa9ZY=;
X-ME-Sender: <xms:EPYSa1cYKhkfLF2P6HYDYRv9cUi8E3emzpQ3LllQt7Sm9Igv_DllKA>
    <xme:EPYSa02Ox4DFxJP266PqFUXGOb1APGP5UGAV_j82TbbhMJCF7PBzcLHuWQncYd_Q2
    0DpxZPN0uA_A8v5sSHRnjWEM08u-H6qm9Jz45j8SEFUA0d5z1edrAbB>
X-ME-Received: <xmr:EPYSaymqjnpzT48S9abunIKMDgLKP7x7Buoc-TATBLgeT0hjliKdJ2u4HVw>
X-ME-Proxy-Cause: dmFkZTFTVyNDa4yyRSewiFE2SdZx8ag7hF/uIVmQQ/6MgN50kpFYUPusgo9veGn2F2ECjF
    QaGl80kV5vYY8qNLtFNcOWxIWfb56XwFbJ9zIKXwdkuWks2M5nTSUVbkNtCMXzKDs5qBWn
    ToItBKCSVOmSOZBPp2/OLLqFydZ2OGu0F7WHwj4eQrmUNrNuhy2bjYvzr5C1XtKIVbOF2Y
    0Xs3ixIA5RLHGWZe3UmpSV2ypitdnx3aDnClP2D6jgOvoeLKcpdXfybpnEToom229HkjDi
    zHsno4rsQBsgzKv1BTx+3ER/mt/h7IImpMN+wUc7oH3bpb1UwqaGssEiVylVjXamGz9RMQ
    P6D0DDg3uIgWfvcXoo1RnwGKsJClfesAT8sJ1rAE0SDnkA1S6RdtuRLUkC0iuaK2ggxhGd
    36Cqs41iCC5g2wR6M5c3QJmen4W1G7jik7p7w8E/hUPyLmu1qwaUz1p6KffQg+0bxkBpKJ
    pwD+J/xeSAfipKZCO34gxbAC6lMx43xE7raI51E9C1XGN7JgS7qn6RdZeKeUuErCW3gxsw
    tXQPhXYFs2wyYeETI3eJHOix9CEAutG+X8765TSZMzghhNK52asZLXTTJHnxkw64oN9uy2
    OwSwhhE8sbLeUHeJlX8uUhVkfkL8PoJzx33jswGqBhPUZ9+MalpYIpATHJAA
X-ME-Proxy: <xmx:EPYSa1bwfI2wp5Ir2EdgOfFoxv5ma7J2UIGCMEiQw61SDCz5mQiaNQ>
    <xmx:EPYSawo1Ym_2oFVDytxG6c5rdkpoP9HxCdiTCLXSkMSh4ia6d21h2g>
    <xmx:EPYSa7iEADziemUVF5O0zhplMU6qyTpQcmaQ63b4gG0hGZ-dWCL0gw>
    <xmx:EPYSayzjQUXZG3unSfLWToE6AngpRIkv7lYmt1thDeAvn1bB1nYhPw>
    <xmx:EfYSa7p5YtRv92qDZa5Zvfmpf7t9QipISEuvQlV6ysxNuj4tHDN3732g>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 12:19:11 -0500 (EST)
Date: Fri, 4 Dec 2026 18:19:09 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	linux-nvme@lists.infradead.org,
	Alistair Francis <alistair.francis@wdc.com>,
	Martin Belanger <martin.belanger@dell.com>,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
Message-ID: <axL2DV43klkpbqiY@krikkit>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit>
 <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit>
 <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>

2026-12-02, 10:37:16 -0500, Martin Belanger wrote:
[...]
> kTLS gives three record layer services to net/handshake.
> net/handshake registers for them on the socket when the handshake
> completes:
> 
> 1. kTLS shows each received handshake record to net/handshake.
>    net/handshake consumes a KeyUpdate. Any other handshake message
>    goes to the consumer as today.
> 2. Before the next data record, kTLS sends a KeyUpdate from
>    net/handshake, with the current key. kTLS does this when a reply is
>    pending (net/handshake set this flag when it processed the received
>    KeyUpdate) or when rec_seq reaches a limit that net/handshake set.
>    Both are plain checks in kTLS: there is no call into net/handshake
>    for each record.
> 3. At a record boundary, kTLS installs the next key that net/handshake
>    derives, through tls_set_sw_offload(), the same path as your
>    rekey. The sequence number restarts at 0.

I'm struggling to parse this and see what hooks into what.

> kTLS has no secrets, no HKDF and no KeyUpdate logic. As in v6, this is
> for the software path only.
> 
> I have a working prototype. kTLS gets about 210 lines of code, instead
> of about 400 in v6. net/handshake gets about 230.

I wonder how you still get 200 lines in net/tls, since socket options
and key computation were a very large chunk of those 400 lines.

-- 
Sabrina
