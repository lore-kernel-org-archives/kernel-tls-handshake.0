Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631126;
	b=R/D+BvAgK5mT/JyGKwNwTPtMyRFppN+rlJAxlU8WTGLaRVXHox4HYuff76E1AHvaG1c2
	 SOg4lIkVNi5uic6JXVAiewazBC/RDvRGlyio+eTzb80Ki0hfynhD3eHcz3c2CVmRLqOBU
	 oZ4tpq8fFzzHQGjXNQOIhtuPKc+REd8Gev0FAWEEau16ywhKYo+qCcWDkNeHhbMRby7Xd
	 nQTn3ngtkY4tD2G0dbC1R4GF9wL8kd6sH9CywNOg737qQdJuvlaO43Xo2le0vJGHdWyGb
	 6N3lDh15AYa85A9+AQygqkgl7m8+pM96u1jC2ETNRO91DdRTQM+kLp6D8xPHggAKKZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631126;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=W0pWrlN6adFHMX1ML5nmiXPWB2fR6VO9WITQio7Qkzo=;
	b=MshVHoUx1xjs1psiPeYjj0lRjtOHUMcN+zwwwYCIY/La9VIM0UkdbZrH0GK51C+ZrNgU
	 fp6QtholKkOdkX7c+pad20IDpfehGUTpIQglrSE0kZkXg2948Q8LV8B64fKMvJ36Zy/g+
	 pn1uFaElcf5s8M3FdAhCNoeDs+UfQNyZTg05+OwG1wDacYWEUJdxvPUtnJbZ0x2lRrtfr
	 JspsUMrzJDgQQNWE7qGokZtUpAsL7KDPz4zpNDi2B7w/YgazW2sOOJgmuxqK0CDmy/aub
	 Bd8v5KH5QaHlEjEtOEbbFkA/mFDPGC8uRVGahIZ+VrjPQhSfSNZnPY+XdiII3NXwXxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UDmCptTF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RuGvIFCy;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UDmCptTF;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RuGvIFCy;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAE9606A31D
	for <kernel-tls-handshake@lists.linux.dev>; Mon,  7 Dec 2026 08:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UDmCptTF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RuGvIFCy;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UDmCptTF;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RuGvIFCy
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4584D5C49D;
	Mon,  7 Dec 2026 08:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796631124; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W0pWrlN6adFHMX1ML5nmiXPWB2fR6VO9WITQio7Qkzo=;
	b=UDmCptTFMyykZcYaWCW5l2hcJjlaVGfRe/PnYQvwNzXxylxmsohl9OFl+/Q71Z7qJxHJso
	8bCdJ1zx0b+OC+2mX5H+5y/NZE5+v6GmTfvvEGHVTqc/90vghcCC2QKWQcbGlGCr4MhTeA
	sjJ1sik6KXRki5zydSK7RB67PqMCCdk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796631124;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W0pWrlN6adFHMX1ML5nmiXPWB2fR6VO9WITQio7Qkzo=;
	b=RuGvIFCyd99V2SxhAIptsvZStv4plysTOSJYbrVqB7Xw4Qs5jjn3pIT+rcrfPOb154X6nq
	saYPhYOwotndzsDw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=UDmCptTF;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RuGvIFCy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796631124; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W0pWrlN6adFHMX1ML5nmiXPWB2fR6VO9WITQio7Qkzo=;
	b=UDmCptTFMyykZcYaWCW5l2hcJjlaVGfRe/PnYQvwNzXxylxmsohl9OFl+/Q71Z7qJxHJso
	8bCdJ1zx0b+OC+2mX5H+5y/NZE5+v6GmTfvvEGHVTqc/90vghcCC2QKWQcbGlGCr4MhTeA
	sjJ1sik6KXRki5zydSK7RB67PqMCCdk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796631124;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W0pWrlN6adFHMX1ML5nmiXPWB2fR6VO9WITQio7Qkzo=;
	b=RuGvIFCyd99V2SxhAIptsvZStv4plysTOSJYbrVqB7Xw4Qs5jjn3pIT+rcrfPOb154X6nq
	saYPhYOwotndzsDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 12F30134C6;
	Mon,  7 Dec 2026 08:12:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yll3MVNqFmvfXgAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 08:12:03 +0000
Message-ID: <4e4954c5-7bb2-436d-91e2-a89fd2e750ec@suse.de>
Date: Mon, 7 Dec 2026 09:12:03 +0100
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
Subject: Re: [PATCH 0/8] More security-related fixes
To: Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev
References: <20261205182743.79220-1-cel@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261205182743.79220-1-cel@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 4584D5C49D

On 12/5/26 7:27 PM, Chuck Lever wrote:
> Address low-priority review findings from the new Claude security
> review tool.
> 
> Chuck Lever (8):
>    tlshd: Unlink keyrings that a reload removes from the configuration
>    tlshd: Escape client PSK identities before logging them
>    tlshd: Escape the client certificate description before logging it
>    tlshd: Limit the number of concurrent handshake processes
>    tlshd: Enforce the QUIC handshake timeout in the event loop
>    tlshd: Strip whitespace from keyring names
>    tlshd: Escape certificate names before logging tag filter results
>    tlshd: Skip the session ticket after a failed QUIC handshake
> 
>   man/man5/tlshd.conf.5 |   8 +--
>   src/tlshd/config.c    |  59 ++++++++++++++++++--
>   src/tlshd/keyring.c   |   7 ++-
>   src/tlshd/netlink.c   | 121 +++++++++++++++++++++++++++++++++++-------
>   src/tlshd/quic.c      |  86 +++++++++++++-----------------
>   src/tlshd/server.c    |  18 +++++--
>   src/tlshd/tags.c      |  10 +++-
>   src/tlshd/tlshd.h     |   4 +-
>   8 files changed, 226 insertions(+), 87 deletions(-)
> 
For this series:

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
