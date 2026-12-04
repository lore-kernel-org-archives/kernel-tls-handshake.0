Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413487;
	b=MQoWkwTOmfsFBxzvYEL+aPlELa3NoNFs/r/rNJY9qxdaA2ktJH2iwoFaAiAjKeFb8SZm
	 moMBpfld3QGt7Q/BeZzdghooiLe/mg6BLRkbpIZpxNz0UCMAaMYK7PZ7SP4j564f5A0JI
	 MuEDy58/aEYHsyFvKe2395+GfhHQCvij6DAdOzsFaQxz/yZJbbdxYNwWLCEHpJ+XNPHVj
	 3i+r4AlouQfeqF+Fv1f62StUQiSQJA2+fZQ57ls6xmuzPfzMAJomYfOh1jmEghGRcAVg2
	 iBXgcmezTqTup+Sw3n2rnfisCgI2HQH8/K52RcZbWTDKXeOWx2KN7rql46H/ICrZkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
	b=tNsBjWl58dz1AStNyHE9bWqs/UORlko8dfamV53krk+arhb+iqyOq48dtohGNhWCR/DY
	 Cnx2uRu0V5kvCKJ5/4cqlmbb03d1AeYQKC+B8gVqUGCY6nN0wW1Yh25XrMBud6x1lq1lE
	 Y9NXE1Bua8wF3t83nTfxCWKDcH8pNfjfTo6rCVS/2BSHbiBcszedNEU37wyFsh4tszyAi
	 Lhia+Q9MGRU3QoSobJ1odVS1/1M+UoK4OVovN6E6kA+RHDS8rPTQJ5Iib8+pBVMHdnt+L
	 LD0FBKXVRptYznlW146Z6OAJ5vKj388AAJPEdvZJbMBEW4Logj8GBkOvQGO2HRW8YWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAXjruWM;
	arc=none smtp.remote-ip=209.85.219.68
Received: from mail-qv1-f68.google.com (mail-qv1-f68.google.com [209.85.219.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFCB606A330
	for <kernel-tls-handshake@lists.linux.dev>; Fri,  4 Dec 2026 19:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFCB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAXjruWM
Received: by mail-qv1-f68.google.com with SMTP id 6a1803df08f44-91c847584b8so15156516d6.0
        for <kernel-tls-handshake@lists.linux.dev>; Fri, 04 Dec 2026 11:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413486; x=1797018286; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
        b=aAXjruWMjgXjL1xx8S5ipA3q2Y/kN2Cszy8Njsd6eh5yBnu0hWsfgEuZNx6CpDhT0v
         0AzHdjT51vzKYV69F86l+lvN72Mg3UzDpRdMcXCJCDNfobuIKa7uynCbTHbt1DTv9NAP
         39uBqRolWpc/oVW/gfb51wcz8dh48Jgq+SoO2Gkp7s3m0t0366Vk9f4EeASXdW7t/gF8
         HD4H9gzsmbudyI4G4BUBS9eTm5am8R0f3j44SgQFLpFlkLvQ6zH/aNrT2s5mpyshd+ih
         cJhLeuKKp3tBHbWfzrVXsxVJiGhD2ycMfFKnHUAxmNUilS+DC5zkicoYSnPbijU0qWCB
         lnow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413486; x=1797018286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
        b=i2g5Nez72kXazDQifSIaRoavow428Aa5YCI0NIJ8H1BijuuACw8RY4oDdaXfMhYOG2
         im6oRIGENxIpO5zKuSgA6aQHo2Pkq8nOj1ylJPrqqcl1OobbPXwNeMhLWkiDmP7VQYqp
         vzGiPNuIjjWhZE3x3X42R7oMXfKI0b4kuQxIz3n+Tk+Wjq5ytiQqtSUEVLGiaCh98amf
         gM0RoT88X4eYzM8+xY6vKAVsP6bHXdUEtWwNEEo3doIioDBsRIharD64WXr7E55vf7si
         HanBAu/EBKmhoCzKkE+kkyYYHKO+xbYgkxLi4OurUAdsYgnq2PciQDenyxQMn3aDF0FX
         LPVg==
X-Forwarded-Encrypted: i=1; AL+hErGQ5m1YU8lb9qKD/SwvCft+seZjb5JIUgQlbCgKxk/Y7tE+1iL0tZ4pva3gAjfGEHvA9PTwbSvF+iyEn+MFa7wjB91qIw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPQmUjdn9n00iUZqccbMfDX6maiS0OXUlz4G0Sc+E+3Vkj1XmN
	8gGSm+aRuSmHosUWZxAdlbpfsZ928i62HYrAll6IvdxWceBrFJ0urp5X
X-Gm-Gg: AZFdTZfZ+86nXRCXq2UHCJeDULoiOQDTyquFFw0l6MfGnqqZHOFO8GLgUVuU1dAuQcj
	xdn/W1sZJRACDm1FOAxYf6fI96rpuli3E1f8nRB94pBqDkv0/xKgL7zgFObe9t1QCy3vqhGnm7f
	A3UPIYSsVI78K2QkvyG2S0QVR6d4YYlV6BGsaSXmZcKu0mbN3+JF6kdd1+PeUzbrpc78MnGGWCA
	rRSYwZSG62dMfWu2Qk7a2ZGcQWlaPYV/WIzrVRv5OzZjlVff97xJL961Tx3iSyIxO0wftkhP4PZ
	THS759wB/vsgTjnP0hTGm+EV1Mh9tV7v53ApMb+exD17cA8VvFvn1JEEkRnSqOF2/966PqZmROV
	0ALr6pzK1IY12sw2bdDPdNUBAl9kdmCGI7nL3JYo+c0wXtBhvLWpdQU8Hrz0B1uzO4p3Kdj9KwY
	8HEkpD2tBarCJ4wWBw2zIZZ1F6GkJpuyhQ22SFU+UBg78M68AlI8eeJDZLImvTe0uj/fOW10LkQ
	DaSjs+wzqYR83KZ5qHZUFBkTdwFHlnp7k+yF/OLhvOAcMXj47gYs0h8Py0dDLrgt5u+gwKRcWnV
	Bx3IEK4qBdQBXbEYQ0S53ffiKs1JLnyN0B8=
X-Received: by 2002:a05:6214:2a49:b0:921:cac9:9bc4 with SMTP id 6a1803df08f44-921d4d927bfmr113284566d6.4.1796413485796;
        Fri, 04 Dec 2026 11:44:45 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05934e1sm30568096d6.24.2026.12.04.11.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:44:45 -0800 (PST)
Message-ID: <34853fe3-1c08-4d05-967b-cb43275532a4@gmail.com>
Date: Fri, 4 Dec 2026 14:44:44 -0500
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
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <axL2DV43klkpbqiY@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2DV43klkpbqiY@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 12:19, Sabrina Dubroca wrote:
> I'm struggling to parse this and see what hooks into what.

Sorry, here it is in terms of functions.

When the handshake completes, net/handshake calls one inline helper
from include/net/tls.h:

  tls_set_handshake_ops(sk, ops, priv, tx_rec_limit);

It stores ops, priv and the limit in the tls_context. ops has three
callbacks into net/handshake. From then on only kTLS calls; it calls
them with the socket locked.

RX: tls_check_pending_rekey() already finds received handshake
records. If ops are set, it passes the record to ops->rx_record().
net/handshake parses the KeyUpdate and returns flags: "consumed",
"install the next RX key", "send a KeyUpdate". For the RX key, kTLS
calls ops->next_key() and installs the result with
tls_set_sw_offload(), as your user space rekey does. The record does
not reach the consumer.

TX: in tls_sw_sendmsg_locked(), before a new data record, kTLS checks
two values inline: the "send a KeyUpdate" flag from above, and
rec_seq >= tx_rec_limit. A normal record costs these two comparisons
and no call. If either is true, kTLS calls ops->tx_record() for the
KeyUpdate message, sends it as a handshake record with the current
key, waits for the encryption, then calls ops->next_key() and
installs the next TX key.

> I wonder how you still get 200 lines in net/tls

Counting C code only (no comments, no blank lines), it is 212 lines.
What remains is record layer work that has to run inside kTLS, with
tx_lock and the socket lock held:

- TX: the KeyUpdate must go out at a record boundary, after the
  pending data record is closed, and the key switch must follow with
  no other record in between. This uses tls_sw_sendmsg_locked() and
  tls_encrypt_async_wait().
- RX: the KeyUpdate record must be taken out of the receive path
  (recvmsg, read_sock, splice_read) and the RX key installed before
  the next record is decrypted.
- the ops struct, the context fields and the inline setter.

net/handshake decides and computes: when to send, the message, HKDF,
the next secrets. It cannot do the sending or the key switch itself.
Those steps need kTLS's static functions and kTLS's locks. Also,
net/handshake is built in and TLS can be a module, so net/handshake
can only reach kTLS through inline helpers or callbacks.

If code is easier to review, I can post the prototype as an RFC.

Martin
