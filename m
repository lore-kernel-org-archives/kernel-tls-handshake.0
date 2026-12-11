Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001881;
	b=pxqR+FuR3T/le6MyFUQPKge2v2bGl5OWf0BDppu3Nq68Nh1FNs60z5EI8Jbn+kHiU7rw
	 BKO1P2zSM6+gVVV/9IxV1o0BKhTBmkR4V11n6B9wngeu700szAIrWcsJnVcZSGBy/8uju
	 OPsVXtKPyjxlEnRXh8Mt8s7Tm52d+V4YarBs9JsHWS2SSOMlpFbQLMN3NPfbfzCWFTM+d
	 OrLakXkD268pjG3/A2gl/mWXXdhyaiyknccoaBGoTEAJppJ1UhYkg42oc0OgUVZ2IDL57
	 hSRwcUAsftihlqkVVon2HT3fSrjGsVY6bS8r040ZoM9oEdTd60kfLtZTE3OT3Dg+mAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
	b=xzD9vaZjXMcHGuVid52MWLVUQ9Xfv661oKd3gsHFFLBuLE92tmEsaMe/2t61IMAETdNn
	 9FkXqYpT1s+PTUCrVT/pwsgH21O/qME6opC/AswdXm3tsorirpc6ZVR+Gu7p97JLS5ERY
	 S35dpXN2ygdfnHO6uDgFBxhePe4qDWqPIA+OqbtNKuNJyI+8KybssMpLYb5L+ECbykhpO
	 6VsUkuBTqGlmVmFb810m2+78G9hcEV95ZNYeq/EDkO7d1fshfJ03CHU11zQHybryIJPX+
	 bDwefLCvybJOvXpxcSqxwhVG8bIUO5uf3burG2iPZM4NdkA/JI0JdkuzQYf9869KZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WCQTnGGH;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB312606A325
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 15:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB312606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WCQTnGGH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so12080235e9.1
        for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 07:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001879; x=1797606679; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=WCQTnGGHNIfW3GmZ5jpi2Dzi4iWSMXjotOMSmQUdV0wT5ZHeSV+Ot/MHCQBeHxd/3/
         DZos7zhYKJaaILt9bYIRnsPuNnfPs1EYahZ3F4YMlXAdiwrATW+mcJgNxK9WS/WkNjZh
         m2QPGl6AhYuK7JZMXf33cwFV4u/us9fi+ODZCCyfcH/LzBWoln4wKX7mIzJW6Go324BI
         /iSJOJbIDw2cUu31awQaBu47xq00FrZoI2CqEHYRyVELZSIE+QSAx90d4MVK0QrOdKA0
         R8UAKC2GlDBd57Be1kFjjWuaMF2sTHG1UDVwkNmqBGiV8xBLSPvLyzIHCALoP3vGOgJL
         MKZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001879; x=1797606679;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=mae9wH1kW95TIdBL9qmQ9MbMfVS8j0hVH3ZWDZJFaQx/dBquzeYNqHIetB8Qn4IzaK
         lmLZPPKr1LFaAdp0eUjYrKIQemnQqDgVyJPq4Q3UByfdwzOuMc59HJd/Nhz9/XVmIdm4
         kyJCA/i+Z8XS+AJ6vNmKNTNUURWWf/n47n+El8NeBAHNZ+UXLTrDBWZcR0Fh6WK8QezS
         JaeZrPdjGoLN6qba66zlPaIUYvHH0bPeKZXkx2TueyYvQv9kjAiXZ2Hyp0dtXC79stBw
         DD0nnpK2MhTB7TTSCgvjTCUWVFid6HN6IpvY2w9lttw29OL+AiXp9W5FC6X8QjiM+DOX
         ZL/A==
X-Forwarded-Encrypted: i=1; AL+hErFc5XHy5jF3erk1X9jpG5WZ9RoVHn+RtwaLif8I0ax8Dw56MYrAGhwxP1hHJmBzUW0LJm9o8qUuEcuUWTCJjYKM3XQ3Mg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/DCk+PpPkau6z/47wo/m12aTFIqNwYhA+PlKjPNfCSg49CBEIK
	RZGh7n9MivpKdwrbbsDddNrSwzaDjz+Nz/YKaqr966mGZLfLscS/jIz3
X-Gm-Gg: AZFdTZcSCpC6eSlytEJd8Y0cn5tDNkhhJMOrqVV9MmInlo28CramOOqbVLdEGKlq+8u
	Xc3rZc7rIHfR7oINyPgeQnmBc6anmJiWZH1kId86+nG1bRCe4efCQzmIGjRYVykymhSD6Gr9UVV
	/mebhJe6HVkp6Zp64SpQ9eIVvk3Z1VFHVi+QcsfH8cxNxaoFXPuHLWzZquq71TewkM7UuB893x7
	xZUUcYQVGs9AGnLWpsgpixTBQTjHnzVuhNg2+ZJGbgAnEFH+63WOFaXSm5MvWLrgbdf6D6i2fMw
	uTcpbYYP8TJAMgKEruTJgA1TEQ5/V1zGubAsFUzQTX4OzEbE1etMkNHw5OFzmd+QTL4rGdNL/vb
	GF9vZNahjQqBlA300BlPGsKojfraCBpeSHvVf4w2FzPJS2Uf88LkQdhkCF4QplUaksXZj2W5fuF
	z1FAiPSJ8WQFtSjYTzmRV2NlgED9Nh7kWxS4rzUh6cM1hMfDAuatoqwwj0MUb9HXn+JTX0b/+We
	W6i1dQNvJ+/R9OOr0kPFaFVA8w0fnXbjkN3UvE5WHJBSJjA6Ol7+YAyR8foNWaqSYPJRWcttO44
	QMfd/AIwhXVy+PEmOVl6JZWfjsBQzd+uYexN/KlfkSci4DRAlHYVUAsjdJsClY9t6A==
X-Received: by 2002:a05:600c:3144:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bc27a30d95mr58495185e9.27.1797001878917;
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm55451255e9.0.2026.12.11.07.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:11:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Martin Belanger via B4 Relay
 <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: martin.nvme.dev@gmail.com, Sabrina Dubroca <sd@queasysnail.net>, John
 Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Donald
 Hunter <donald.hunter@gmail.com>, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Hannes Reinecke
 <hare@kernel.org>, Christoph =?UTF-8?B?QsO2aG13YWxkZXI=?=
 <christoph.boehmwalder@linbit.com>, Eric Biggers <ebiggers@kernel.org>,
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Alistair Francis
 <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
Message-ID: <20261211151111.4f0c9007@pumpkin>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
	<20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 14:11:28 -0500
Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org> wrote:

> From: Martin Belanger <martin.belanger@dell.com>
> 
> The next patch lets the kernel install TLS 1.3 keys for KeyUpdate.
> Use one function for both, so that such a key takes the same path as
> a key set with the TLS_TX or TLS_RX socket option, including device
> offload.
> 
> No functional change.
> 
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>
> ---
>  net/tls/tls.h      |   3 ++
>  net/tls/tls_main.c | 117 +++++++++++++++++++++++++++++++----------------------
>  2 files changed, 71 insertions(+), 49 deletions(-)
> 
> diff --git a/net/tls/tls.h b/net/tls/tls.h
> index 60a37bdaaa25..1e7b2d1568ad 100644
> --- a/net/tls/tls.h
> +++ b/net/tls/tls.h
> @@ -147,6 +147,9 @@ void tls_strp_abort_strp(struct tls_strparser *strp, int err);
>  int init_prot_info(struct tls_prot_info *prot,
>  		   const struct tls_crypto_info *crypto_info,
>  		   const struct tls_cipher_desc *cipher_desc);
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update);

You've got two 0/1 arguments, one 'int' and the other 'bool'.
Being consistent would be nice.
OTOH lots of true/falue arguments get pretty hard to follow when reading the
code (of callers), named flags read better.

>  int tls_set_sw_offload(struct sock *sk, int tx,
>  		       struct tls_crypto_info *new_crypto_info);
>  void tls_update_rx_zc_capable(struct tls_context *tls_ctx);
> diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
> index d24e86e7f42d..71977a8f4860 100644
> --- a/net/tls/tls_main.c
> +++ b/net/tls/tls_main.c
> @@ -618,6 +618,71 @@ static int validate_crypto_info(const struct tls_crypto_info *crypto_info,
>  	return 0;
>  }
>  
> +/* Install the key in @crypto_info for one direction: offload it to the
> + * device if possible, in software otherwise. With @update, replace the
> + * current TLS 1.3 key, else @crypto_info is ctx->crypto_send or
> + * ctx->crypto_recv. Called with the socket locked.
> + */
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update)
> +{
> +	struct tls_context *ctx = tls_get_ctx(sk);
> +	int conf, rc;
> +
> +	if (tx) {
> +		rc = tls_set_device_offload(sk);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 1,
> +						update ? crypto_info : NULL);

This line isn't long enough to need splitting.
I also think you could kill the 'update' flag by making the caller pass
crypto_info == NULL (or have I misread the code?).

> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +	} else {
> +		rc = tls_set_device_offload_rx(sk, ctx);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 0,
> +						update ? crypto_info : NULL);
> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +		if (!update)
> +			tls_sw_strparser_arm(sk, ctx);
> +	}
> +
> +	if (tx)
> +		ctx->tx_conf = conf;
> +	else
> +		ctx->rx_conf = conf;

That code could go inside the other 'if'.
(The old code has an if (rc) goto ... between them.

David

> +	update_sk_prot(sk, ctx);
> +
> +	return 0;
> +}
> +
>  static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  				  unsigned int optlen, int tx)
>  {
> @@ -629,7 +694,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  	union tls_crypto_context tmp = {};
>  	bool update = false;
>  	int rc = 0;
> -	int conf;
>  
>  	/* TLS and sockmap are mutually exclusive. A socket already in a
>  	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
> @@ -707,55 +771,10 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  		goto err_crypto_info;
>  	}
>  
> -	if (tx) {
> -		rc = tls_set_device_offload(sk);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 1,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -	} else {
> -		rc = tls_set_device_offload_rx(sk, ctx);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 0,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -		if (!update)
> -			tls_sw_strparser_arm(sk, ctx);
> -	}
> +	rc = tls_install_crypto_info(sk, crypto_info, tx, update);
> +	if (rc)
> +		goto err_crypto_info;
>  
> -	if (tx)
> -		ctx->tx_conf = conf;
> -	else
> -		ctx->rx_conf = conf;
> -	update_sk_prot(sk, ctx);
>  
>  	if (update)
>  		return 0;
> 

