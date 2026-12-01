Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124706;
	b=aWasLb7U1u8O6ISGcXtSJYKbFJk6naXX4sE0c3Y6uTVHY09cJ8Nibpu60qlioyzKaYfW
	 BbSp4bLH5Tv4SoBqmyv/Z2pEr73EFo1+3sT7Q6ljMJB8dUFoZtZNTbI257XQVP+5ps2f7
	 36lVvIC5rZgCVABnaXqam1EpOBha2BnXOe4pN3VtVWghO2cXNWnwGU7ugslMwd8PcEUhB
	 c36BB1TlSHTk1mEbTy+HE4T2PfdhD/JKIlmjQH2GQgHBlrV0wPTY7RQxBjNaHdG0aIaJX
	 uG70OTg9V+oaQzn8RwmJWEl2pq4e4Fw62DGz5ihuRR4vFB0zbDE0lEu2jhp50L75iHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YAJC6fgI4fXibX9kUn2G5s8Lcj5B8DxPfgDzNNNyjkg=;
	b=AAIv8jU3wwJp8sbaLBkDP4pN8twBveOurdMSQ62VSXzWIJKsg4q+2or1n7Qn2FjI3TDT
	 +4qJDUAFoTZjlbjFgLaDR+NFej0DDLZfPppHMWNvHBj8he3/bMhZjl+I8qgn8JYjQGEwR
	 NEbYCxuo7zopd6cdWb31MttjI+x5uTVx+Decg1nVFwlNCuqiP3KADR9dOBCPC8M4lUmtK
	 sZAnXu8s/nk8/eikk4tIwuPmfu2cgDo+cK8XcWWEXo+TlGDEGeR+k8CbSAYoJ9qdrlmO3
	 5onEijK50VpNVnwEmYDOFoMQgGdCfeLmSGCLeVZ0Hx/1MN4m2u777oFspygl/56qVEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S3/Xdkcc";
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F559606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 11:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F559606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3/Xdkcc
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-67daa47a40dso4326111d50.0
        for <kernel-tls-handshake@lists.linux.dev>; Tue, 01 Dec 2026 03:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124705; x=1796729505; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAJC6fgI4fXibX9kUn2G5s8Lcj5B8DxPfgDzNNNyjkg=;
        b=S3/XdkccXypdICjG29NFQWx5jlKzXvZ/TqnhRCtVqLUMqu1yl1aMjxvHItN2cpdGOj
         oi1yabXjzXgHWgywts3r2gbJLydnsz80XEbG3wYzjBih3/CVZGnGrIU0CZ7qfMItACOu
         fdbXjxarO3T/F5yvOZFnITu79wdE+kxV6RdeqIDj+S9UvjJGG8Q8n5rXRSZr8xLxtPKd
         oKlxYvgyOwlxa8muiIpRjLFdb/2yoTucsSoI4Azis4W4ocNRfqFVlTZZCpabtSxkS1cn
         Vd+Fn9MUunLL3oYY17Qj4KtLuyeZdjzx+1BwrtA6Za1mgFfB5PlvbV4/Rx7gOdr9xyD5
         QVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124705; x=1796729505;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAJC6fgI4fXibX9kUn2G5s8Lcj5B8DxPfgDzNNNyjkg=;
        b=mBIpSPLNP3JbrL62ehvQD087fPI2KpzO9O4sCeINmMMliAK0cr4UxD0pLGmBk5IuXa
         zZ/P3ciRibNK6IB3lh4BAr9M3y7873ScKa/W3Opi+GUyUshp/MPFuA82RQv1s+rn7nbk
         HUSDWMSo8OCWbZr43Avgjb5UKowh1Pb3Q1hAQv20BNyMWS/ifdt/8LKjnIo9WfnlpALi
         bn/cG4tlxElnyH1xMLcD3hDdWRP9CJQ+YKH09VOWlne7PXHcRVkZNgQ51JHeH38VioxP
         JUsEVIz1kfn36A3I4dfz6grxvV25PeR9UT2Okhe3moJGRCZPw/gqEC0oKq7fn5I4U9mt
         c0XQ==
X-Forwarded-Encrypted: i=1; AL+hErGGyXWo/DRanqMGdFSEFEFmdtt0vQDFV3uK9jmxngnzB4Cd8FQhxK+8cBCZOutcvdrzy7TTVKc9XhHAJgHrnwdQgjmAtw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9VP9rikWfIf2HogN7/wdUTfU78xOV3j496n3gsU1fdODh1tnVT
	Mokkb7v5y609hiPpKgywW9gfxOZ8Ev+tUw4OPY1vD5d2cptR9hCTKRPqAWJ8Qhhu
X-Gm-Gg: AZFdTZdBFAqS0V/vaZkzbVqyh1mTfbUpSlt6anwOB7qyzMFKzmLN+k/7eBHaVc1MudN
	rLJ2nm1FU/3U8THcf39r2ZDczP49G3FnqjsiAPWE07niVh0nWnYw5OL4Nj2TIqj7ddEaJe0z+VF
	80/z+z1Mhx6601k79yZknuhaJV9WE090XZY3zUNAakiMPYlQqk1UJgr6nnwKiPfAuGEkiFJaQ7t
	IqWPuG2qcxI9eK1uukLMe/aTHt1a/uI/s+PsclNg7tEjnN1IxI31W6W6HKa1SSwJsjtgFup2tFU
	J3MeOytLykpp1bqqWJfCIB0fayrKnxLFVIsmY5uh83UQczmTb3krq5V77l4nYqGx57rQWm7q3SB
	W/zDjJ+VryarWHkfEvO/k5n4uW4B+UNKscfsfzS/evtE7vFpHQa2i6BTmn6kJ0h3BgdZ2VmASp4
	Wt4wZn4myt7Kao45SCUcRqeIyQpfcpV+I17S0BFeiOknjwg37GM1fWbwu9s8jxlQf0dNSNUfKTS
	pePaHjo5PoD0sRq9YGWcGDUACCZWc/yt7wQ0XO5UTD9Fd7T34wiaaehjkIqx/IbIIJfVv1ru1GE
	p8BIHvpKLHTRPypzGIIGQVB4wnUt/vTx0w==
X-Received: by 2002:a05:690e:b81:b0:67d:f50b:d84b with SMTP id 956f58d0204a3-67df50be311mr12379231d50.123.1796124705422;
        Tue, 01 Dec 2026 03:31:45 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202cb0b0sm144332857b3.23.2026.12.01.03.31.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:31:44 -0800 (PST)
Message-ID: <43ba20b9-d1c7-47c6-bd83-aa9bcc4e76b3@gmail.com>
Date: Tue, 1 Dec 2026 06:31:44 -0500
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
Subject: Re: [PATCH] tlshd: allow kernels without TLS_TX_MAX_PAYLOAD_LEN
To: Alistair <alistair@alistair23.me>, kernel-tls-handshake@lists.linux.dev
Cc: Chuck Lever <cel@kernel.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>
References: <20261130-tx-payload-len-fallback-v1-1-b52dcfb18f15@gmail.com>
 <d3bae2f2f80c7ea61f89f9d1fb6d0219a019b624.camel@alistair23.me>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <d3bae2f2f80c7ea61f89f9d1fb6d0219a019b624.camel@alistair23.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/30/26 20:27, Alistair wrote:
> Do they? Doesn't that break lots of things?
>
> What distros do that?

Alpine, for example. Issue #63 lists the current default install:
linux-headers 7.2.1 on edge and 7.0.0 on latest-stable, both with
linux-lts 6.18.58. It also happens when a package is built against
newer headers than the kernel it runs on, e.g. in a container on
an older host.

It does not break other programs because the kernel uAPI is
backward compatible. A program that finds a new option in the
headers must handle the error when an older kernel does not have
it. tlshd treated that error as fatal.

Thanks for the review.

Martin
