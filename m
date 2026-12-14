Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262549;
	b=kJQ5czQkgxvKD/8WIyJ8YdnSAnTG0pMol3NpzUyJGqZaPNTENmG6ux7NCu7wPAp5kFoD
	 iC7ElIHCeaFQleKK4y4KQGx1Y5FoRTYwnBj3q3QuPCYzbt999okjdNQNgnfOQSxG0Ny5Y
	 yKA/DVvKKnXf8JObtTS3l8ypRmiHCmp+OdNcS+3ApGJeDTWZpM4AwPiXHxPN+rFfZDYU6
	 B6S/RQoUIHn1bWAHapvAfX7KcyFngS48VeEVLXuuyTxUgiu/cpzxcG2bJ7xis/XqEXdX1
	 G92NArS52XCuxChWeDIIUfn0Mk6TBp8+kuYmrbKUk52V9PigjvetFw0Md7HWtk3cTDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262549;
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
	bh=q6UdDJZHgl38QTe13QRnvlGJVb0Bl8DnK1g1F90JwxQ=;
	b=aBSPULsL27fzGzF3srVwEikN1ANQX3qMs9iAWm9lad7nfkBCzA2WpoQJ1+a9jNZb5Ku4
	 g6BC4YJA1LZMTv68JsJ9slhDHlnaqU0QZvopr0pEgMbv8mTVkpMDnHXz39y1jcBQp3b2p
	 Sd5EWVFvECnX6ffc0vcQOsi9r/LItP1cYYi03fHbhvXafqEpdWszxpTOyW1Evs2FXVpGk
	 SPhviw+NWQNvj3b0jU4bzrdO4l8O6nwtTsvLTxapJweilSWM5GCTC6KGYRi2J9DkYFH8a
	 CZpUteZBN8CvPGmbYJY49Ca5AjSW7CxdjEs0eVeXNDv9scSxUElYZOOWEYR4L+MwKvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vibCQJpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.55
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010055.outbound.protection.outlook.com [52.101.69.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426EB606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vibCQJpa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZZnr/CnPTmoalxXzO+XOlTW7LERgLA3rt5gxtrjN3EkSWpSGEAyhUYiPO5tdCgm935O8ZF7eqhmp+5ouJU3g7TtkoOCc2E10rbuqGStGwJP3n3x2bsSoDQWDhxzG51M06yGtbYhRVFapw/rSc7r+dlGAuHmuulML8R+m4baK8PWN7PYNJHEiyVur4jQSM8SyXqRoBBJck2v7NBoxnUUJNCN0SwVGw33N5oRvrGVKra/yqOx8hP9lZNL0WPf/GM9nhOh/1BtJqw+x95iaeySQm1A6ueFFQWwwhcKZnk8IMgvlMpzwlAnyHfsN1UE/ixTmmzD2WoqKnuQ97EQoXe/orA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q6UdDJZHgl38QTe13QRnvlGJVb0Bl8DnK1g1F90JwxQ=;
 b=otGwFCyjryF7+r0ikJnmIiQgK61sZSW5B2Iosm8tzdp/LMswOUndIUEVcMoobSS+tSVOVesRh3eGNIk28JMooq2IB6nHGIzOSo33knCIwZunWSm+BhONFmppRuL+IilowXYUv432S1qu51jx1ERVY1vlzh9oZ/82f3xEHBegyUal3WOT2nIqJx5vzRo2pY3+4m+QV0Kv6H11/ZPNd7u0oRdOoKsL/HOES5WXeiHizBYQ2GTlfu2GZPFlM/SXWNznSRcUo0yXpOeahUXpWV/6hkUe7aHtR855LrVF3b0tKQ462YDfGtOdxzaIIoq02QS23Esc+qz7pQYan+UnsFq8kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q6UdDJZHgl38QTe13QRnvlGJVb0Bl8DnK1g1F90JwxQ=;
 b=vibCQJpawBxgus/3a0DNxJraWI9aKfi/RCbjvX/4z8UAEJTMADflVk9snSAi841pUlaETZ9MmvnKXZG5CqtODvQmX5tBZxnnfeQ0O4OQGMXGE0BlwCgoHJObPvyoE/v5bUSZMaC7tZA3XQc6aftVqWX6V4NpXb1YJWDVD6dDEB0tIzbip+dQTDCEUJEvdjKSZ1wpw4oms/P6LCkj3OP1yjt/0yB0HznyaXXariKzQ4dsLgXHgwXIkXQVmovwszXI6KvF/BXxKFmLpMEwF0VUhgOBAis2YTgsN1n0n8YFZ2fNDuRzIaFBF//ATwCGr2d5AhsERlFf7i+VVJLSrOIEow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB10364.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:35:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:35:40 +0000
Date: Mon, 14 Dec 2026 09:35:30 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 06/10] clk: imx: imx6q: Share identical clock parent
 tables
Message-ID: <ayAMwvVyrfwC6jvF@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-6-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-6-847cca65b083@nxp.com>
X-ClientProxiedBy: PH8P220CA0024.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB10364:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2568938f-e62a-40fe-905e-e28b578faa64
request-id: 486d25ee-3c17-495a-7516-08df59f7e837
X-MS-Office365-Filtering-Correlation-Id: 486d25ee-3c17-495a-7516-08df59f7e837
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|19092799006|22082099003|18002099003|10067099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	HCU9o1VnB+XttaIZ3c4hi6V2EwdbsHq135yOtcbfSXwDfG2TSQLKYkFHtQ53r9c4MBxTREwzj207LdbqBFKSHxov2RS+J8azpwS4ylVlY3tZwwb3B6vChMFqQmHaeR9ZEfO5VsSMO35hSer2JjbU8EjiO0dM8ZwKwAe+f+KVHNiKTfdOasXAplCV+v6o8YDGvGZrN17MZxCx9q1ZbLXM1X5XfH3V3BT3A9JMtPVCOmTctfCheiXodEHmWpJi3fKmqnkxQQkwFQSc+iLw68pJ9p14N1tex5n78tvaF0e2f4KwMdP15PqsoxhIQ7z9x91ptn18kza0gba84+7CxZSxFexYESCzbjhM91QvQe2u4ys6EvPazz2SYk3qesxhU/ElyNYDqx80yXdIbXnc0fWgfSkDGH7p48TQ5sR6o8Psew4jMQwnkrSI7hoCbhMNu4qUKdGAwZkBCuENjqPvLNIPKBykklZ82C1VE7Vj/oXZ8napt0AGueLbdTRMmp+4/YdMWh7gI3CR0psAtXTaEmppIKwrU7UktfLzQl7BnAnKjJTDrI/Jvtw7H/pUrUYZ8t4XJ64I/Os+h4xKOSeYEBrB+KOgvdmtJxd6PW6AYKv3DEqo8ac8WeH/ZTta3eeWEOMCM3ncxQayRYKgJn+s57Gb/GNTOdIjOFjsZF5eZHRt7PA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UHHp+O/dR/xAF2/t6QcobuQAaTQlPoQ/MOtCAPQoaTep62YAWHdFK/1S4/3R?=
 =?us-ascii?Q?iQW8jZtpcN9M7XAYqqjEVhxsksPb6uIS2aCfYubJv+Sxupw4BDMM9PSbcDv1?=
 =?us-ascii?Q?EcW7fEeXFXWI+AM0Hch93GeJsA3vkJC0e/bUS2Pzh3Eqh/NnS8fH83orF1mm?=
 =?us-ascii?Q?HQwpre3uobrjyirP/6Sx9X+XMmUTn2tv6VS0otV1AQ31Rn8o5gwQT7Msbk7+?=
 =?us-ascii?Q?NTF/ClERcpM1L6NXdaXzuv3lhxDRXCBvq7DBR1gRZV2bx501jEVprkTaAfcg?=
 =?us-ascii?Q?WmsOngiTGfqVE6CLWPg0AV/UqZQjkf1C8hH7d0Uquy6c2OvmgLkDAbG6avAq?=
 =?us-ascii?Q?uKYavMv4Rec1CQdD8BcVrrHBOBf7LAPvEmXgb+XGjGthDzbU1KEQs6Mn674E?=
 =?us-ascii?Q?jRRNY3xTNd7yUaYH7bkpm4jml+l03rvx8172nP+CavWs6m78hGZ8uXh+swx0?=
 =?us-ascii?Q?4TkK9eRPus6S2lT+nWbzx6KXYBK6i185nsclAt4JwdQ6/z6H8q4DBF/Ypu2G?=
 =?us-ascii?Q?oFg8sr8HT4bXVmy675v0mISbbzUvEeERH4/ykqbjZ64GJVrszcgvpCzG22l0?=
 =?us-ascii?Q?d1gBQGAfsLkgAsA9E0iN3Jr0KdpjWCDuQQGNBxh1yKJXKUgGQFEBktLrwJo/?=
 =?us-ascii?Q?8aoff//1hPvt90VIrdaWlnyTuxJXdfFdpQgCDSEiAoNE0hioRQls6tQgjKss?=
 =?us-ascii?Q?TXqgyboIKN0cST1WrK7SilKrFEq7UY4s96VWrOyoIR08+upe4DY5lfpMKO4C?=
 =?us-ascii?Q?U3J65exJ5cA4AP1ZOlOXzptZyysP9s/ScSfcZYTt/3XxAnRgo/5+3J+jYbag?=
 =?us-ascii?Q?3uYavVriqMIem8df658lMJxSyOjkK/SsGx/ApEPk2UFLJLWH0wQesqRf2Wti?=
 =?us-ascii?Q?HeVLQumgdJN5xOcq3/qsLZS66wZDK3SLLruktyb8MP9zrQn0i+zXMxGUi2KZ?=
 =?us-ascii?Q?LIXnrUC58oQYgLShXmGyBsVH2QlsX6CfIb0hUPlAulafjnkZnKPhMYbYw6Kp?=
 =?us-ascii?Q?EhgMRgeLcM2LCtNSAsGgAvEYZ9Pidadefzx0eh9w/gYobUshbiicuf21aPAZ?=
 =?us-ascii?Q?DYanGygl3I0y3hT3R0WeJpv5o13woBN/qabkgtQ/IygXBvR7NU48cl6vuwTR?=
 =?us-ascii?Q?oDv6YblWKakvpt7hdgqp0QaosWM2u0VqFzbqQY1UqGMaT9AO2DLOt+a8eCmj?=
 =?us-ascii?Q?M8ZV34ApaO1VOreIfb7sVRpQIy+r14rVgZVVKfroSCCJUMk6F8dWzPp2H32R?=
 =?us-ascii?Q?I47KEuNRUqxFfER0XqNUWzjp4G7y+0Cp6e6iJlRJmXkU90cmuDvP45dQrWYZ?=
 =?us-ascii?Q?tNQvUju0kFJC5E4z1Qt1zVskBKClUqBC/6LjbmdMinogptrY3oEpCz84/xCB?=
 =?us-ascii?Q?bip91POjrBMyUF5X/l6BvmAqaSvKYYwQFLyTdngTjHIhjrvg5mGeOpga26Ao?=
 =?us-ascii?Q?WmrBNJeQD2d1EUSiMe3mRbMZtbN9BNwYVUh1ydo/Jn/54QJVkx0OlAaJwuUZ?=
 =?us-ascii?Q?OWoh420p0hvRUzqHaLeJ3HD4NMt5KaBXekH/VGAdRDjHyMjJGtzST0bqgg2b?=
 =?us-ascii?Q?oRBeY8DzX5gn3h7DqD545iIZJMUaWlLOLNgIWDXN0K3zMuHkVHDw7zBtE9iQ?=
 =?us-ascii?Q?sRoDjmnp1uICPvySu4SEaRuRTXit3usW0oeOwR8P9cQTwEzwwUge0NtKrkK6?=
 =?us-ascii?Q?/k/gkeN+S05DxuN4/DiTAJfAuIBphUcXQteVYScsFd17o4dVhBaN7tn3OPyv?=
 =?us-ascii?Q?ReQa+YLqexNfBk7JrEOJRvtmDSebLTRmIcOGxOMxKE31KowY4MYy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 486d25ee-3c17-495a-7516-08df59f7e837
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:35:39.9978
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JeF02COs0LGNTy6FB06NR91EjSipIiTR4SbC4XuzZzwCYS21xu8s/ODld0q+SJm6Er9bJAhgRApkC0XgsMDyCHOsUfLAJx8pkWLOZgkBv1tXVM5XLVJLk9BAZBJgobe8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10364

On Mon, Dec 14, 2026 at 09:41:24PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Preserve mux indices and clock registration arguments while
> removing 4 redundant tables (40 bytes on 32-bit ARM).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx6q.c | 27 +++++++++++++--------------
>  1 file changed, 13 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx6q.c b/drivers/clk/imx/clk-imx6q.c
> index 35e6b59c01db..722dc2d1ceb6 100644
> --- a/drivers/clk/imx/clk-imx6q.c
> +++ b/drivers/clk/imx/clk-imx6q.c
> @@ -30,12 +30,13 @@ static const char *periph_sels[]	= { "periph_pre", "periph_clk2", };
>  static const char *periph2_sels[]	= { "periph2_pre", "periph2_clk2", };
>  static const char *axi_sels[]		= { "periph", "pll2_pfd2_396m", "periph", "pll3_pfd1_540m", };
>  static const char *audio_sels[]	= { "pll4_audio_div", "pll3_pfd2_508m", "pll3_pfd3_454m", "pll3_usb_otg", };
> -static const char *gpu_axi_sels[]	= { "axi", "ahb", };
> -static const char *pre_axi_sels[]	= { "axi", "ahb", };
> +static const char * const axi_ahb_sels[] = { "axi", "ahb", };
>  static const char *gpu2d_core_sels[]	= { "axi", "pll3_usb_otg", "pll2_pfd0_352m", "pll2_pfd2_396m", };
> -static const char *gpu2d_core_sels_2[]	= { "mmdc_ch0_axi", "pll3_usb_otg", "pll2_pfd1_594m", "pll3_pfd0_720m",};
> +static const char * const gpu2d_core_3d_shader_sels[] = {
> +	"mmdc_ch0_axi", "pll3_usb_otg", "pll2_pfd1_594m",
> +	"pll3_pfd0_720m",
> +};
>  static const char *gpu3d_core_sels[]	= { "mmdc_ch0_axi", "pll3_usb_otg", "pll2_pfd1_594m", "pll2_pfd2_396m", };
> -static const char *gpu3d_shader_sels[] = { "mmdc_ch0_axi", "pll3_usb_otg", "pll2_pfd1_594m", "pll3_pfd0_720m", };
>  static const char *ipu_sels[]		= { "mmdc_ch0_axi", "pll2_pfd2_396m", "pll3_120m", "pll3_pfd1_540m", };
>  static const char *ldb_di_sels[]	= { "pll5_video_div", "pll2_pfd0_352m", "pll2_pfd2_396m", "mmdc_ch1_axi", "pll3_usb_otg", };
>  static const char *ipu_di_pre_sels[]	= { "mmdc_ch0_axi", "pll3_usb_otg", "pll5_video_div", "pll2_pfd0_352m", "pll2_pfd2_396m", "pll3_pfd1_540m", };
> @@ -48,14 +49,12 @@ static const char *ipu1_di1_sels_2[]	= { "ipu1_di1_pre", "dummy", "dummy", "ldb_
>  static const char *ipu2_di0_sels_2[]	= { "ipu2_di0_pre", "dummy", "dummy", "ldb_di0_podf", "ldb_di1_podf", };
>  static const char *ipu2_di1_sels_2[]	= { "ipu2_di1_pre", "dummy", "dummy", "ldb_di0_podf", "ldb_di1_podf", };
>  static const char *hsi_tx_sels[]	= { "pll3_120m", "pll2_pfd2_396m", };
> -static const char *pcie_axi_sels[]	= { "axi", "ahb", };
>  static const char *ssi_sels[]		= { "pll3_pfd2_508m", "pll3_pfd3_454m", "pll4_audio_div", };
>  static const char *usdhc_sels[]	= { "pll2_pfd2_396m", "pll2_pfd0_352m", };
>  static const char *enfc_sels[]	= { "pll2_pfd0_352m", "pll2_bus", "pll3_usb_otg", "pll2_pfd2_396m", };
>  static const char *enfc_sels_2[] = {"pll2_pfd0_352m", "pll2_bus", "pll3_usb_otg", "pll2_pfd2_396m", "pll3_pfd3_454m", "dummy", };
>  static const char *eim_sels[]		= { "pll2_pfd2_396m", "pll3_usb_otg", "axi", "pll2_pfd0_352m", };
>  static const char *eim_slow_sels[]      = { "axi", "pll3_usb_otg", "pll2_pfd2_396m", "pll2_pfd0_352m", };
> -static const char *vdo_axi_sels[]	= { "axi", "ahb", };
>  static const char *vpu_axi_sels[]	= { "axi", "pll2_pfd2_396m", "pll2_pfd0_352m", };
>  static const char *uart_sels[] = { "pll3_80m", "osc", };
>  static const char *ipg_per_sels[] = { "ipg", "osc", };
> @@ -628,15 +627,15 @@ static void __init imx6q_clocks_init(struct device_node *ccm_node)
>  	hws[IMX6QDL_CLK_ASRC_SEL]         = imx_clk_hw_mux("asrc_sel",         base + 0x30, 7,  2, audio_sels,        ARRAY_SIZE(audio_sels));
>  	hws[IMX6QDL_CLK_SPDIF_SEL]        = imx_clk_hw_mux("spdif_sel",        base + 0x30, 20, 2, audio_sels,        ARRAY_SIZE(audio_sels));
>  	if (clk_on_imx6q()) {
> -		hws[IMX6QDL_CLK_GPU2D_AXI]        = imx_clk_hw_mux("gpu2d_axi",        base + 0x18, 0,  1, gpu_axi_sels,      ARRAY_SIZE(gpu_axi_sels));
> -		hws[IMX6QDL_CLK_GPU3D_AXI]        = imx_clk_hw_mux("gpu3d_axi",        base + 0x18, 1,  1, gpu_axi_sels,      ARRAY_SIZE(gpu_axi_sels));
> +		hws[IMX6QDL_CLK_GPU2D_AXI]        = imx_clk_hw_mux("gpu2d_axi",        base + 0x18, 0,  1, axi_ahb_sels,      ARRAY_SIZE(axi_ahb_sels));
> +		hws[IMX6QDL_CLK_GPU3D_AXI]        = imx_clk_hw_mux("gpu3d_axi",        base + 0x18, 1,  1, axi_ahb_sels,      ARRAY_SIZE(axi_ahb_sels));
>  	}
>  	if (clk_on_imx6qp()) {
>  		hws[IMX6QDL_CLK_CAN_SEL]   = imx_clk_hw_mux("can_sel",	base + 0x20, 8,  2, can_sels, ARRAY_SIZE(can_sels));
>  		hws[IMX6QDL_CLK_ECSPI_SEL] = imx_clk_hw_mux("ecspi_sel",	base + 0x38, 18, 1, ecspi_sels,  ARRAY_SIZE(ecspi_sels));
>  		hws[IMX6QDL_CLK_IPG_PER_SEL] = imx_clk_hw_mux("ipg_per_sel", base + 0x1c, 6, 1, ipg_per_sels, ARRAY_SIZE(ipg_per_sels));
>  		hws[IMX6QDL_CLK_UART_SEL] = imx_clk_hw_mux("uart_sel", base + 0x24, 6, 1, uart_sels, ARRAY_SIZE(uart_sels));
> -		hws[IMX6QDL_CLK_GPU2D_CORE_SEL] = imx_clk_hw_mux("gpu2d_core_sel", base + 0x18, 16, 2, gpu2d_core_sels_2, ARRAY_SIZE(gpu2d_core_sels_2));
> +		hws[IMX6QDL_CLK_GPU2D_CORE_SEL] = imx_clk_hw_mux("gpu2d_core_sel", base + 0x18, 16, 2, gpu2d_core_3d_shader_sels, ARRAY_SIZE(gpu2d_core_3d_shader_sels));
>  	} else if (clk_on_imx6dl()) {
>  		hws[IMX6QDL_CLK_MLB_SEL] = imx_clk_hw_mux("mlb_sel",   base + 0x18, 16, 2, gpu2d_core_sels,   ARRAY_SIZE(gpu2d_core_sels));
>  	} else {
> @@ -644,9 +643,9 @@ static void __init imx6q_clocks_init(struct device_node *ccm_node)
>  	}
>  	hws[IMX6QDL_CLK_GPU3D_CORE_SEL]   = imx_clk_hw_mux("gpu3d_core_sel",   base + 0x18, 4,  2, gpu3d_core_sels,   ARRAY_SIZE(gpu3d_core_sels));
>  	if (clk_on_imx6dl())
> -		hws[IMX6QDL_CLK_GPU2D_CORE_SEL] = imx_clk_hw_mux("gpu2d_core_sel", base + 0x18, 8,  2, gpu3d_shader_sels, ARRAY_SIZE(gpu3d_shader_sels));
> +		hws[IMX6QDL_CLK_GPU2D_CORE_SEL] = imx_clk_hw_mux("gpu2d_core_sel", base + 0x18, 8,  2, gpu2d_core_3d_shader_sels, ARRAY_SIZE(gpu2d_core_3d_shader_sels));
>  	else
> -		hws[IMX6QDL_CLK_GPU3D_SHADER_SEL] = imx_clk_hw_mux("gpu3d_shader_sel", base + 0x18, 8,  2, gpu3d_shader_sels, ARRAY_SIZE(gpu3d_shader_sels));
> +		hws[IMX6QDL_CLK_GPU3D_SHADER_SEL] = imx_clk_hw_mux("gpu3d_shader_sel", base + 0x18, 8,  2, gpu2d_core_3d_shader_sels, ARRAY_SIZE(gpu2d_core_3d_shader_sels));
>  	hws[IMX6QDL_CLK_IPU1_SEL]         = imx_clk_hw_mux("ipu1_sel",         base + 0x3c, 9,  2, ipu_sels,          ARRAY_SIZE(ipu_sels));
>  	hws[IMX6QDL_CLK_IPU2_SEL]         = imx_clk_hw_mux("ipu2_sel",         base + 0x3c, 14, 2, ipu_sels,          ARRAY_SIZE(ipu_sels));
>
> @@ -674,7 +673,7 @@ static void __init imx6q_clocks_init(struct device_node *ccm_node)
>  	hws[IMX6QDL_CLK_IPU2_DI0_PRE_SEL] = imx_clk_hw_mux_flags("ipu2_di0_pre_sel", base + 0x38, 6,  3, ipu_di_pre_sels,   ARRAY_SIZE(ipu_di_pre_sels), CLK_SET_RATE_PARENT);
>  	hws[IMX6QDL_CLK_IPU2_DI1_PRE_SEL] = imx_clk_hw_mux_flags("ipu2_di1_pre_sel", base + 0x38, 15, 3, ipu_di_pre_sels,   ARRAY_SIZE(ipu_di_pre_sels), CLK_SET_RATE_PARENT);
>  	hws[IMX6QDL_CLK_HSI_TX_SEL]       = imx_clk_hw_mux("hsi_tx_sel",       base + 0x30, 28, 1, hsi_tx_sels,       ARRAY_SIZE(hsi_tx_sels));
> -	hws[IMX6QDL_CLK_PCIE_AXI_SEL]     = imx_clk_hw_mux("pcie_axi_sel",     base + 0x18, 10, 1, pcie_axi_sels,     ARRAY_SIZE(pcie_axi_sels));
> +	hws[IMX6QDL_CLK_PCIE_AXI_SEL]     = imx_clk_hw_mux("pcie_axi_sel",     base + 0x18, 10, 1, axi_ahb_sels,     ARRAY_SIZE(axi_ahb_sels));
>
>  	if (clk_on_imx6qp()) {
>  		hws[IMX6QDL_CLK_IPU1_DI0_SEL]     = imx_clk_hw_mux_flags("ipu1_di0_sel",     base + 0x34, 0,  3, ipu1_di0_sels_2,     ARRAY_SIZE(ipu1_di0_sels_2), CLK_SET_RATE_PARENT);
> @@ -691,7 +690,7 @@ static void __init imx6q_clocks_init(struct device_node *ccm_node)
>  		hws[IMX6QDL_CLK_ENFC_SEL]         = imx_clk_hw_mux("enfc_sel",         base + 0x2c, 15, 3, enfc_sels_2,         ARRAY_SIZE(enfc_sels_2));
>  		hws[IMX6QDL_CLK_EIM_SEL]          = imx_clk_hw_mux("eim_sel",      base + 0x1c, 27, 2, eim_sels,        ARRAY_SIZE(eim_sels));
>  		hws[IMX6QDL_CLK_EIM_SLOW_SEL]     = imx_clk_hw_mux("eim_slow_sel", base + 0x1c, 29, 2, eim_slow_sels,   ARRAY_SIZE(eim_slow_sels));
> -		hws[IMX6QDL_CLK_PRE_AXI]	  = imx_clk_hw_mux("pre_axi",	base + 0x18, 1,  1, pre_axi_sels,    ARRAY_SIZE(pre_axi_sels));
> +		hws[IMX6QDL_CLK_PRE_AXI]	  = imx_clk_hw_mux("pre_axi",	base + 0x18, 1,  1, axi_ahb_sels,    ARRAY_SIZE(axi_ahb_sels));
>  	} else {
>  		hws[IMX6QDL_CLK_IPU1_DI0_SEL]     = imx_clk_hw_mux_flags("ipu1_di0_sel",     base + 0x34, 0,  3, ipu1_di0_sels,     ARRAY_SIZE(ipu1_di0_sels), CLK_SET_RATE_PARENT);
>  		hws[IMX6QDL_CLK_IPU1_DI1_SEL]     = imx_clk_hw_mux_flags("ipu1_di1_sel",     base + 0x34, 9,  3, ipu1_di1_sels,     ARRAY_SIZE(ipu1_di1_sels), CLK_SET_RATE_PARENT);
> @@ -709,7 +708,7 @@ static void __init imx6q_clocks_init(struct device_node *ccm_node)
>  		hws[IMX6QDL_CLK_EIM_SLOW_SEL]     = imx_clk_hw_fixup_mux("eim_slow_sel", base + 0x1c, 29, 2, eim_slow_sels,   ARRAY_SIZE(eim_slow_sels), imx_cscmr1_fixup);
>  	}
>
> -	hws[IMX6QDL_CLK_VDO_AXI_SEL]      = imx_clk_hw_mux("vdo_axi_sel",      base + 0x18, 11, 1, vdo_axi_sels,      ARRAY_SIZE(vdo_axi_sels));
> +	hws[IMX6QDL_CLK_VDO_AXI_SEL]      = imx_clk_hw_mux("vdo_axi_sel",      base + 0x18, 11, 1, axi_ahb_sels,      ARRAY_SIZE(axi_ahb_sels));
>  	hws[IMX6QDL_CLK_VPU_AXI_SEL]      = imx_clk_hw_mux("vpu_axi_sel",      base + 0x18, 14, 2, vpu_axi_sels,      ARRAY_SIZE(vpu_axi_sels));
>  	hws[IMX6QDL_CLK_CKO1_SEL]         = imx_clk_hw_mux("cko1_sel",         base + 0x60, 0,  4, cko1_sels,         ARRAY_SIZE(cko1_sels));
>  	hws[IMX6QDL_CLK_CKO2_SEL]         = imx_clk_hw_mux("cko2_sel",         base + 0x60, 16, 5, cko2_sels,         ARRAY_SIZE(cko2_sels));
>
> --
> 2.56.0
>
>
