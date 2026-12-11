Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988623;
	b=1ki7Da0Eh6qrUoeAtqNeNZ0H6R4P2gm952bDec01etOv27DlzuC2cH6NQss0hZ652Ftc
	 Weh2DR+KX+C6RXktbboiVT1rTA7fSOolPtjiuJONqeVl3FrXdIIE/gP1BtDDUAMFlmHXm
	 PlvW24+OBzEmLCcHxc24+ASErV+cZX65IddJP3x+OjCYRNPWaEFOKu6aElSbxeJToKBfd
	 hucBR/ym33II8joON353CsdBsw66nqN+koSbQNN6opF18q6R3HPDGcjXlp8DkJDpisnqD
	 /jHcYPvIgxQFOl3yhOWVzO1522ctMsKoQKeNFvl2HofP0DqurCj0AhorMpseedAbv9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988623;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=iywvNAuYJpl2lDrh90a1kNBYZLc443PVW3pxI6pou5c=;
	b=aKsKILI+ceEXOjeaDDjgugel1dpnmvSI2TItBc6McXCN22NZ1julQGzP+6TXSGKttwPf
	 u0pyCSApOjbdC1q29nTNs06J+oQ+wKzdRLs2Wd37JLYtK4xx5EWChogVPuZWKgj94VZEQ
	 NPa2n90oJ5pyHX7GwbrKj0tpJShGHh8kRJvoWRGb2zmLifMdUZT/SewEFhSHJftTrNAOb
	 AlWWKBCWLMIRKtr/FOR8/+NbfvJzJhK1hmvoNF12vzmNzWm+mWVGoPIK2dm3TrxO/9aF2
	 aCjGxu8LInriUbsrRaf5PtkfmBZCQMk6cnRGFyN7asapL8S2VXQ+4QUgRQatb+q/ZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LOleI0E8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QNYha37h;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o+f5tXDR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=exb7CggK;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4567606A327
	for <kernel-tls-handshake@lists.linux.dev>; Fri, 11 Dec 2026 11:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4567606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LOleI0E8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QNYha37h;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o+f5tXDR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=exb7CggK
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9497D21F13;
	Fri, 11 Dec 2026 11:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796988617; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iywvNAuYJpl2lDrh90a1kNBYZLc443PVW3pxI6pou5c=;
	b=LOleI0E8/FItdi46W910JO61pj1OOkot4/ajQtDse84y9Rrn07Huj5NoX7UXsIt+jt36Hx
	po7hnyoeqMBqhWINUKC0UYZCwmjvOBZ2oFCWgW7LbfbC9lE/ocxw5m/MwwLSJrfD5cO0uQ
	30EP1pQsvaV5KHZzaTqKjvsBUHG5RJg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796988617;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iywvNAuYJpl2lDrh90a1kNBYZLc443PVW3pxI6pou5c=;
	b=QNYha37hBILOQvejnyquxgNHjSQ0ldATrTQ2sWEQ1cW9vdUv+8xeMk3hRxSF7P6qvr/28u
	q6/FIP5S3+GL5EBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796988616; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iywvNAuYJpl2lDrh90a1kNBYZLc443PVW3pxI6pou5c=;
	b=o+f5tXDRp/3Zah+pHAV3Q5vP4Aeq2XJsRt6S0ke7vWk1/wFzFXiLy84uUeroEWaVbmdMwp
	wm2/AcKvMB9Cen3coYHsh6hFgX4WWfMOKwUDfxRXGAFOkE3069jB9MCEK6tvTl9gUKXx9C
	KB8lb1BWRfrfbmDyy3koQVJssHauxnA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796988616;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iywvNAuYJpl2lDrh90a1kNBYZLc443PVW3pxI6pou5c=;
	b=exb7CggKzsBZ0n5nqp1S8jWz7wOKEd1jYqc5454Qalv6F3ZiQpxsgXZ3xjQrHIgHlOq7eo
	sOmgp4h8Xic1yEDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CBCF61344D;
	Fri, 11 Dec 2026 11:30:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6vbdIsXeG2tRRQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 11 Dec 2026 11:30:13 +0000
Message-ID: <a45baf2c-e8a5-4887-b52c-815b33d083af@suse.de>
Date: Fri, 11 Dec 2026 12:30:11 +0100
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
Subject: Re: [PATCH RFC net-next 2/4] tls: let an in-kernel handler process
 post-handshake messages
To: martin.nvme.dev@gmail.com, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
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
 <20261210-keyupdate-handshake-rfc-v1-2-42c927f5b26c@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-2-42c927f5b26c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.79
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[26];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com,queasysnail.net,kernel.org,davemloft.net,redhat.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[google.com,gmail.com,fiberby.net,kernel.org,linbit.com,zx2c4.com,gondor.apana.org.au,wdc.com,vger.kernel.org,lists.linux.dev,lists.infradead.org,lists.linbit.com,dell.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On 12/10/26 8:11 PM, Martin Belanger via B4 Relay wrote:
> From: Martin Belanger <martin.belanger@dell.com>
> 
> After a handshake through net/handshake, a kernel consumer owns the
> socket. A KeyUpdate from the peer then stops the connection: no user
> space reads the record or installs the next key.
> 
> Add struct tls_handshake_ops. A handler attached with
> tls_set_handshake_ops() gets each received handshake record, provides
> the KeyUpdate to send, and derives the next keys. kTLS sends the
> record and installs the keys at the correct place in the record stream,
> under its own locks. A record the handler consumes does not reach the
> reader. The handler can set a record limit for the TX key; kTLS asks
> for a record to send before the first record over the limit.
> 
> Only TLS 1.3 sockets with software crypto in both directions accept a
> handler. A key set with TLS_TX or TLS_RX removes the handler, because
> its secrets no longer match.
> 
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>
> ---
>   include/net/tls.h  |  89 ++++++++++++++++++++++
>   net/tls/tls_main.c |  17 ++++-
>   net/tls/tls_sw.c   | 217 ++++++++++++++++++++++++++++++++++++++++++++++++++++-
>   3 files changed, 320 insertions(+), 3 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
