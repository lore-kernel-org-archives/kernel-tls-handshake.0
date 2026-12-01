Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092595;
	b=ntz0L64PU0MdVQmjlM5QS1joqMnGaBMdd4W0n4251hEWFEsWxcITRsaID298KQKvB5oW
	 +ORZTNqVJ/5va5YlLe9I6784FBONZJAkq1xtUAe/TpWYLAnZUxZ0KpFDqpy/gozPhpX/M
	 bZWCFm53BUrhyPSDJd7SRJJrQnDhaFM3UJ7u65UOp8BYxyj7pdXKpGWOLeQkeGsRrP9zz
	 DaEqeNmDAqhtEDekW59E901tiTKpMvqvCatCCCuT/LoIjj8lL9YnxXoBedbtTfs35/gqc
	 8ChAy2cPtow62rrU1FJ1po9mYfQIo2dWPK2WSiB4w5VpTq7hKAVkhOnIZb0KdHPHOsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 wdcipoutbound:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jgR7NWIyJ8jJ/S7/zESxoB07VtL0j29Fm2FM2hksplw=;
	b=AVYuFUNDBA1Uj4cL5Hpmopw9Mu9TPdjXpoujG00UPZNOiv0SBbdNi/3MOl5+WpKGPqch
	 1ltrxP9VuqNSMeJR7JXUqECLUUracrxzkHgAcTkvfjBTOS8YGhwvM8m7m9qXDs7JGB+LT
	 bo4N8ZzcFpCBMgpfwCojjtNa3DIWhGxOlWU0S93Y1w6Do0DkQEwmYXTWNwcx7mqQYGDVt
	 iX7SbIYgbxEaL7EhvtPsapBi7knjfPUqbCMvChWhPUOWlILSoCltZTgOI2x7SA3SySCr/
	 Z+8vpRa4dJtjWfaEth7MNGEJS01E8MXngSx4+U8W+1qA19pn7SPgboX4hB9iw0Vtt9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=NRakk3IW;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=XUrjJOkn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5CC606A31A
	for <kernel-tls-handshake@lists.linux.dev>; Tue,  1 Dec 2026 02:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C5CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=NRakk3IW;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=XUrjJOkn
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796092595; x=1827628595;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=jgR7NWIyJ8jJ/S7/zESxoB07VtL0j29Fm2FM2hksplw=;
  b=NRakk3IW33Otwxvcp+ENEQdj912dpprlGXlSVFrkdYZaIU5NpRbbaf13
   9sSIPEen6jiAPd7760TEukQzc0+1ntmg+zzNaxTMHdcbLCq4kyQOcAh3A
   Et78rbUb7+zcMR3XvxEJi5TdPQg7tB2KhNLOgRjDyF8gVCBihhVI6jWOU
   XQ7zQfD1CcmfwbPM+yvWkLNwCBJQAZ1K7KRTIuP3K+gzYtFtBThpCe84k
   4NcMZpAX4RQ8VHpiH5vLQCCfjUDGwB2sjzBB8Twp3nRhGMv07Fehjuu70
   Z3Sr7Yx0tbBOfU0oV8jRMOKLgNf9plvoW+bxVFMqzpVOy0lhTJuiN62y4
   Q==;
X-CSE-ConnectionGUID: zzSgNrNERgmyQcWBKJAAAw==
X-CSE-MsgGUID: yh0neRBCR+qdBwJQ8ovg4w==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="160539024"
Received: from mail-centralusazon11010055.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.55])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 01 Dec 2026 10:36:33 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lrQ9MGgZ8IJHnnr4zDpPra6QU87nNbmuGU9B4zYfcrzB1ncAvt+ZSxRnDMLjBn3rOHxeL2Tgs94OJeZ7X0gdfA3m9DpSx2uYTz6F9qLdH/5FGbb5+J3S84i9FSb7efMFi9JAK/sNQecdB3E4kSd2QWvKdotJ6Su399GC1cqwp+honReYBDT1hA8f/HKQgMyBe0C2X2UxrNMhtf2rd4TO+r8uhmyurWDn3OdLhmEaIWWtn1CPvmytYOu1gecULw1FIlaUCrgNvkyyMrjo05aQ10GV6WLTH5sHYqWV8C/A5CxsLKJYgRY404O6Qzqb/PbQmwj5b80UoLG+eiY4bZFFUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jgR7NWIyJ8jJ/S7/zESxoB07VtL0j29Fm2FM2hksplw=;
 b=slv3y77XpPTOaFpyNZemtGTnL20je3/8idQ9Jff59yPbYEe9tGMIISdQcJ+KCidP8MM8ItBhtYiDqjGJKXfpeobjC1mUJFWFUvgP+Yxz50Reoc2FueC+bQRKx+Qfm2o3cjbBpqMXcmQl5F6cQInzZ/tv/HH7Xu167pnIhVvCDz1vQtDlIAKAoi8pjH9OAOT8arvKITIyC6mFRYMXjyRjlrptXgoon9d/inxSKUAfcPFGBFJIg/d38PngQao3x1YUjvMgcf1fcPjCIV0ib6zbZcc15sn8gDO/2omShc9oBrg7PXjfpkQN9S0wvU3eTGq6kONteUdvnd+/A3/vGiMO/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jgR7NWIyJ8jJ/S7/zESxoB07VtL0j29Fm2FM2hksplw=;
 b=XUrjJOknlhiHcboV9ECmrvB1/nm0Vqn/xXEOf5GFE/bUSNRUw1zPHMZmKJ7UNcgCzaqb1TEYCsCi/7P4SS7ctt5faxxtlfFFSipgd8MyWw4KIFZylu+ECuGW40d7Nk6A/mCrW8uiUKKstbdLvEffMUSs812IwMmzH8JxlDfQowc=
Received: from IA3PR04MB9680.namprd04.prod.outlook.com (2603:10b6:208:510::12)
 by SA1PR04MB10180.namprd04.prod.outlook.com (2603:10b6:806:4fa::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 02:36:30 +0000
Received: from IA3PR04MB9680.namprd04.prod.outlook.com
 ([fe80::380:1453:ea86:e64f]) by IA3PR04MB9680.namprd04.prod.outlook.com
 ([fe80::380:1453:ea86:e64f%7]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 02:36:30 +0000
From: Wilfred Mallawa <wilfred.mallawa@wdc.com>
To: "kernel-tls-handshake@lists.linux.dev"
	<kernel-tls-handshake@lists.linux.dev>, "martin.nvme.dev@gmail.com"
	<martin.nvme.dev@gmail.com>
CC: "cel@kernel.org" <cel@kernel.org>
Subject: Re: [PATCH] tlshd: allow kernels without TLS_TX_MAX_PAYLOAD_LEN
Thread-Topic: [PATCH] tlshd: allow kernels without TLS_TX_MAX_PAYLOAD_LEN
Thread-Index: AQHdgL5wA4bHhYrtlEyTWD6Sqd1NybdHeAyA
Date: Tue, 1 Dec 2026 02:36:30 +0000
Message-ID: <cb5352dd22c593b9aab76efd6ad21d144917dc8d.camel@wdc.com>
References: <20261130-tx-payload-len-fallback-v1-1-b52dcfb18f15@gmail.com>
In-Reply-To: <20261130-tx-payload-len-fallback-v1-1-b52dcfb18f15@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR04MB9680:EE_|SA1PR04MB10180:EE_
x-ms-office365-filtering-correlation-id: 692c1ed2-fe7c-45d2-52e5-08df4f53e838
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|38070700021|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 9s38xDT/8wU7K0HxNDqFJdMEiJBxpfcJKKoHL+G5hFYcyRK5x8OvMexCGv2w2CJXGkLf3rqFAp+Pbg0UjfV5i5Sx4jzmPMHgkvPpVNBPcLj2zqddgzkNwhAS/8GtvCn+fWHl74t1tJDL5QE4ZynCTPyftnvd/ONkTAWoEnROL52YQXeqkPP87mvj6z1eBN1EYWIEHjuHfGzXRS/7KQEI15lg0WluVsRzWfuiYi5SUzLI+fdpvWaR8GlLyT4W2tXJf110L/aeyZSzoPAeB8xOYP14G/GIbWi9ES3chqHO/ggfjBn4KRTuRZI+mM9BAyAURVJyhNFoKo12VNd2WjS8gLdm65gR2WE/viO2Thj7A4R2DRB/B65HbriAfsXZroaqLE0cm52UywLL6yJ6Eizv4dmkpF32IEGn/IXqNDZ0ZfzqDnfHp5waRyfB/Q9N1k69urYD22Ts0HnnV8q/xu8O92Yqwp+fVE+VVyGsqWh3ug94j4X5HdjXj7XlrjDfUvd48fYJpTCJJmmN9Ctrt/a5mqGXyIErI5kXk/rAItixbCoz904BqWCaHpqbDDewuZ3p/En6V0MyIKODAWAczfLdz676iXdhnCQh7emv7VLKD5Z+ZsNx+1OYWyOHFpX/SfBGmLbR6V9q7hhbwqrzgMNylHXO0SW1iAal88xl7sAXHPrRO+UsA8ztALZv2KSybWu622NCx0jqksRhj2ZWGdbDiAvjViBz/Oun4hhOSTPS/fw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR04MB9680.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Vk9IUWpRQTBlTHlZQkNlREdnbjYwUDNkSXlxOEcxLzB0a0RHTmZlL0RLVHFU?=
 =?utf-8?B?WHRyQzcwcWdpK0EyRzN5NXhDemNtQU4raHhJc0toM2xVd09QbEpscUlFcEpE?=
 =?utf-8?B?OFZyRnJNRXVvcUJtZjlvRnVOU3o4NWh1RStYZEorajQ0bHFwU0ZBRDB4UEQr?=
 =?utf-8?B?MHpFTzdLL1N2YTJ6WXZJRWpKWnUxbHpXVWsvZEQ5WVk5Nmd2dFkrYitndzZF?=
 =?utf-8?B?b1UyVExWVDljcjAvNWEwZVI1T0lMQnFaRGJVN2RMemw1dENMZWphR0R4dFZF?=
 =?utf-8?B?VEg5Yzd2RUR5aGV6YUt2c3UrMDVjL21rYS9zeTM5cnRJcXl5OWNEei9CWEQ2?=
 =?utf-8?B?MGpPcVNqWDh6a0dNSTBBcUwycHlLOEh3a0RLSFpwUTRSbm82Zyt2ZUxWWm5S?=
 =?utf-8?B?bDhRZkUwUldlYy9wVUh2SjZDUlRCQnpNQVJGU3E4L0tBTjFsVHpPcEtYY2ZX?=
 =?utf-8?B?T3VEeGlBc0NuL0JJYlBINWxQazUvTXpIR05Tc3NOUlQ2TG5SR0REZ05FU0Zx?=
 =?utf-8?B?dnR2a2NqNHJiUlk4b29jcmd6T0VQWHRpaHZRTnRZa2d4OGM0TEhDK2JHa2E0?=
 =?utf-8?B?V3VCeFBjY0tLYUQyQmxKdmFaT1ArWmxzMktIU2hOSjlvek51NVRIcGlGQmJm?=
 =?utf-8?B?OEthekxqRnNtdEhtb1NzbWVia1lVNUJWL2JGc0dzbUVlVlZnZnB1QUpKSnpS?=
 =?utf-8?B?bk83bEhVZDRUMmNqL085eU5VSjJ0T1dyWFI1N3NKcWNTdWYxM2I4RGR3a2h6?=
 =?utf-8?B?TDBPdkZqV0pUZU84V0JGSG1nYWlMbDVLVk1lSFgrUUw2eGkwaDJJVFZEU1dG?=
 =?utf-8?B?bUY5ZXIrZFl0S1FiL3FTQlV4TWdzMjUvTXErUVZjYW9rU25sTjdvUmpkdWRF?=
 =?utf-8?B?NVdubG45cGUyMC9Tdzg5OUx5NUd1ak1NYjlhY3AwcjA0TjFlZXc0N1MvbkpO?=
 =?utf-8?B?cjhTaGxMNlJrZWdoOFdyeWxtcmh2NlhnbStKckZjRldXeXpobGR4RE9UemhB?=
 =?utf-8?B?ZWMyNGY4WW5tdHZHNk9pL2ljalRYNm00WXgzUlgxMDNwYzN1clJ5dlpzeXox?=
 =?utf-8?B?WDJnNHJVNWdGYnk1clkvUmU4ckhsVVZWYStxUnZLSzc2M2lPYVY1dzdUemVs?=
 =?utf-8?B?cmJqTHVGeGQySVovOThKOWtHa0ZuYmFzZ25GdGFmQkJqb2dqWE9vZ1Z0K1Zo?=
 =?utf-8?B?UUlyWUdGbDBnTk9hSFQvcFEwRmNpWjcwYnV0NEN6MkxHRzFmcVdQdUI0YUhQ?=
 =?utf-8?B?bG55TzdhV0FiNEF6V2Z0eXpyQlptS3A5VHM0ei8yaTlKVXVyUWtMbDVXbFB4?=
 =?utf-8?B?cUJTby9BTnFzNEhXbFFRQnpKdkFxbUhCR0ZqanB4eXJsRy9lTTIzRjZzdXl5?=
 =?utf-8?B?cWRFTjVIcjVLV1NpanErcTdGRE1vMUY4K1NVSnpMS0EwcHI1aHhqVlRIMm53?=
 =?utf-8?B?VW05QUc5SWpXM0xYTFpBeGFtZmQyU1FZVGRFclc2RHM0aENCM2huTDF0RnFq?=
 =?utf-8?B?a2FPNjR4VG9ZZ3ZlYUdkK1BsZGNXRlBzQUQ2NHdsb1BnYmlFN1FhUFpQa1lM?=
 =?utf-8?B?L2tQSThwaTBkM2QyaXdXVTU2czR5UzdHYzBjbWtvTmVYODRHVytmU0RuMFVZ?=
 =?utf-8?B?WGFMUDRib1BNQ2lBOFNkMjNzSkE3N25kYTZ1SFNmR2ZORDB4am9tdFVQcHlu?=
 =?utf-8?B?MXRzelNLT2U4Vy83dDl4dDJ5VkQ3MHVyKzZiY0ordlhUVEI0MVIrTW5yeEV2?=
 =?utf-8?B?aDliTGFSUWlmWmVnZlB3NW9mM1NGbHMwZTJLb2VJalFra2ZuV2Eya3pWc2J5?=
 =?utf-8?B?K2FnSVZoZlh5OURkUmIvVmYzTWhhYk5kMFdhY1ZudFNscWpZSi9IK0l6UTNy?=
 =?utf-8?B?Z08zdnRnODF5bE83KzJBSmFVZXBLaXZESk1ISFpVMUxCWXhVSnJkdzdPNXZp?=
 =?utf-8?B?aHR4ZzYvdjhRd2JKWTZqYy9MTWJBeU8vcllZdGNxVWVRaUVFRkQzNjNRTWYv?=
 =?utf-8?B?N1VYbVJzWG5oZVc5RDlYTDl2ZitDUTY5OGVxVGFnNkowdnpiYWh1Yzg4blF4?=
 =?utf-8?B?TUI0ZENRMTZxMTllWm95THN6TlA3VjJjMEVtU29QcTFmeEI5dFdwVTlMcXlP?=
 =?utf-8?B?L1ZXaGJPc0lLMTZrRmNOOEFlUTQ4NUxweEJNRGF1MmVIeTVVSEE3dUZxK3lT?=
 =?utf-8?B?RVZubFg2UVRMVWpZQ3dIbDJNSnliaTRpQmlNVDhWR0JBOWN1dG0wdWN2UmZw?=
 =?utf-8?B?MUZSSEttTGl3R2k0ZGltZ0krcUtzaTJtQUdnS0hidjVLOE52dFpkTkRmWkoy?=
 =?utf-8?B?TmdhQjRXaWJ4SXVIVGVkdllzSjRxUXUxYVRjemd0ZC9NMHJoWlRSald3R2Nu?=
 =?utf-8?Q?4Le2Vi9wtY78ATLc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9A53D00EC4356E47BA4A1574CCDEDF7A@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: kernel-tls-handshake@lists.linux.dev
List-Id: <kernel-tls-handshake.lists.linux.dev>
List-Post: <mailto:kernel-tls-handshake@lists.linux.dev>
List-Help: <mailto:kernel-tls-handshake+help@lists.linux.dev>
List-Subscribe: <mailto:kernel-tls-handshake+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernel-tls-handshake+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernel-tls-handshake+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	N7d6mUtP+9g/z+Y8pqESu01INQb4az7lCEzfUhSqDILjZEvxLYJ25LHBG9XG52YqeeaJc7eWzosOEllWcvlQvdrfSGlB4rHkZMibjP0g+W1caVr2HPbjmkirie58O0MRuJImIayVbMCb5qxj6hOuv/xvC5HzVCsV2/W5xS3J4bWNuTEFsU4JWq+bTOnX+mG/+LrymIX173LvETd983Ox+bc9+jeQmsbVvEJvZL2EzPlVINIH8RUXQLQC2vxRV8GiIZ7iOaFa52JRTVPgw9xG0hIrjL7A/I40YeyWwmgDlB2jbJkz9+c5hgnzAXXkM2bxE2RMf7LlNo+0TcmaUqe3hg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	kHBef5xYJ90TLaIfi5HD2OQZzYDt1Zlxfn0l5fePuvwvZjPWWtMqe2oCvDXZul3K9vwp5Hp7WtMZWenU5JIgMRTR6q4F2EAFqbWStC+KtFEozCDF3F/AXe2ngJf2KtDn2KhRPl4M4YRGS4WhgRCzUcCGtFEkkMYA+A2vUwp5ystsiOZqHBkShtnCTn6tS/0vE0vkCJwvXRdlXYWmUcJl6z6Ypj6D3dokIuVNPV2kryvekuGcuV1xsUgMgvNxoPrRTheKB08RBaVM+PCrFtIeu2D+rrBliw3/POu4YPz/hYbILlfd7QtVtE3f9/3AKYS3MUucAXa4wpsFMURh5ctViMm+YANMMM7oKRHeDLbWk5wcHhEpz1tJ6ciw+lW8SnFVhg9Px19Z1cwbfHrEuC/VnY9yjefRVCMKAJaR4do1c+NhMovGVlshWCzPs7i5Gln8g+1FuT7noldULok8FMD7dbb8AlSfhTXWYcJ5tbKdQk6rsR933bpN4LuY0VGO+Gkpc/WyukvaVw+3cUnsY1LURey5c65/5EysAR9kGv50OsbIqf4AkW1fHrEGVbF2bK/I3CMTSftwrYzAJbG1T57OsVYYFubmpeoSbZm78nmGOsWRODysUpnUF7mJOS2MITbN
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR04MB9680.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 692c1ed2-fe7c-45d2-52e5-08df4f53e838
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:36:30.6043
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9W3YX6tithY6fDejpwlYqHUGHVzulkBqPPnyVzgHO98raNaCgT3dWVzSIpG4+HfIPzhGtY8coZltRUPp5h/siw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR04MB10180

T24gTW9uLCAyMDI2LTExLTMwIGF0IDA2OjMyIC0wNTAwLCBNYXJ0aW4gQmVsYW5nZXIgdmlhIEI0
IFJlbGF5IHdyb3RlOg0KPiBGcm9tOiBNYXJ0aW4gQmVsYW5nZXIgPG1hcnRpbi5iZWxhbmdlckBk
ZWxsLmNvbT4NCj4gDQo+IGNvbmZpZ3VyZSBkZXRlY3RzIFRMU19UWF9NQVhfUEFZTE9BRF9MRU4g
aW4gdGhlIGluc3RhbGxlZCBrZXJuZWwNCj4gaGVhZGVycy4gQSBrZXJuZWwgb2xkZXIgdGhhbiA2
LjE5IHJlamVjdHMgdGhlIG9wdGlvbiB3aXRoDQo+IEVOT1BST1RPT1BULCBhbmQgdGxzaGQgdGhl
biBmYWlscyBldmVyeSBoYW5kc2hha2UuIERpc3RyaWJ1dGlvbnMNCj4gb2Z0ZW4gc2hpcCBuZXdl
ciBoZWFkZXJzIHRoYW4gdGhlIHJ1bm5pbmcga2VybmVsLg0KPiANCj4gSWdub3JlIEVOT1BST1RP
T1BUIHdoZW4gdGhlIHBlZXIgZGlkIG5vdCBuZWdvdGlhdGUgYSByZWNvcmQgc2l6ZQ0KPiBsaW1p
dCBiZWxvdyAyXjE0IGJ5dGVzLiBUaGUga2VybmVsIHRoZW4gc2VuZHMgcmVjb3JkcyBvZiBhdCBt
b3N0DQo+IDJeMTQgYnl0ZXMsIHdoaWNoIHRoZSBwZWVyIGFjY2VwdHMuIElmIHRoZSBwZWVyIGFz
a2VkIGZvciBzbWFsbGVyDQo+IHJlY29yZHMsIHRoZSBlcnJvciBzdGF5cyBmYXRhbC4NCj4gDQo+
IEZpeGVzOiBjMTYxMGVkYzJmMDggKCJ0bHNoZDogc3VwcG9ydCBzZXR0aW5nIHRoZSByZWNvcmQg
c2l6ZSBsaW1pdCIpDQo+IExpbms6IGh0dHBzOi8vZ2l0aHViLmNvbS9saW51eC1uZnMva3Rscy11
dGlscy9pc3N1ZXMvNjMNCj4gU2lnbmVkLW9mZi1ieTogTWFydGluIEJlbGFuZ2VyIDxtYXJ0aW4u
YmVsYW5nZXJAZGVsbC5jb20+DQo+IA0KDQpSZXZpZXdlZC1ieTogV2lsZnJlZCBNYWxsYXdhIDx3
aWxmcmVkLm1hbGxhd2FAd2RjLmNvbT4NCg0KV2lsZnJlZA0K
