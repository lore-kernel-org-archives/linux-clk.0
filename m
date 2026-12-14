Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263325;
	b=B9Y/hdoeBOmzhMhlPjR8fhUrQP53qdqYZjtuP97Gma/RzCD9/g8KqG4aMDkhX5zlwvvm
	 6gX5Auk+lUo+fF/s7VIVeaMO+yIKJzf9yTHMfacDXiMnpyq53nA4xkvOQVulI7ZFfEWv6
	 IrF0peznOgiOpLNsy9lMlqkkRM6N0K0Uhlo5dU6arZz/1pg94hTPXJz8Lm6yk0Lh/7kOB
	 aI6dlIj9TkI82YNKGSHU4A8e713KVx6Slpp52RQCxtLQMupCNuaeusK00HIAyRABva9bf
	 9iBYEo43IHu/99Rr98qPSkUaP9/8C5Bg6CmEjnlxgRqhiohdQrPkv3FsDrzE/y9e4mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263325;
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
	bh=+Vkz/QZ4SY5/zWrQO5BJCIpbqLVzfxXEp/ZZV2mVKRg=;
	b=DNI5pERMtM3OD6ugXkTT4o7kqXx10DrAtO3ORBbD4wohVg/NgVs8J/2Az3j93wDVAmMg
	 ylB+tRpVaBCYOcwGcHI1d4VgaW7Efsr6+p34K2xo97hDFfU7pWVh/tYxlrIddb1+a5dUj
	 /pAFKjcznKmrISOTrHbibRtzpxbCYbJoryjYweg2fG1BZtyHwzoav7t24eQHnoAdKpGan
	 eHJqadr5bIzjFRS2AFAtEEui6Q+9kgFolb1dvryLZeaYFNQ1XKGFcWwZOgmhDQqsszkZ/
	 HDrJ/22t86GqkHoPPLybvaY+CmsUyFaymK0SBTMMeFZwGp5vtnlBl7+/TkNVtTEwzqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cE0kVnVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.19
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013019.outbound.protection.outlook.com [52.101.72.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA23606A331
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA23606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cE0kVnVJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nrx5mwV4bXAlGuMcwTsEV4rp2QJlWlw7V4EH4/RsYA7WOe1aGF8G9nFUkpZWPOY2uQRq7Cf5xhuWGMx1OeWOXM7iWLWGQnHWh0fh8/1x81Url8+a+oFOSf6NxaVjOMXbDyxCyjGgilQ+RDkjyrhEpY9duJGHjEH2WNfVvM2coe8RkzU1zS8gSGU1eUTLmXH/0UDg2hH0Rj2f/WsL19Rdb1rLEG8262s6LdMDpYurS/mlemaSFGZ+XkP06GLBb30h/4bNJcDMyRzFirCAuPAHX1tOqTTYwPxIQZCQz7gjtinPoCbsM5bWk4ISgfxHn249jWni3vbdo/HPb5FHMQlMFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Vkz/QZ4SY5/zWrQO5BJCIpbqLVzfxXEp/ZZV2mVKRg=;
 b=nRCvKOd1KKrt2ehKnZFasNvlturlMDx0QAm57bOLKcNNYEXE4UpX/aYSjv1DG0qGhEgnZvj6CJuLJIH0WvLMy2DBHGSwU8h+5C7bxkPo0Qrg00FqLYpdrdMlQ2YowiB6tDKkpACdRFXu6iIUT380nOBB+JkqAWMXkMcY5kC/T44wAIAfEZqoadOvezbJHSKUubpQP3niFqh74BSLcodOPzmE9vURVc1cTGhfWofMhVGlamXCnI9w3/nTnWYN0IVVr1SMgSQ1axZGCLZZrtuTre2jXq8isSin8PnNHpVmptq79DVDDuQNpvpmIP01Qt30c9jcr3kePNSS0lQjtrrqoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Vkz/QZ4SY5/zWrQO5BJCIpbqLVzfxXEp/ZZV2mVKRg=;
 b=cE0kVnVJ9o3uUKgsPau+ysuBf6yn0pGiGqsFlyLf5g/4h2z6C/cq0/u/tf8wPFBzC+hi80vTqrbBD2TkDtnsS4QVWNhUZZcVfPuku5nOz+38bPlVLTMA953rYqBwoU9AXuet028/Bw5Jol5HG+OPMA3HUC9SIoasQ18q8MhAlzUOjoXFy+/J9NcM7tzVCFfL87g40L8QG7e14AAfbvtF+Zl9GQtujpKQ5mHV5/Pep3Vfx1VO6wJ9EK7d1C5hRwQ0KKzNqQ7XSDVbNYa0RXkvI5cJlSPfCVmN9mQRy29JQqCjcaBQdrQ9oAKyAF3eAue75Fl46mhsfrjxk8kfaynNww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9752.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:48:06 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:48:03 +0000
Date: Mon, 14 Dec 2026 09:47:56 -0600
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
Subject: Re: [PATCH 10/10] clk: imx: imx7d: Remove SPDIF clk
Message-ID: <ayAPrKh86oAqEsQl@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-10-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-10-847cca65b083@nxp.com>
X-ClientProxiedBy: CPH2EPF00000141.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::61c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9752:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5c378871-8f13-4f04-b9d3-67ee41b75e14
request-id: 52236f1c-ffe8-47dd-68db-08df59f9a35f
X-MS-Office365-Filtering-Correlation-Id: 52236f1c-ffe8-47dd-68db-08df59f9a35f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|22082099003|18002099003|261021123027099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JfSN4EIrFCrc23t6hMRxzjagPTvyVwxHkJhEvjpnhn9f9cBZrWViGFFAAFGO+sp5SJP5QtT8pRUuu5Cyh4U/5hPMkfJIVwu9pd9Raya4aQD/FxPfn7mwN9xqgpniTws8R8nBQSHFeZv7rRqlofYfk2u1lgf7ACMkUmfnJS9L2PHBhd2KPMmF/raerGvZikwAIRAFvr+WQUCPukh0weW+d0s9JNsQweVHKUG0HjWLi97sp7gX3VS08O480lCEe/yOa2sZIUrhi4r5kxR7iDy7pgUcN8g2xGnB3hLbwG1DJEqQMIjY90v4U/f2tRp0uoIstFUmM2MDRgMqXTA1Q0A2a6xD3+4aqvEgI41OgaCpOhXwefvNq2o6DV05JAx0cArIkjz2s7A1YQonSp6F2lRjoix9abdLrXOTvfUw6jTpl9LLUtmv/09LfhIMRbXkbV/r/loKFDybJvgeD4TbWHxVdPjSQM/7pMpzebt+4EZ/Q4BP6KvmSAz+2ouIeMrbEGlXKu1rmOmpKQY7ft05IGbbdQj0+hqqkcklZZ0AbMDrURRrMIzrKbHNy1/kGkIQbLqRTnlJEnYK0JyjcWSUM4pEYPE+b4Wf7xICnkfkbBYE3ctoHCkLyAsbhuGYtWwl/eORNlYt5w+cOMe7RN4SFeR7GgfY1EiWHaXJFhROByzXw1k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dlMLbUFLqxXXbfysTo0NbRHAw0Zdg/c5H7tA5BBleYD9eB91d0qNgUxX42vr?=
 =?us-ascii?Q?LCf4NalPjmvnTmBHGmRonMAeAapMgQtVAouPoA9UGAXr7Wxsajhnoghorwfp?=
 =?us-ascii?Q?cItOKgNutbI3Ff5DPkLz59zpVm9a6ODG7dnyG8Fy0Lv00nXAff7uFD6tOOf0?=
 =?us-ascii?Q?5WY66A80aCado+ZZual0Kh4JbGcEAtIOwYWXO2BGmon4CAlF5UjBlftb4thu?=
 =?us-ascii?Q?DIJ7UADObbYgOBeXBBgq1rKrUkjfG25vpjbtxBFPQuKDCeCcD/kZO/4M0eLF?=
 =?us-ascii?Q?ekR5E5GAqMAK1rSAXtyUtPsZsYc8en6mopzCzCSCpLOjjdSoECTmw3B+QtG5?=
 =?us-ascii?Q?TZiYtYbwE8NbMR0I7BG6S3+mRc65o3ksqVxrH/97a3vxMubAjgqpl6jOE4YP?=
 =?us-ascii?Q?nrUtqrS06b5vB1+ddH9FrJe9S0uUsBj92k9iniT7w+/g9GXCuNKMw5JVWN1n?=
 =?us-ascii?Q?y9VRKaZ0413SE5scBQlUi85FCDBmOsUI7PIik/muk9Ypm840vDYLiyvyf702?=
 =?us-ascii?Q?E31OmeZta1iRmhnKOvnqZrIocPLkSdRMeklHJeVgOlHBcz8A45AKTaIuuejj?=
 =?us-ascii?Q?PqW1KozIzFXShtfImws1PoouSxV9C8FaiiNUYUt/74g3za/NLY9KZY0Sfxdw?=
 =?us-ascii?Q?8Wa9NGPfjXQEzfah9ObwfGN12PsQW0eWxLCoCtYgCtAuHMKadlMpgeSf6sVC?=
 =?us-ascii?Q?K3BrA3TYthMHUPiNsS7c3njyvMtnr9fcDJYu3FAz2cex3CzcMkuMkXPeSXxe?=
 =?us-ascii?Q?LkzUd7Wzm6s+6THy9GNt6gxA1QS3NuDTVl8JDzV2fzX5jKMbcDPD/HSl2/fC?=
 =?us-ascii?Q?QeHX2dGddDDXWaAZIMXcgW+YpcPdF1s5GKB3LyvHcjQ4MjmAOdGWblaTBg4O?=
 =?us-ascii?Q?Uyu8CGHJkqgCB3l0Bc0NtmT674XlspOTtivpfQibeYL/HdqhDpDa0uUIn895?=
 =?us-ascii?Q?7VbnCvyfJK/Pzgs4CiSQritoGuJ0AppIPt9IG9e54hiL10ranuegPD2XAkD+?=
 =?us-ascii?Q?Ai56wOMobv0+2lCKZ1AuptUXSlCThdm3H0bIQZMBKYZJQd24Gdz1XI3gK1CS?=
 =?us-ascii?Q?onn6J1wlvv7CTQwExOl6tljFL+PjvuadtL4QfLFgSRt/n0CsZGyUEEf/4/ei?=
 =?us-ascii?Q?Qm94H7VWx/g0GqI3tnfIXOmcFYgXdfAgAMZCCI5+5ebHMXkV5192EicKyfrP?=
 =?us-ascii?Q?F4hR9BwbHzijZ44zSNHWUlcr6PxGAMfm1ZN8OnKSkxywISpksR3XVeA0aBrV?=
 =?us-ascii?Q?ekzhNh89MhGb9LzFXh/XQEDNnr0G9IZG9oA/y7+dTMrH6xhbT0Rowz6QLMnz?=
 =?us-ascii?Q?n9YeGR8jgi4gr/z0eC78VQEhW15ezSmEAQ+LsyB9NgHe452tcKyMC6oezl9w?=
 =?us-ascii?Q?tyJZGMnBxzQoy3OuTXNZjje+V8L9AvONg/qgtdccsD4vZZaAdsOYVfigE5qd?=
 =?us-ascii?Q?nUuIzOBurjA+Bv0//bCsSovw0NhR6wZAa+QnljBvY0CfOZZTEJLczXKermC5?=
 =?us-ascii?Q?k12PaFbs6SsloZmJTWI3JKmJMoQGM9EOWVCyTyoqdXRzFLV41Il2ni08EfQQ?=
 =?us-ascii?Q?CCfsZZmPTOGFBzB4tkujlNPhWesSHEk+j20PZ+YP90Gp7qx+Z9zkvB+KVhrO?=
 =?us-ascii?Q?UhGyqlF7xEx0DsP1M4pow0Ss/u4SM+hTTSSSc8AAQ/ggoSYSgJt/NRsCdFri?=
 =?us-ascii?Q?i5PgnEP5s4uhIza+dKz3XuYGBgYpCFr4NwZsDXkp87mmL+ZC6+6Cm+/xvTP/?=
 =?us-ascii?Q?j7eoAg/64OkT0Yrmxo+yNoPJx8bFuOIronftsvBr2+x8avH+tm2q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52236f1c-ffe8-47dd-68db-08df59f9a35f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:48:03.4916
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Af9V4+53/vm8VQFEsSO/05FiDr6ehpdFt8AMUD2ASual1A5VYTUM4SkkbofGcm9eGxNApE6dpxB+kAsm6OTvJ4Z5+oDCdcoDSChqfGwrWi/5Du5We1ZMWpotyxnDbK94
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9752

On Mon, Dec 14, 2026 at 09:41:28PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Per the i.MX7D Reference Manual, address offset 0xa680 is reserved and
> there is no SPDIF clock. There are no users of these clocks, so remove
> them, including the now-unused parent table.
>
> The IMX7D_SPDIF_* binding IDs are kept to preserve the DT ABI.
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx7d.c | 9 ---------
>  1 file changed, 9 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx7d.c b/drivers/clk/imx/clk-imx7d.c
> index 7bccf13d76a1..637156582bb0 100644
> --- a/drivers/clk/imx/clk-imx7d.c
> +++ b/drivers/clk/imx/clk-imx7d.c
> @@ -134,10 +134,6 @@ static const char *sai3_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
>  	"pll_audio_post_div", "pll_dram_533m_clk", "pll_video_post_div",
>  	"pll_sys_pfd4_clk", "pll_enet_125m_clk", "ext_clk_3", };
>
> -static const char *spdif_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
> -	"pll_audio_post_div", "pll_dram_533m_clk", "pll_video_post_div",
> -	"pll_sys_pfd4_clk", "pll_enet_125m_clk", "ext_3_clk", };
> -
>  static const char * const enet_ref_sel[] = {
>  	"osc", "pll_enet_125m_clk", "pll_enet_50m_clk",
>  	"pll_enet_25m_clk", "pll_sys_main_120m_clk", "pll_audio_post_div",
> @@ -436,7 +432,6 @@ static void __init imx7d_clocks_init(struct device_node *ccm_node)
>  	hws[IMX7D_SAI1_ROOT_SRC] = imx_clk_hw_mux2_flags("sai1_src", base + 0xa500, 24, 3, sai1_2_sel, ARRAY_SIZE(sai1_2_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_SAI2_ROOT_SRC] = imx_clk_hw_mux2_flags("sai2_src", base + 0xa580, 24, 3, sai1_2_sel, ARRAY_SIZE(sai1_2_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_SAI3_ROOT_SRC] = imx_clk_hw_mux2_flags("sai3_src", base + 0xa600, 24, 3, sai3_sel, ARRAY_SIZE(sai3_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_SPDIF_ROOT_SRC] = imx_clk_hw_mux2_flags("spdif_src", base + 0xa680, 24, 3, spdif_sel, ARRAY_SIZE(spdif_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_ENET1_REF_ROOT_SRC] = imx_clk_hw_mux2_flags("enet1_ref_src", base + 0xa700, 24, 3, enet_ref_sel, ARRAY_SIZE(enet_ref_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_ENET1_TIME_ROOT_SRC] = imx_clk_hw_mux2_flags("enet1_time_src", base + 0xa780, 24, 3, enet_time_sel, ARRAY_SIZE(enet_time_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_ENET2_REF_ROOT_SRC] = imx_clk_hw_mux2_flags("enet2_ref_src", base + 0xa800, 24, 3, enet_ref_sel, ARRAY_SIZE(enet_ref_sel), CLK_SET_PARENT_GATE);
> @@ -507,7 +502,6 @@ static void __init imx7d_clocks_init(struct device_node *ccm_node)
>  	hws[IMX7D_SAI1_ROOT_CG] = imx_clk_hw_gate3("sai1_cg", "sai1_src", base + 0xa500, 28);
>  	hws[IMX7D_SAI2_ROOT_CG] = imx_clk_hw_gate3("sai2_cg", "sai2_src", base + 0xa580, 28);
>  	hws[IMX7D_SAI3_ROOT_CG] = imx_clk_hw_gate3("sai3_cg", "sai3_src", base + 0xa600, 28);
> -	hws[IMX7D_SPDIF_ROOT_CG] = imx_clk_hw_gate3("spdif_cg", "spdif_src", base + 0xa680, 28);
>  	hws[IMX7D_ENET1_REF_ROOT_CG] = imx_clk_hw_gate3("enet1_ref_cg", "enet1_ref_src", base + 0xa700, 28);
>  	hws[IMX7D_ENET1_TIME_ROOT_CG] = imx_clk_hw_gate3("enet1_time_cg", "enet1_time_src", base + 0xa780, 28);
>  	hws[IMX7D_ENET2_REF_ROOT_CG] = imx_clk_hw_gate3("enet2_ref_cg", "enet2_ref_src", base + 0xa800, 28);
> @@ -574,7 +568,6 @@ static void __init imx7d_clocks_init(struct device_node *ccm_node)
>  	hws[IMX7D_SAI1_ROOT_PRE_DIV] = imx_clk_hw_divider2("sai1_pre_div", "sai1_cg", base + 0xa500, 16, 3);
>  	hws[IMX7D_SAI2_ROOT_PRE_DIV] = imx_clk_hw_divider2("sai2_pre_div", "sai2_cg", base + 0xa580, 16, 3);
>  	hws[IMX7D_SAI3_ROOT_PRE_DIV] = imx_clk_hw_divider2("sai3_pre_div", "sai3_cg", base + 0xa600, 16, 3);
> -	hws[IMX7D_SPDIF_ROOT_PRE_DIV] = imx_clk_hw_divider2("spdif_pre_div", "spdif_cg", base + 0xa680, 16, 3);
>  	hws[IMX7D_ENET1_REF_ROOT_PRE_DIV] = imx_clk_hw_divider2("enet1_ref_pre_div", "enet1_ref_cg", base + 0xa700, 16, 3);
>  	hws[IMX7D_ENET1_TIME_ROOT_PRE_DIV] = imx_clk_hw_divider2("enet1_time_pre_div", "enet1_time_cg", base + 0xa780, 16, 3);
>  	hws[IMX7D_ENET2_REF_ROOT_PRE_DIV] = imx_clk_hw_divider2("enet2_ref_pre_div", "enet2_ref_cg", base + 0xa800, 16, 3);
> @@ -645,7 +638,6 @@ static void __init imx7d_clocks_init(struct device_node *ccm_node)
>  	hws[IMX7D_SAI1_ROOT_DIV] = imx_clk_hw_divider2("sai1_post_div", "sai1_pre_div", base + 0xa500, 0, 6);
>  	hws[IMX7D_SAI2_ROOT_DIV] = imx_clk_hw_divider2("sai2_post_div", "sai2_pre_div", base + 0xa580, 0, 6);
>  	hws[IMX7D_SAI3_ROOT_DIV] = imx_clk_hw_divider2("sai3_post_div", "sai3_pre_div", base + 0xa600, 0, 6);
> -	hws[IMX7D_SPDIF_ROOT_DIV] = imx_clk_hw_divider2("spdif_post_div", "spdif_pre_div", base + 0xa680, 0, 6);
>  	hws[IMX7D_ENET1_REF_ROOT_DIV] = imx_clk_hw_divider2("enet1_ref_post_div", "enet1_ref_pre_div", base + 0xa700, 0, 6);
>  	hws[IMX7D_ENET1_TIME_ROOT_DIV] = imx_clk_hw_divider2("enet1_time_post_div", "enet1_time_pre_div", base + 0xa780, 0, 6);
>  	hws[IMX7D_ENET2_REF_ROOT_DIV] = imx_clk_hw_divider2("enet2_ref_post_div", "enet2_ref_pre_div", base + 0xa800, 0, 6);
> @@ -728,7 +720,6 @@ static void __init imx7d_clocks_init(struct device_node *ccm_node)
>  	hws[IMX7D_SAI2_IPG_CLK]  = imx_clk_hw_gate2_shared2("sai2_ipg_clk",  "ipg_root_clk",  base + 0x48d0, 0, &share_count_sai2);
>  	hws[IMX7D_SAI3_ROOT_CLK] = imx_clk_hw_gate2_shared2("sai3_root_clk", "sai3_post_div", base + 0x48e0, 0, &share_count_sai3);
>  	hws[IMX7D_SAI3_IPG_CLK]  = imx_clk_hw_gate2_shared2("sai3_ipg_clk",  "ipg_root_clk",  base + 0x48e0, 0, &share_count_sai3);
> -	hws[IMX7D_SPDIF_ROOT_CLK] = imx_clk_hw_gate4("spdif_root_clk", "spdif_post_div", base + 0x44d0, 0);
>  	hws[IMX7D_EIM_ROOT_CLK] = imx_clk_hw_gate4("eim_root_clk", "eim_post_div", base + 0x4160, 0);
>  	hws[IMX7D_NAND_RAWNAND_CLK] = imx_clk_hw_gate2_shared2("nand_rawnand_clk", "nand_root_clk", base + 0x4140, 0, &share_count_nand);
>  	hws[IMX7D_NAND_USDHC_BUS_RAWNAND_CLK] = imx_clk_hw_gate2_shared2("nand_usdhc_rawnand_clk", "nand_usdhc_root_clk", base + 0x4140, 0, &share_count_nand);
>
> --
> 2.56.0
>
>
