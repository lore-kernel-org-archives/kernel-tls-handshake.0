Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442238;
	b=d89nJDrAD90OGcpbLg2Edu/PU9CqNwV/o+Fe4p/ucJtWK3UQIIOVHGnbWNbO00jkyN0V
	 518iW114KCZNrFDBW9DtvUeZOi81j3qFl56PXAkJqNL1c+p8GiHyYoGHefSRXl2KhtGWE
	 t72zh07Bkd0NmSOSFNzuuaRU8u1QWfcV8ElsRQObAaybnGDKyuFeDRnxW162jMb8fkWiH
	 eSOacwZfuc5dPEAhJ03NDF72zuEXYqLBCtVoW0N9hI20Ilg5ZjVGuBitbbmgWwdqRUi2Y
	 ObiFdeKE5gavJKLqLA09G7GFZAtqFaMnWlYmEhTH1ai1DHn7fEmUX0zrRWc87MVYWCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
	b=j7zwiN4yNorSwy/gQ/jqsBEEHf/ULq9+aObE8dtpxYTb6so5mTOaehatsMC4LT/lpNgq
	 ToLy7Np28+EWUTJ0AW7ujLJsjiWcyUkk26RhYqBxsVjIyXEPokuYE5XaANPH9lrUU0eKQ
	 PkDeUdowZVY72YGluufmbK5dRcpZoflKJF0/BQIgS8QjFrFITAbU0zM1idlQIxPlaZm5w
	 O8BoD8G7KG3tHB/vsAUUK9gsQkED2w8Z2UucpmZNy8bNqW7rGnFW2MPo5x59sJz6Vo1uZ
	 Mv2WvJlBiQxglEGdxvYyUvYqOSDatjcjnRnS6XKkgDcjIDUtZVe36MqBOoDFxQHPfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFQE0CEb;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CBA606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Wed, 16 Dec 2026 17:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFQE0CEb
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7d067fa27so388997b3.0
        for <kernel-tls-handshake@lists.linux.dev>; Wed, 16 Dec 2026 09:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442237; x=1798047037; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=KFQE0CEb5Fmg3uC7ULVcLelEG0oTar0mG9om4hComqo9kBtqFjUJ/gTSL6eAXmGcwA
         Bl+1LYghss0ebnBh0nddDYOx5Q+lCxswpTbVmRa2PCrr77YyvMwcDaKPeuqVT5ylYhe2
         6g4eeUmensUr/BHFpTNQvpgySHDrF/S+eg6Dqm2JgpeTeHU8eGTY18yQ236Db5QL/egH
         P5rA+pqTvhBkPTHtGSL5agbO6pd6TbMr5qHkorgCX1mWWS+fs5rDp7zLg+y74owM2QfF
         F2mLDUllPzJxIP6H5taFGf0hu+SbeAIHWYaJxnq/kasLGzGw7/BgLRxouU1RtFN3YOa3
         AZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442237; x=1798047037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=Pq0iTED5lm6FCx0k0eG7/QEepcIciIaxaFpmc9HpRrzEsbFrGZHI5fQNMO63lrDfls
         4mMHrdowX8KKzAMTwh3DJEGWrcjIdWXZ8YVrJv7FcuxmNXvOE38++OH601lWWsPxstg+
         V9ZWgKafHatll8pz6Gc9DXXQLWQUr9SiKAfVEw9V1lr5MURyneTQGTJfJQqU3H5JvgFN
         i7khTeP//hYr+3WXolf0rDEfiqJbPEbm0dWSqE54bICn3qNE+nMp44PD5XkqjjbikH33
         7Gm1fpAqtPTWwwUn0QGHVYjZdzoKCS+tJtX4kKP7SKmLRVcLXvJKXQdItBf8P5CuuANo
         JLuw==
X-Forwarded-Encrypted: i=1; AL+hErFk/X7+m0de64ZbP50AmT5xjt4UHU6bCo5U1W7qRDbcapXmD3WTSfMgv2OemNrlImGrdb1F2E2C18d6EKCsCeFmWRooow==@lists.linux.dev
X-Gm-Message-State: AB4q+uHznvqfJz8Z2IlyUZHVGk30CpbNOlHrjxAAxG55FN7999O2aLU7
	KlRd/cCUK90rAYhrEPr7DE/8BapYrzyJw664Fmh89bW7Ylo73XI95sxW
X-Gm-Gg: AZFdTZfJ8CVqwsOyWItHaIAdGuAR3d2Q3ncGTkH9T4xr2WGzSyf8V5km7F25NuQK3Af
	ehnWEkrp8rs4Vkf3hJFxD0wWvQHlImTyTG6AxzjZn6tO02vVCXlmbQSk3rE0G+t8cIXAFi6NsQy
	xtcuvjVoImWzE3D8yeXHrl8HQThLSiNZnkC79ErlbiOFbr/D7moFfrKm4x3mveKWSnCZbc18vgQ
	zUXhePdttiH3bvgJM8g/m1EFGuaUxwwWU45PKhA9NPEgaRJprSuWC9FhFcHSKYt/H+z+BXHYllc
	LspASiT5lMZfnkxvVCSPaWefusveVG4HNayFNv/p5o2ttx2qTwGCmyP+zKer5UsbLsFBlA6kdEF
	9RAnGXP2wE1KW+ChMvxIUgQaVrsj3Hwpm4DLllR4dWiJXosfkKE12QzgAnBHae/5xpn+ns/oyDV
	CzCLRGtzCs3zvusEdutaoyj2oOU5yigwWTtkvl839IiR5lOJ7ykyM3fvOIrQu8L2JgTWgAdcidB
	5xUn3W3I0V2du9DY7URBd+za7uHXQ3mIvjPAXzU24E+XxedEbbF66n5HO07ZpRRct5KwwfqoCQy
	AzYKubGNHUt3+6amFWTrpM7NP03jI87DpX0SBH0xb6LcpkltkCvFpb0Z9A==
X-Received: by 2002:a05:690c:34c9:b0:8b5:f473:aca4 with SMTP id 00721157ae682-8b7bf2b8ca8mr13946077b3.61.1797442236693;
        Wed, 16 Dec 2026 09:30:36 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84834e8sm27092097b3.40.2026.12.16.09.30.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:30:35 -0800 (PST)
Message-ID: <f37570a4-b336-4150-8688-a4e21ba058aa@gmail.com>
Date: Wed, 16 Dec 2026 12:30:34 -0500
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
Subject: Re: [PATCH RFC net-next 0/4] tls, handshake: TLS 1.3 KeyUpdate for
 kernel TLS consumers
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Chuck Lever <cel@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>,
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
 <ayLDQy1TI9W8IYS3@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLDQy1TI9W8IYS3@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 11:58, Sabrina Dubroca wrote:
> I'd really like to see something where ktls only calls the rx_record
> op from tls_check_pending_rekey() (which would either abort, ignore,
> or fully handle the RX rekey), and the tx_record op from
> sendmsg_locked if the threshold has been reached (and that would also
> fully handle the rekey, send a KeyUpdate and install the new key
> together).

Thanks, this is better. I have a prototype that works this way. The
changes in tls_sw.c go from 268 lines to 93. It passes the TLS
selftests and my NVMe/TCP tests. v3 will use this design.

What stays in kTLS:

- the threshold check and the two calls
- dropping a consumed record in recvmsg, splice_read and read_sock
- a helper that sends the KeyUpdate record, waits for the encryption,
  and installs the key

> > net/handshake is built in,
>
> But... why?

It is a bool in Kconfig, and I took that as fixed. It does not matter
any more: kTLS passes two function pointers to the ops, one for the
helper above and one to install the RX key.

> Since you hook into tls_sw_sendmsg via _locked, tls_device_sendmsg
> will also need to get that type of modification.

Yes. For now, the handler is only accepted on sockets with software
crypto in both directions. v3 will say so in the cover letter.

> Uh? There's one tls_tx_maybe_update_key() per iteration of
> tls_sw_sendmsg_locked()'s loop.

You are right. I meant no indirect call per record. v3 will fix the
text.

Martin
