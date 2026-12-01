Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137830;
	b=0+4T1sLx2JEDAnRtN4z+cpSr68WBg3jwGdmKqYLgg94Pgt5XJOYvnNm0yUvsbGZ9Yzfm
	 0OIYExnNZ9yC7PBoJpyadTP3iY4UAtehBkXhJagbxCOF0d7kZfCnN8sW+jAoVOCVubIdr
	 iHF/pmHCBQFTZVAcw0+pPQQzNCwm8jFilNQ2OuKMGOtWHc/1OeCizio3OQniFO2xx/vTd
	 QrowY34x/A7eJII//SZkme3yeDaIC1SQ07LeNm33Gf/AxZEpZ4cbi2IJiKdOgzbga+Da7
	 rijrqigTxIvF746K7qyW7cJ8P/G+7YIvXchlU12UlTQbdrWb9wOIcaN0hz3jgSTiKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137830;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=OXXeSZBsGwdwSoTPbWviJmqxlMJxq7Lh8t6gWP+VL34=;
	b=iIfdvJtD/AyOrZgFYlNK4nHykfckD4uZOiIUTFMa96VKh2mmWtd32PzpQDUZiVOZmvBM
	 LKhhvCaC1d1F98cUfNgYV69iUdEqkM+weub1L15E7XbHN9KA/tt/FyMFSbMU8XLPmorX5
	 Tldd8ZFLXpMWaiSV4g3w0ygE3CFTLG/3wey2gNw+GrlqVZdID0/Ndk2fWvXYzuHcstZah
	 DGWI3voPnXqMqxRqE6Yjm7nzpF7FQh//K7vw6LE+sZap9/toUtuakTtUuKBVqRu8dWYy9
	 SDAiNzwdaJV0+vK1KvB1O7NsdSk8gd9P1OBtf890RIJsfGbonnHsVFG+YCe+wmEATqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GOx3jEdh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="l8ykVT/K";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GOx3jEdh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="l8ykVT/K";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111BC606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 15:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GOx3jEdh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l8ykVT/K;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GOx3jEdh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l8ykVT/K
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1C00B222DE;
	Tue,  1 Dec 2026 15:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796137827; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OXXeSZBsGwdwSoTPbWviJmqxlMJxq7Lh8t6gWP+VL34=;
	b=GOx3jEdhjYh9PW+uo6U5wtxN+f/WcxmG4FMSWRiui7LtWIbCIqeCXV0PT8KXj2hJM2cV3W
	wuMW+nX6wAu7hyu34asm2JtBB0zveiWkcGg+eqc3B4XvVqIEagqOJydwmDrM57f8fKMwKe
	z1PXlDK4jB4z3laXRCxl4Qo0Qf6RSws=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796137827;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OXXeSZBsGwdwSoTPbWviJmqxlMJxq7Lh8t6gWP+VL34=;
	b=l8ykVT/Kzr9dYGHrmrKfZlHua66PVOunjJtl12J6otpypoTA9opp/qsm+K6W+t5eBsulA2
	b85vaYkJpZjtPsAg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=GOx3jEdh;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="l8ykVT/K"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796137827; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OXXeSZBsGwdwSoTPbWviJmqxlMJxq7Lh8t6gWP+VL34=;
	b=GOx3jEdhjYh9PW+uo6U5wtxN+f/WcxmG4FMSWRiui7LtWIbCIqeCXV0PT8KXj2hJM2cV3W
	wuMW+nX6wAu7hyu34asm2JtBB0zveiWkcGg+eqc3B4XvVqIEagqOJydwmDrM57f8fKMwKe
	z1PXlDK4jB4z3laXRCxl4Qo0Qf6RSws=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796137827;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OXXeSZBsGwdwSoTPbWviJmqxlMJxq7Lh8t6gWP+VL34=;
	b=l8ykVT/Kzr9dYGHrmrKfZlHua66PVOunjJtl12J6otpypoTA9opp/qsm+K6W+t5eBsulA2
	b85vaYkJpZjtPsAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E04D5133F6;
	Tue,  1 Dec 2026 15:10:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id U8FmLmLjDmu4GQAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 01 Dec 2026 15:10:26 +0000
Message-ID: <05bc5d33-6b4f-448f-8d78-2650bb5a56b7@suse.de>
Date: Tue, 1 Dec 2026 16:10:26 +0100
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
To: Alistair <alistair@alistair23.me>, martin.nvme.dev@gmail.com,
 kernel-tls-handshake@lists.linux.dev
Cc: Chuck Lever <cel@kernel.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>
References: <20261130-tx-payload-len-fallback-v1-1-b52dcfb18f15@gmail.com>
 <d3bae2f2f80c7ea61f89f9d1fb6d0219a019b624.camel@alistair23.me>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <d3bae2f2f80c7ea61f89f9d1fb6d0219a019b624.camel@alistair23.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[alistair23.me,gmail.com,lists.linux.dev];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.00
X-Spam-Level: 
X-Rspamd-Queue-Id: 1C00B222DE

On 12/1/26 2:27 AM, Alistair wrote:
> On Mon, 2026-11-30 at 06:32 -0500, Martin Belanger via B4 Relay wrote:
>> From: Martin Belanger <martin.belanger@dell.com>
>>
>> configure detects TLS_TX_MAX_PAYLOAD_LEN in the installed kernel
>> headers. A kernel older than 6.19 rejects the option with
>> ENOPROTOOPT, and tlshd then fails every handshake. Distributions
>> often ship newer headers than the running kernel.
> 
> Do they? Doesn't that break lots of things?
> 
> What distros do that?
> 
Which distros indeed...

I'm only aware of distros doing the reverse thing, ie shipping
old kernel headers with newer kernels (mine included :-)

But hey.

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
