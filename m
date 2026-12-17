Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476613;
	b=aOKO5PXLLmTpmFqJQK+Epp0eYormAvPcj/i/5Zx4rUZf/SW4x5CyOhGTZhrZc+7Zhwe2
	 mWm6IhwLShVNkLmsn6QaossCWIbMr6tccuO0I1vvemTTYbwoE3enlBv5qPfn4adfSPufR
	 rgYFnCmaZCyCJ2iNJa7Jv7+3QFgT97GZm/5mBclJPN8AeTACTzHMr4oxfbEnzQS7+zQsP
	 zoumecA2C0ZXj2rM7q02sWLdDc3p4wDz8wtl0v5e5vz0mYKQ/L/+uX8PjcsOdZYykPtRp
	 oG9KaE1fB0qWLb/bjbDeesjIAICGjip9EypHYfjQopGabeX2xtA1HsrrgpW2YpcFEXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476613;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3AIbuzs2eRyxRDZz6OZr6fnXTZtkbzL5Xp0wmmr3Nk0=;
	b=Z0Fx6TLUEfchN1ZLAJ1HTRp6CEJIk5i7IQaml0uHkHUcM7pMR58v7YSbYZLGjDjLsosL
	 9LebiaZNlo6TU7/ufWC2EjHNHw+b4N4WrJn67oBVtilxq3txXEdmGCkDg/lwmag0FzX6z
	 hFzt+K6K+m4lYzBvBxbrIJfci6ARZUMsGh7kvNbRPSE12SACzXp+M8GlWo4hzmb9e56yJ
	 2WqaJm+RpFkHHEQg7m9pwwoUX8yEOApZk8Ema6aiUpRDCqKHiuCx/JVd2kiqXVbE06BDw
	 Z88v0YENCPrDnTA95OHipviwN207f6o+IzSqQ/M03cNQEBz2VNGJkQmIG0YqKftItxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l0qfTuUH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.10
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013010.outbound.protection.outlook.com [52.101.83.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0CF606A31D;
	Thu, 17 Dec 2026 03:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l0qfTuUH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JHgBNvrnaUkPuAJDbqbylOv3TkmA0QB5OLzskRJUKbBInD9yRrv/l9whXPUDarGQTDHFPiaK67zcEy2qjL40TeRUm26Wj466t6hizRk6AqBt320hP3EV4QgdFqSpT1TYdevO5tbDpYInT5jnDcDwi14hmmlS0u9lDf7+N3uh2xu8256dYTcjNxTq52Ljm+zBPP0qTiuT4ZmxN6OWRTcvjoqHfhZV6sZW0nk+LCLGwjiCgMy5hA3yyRkZ9GbOkri03eqKVdoQVcOyEjNwETNp6ZCziy5h0MAr/WEueP6xipDXQtZEpgRtXjrDtZDtSJHJXblDzOSV/AKZHUeOt9UOww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3AIbuzs2eRyxRDZz6OZr6fnXTZtkbzL5Xp0wmmr3Nk0=;
 b=h1SA1bLqF47CoXXXvRtkQl4MGJsRQIHrMHjf7r+viuGkyNWSDePHAuy85QuPEt2OJ6oE4jlvvYVkyuAOfY7Y+uPr8GcNyHGcoWmorv75NzgiCR7Yg259c9a9sf/h0pIY+/X03iGWS3JNof6unAD8BNtBO8Ns70PZ5iai5SESPC0qkppbFclEGeFMsRDTC/O5czI78FKjWXZTnVjPk/WXhwgN9FivcFks452WobU8bpoDUM+Tm32bipSDrgw1psMiLG6cUQUN2fN0zBP8pl/8HycZ7xQfzU2iTXTkn2Qfe+lI4nnvOPme7kVObzmWE90sc/JDwQ0GPnSE2qRyJid1qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3AIbuzs2eRyxRDZz6OZr6fnXTZtkbzL5Xp0wmmr3Nk0=;
 b=l0qfTuUH1jlyPjdgQxqnMT5y4Yf013WlHIeUP7JZaC8XTs3CBsSRtcH10T18AnStuuqZEy5LDBciYnYkkLoMuQ/cpcT4EhiveEwc+SP0Q3rgyYpLj2Qf/do8JCQndvIR1MeQezeIUVFtagwbiFBLWyX4f3aFN1FjPk2wm77NLEFQRb91X3eX4UwU2xWEeKRJGt1t7GCcSJbbp5O8ns34P9RI+SUbPi7VKh7TvM7Klqmzm6+FkxxTuiC535WthSrkxlB5F+WCUQAtplnmK7RgewTqzRn4an0NUjZnsnRLwXYRSSpTNlu56hddmnCGYngziruy6OqkHLkjZowI8ODhvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DB9PR04MB8091.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 03:03:29 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 03:03:29 +0000
Date: Thu, 17 Dec 2026 10:59:43 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Russell King <linux@armlinux.org.uk>,
	Peter Zijlstra <peterz@infradead.org>,
	Dmitry Ilvokhin <d@ilvokhin.com>, Marco Elver <elver@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2 1/2] cleanup: Add a nullable conditional guard helper
Message-ID: <ayNQHwUxC1q2mck-@nxa18884-linux-1.ap.freescale.net>
References: <20261217-clk-guard-v2-0-dc9da41ff2d6@nxp.com>
 <20261217-clk-guard-v2-1-dc9da41ff2d6@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-clk-guard-v2-1-dc9da41ff2d6@nxp.com>
X-ClientProxiedBy: SI1PR02CA0029.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::20) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DB9PR04MB8091:EE_
X-MS-PublicTrafficType: Email
client-request-id: c6364e92-fd32-443a-ae6d-ede8226064ba
request-id: 7b022a74-2408-4b4d-5fe7-08df5bea537c
X-MS-Office365-Filtering-Correlation-Id: 7b022a74-2408-4b4d-5fe7-08df5bea537c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|19092799006|1800799024|366016|56012099006|4143699003|11063799006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261102123227099003|261022113327099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261102125427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZTnhWHcvqQzXXIgbbmLO2bB7UsMbE8YxamX4m+3bYizI/PNwZMhmH7R0+YpTo2a9XMcK5Qu6vugPUXvu0ObNtpbea963UDzdRqxcsNg7ge9AEJ0W7ysljolEL4AXyBtr41UrpKMfFvdWYMNCG8Je6cMvXd8J54MmxNqSMz1aO3QW6ruTbLOeaxi4JZnzYhu4lZquPO8Y8BCZrlDk3ZlGZ3gWdbdLVtH3Nhid/L2BynxlbCwXf3LS4+lODlHZC6cOkbmpjPgl/DkycbH+3VKSo0uynWRo+Y+WDOxzyHTcKxVMwGE2m/z7mb7SPlwpGfakbosIgc4+c1iFTUu2hCeD771fpsTxvagKj+IrjxBPNJlmYu4VSrkXLRRZQSJdvBiE2ClwXrNsr0kyPbZd8ey2JTyMHT1e7SGl0gK/eePY5bJSQDIoCqDtS5xDkkush+qPXtVW/xXnCNbEyjzfKfaQvO6ZFzzrU3gql1ZKqxKH/gtHx6DGa9TdAAR2Mtg4nJ7HqUm0g1rAcsbCmjoyIpgC4yoPjs0fmLN91amiF1jMkFUOIEsOIChAGzbyOZYHFGk87w7EP0h4klTXyB4fL8t8QGm4JbswSNFrRFVmAx9j72WQ3VBzO88K5z2tspuI5OmHlB5VFQDxiSi7J4y3Y7EUdAGmWZAT9TKFXkaP6U0THsg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(19092799006)(1800799024)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261022113327099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102125427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8EJ0VKOuVI+1WC2P8MIJWXS1T7Kf2sQ/fUC6T6s0w2F6JHgZYSSTWvyjTazc?=
 =?us-ascii?Q?zZ/2JhhyzXM6PpOlBbwNQuEMXE5cIWwnEV1EDOIxvARGPqrNIqJDw3Ea6YRg?=
 =?us-ascii?Q?2UoZqXImgUK52FDeZH33QeKkFkUb4djC9kESZytMxV0KnwjN/D6U4mgvGLkJ?=
 =?us-ascii?Q?56IHhgDw35uyxImXirCAIC/3Xjo9sRJr2AY3UsenyaY8NTg8lAPSZ5IljGCz?=
 =?us-ascii?Q?Rqv+6ShcEwKiAONofI9vXZXFW/nanvadmWP5Cfx2lAAOYbBMUfNZfW2PQ6gc?=
 =?us-ascii?Q?LSUABHv/u3y7WGmwYN83rGH3LTl0xk/cPV8NdFdfk/CZPspU+8UN9xPam2nl?=
 =?us-ascii?Q?O76I8LbOUL6XnSnwptfuKrIpQLCK11Qjcq+yqIfaAnPRsbUtr7f/ZKVTpzCQ?=
 =?us-ascii?Q?O64O4zLNJf59s3tYDASljAmly9ieHE8PH80880wc9wA0kN28PWcgnWNgcmNh?=
 =?us-ascii?Q?8NWFBHtWtdaXPMpeSogu3GemWAXsJIeUTpoBOQn4tSKMYtwJgMTWbvZuPkz+?=
 =?us-ascii?Q?ysl/YfusrOHU00NTv+VmHDKmObx5neDFow7JCsv55ogqN5QVNxwcTFnzVK9g?=
 =?us-ascii?Q?9oPGezAifV16je5LaZEZfZo/Pb92t7Ah4KCW2AZ4RFiD5oU3V2tFhdQ/JP52?=
 =?us-ascii?Q?ZjgIfqbpzDvQ+uT5wRY5k2B/QTrud/Q8sTnzDy2D7yFsX7v7ZwHYNL4UMuFo?=
 =?us-ascii?Q?jg24nwtmhz8KgoclzzPenMRTS7dpzTHAMlDzotIlgKpyttnMJy/FiKG4+6wr?=
 =?us-ascii?Q?xVkA4NAxOO/42HTm9cmFqyT9yF7txb6UUmyGEahAmYKRE3QlKOjxhiF2WbUQ?=
 =?us-ascii?Q?a2fJ0SsEjVzlImpfK9Ez17hpzYZkvDFRXBgX56JB69d7cZaGRmtdGXjco3wN?=
 =?us-ascii?Q?FWoiBNSflbeZx4ZbbFrfscudXi7ACOZwkW9tm9r5RrX4feU5f+8j31sXzBKe?=
 =?us-ascii?Q?lAYCTjUKOCCJzKsR3aMRNOG0RXss7E/VS83yvfvb9bw7XHUJN6hpk9etkf22?=
 =?us-ascii?Q?THP2RT872mnIzB4sFjJnQsF8USkwdQW9ii6V6ji3DP7dxc0l6YsHLJqOMNUu?=
 =?us-ascii?Q?rbxUr269OBZ1a0GJPkul6q6meuA4QPLwDcC7B7vKKzoeNmgtG12IGAwxyasy?=
 =?us-ascii?Q?nFvPAxyFs+S5egvkwaLP8EZrZQX0Ol7RuZhG92uy4KMfuZGNMIImMSh31TdW?=
 =?us-ascii?Q?JQVCsK956S1y2zOClRf9Ov9RCpdRaFS5vEDKYFDJEavTSJJvBdcJsHj2n+P4?=
 =?us-ascii?Q?+fnwRq0rFD6XnP6Stcmw9JgXmSDC3kRK3HBn0fiBsAi3aALIQeGTtYNi/NfP?=
 =?us-ascii?Q?W94yLDgF5cMVNrbIiJykBWwTDcZ7iSma0/hiUlR6Rf3MSlfuMg7twGWBszo7?=
 =?us-ascii?Q?7UTTv5fbjYQyNg1iJ82KIdv0GZtFJH90Ehnf4cP8En2ttAmQWoyBxVE5c2G7?=
 =?us-ascii?Q?S4FS8D0wOWyAfj9kQpDuc2UGvHMH1werynru+t02p1ISKXhLsGo5QvvCUmcd?=
 =?us-ascii?Q?bLrmi6BsbTvBL581cyuvjELxxPox/HZimfTUYWB6OXl2aZsL2Tsm3MrA+Y9V?=
 =?us-ascii?Q?02EDenYh6CHvyNQdCKJvlKX355Df2QbMOJKNd7uDZX4N7lolFXturHqD4jeR?=
 =?us-ascii?Q?EWheigN+6gQdxxrfxlpFnKdzRiPBnbIlwX8nRuZOnOBgpM9P8CzGaycxBv43?=
 =?us-ascii?Q?NTKJqS5PyhKj5tnORmT6ZRD1+C7Dy3OHBaFeolw9psDnxsRKEJbWBW73W3yU?=
 =?us-ascii?Q?HgG5PFMEo56+pIj9qIDpetLbloXpAaQDyU4sBKJhoE3NLcMYqeMl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b022a74-2408-4b4d-5fe7-08df5bea537c
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:03:29.4161
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /JEXlSMP+Imc/udqM2/b4/0gAoErkkuWHWjZhqdZdlFAIF7PQa5MhTzCuR7sij2b1G76F+28rWWu2vTuxVL354LjNljx2Wpm/wdYahAlNcyRJiNaZwgOEmMDyONKg3W/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8091

On Thu, Dec 17, 2026 at 12:07:09AM +0800, Peng Fan (OSS) wrote:
>From: Peng Fan <peng.fan@nxp.com>
>
>Ordinary conditional guards treat NULL as acquisition failure, which
>prevents their use with pointer classes for optional resources, such as
>clocks, where NULL is a successful no-op.
>
>Add DEFINE_CLASS_IS_NULLABLE_COND_GUARD() to mark an existing pointer
>class as conditional and define its status hooks. Treat valid pointers
>and NULL as success, and preserve the original errno from ERR_PTR().
>Leave the existing conditional guard protocol unchanged.
>
>Signed-off-by: Peng Fan <peng.fan@nxp.com>
>---
> include/linux/cleanup.h | 13 +++++++++++++
> 1 file changed, 13 insertions(+)
>
>diff --git a/include/linux/cleanup.h b/include/linux/cleanup.h
>index 1e09aead4b08..a4aee8f893b7 100644
>--- a/include/linux/cleanup.h
>+++ b/include/linux/cleanup.h
>@@ -391,6 +391,19 @@ static __maybe_unused const bool class_##_name##_is_conditional = _is_cond
> 	__DEFINE_CLASS_IS_CONDITIONAL(_name, true); \
> 	__DEFINE_GUARD_LOCK_PTR(_name, _T)
> 
>+/*
>+ * For pointer classes which encode acquisition failure as ERR_PTR(). A NULL
>+ * instance denotes successful acquisition of an optional resource, not -EBUSY.
>+ */
>+#define DEFINE_CLASS_IS_NULLABLE_COND_GUARD(_name)			\
>+	__DEFINE_CLASS_IS_CONDITIONAL(_name, true);			\
>+	static __always_inline void *					\
>+	class_##_name##_lock_ptr(class_##_name##_t *_T)			\
>+	{ return IS_ERR(*_T) ? NULL : (*_T ?: (void *)1); }			\
>+	static __always_inline int					\
>+	class_##_name##_lock_err(class_##_name##_t *_T)			\
>+	{ return PTR_ERR_OR_ZERO(*_T); }

I need to use below:
void *ptr = (void *)(__force unsigned long)*_T;
return IS_ERR(ptr) ? NULL : (ptr ?: (void *)1);

return PTR_ERR_OR_ZERO((void *)(__force unsigned long)*_T);

to address the report from Sashiko:
[Severity: Low]
Does DEFINE_CLASS_IS_NULLABLE_COND_GUARD() break when used with a
const-qualified or address-space-qualified pointer class?

For a const pointer class (such as const struct cred *), returning
(*_T ?: (void *)1) as void * discards the const qualifier and triggers
-Wdiscarded-qualifiers, which fails builds under CONFIG_WERROR=y.

For address-space-qualified pointers (such as __iomem or __percpu),
passing *_T directly to IS_ERR(), PTR_ERR_OR_ZERO(), and the return
statement triggers sparse warnings or GCC named-address-space errors.

Converting *_T through (void *)(__force unsigned long)*_T, matching
__DEFINE_GUARD_LOCK_PTR() directly above, would handle both cases.


Regards
Peng

>+
> #define DEFINE_GUARD(_name, _type, _lock, _unlock) \
> 	static __always_inline __nonnull_args(1) _type class_##_name##_constructor(_type _T); \
> 	DEFINE_CLASS(_name, _type, _unlock, ({ _lock; _T; }), _type _T); \
>
>-- 
>2.51.0
>
>
