Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262016;
	b=s4RY5jV6MitAX752Qi0zcAf2OfR5Su7NTm4F0mbBpfUZ0lXBB6D+IuZSI1zb9FJFLczA
	 F99wtoOpXLC7l3xoYrrmMxxQKpnOEQMxhBn9xKrupslJ3Wcn1iFlWNtFZZJwZwa+U7wF2
	 3WwqegWrG9FXvv1ROvD5u5nJQ36hJEQFmGSfe0ua6JAdy+KEK0/6XKfmKgccEYsOgaGdO
	 viXuxfjHeyqRu5rqssSXr9RrG0EIstI5raIWwwt1kgAe2rLBS/T2I1uul1atqgtAKtGRb
	 7Yz5897ePE5sCDluXundoEHRkDS2s7pW2sa6gg5cjMZBHa3SHGxNwNJOq6aB4/OHqgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262016;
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
	bh=kpLWJ/ZX6yJVlVN7B4Aulq1DTXhms507upTDp7pKeMo=;
	b=t4aEL4IeYGlml/mPtrkEteA6wvl/qG7qEBn/XJeyXZaT21NUubE9RgNaO2So7Xo8T+gT
	 61y5l/B62HCI6G8MRHbS/hmN7RFn4Eol9zD0jvsKHpeAwVegyPCmiMTPEDSvMXunBS6nw
	 Xwav1M7Q6/JOWrlNDcf4IHdPAGrT1YhqXK+MGebh4wAzz1oSmIC4fkbbq2vaZ9ZNLgYjz
	 SJZVBJwt4rsMHIM5bIkMSG+gPJFmb9RXF7yAJFz482ohOzz4JntihUt1kAdNyTdcmHBvL
	 YCkLi2hmVeex4Fx09ZgeOAj+P7/vta8Su0kAZLhceokhT6grFFPQxTOpXXBShI55aHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YdgqFFA2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.61
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013061.outbound.protection.outlook.com [40.107.162.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E6A606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YdgqFFA2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DtgOmWkrrRhP+H7RVU+KqOfgRdNPu+zcW8zHVRcttlCA2mHVovz7PqM3ndpoAnxrO9NVJeCcc5aiqNow2VwmgGUBP9FaR8KmMROJC6ECZAWXNnDRF/ALky2+qo5AIVit8NHizRXCOKNWzm3qNCnHem/MsBMXrERkxLQGTyPHccCzL7cm7RUX+wbiH1mdlOTmvWG8XjapNlFpa+UeF8mBAD4+huhouvK3e2J3OY7PAse33sOBg7K5PNxCTwXkdhpwiSMiDpjNBEaezJzwj4GwGdSXY7IOCi1nm0qDmXdk2Diw5vYJOkD+mFdYU9e9EZnO+1hXghl4vmX6q62FN0LcEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kpLWJ/ZX6yJVlVN7B4Aulq1DTXhms507upTDp7pKeMo=;
 b=cuLJam61fB+QEQfP828A3BFyyBH+7Qkzex8IcXhIrky7/npfhBX6fDwwOybbjSerTvf5mbRuERKUM7IpkpsfyBM1RSOagWyz35Vs/F3j3RBmukf9jjAmuoEGlHnelzQoKbJOGg20EdDL4thp1H9hojggLYnKGxXhq7qXLRYrSqaqq3P+omZhKfvOuzfcaVlYzjdum1v/A0xsYxteRhEdFAPDQXcDTl2/g3Ru4LnyEIIkbpK1TYfPBFKCD0mObJtQLKJqwSAumF+ZRMdOhXXpgun9FOnFX6v8Z4LJTf4dxaIdcwk+m7TdmPj3jLIzXPnja/w1Xm7ogf7aaiWKMwskrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kpLWJ/ZX6yJVlVN7B4Aulq1DTXhms507upTDp7pKeMo=;
 b=YdgqFFA24bWoFtNrwliETmeY3IeXpZauhSCd6featfUuUSB2+1JZu7D1pyNJpcEfiNbHI2awkL+kO1wrwBIcuQrWpX5PNzBVqF40QYJbsyD8NP46FUX5AZ7sYZKR5820EtFI1BSPfL1EHAPi88koHaYyrxw42WRy81hZiFTd/J0b74pPKSgM6V7jTocjDpqDSggC+refAcum+hC44ZiEEBbcIptDGLlLTrCwvWUKQINqRX6MEIk4Beim9ulvyJgJmXgVxlgA9AyRzv4PytFm/HJn5NxD32MDGgYGbVCHCdZS+WfJ2jkHPBifhoekIbkJcg9DoKdYd4iK4PhHHQ/BVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8994.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:26:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:26:46 +0000
Date: Mon, 14 Dec 2026 09:26:37 -0600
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
Subject: Re: [PATCH 02/10] clk: imx: imx8mq: Share identical clock parent
 tables
Message-ID: <ayAKrRvN41UUZFWu@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-2-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-2-847cca65b083@nxp.com>
X-ClientProxiedBy: PH5P222CA0011.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:34b::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8994:EE_
X-MS-PublicTrafficType: Email
client-request-id: 779c43ed-45a2-4dcd-9491-ee502785885d
request-id: 2306dfb1-d110-47dc-8b8c-08df59f6aa12
X-MS-Office365-Filtering-Correlation-Id: 2306dfb1-d110-47dc-8b8c-08df59f6aa12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|7416014|376014|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261009220027099003|261009221727099003|261009221227099003|261009223327099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	S2Gf7sCrwMJsmGFcQzMjHltBcyUI+DwE+7PN9ip2jP8GE9aiprN3TekhoWHsFMVbLTmZym2Q6MAHR87G30QAMHh5OAYmLJGRzn2PG///A5rNZtYyKdPlq7pjr22vsjKlMO1W4pj5l0gMeKf/2mJeO2+ns2sEnED6DUgvdw1A0pBMcH8GnOrbbxK4hCAmu9KVw9jfJGbe+z0XQDk7I1iluM9S2epjrV6ZhBl1t9OalI1dgmzPg2GWKgSBbHnSuvhN3ZClLMs8M76YL2eA8IUoy7AQFW5gu1jC9G9J4Xh38CZqONRncYfd2tOZB15enBbmwJEn19r31BNsdwwMceMLV2e4586UQ9FHlkty9/4FnzrkOKauofrdER4FjgadMdP5fg++GG27F60NbcjkMP0ZW34OL4NDJ6KY7lqnl5o+XuM5Yj2imyKoXrImU9FekJ8PkuUylZ2RvJlax/ZqLFqj0ITaEvt9Q3uwj5LsjMUYL1d2dOrVz68PUTKZcW8J1LczLy34++HL2SzLO/lbvk3VPWOlse0Y+Xai2lCh/azT2ehyrnB/JxZetqPNwAtL7YO3kYmUfyGC7MLuDR9F47XiF8gb8xmz+piYEWdyjr63UxJzDsT8YWoyo/J+2tLlP7AhcHcXuhyBVFTMKIw0ON3LKoYLlND6UDZndxBI/WPdsYc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?npEjJbyHFaFh0ct7X3fBpV6zkP3KZkiWEWtbrRr7959nf1p8meMpgwKjeMAq?=
 =?us-ascii?Q?Gc6o1wHEkZh+aCIFrDREmIOzT9TojPbcxJ6XLfdDVU3BKiStkNbMSt4jAdZX?=
 =?us-ascii?Q?gyV0C0zzaRlBQmqB/qR+zAkUbCfD8Kf+9pfuOhwsqNtsev0kqvdYfeLJAzZy?=
 =?us-ascii?Q?PgZtui4ma4csATZoJAtV10ffl4PqqYgnO4zOhiUkjAYE26Ia9RlDCapbJWmd?=
 =?us-ascii?Q?B/uo49YDAy8LEGlaiZ+R+Djlm5bUYIQTclv5PwT+VbupHSP4bPTVf/ZmMsB1?=
 =?us-ascii?Q?Bs28TJWa4mbOnPsisb0oQPS5J7LO9q2LVihWTGgVkYL0BFi/VLzJ1UAZ+9mF?=
 =?us-ascii?Q?nvZOXelRgmphk0wSMNu0gZ/X4dG+qD/I0iydicM5b/T+Cu9AVmbXrIHMMbp5?=
 =?us-ascii?Q?JazUySqOPzWTUfZBeLiER+XJAtfs3Pp9OwOZfkRm3Jlb1gHr3dFHtPnItIL3?=
 =?us-ascii?Q?ZMbCcT+aE2t3bu13Vzr0r3XMhi4imsHVcVsJi7yqTFai/RNjrQLwfOc5yfme?=
 =?us-ascii?Q?IJzeFK/3h+0LAzLJ2VzRA5lbbJ0GMmXVa6LhrsUE6kvndU+VN9dvxDsPBHXf?=
 =?us-ascii?Q?ctHw1eEOpQ9s1DKl/UbwLxaCLRwiW2itWledoQadwy6+WJvh8DsyGtNxIfwG?=
 =?us-ascii?Q?JV6ozbKK/oc9XGW2XyEZO3biY0kCOhjcbp066jTDkZK0sTrqmxDm25g8ZeRG?=
 =?us-ascii?Q?SyQxi+fUneg4VZFgsVSC8Yv6cYbxPkYuvpmHaX8HBaG+Zji3gx3QxsroyVnx?=
 =?us-ascii?Q?buL89D6YppgNKpjeMCS1xMkTahUOQOin/LFhVnCM4RFhOmHpduENqOTO9CKK?=
 =?us-ascii?Q?rBbPPtJriVf5AWZLw8OAI/Sgw5LwyRLr+2b1X9gb2E66sYu1bPViyYs0STWH?=
 =?us-ascii?Q?6j1YHLgJBCOTdpFRn+Y0n8hO5A8zGKO5yNlyb8ohMCCsmyurfWnoYtHccQzv?=
 =?us-ascii?Q?JhLnocThhI5Y8RhEXJo0Eo4Gz5U+2BsivrSlRcUAX+8FVKxR+2zGnt3sfLRy?=
 =?us-ascii?Q?qR5WHT9ZbY/mFxZRjvFb05FY+SikT/CV2AfqXkmGxS6Y1MKyrYnPHuvMPlLc?=
 =?us-ascii?Q?J7NX3KZ5AVAHyqszIuvBxqElAJ+ZnhPEc6DjtKmGrTWnH1rbyZEh5KFG0KWx?=
 =?us-ascii?Q?VBYsjmK6WWMmNTEjuU2nsuKVeY1si5L8wRuFEqi/UjSMRgD9w0CIo9dewo4m?=
 =?us-ascii?Q?/vLMWyDkyObwjHKp7nIhCd2UtfDFpKmkzdqsxiLzKAxkxtxID/6d5avD6iR+?=
 =?us-ascii?Q?wqGgmW/VY5/dUlRTAVKkFW7HOG4S7nkREeJfror3vucAMuVGiG4CnE6tZFGL?=
 =?us-ascii?Q?FFqGaUXTUMIvivlmzSVGE3VJMk7mGzI+4ZvBWUYY5iD1iZJIOwMquJHC1k9c?=
 =?us-ascii?Q?6qPKiQX4i6BTqOiPAv4wK/hBNcY3cluQfXVf+Jd8IigPl77rLIqSSm+5nCZA?=
 =?us-ascii?Q?MY2Fbh1Bxm/4Fujij46EKEYPXvaGSGEiLqIVcalPusCYr+Mkic1eMt0lJkrV?=
 =?us-ascii?Q?IOC/WWmqaVqZeDjM7aCcVanVyNAaO1/MIC6ekVESixb/es48GWSWpCI785fQ?=
 =?us-ascii?Q?DILnXFhWMRwrbSFSD7rILClIZP2GmcVPB/+IQCp5Rg0gkhknX3kBinPGrtsh?=
 =?us-ascii?Q?4CXbiH32R3bDowyZmROJqJKfSGwOjd1kp0HAqhESuLo/xeQUDH3OB5tEKqWj?=
 =?us-ascii?Q?s2xOuinoSIpHTdSIcVILX7NeH09mNZg8pzZwSpV9fVx0ZCq4TI0T18miq8+v?=
 =?us-ascii?Q?P5bIIHLqH4Odrcn5rKzLgP7TmLSTkXYcbpa2T+ICgc2S7yJk9pKB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2306dfb1-d110-47dc-8b8c-08df59f6aa12
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:26:46.2452
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i08ZmBLQU68fc9Cukpfw1M+wL0bXFb1i+slD8kcd62Ab1TkpbaUfmrfe8pw50bUZRqsUj2Oj73Zn0EtoUn2b6EmxK41nFjwRXP72A80DVz+gE2Zdj544gDoaJnvLxIb9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8994

On Mon, Dec 14, 2026 at 09:41:20PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Keep the mux indices and clock registration arguments
> unchanged while removing 30 eight-entry tables (1920 bytes on arm64).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---
>  drivers/clk/imx/clk-imx8mq.c | 303 +++++++++++++++++++------------------------

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  1 file changed, 135 insertions(+), 168 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx8mq.c b/drivers/clk/imx/clk-imx8mq.c
> index a1f34e05ef77..9d4787458b4f 100644
> --- a/drivers/clk/imx/clk-imx8mq.c
> +++ b/drivers/clk/imx/clk-imx8mq.c
> @@ -49,11 +49,10 @@ static const char * const imx8mq_arm_m4_sels[] = {"osc_25m", "sys2_pll_200m", "s
>  static const char * const imx8mq_vpu_sels[] = {"osc_25m", "arm_pll_out", "sys2_pll_500m", "sys2_pll_1000m",
>  					"sys1_pll_800m", "sys1_pll_400m", "audio_pll1_out", "vpu_pll_out", };
>
> -static const char * const imx8mq_gpu_core_sels[] = {"osc_25m", "gpu_pll_out", "sys1_pll_800m", "sys3_pll_out",
> -					     "sys2_pll_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mq_gpu_shader_sels[] = {"osc_25m", "gpu_pll_out", "sys1_pll_800m", "sys3_pll_out",
> -					       "sys2_pll_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> +static const char * const imx8mq_gpu_core_shader_sels[] = {
> +	"osc_25m", "gpu_pll_out", "sys1_pll_800m", "sys3_pll_out",
> +	"sys2_pll_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out",
> +};
>
>  static const char * const imx8mq_main_axi_sels[] = {"osc_25m", "sys2_pll_333m", "sys1_pll_800m", "sys2_pll_250m",
>  					     "sys2_pll_1000m", "audio_pll1_out", "video_pll1_out", "sys1_pll_100m",};
> @@ -77,11 +76,10 @@ static const char * const imx8mq_disp_rtrm_sels[] = {"osc_25m", "sys1_pll_800m",
>  static const char * const imx8mq_usb_bus_sels[] = {"osc_25m", "sys2_pll_500m", "sys1_pll_800m", "sys2_pll_100m",
>  					    "sys2_pll_200m", "clk_ext2", "clk_ext4", "audio_pll2_out", };
>
> -static const char * const imx8mq_gpu_axi_sels[] = {"osc_25m", "sys1_pll_800m", "gpu_pll_out", "sys3_pll_out", "sys2_pll_1000m",
> -					    "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mq_gpu_ahb_sels[] = {"osc_25m", "sys1_pll_800m", "gpu_pll_out", "sys3_pll_out", "sys2_pll_1000m",
> -					    "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> +static const char * const imx8mq_gpu_bus_sels[] = {
> +	"osc_25m", "sys1_pll_800m", "gpu_pll_out", "sys3_pll_out",
> +	"sys2_pll_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out",
> +};
>
>  static const char * const imx8mq_noc_sels[] = {"osc_25m", "sys1_pll_800m", "sys3_pll_out", "sys2_pll_1000m", "sys2_pll_500m",
>  					"audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> @@ -95,51 +93,61 @@ static const char * const imx8mq_ahb_sels[] = {"osc_25m", "sys1_pll_133m", "sys1
>  static const char * const imx8mq_audio_ahb_sels[] = {"osc_25m", "sys2_pll_500m", "sys1_pll_800m", "sys2_pll_1000m",
>  						  "sys2_pll_166m", "sys3_pll_out", "audio_pll1_out", "video_pll1_out", };
>
> -static const char * const imx8mq_dsi_ahb_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_80m", "sys1_pll_800m",
> -						"sys2_pll_1000m", "sys3_pll_out", "clk_ext3", "audio_pll2_out"};
> +static const char * const imx8mq_dsi_ahb_csi_esc_sels[] = {
> +	"osc_25m", "sys2_pll_100m", "sys1_pll_80m", "sys1_pll_800m",
> +	"sys2_pll_1000m", "sys3_pll_out", "clk_ext3", "audio_pll2_out",
> +};
>
>  static const char * const imx8mq_dram_alt_sels[] = {"osc_25m", "sys1_pll_800m", "sys1_pll_100m", "sys2_pll_500m",
>  						"sys2_pll_250m", "sys1_pll_400m", "audio_pll1_out", "sys1_pll_266m", };
>
> -static const char * const imx8mq_dram_apb_sels[] = {"osc_25m", "sys2_pll_200m", "sys1_pll_40m", "sys1_pll_160m",
> -						"sys1_pll_800m", "sys3_pll_out", "sys2_pll_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mq_vpu_g1_sels[] = {"osc_25m", "vpu_pll_out", "sys1_pll_800m", "sys2_pll_1000m", "sys1_pll_100m", "sys2_pll_125m", "sys3_pll_out", "audio_pll1_out", };
> -
> -static const char * const imx8mq_vpu_g2_sels[] = {"osc_25m", "vpu_pll_out", "sys1_pll_800m", "sys2_pll_1000m", "sys1_pll_100m", "sys2_pll_125m", "sys3_pll_out", "audio_pll1_out", };
> +static const char * const imx8mq_dram_apb_ecspi_sels[] = {
> +	"osc_25m", "sys2_pll_200m", "sys1_pll_40m", "sys1_pll_160m",
> +	"sys1_pll_800m", "sys3_pll_out", "sys2_pll_250m", "audio_pll2_out",
> +};
>
> -static const char * const imx8mq_disp_dtrc_sels[] = {"osc_25m", "vpu_pll_out", "sys1_pll_800m", "sys2_pll_1000m", "sys1_pll_160m", "sys2_pll_100m", "sys3_pll_out", "audio_pll2_out", };
> +static const char * const imx8mq_vpu_g1_g2_sels[] = {
> +	"osc_25m", "vpu_pll_out", "sys1_pll_800m", "sys2_pll_1000m",
> +	"sys1_pll_100m", "sys2_pll_125m", "sys3_pll_out", "audio_pll1_out",
> +};
>
> -static const char * const imx8mq_disp_dc8000_sels[] = {"osc_25m", "vpu_pll_out", "sys1_pll_800m", "sys2_pll_1000m", "sys1_pll_160m", "sys2_pll_100m", "sys3_pll_out", "audio_pll2_out", };
> +static const char * const imx8mq_disp_dtrc_dc8000_sels[] = {
> +	"osc_25m", "vpu_pll_out", "sys1_pll_800m", "sys2_pll_1000m",
> +	"sys1_pll_160m", "sys2_pll_100m", "sys3_pll_out", "audio_pll2_out",
> +};
>
> -static const char * const imx8mq_pcie1_ctrl_sels[] = {"osc_25m", "sys2_pll_250m", "sys2_pll_200m", "sys1_pll_266m",
> -					       "sys1_pll_800m", "sys2_pll_500m", "sys2_pll_333m", "sys3_pll_out", };
> +static const char * const imx8mq_pcie_ctrl_sels[] = {
> +	"osc_25m", "sys2_pll_250m", "sys2_pll_200m", "sys1_pll_266m",
> +	"sys1_pll_800m", "sys2_pll_500m", "sys2_pll_333m", "sys3_pll_out",
> +};
>
>  static const char * const imx8mq_pcie1_phy_sels[] = {"osc_25m", "sys2_pll_100m", "sys2_pll_500m", "clk_ext1", "clk_ext2",
>  					      "clk_ext3", "clk_ext4", };
>
> -static const char * const imx8mq_pcie1_aux_sels[] = {"osc_25m", "sys2_pll_200m", "sys2_pll_50m", "sys3_pll_out",
> -					      "sys2_pll_100m", "sys1_pll_80m", "sys1_pll_160m", "sys1_pll_200m", };
> -
> -static const char * const imx8mq_dc_pixel_sels[] = {"osc_25m", "video_pll1_out", "audio_pll2_out", "audio_pll1_out", "sys1_pll_800m", "sys2_pll_1000m", "sys3_pll_out", "clk_ext4", };
> -
> -static const char * const imx8mq_lcdif_pixel_sels[] = {"osc_25m", "video_pll1_out", "audio_pll2_out", "audio_pll1_out", "sys1_pll_800m", "sys2_pll_1000m", "sys3_pll_out", "clk_ext4", };
> -
> -static const char * const imx8mq_sai1_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext1", "clk_ext2", };
> -
> -static const char * const imx8mq_sai2_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext2", "clk_ext3", };
> -
> -static const char * const imx8mq_sai3_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext3", "clk_ext4", };
> -
> -static const char * const imx8mq_sai4_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext1", "clk_ext2", };
> +static const char * const imx8mq_pcie_aux_sels[] = {
> +	"osc_25m", "sys2_pll_200m", "sys2_pll_50m", "sys3_pll_out",
> +	"sys2_pll_100m", "sys1_pll_80m", "sys1_pll_160m", "sys1_pll_200m",
> +};
>
> -static const char * const imx8mq_sai5_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext2", "clk_ext3", };
> +static const char * const imx8mq_disp_pixel_sels[] = {
> +	"osc_25m", "video_pll1_out", "audio_pll2_out", "audio_pll1_out",
> +	"sys1_pll_800m", "sys2_pll_1000m", "sys3_pll_out", "clk_ext4",
> +};
>
> -static const char * const imx8mq_sai6_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext3", "clk_ext4", };
> +static const char * const imx8mq_sai1_4_sels[] = {
> +	"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys1_pll_133m", "osc_27m", "clk_ext1", "clk_ext2",
> +};
>
> -static const char * const imx8mq_spdif1_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext2", "clk_ext3", };
> +static const char * const imx8mq_sai2_5_spdif1_sels[] = {
> +	"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys1_pll_133m", "osc_27m", "clk_ext2", "clk_ext3",
> +};
>
> -static const char * const imx8mq_spdif2_sels[] = {"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out", "sys1_pll_133m", "osc_27m", "clk_ext3", "clk_ext4", };
> +static const char * const imx8mq_sai3_6_spdif2_sels[] = {
> +	"osc_25m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys1_pll_133m", "osc_27m", "clk_ext3", "clk_ext4",
> +};
>
>  static const char * const imx8mq_enet_ref_sels[] = {"osc_25m", "sys2_pll_125m", "sys2_pll_500m", "sys2_pll_100m",
>  					     "sys1_pll_160m", "audio_pll1_out", "video_pll1_out", "clk_ext4", };
> @@ -156,62 +164,43 @@ static const char * const imx8mq_nand_sels[] = {"osc_25m", "sys2_pll_500m", "aud
>  static const char * const imx8mq_qspi_sels[] = {"osc_25m", "sys1_pll_400m", "sys1_pll_800m", "sys2_pll_500m",
>  					 "audio_pll2_out", "sys1_pll_266m", "sys3_pll_out", "sys1_pll_100m", };
>
> -static const char * const imx8mq_usdhc1_sels[] = {"osc_25m", "sys1_pll_400m", "sys1_pll_800m", "sys2_pll_500m",
> -					 "sys3_pll_out", "sys1_pll_266m", "audio_pll2_out", "sys1_pll_100m", };
> -
> -static const char * const imx8mq_usdhc2_sels[] = {"osc_25m", "sys1_pll_400m", "sys1_pll_800m", "sys2_pll_500m",
> -					 "sys3_pll_out", "sys1_pll_266m", "audio_pll2_out", "sys1_pll_100m", };
> -
> -static const char * const imx8mq_i2c1_sels[] = {"osc_25m", "sys1_pll_160m", "sys2_pll_50m", "sys3_pll_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys1_pll_133m", };
> -
> -static const char * const imx8mq_i2c2_sels[] = {"osc_25m", "sys1_pll_160m", "sys2_pll_50m", "sys3_pll_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys1_pll_133m", };
> -
> -static const char * const imx8mq_i2c3_sels[] = {"osc_25m", "sys1_pll_160m", "sys2_pll_50m", "sys3_pll_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys1_pll_133m", };
> -
> -static const char * const imx8mq_i2c4_sels[] = {"osc_25m", "sys1_pll_160m", "sys2_pll_50m", "sys3_pll_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys1_pll_133m", };
> -
> -static const char * const imx8mq_uart1_sels[] = {"osc_25m", "sys1_pll_80m", "sys2_pll_200m", "sys2_pll_100m",
> -					  "sys3_pll_out", "clk_ext2", "clk_ext4", "audio_pll2_out", };
> -
> -static const char * const imx8mq_uart2_sels[] = {"osc_25m", "sys1_pll_80m", "sys2_pll_200m", "sys2_pll_100m",
> -					  "sys3_pll_out", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mq_usdhc_sels[] = {
> +	"osc_25m", "sys1_pll_400m", "sys1_pll_800m", "sys2_pll_500m",
> +	"sys3_pll_out", "sys1_pll_266m", "audio_pll2_out", "sys1_pll_100m",
> +};
>
> -static const char * const imx8mq_uart3_sels[] = {"osc_25m", "sys1_pll_80m", "sys2_pll_200m", "sys2_pll_100m",
> -					  "sys3_pll_out", "clk_ext2", "clk_ext4", "audio_pll2_out", };
> +static const char * const imx8mq_i2c_sels[] = {
> +	"osc_25m", "sys1_pll_160m", "sys2_pll_50m", "sys3_pll_out",
> +	"audio_pll1_out", "video_pll1_out", "audio_pll2_out", "sys1_pll_133m",
> +};
>
> -static const char * const imx8mq_uart4_sels[] = {"osc_25m", "sys1_pll_80m", "sys2_pll_200m", "sys2_pll_100m",
> -					  "sys3_pll_out", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mq_uart1_3_sels[] = {
> +	"osc_25m", "sys1_pll_80m", "sys2_pll_200m", "sys2_pll_100m",
> +	"sys3_pll_out", "clk_ext2", "clk_ext4", "audio_pll2_out",
> +};
>
> -static const char * const imx8mq_usb_core_sels[] = {"osc_25m", "sys1_pll_100m", "sys1_pll_40m", "sys2_pll_100m",
> -					     "sys2_pll_200m", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mq_uart2_4_sels[] = {
> +	"osc_25m", "sys1_pll_80m", "sys2_pll_200m", "sys2_pll_100m",
> +	"sys3_pll_out", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
> -static const char * const imx8mq_usb_phy_sels[] = {"osc_25m", "sys1_pll_100m", "sys1_pll_40m", "sys2_pll_100m",
> -					     "sys2_pll_200m", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mq_usb_ref_sels[] = {
> +	"osc_25m", "sys1_pll_100m", "sys1_pll_40m", "sys2_pll_100m",
> +	"sys2_pll_200m", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
>  static const char * const imx8mq_gic_sels[] = {"osc_25m", "sys2_pll_200m", "sys1_pll_40m", "sys2_pll_100m",
>  					       "sys2_pll_200m", "clk_ext2", "clk_ext3", "audio_pll2_out" };
>
> -static const char * const imx8mq_ecspi1_sels[] = {"osc_25m", "sys2_pll_200m", "sys1_pll_40m", "sys1_pll_160m",
> -					   "sys1_pll_800m", "sys3_pll_out", "sys2_pll_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mq_ecspi2_sels[] = {"osc_25m", "sys2_pll_200m", "sys1_pll_40m", "sys1_pll_160m",
> -					   "sys1_pll_800m", "sys3_pll_out", "sys2_pll_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mq_pwm1_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_160m", "sys1_pll_40m",
> -					 "sys3_pll_out", "clk_ext1", "sys1_pll_80m", "video_pll1_out", };
> -
> -static const char * const imx8mq_pwm2_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_160m", "sys1_pll_40m",
> -					 "sys3_pll_out", "clk_ext1", "sys1_pll_80m", "video_pll1_out", };
> -
> -static const char * const imx8mq_pwm3_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_160m", "sys1_pll_40m",
> -					 "sys3_pll_out", "clk_ext2", "sys1_pll_80m", "video_pll1_out", };
> +static const char * const imx8mq_pwm1_2_sels[] = {
> +	"osc_25m", "sys2_pll_100m", "sys1_pll_160m", "sys1_pll_40m",
> +	"sys3_pll_out", "clk_ext1", "sys1_pll_80m", "video_pll1_out",
> +};
>
> -static const char * const imx8mq_pwm4_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_160m", "sys1_pll_40m",
> -					 "sys3_pll_out", "clk_ext2", "sys1_pll_80m", "video_pll1_out", };
> +static const char * const imx8mq_pwm3_4_sels[] = {
> +	"osc_25m", "sys2_pll_100m", "sys1_pll_160m", "sys1_pll_40m",
> +	"sys3_pll_out", "clk_ext2", "sys1_pll_80m", "video_pll1_out",
> +};
>
>  static const char * const imx8mq_gpt1_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_400m", "sys1_pll_40m",
>  					 "sys1_pll_80m", "audio_pll1_out", "clk_ext1", };
> @@ -222,8 +211,10 @@ static const char * const imx8mq_wdog_sels[] = {"osc_25m", "sys1_pll_133m", "sys
>  static const char * const imx8mq_wrclk_sels[] = {"osc_25m", "sys1_pll_40m", "vpu_pll_out", "sys3_pll_out", "sys2_pll_200m",
>  					  "sys1_pll_266m", "sys2_pll_500m", "sys1_pll_100m", };
>
> -static const char * const imx8mq_dsi_core_sels[] = {"osc_25m", "sys1_pll_266m", "sys2_pll_250m", "sys1_pll_800m",
> -					     "sys2_pll_1000m", "sys3_pll_out", "audio_pll2_out", "video_pll1_out", };
> +static const char * const imx8mq_dsi_csi_core_sels[] = {
> +	"osc_25m", "sys1_pll_266m", "sys2_pll_250m", "sys1_pll_800m",
> +	"sys2_pll_1000m", "sys3_pll_out", "audio_pll2_out", "video_pll1_out",
> +};
>
>  static const char * const imx8mq_dsi_phy_sels[] = {"osc_25m", "sys2_pll_125m", "sys2_pll_100m", "sys1_pll_800m",
>  					    "sys2_pll_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out", };
> @@ -231,38 +222,14 @@ static const char * const imx8mq_dsi_phy_sels[] = {"osc_25m", "sys2_pll_125m", "
>  static const char * const imx8mq_dsi_dbi_sels[] = {"osc_25m", "sys1_pll_266m", "sys2_pll_100m", "sys1_pll_800m",
>  					    "sys2_pll_1000m", "sys3_pll_out", "audio_pll2_out", "video_pll1_out", };
>
> -static const char * const imx8mq_dsi_esc_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_80m", "sys1_pll_800m",
> -					    "sys2_pll_1000m", "sys3_pll_out", "clk_ext3", "audio_pll2_out", };
> -
> -static const char * const imx8mq_csi1_core_sels[] = {"osc_25m", "sys1_pll_266m", "sys2_pll_250m", "sys1_pll_800m",
> -					      "sys2_pll_1000m", "sys3_pll_out", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char * const imx8mq_csi1_phy_sels[] = {"osc_25m", "sys2_pll_333m", "sys2_pll_100m", "sys1_pll_800m",
> -					     "sys2_pll_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char * const imx8mq_csi1_esc_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_80m", "sys1_pll_800m",
> -					     "sys2_pll_1000m", "sys3_pll_out", "clk_ext3", "audio_pll2_out", };
> -
> -static const char * const imx8mq_csi2_core_sels[] = {"osc_25m", "sys1_pll_266m", "sys2_pll_250m", "sys1_pll_800m",
> -					      "sys2_pll_1000m", "sys3_pll_out", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char * const imx8mq_csi2_phy_sels[] = {"osc_25m", "sys2_pll_333m", "sys2_pll_100m", "sys1_pll_800m",
> -					     "sys2_pll_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char * const imx8mq_csi2_esc_sels[] = {"osc_25m", "sys2_pll_100m", "sys1_pll_80m", "sys1_pll_800m",
> -					     "sys2_pll_1000m", "sys3_pll_out", "clk_ext3", "audio_pll2_out", };
> -
> -static const char * const imx8mq_pcie2_ctrl_sels[] = {"osc_25m", "sys2_pll_250m", "sys2_pll_200m", "sys1_pll_266m",
> -					       "sys1_pll_800m", "sys2_pll_500m", "sys2_pll_333m", "sys3_pll_out", };
> +static const char * const imx8mq_csi_phy_sels[] = {
> +	"osc_25m", "sys2_pll_333m", "sys2_pll_100m", "sys1_pll_800m",
> +	"sys2_pll_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out",
> +};
>
>  static const char * const imx8mq_pcie2_phy_sels[] = {"osc_25m", "sys2_pll_100m", "sys2_pll_500m", "clk_ext1",
>  					      "clk_ext2", "clk_ext3", "clk_ext4", "sys1_pll_400m", };
>
> -static const char * const imx8mq_pcie2_aux_sels[] = {"osc_25m", "sys2_pll_200m", "sys2_pll_50m", "sys3_pll_out",
> -					      "sys2_pll_100m", "sys1_pll_80m", "sys1_pll_160m", "sys1_pll_200m", };
> -
> -static const char * const imx8mq_ecspi3_sels[] = {"osc_25m", "sys2_pll_200m", "sys1_pll_40m", "sys1_pll_160m",
> -					   "sys1_pll_800m", "sys3_pll_out", "sys2_pll_250m", "audio_pll2_out", };
>  static const char * const imx8mq_dram_core_sels[] = {"dram_pll_out", "dram_alt_root", };
>
>  static const char * const imx8mq_clko1_sels[] = {"osc_25m", "sys1_pll_800m", "osc_27m", "sys1_pll_200m",
> @@ -408,8 +375,8 @@ static int imx8mq_clocks_probe(struct platform_device *pdev)
>
>  	hws[IMX8MQ_CLK_M4_CORE] = imx8m_clk_hw_composite_core("arm_m4_core", imx8mq_arm_m4_sels, base + 0x8080);
>  	hws[IMX8MQ_CLK_VPU_CORE] = imx8m_clk_hw_composite_core("vpu_core", imx8mq_vpu_sels, base + 0x8100);
> -	hws[IMX8MQ_CLK_GPU_CORE] = imx8m_clk_hw_composite_core("gpu_core", imx8mq_gpu_core_sels, base + 0x8180);
> -	hws[IMX8MQ_CLK_GPU_SHADER] = imx8m_clk_hw_composite("gpu_shader", imx8mq_gpu_shader_sels, base + 0x8200);
> +	hws[IMX8MQ_CLK_GPU_CORE] = imx8m_clk_hw_composite_core("gpu_core", imx8mq_gpu_core_shader_sels, base + 0x8180);
> +	hws[IMX8MQ_CLK_GPU_SHADER] = imx8m_clk_hw_composite("gpu_shader", imx8mq_gpu_core_shader_sels, base + 0x8200);
>  	/* For backwards compatibility */
>  	hws[IMX8MQ_CLK_M4_SRC] = hws[IMX8MQ_CLK_M4_CORE];
>  	hws[IMX8MQ_CLK_M4_CG] = hws[IMX8MQ_CLK_M4_CORE];
> @@ -436,8 +403,8 @@ static int imx8mq_clocks_probe(struct platform_device *pdev)
>  	hws[IMX8MQ_CLK_DISP_APB] = imx8m_clk_hw_composite_bus("disp_apb", imx8mq_disp_apb_sels, base + 0x8a80);
>  	hws[IMX8MQ_CLK_DISP_RTRM] = imx8m_clk_hw_composite_bus("disp_rtrm", imx8mq_disp_rtrm_sels, base + 0x8b00);
>  	hws[IMX8MQ_CLK_USB_BUS] = imx8m_clk_hw_composite_bus("usb_bus", imx8mq_usb_bus_sels, base + 0x8b80);
> -	hws[IMX8MQ_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mq_gpu_axi_sels, base + 0x8c00);
> -	hws[IMX8MQ_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mq_gpu_ahb_sels, base + 0x8c80);
> +	hws[IMX8MQ_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mq_gpu_bus_sels, base + 0x8c00);
> +	hws[IMX8MQ_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mq_gpu_bus_sels, base + 0x8c80);
>  	hws[IMX8MQ_CLK_NOC] = imx8m_clk_hw_composite_bus_critical("noc", imx8mq_noc_sels, base + 0x8d00);
>  	hws[IMX8MQ_CLK_NOC_APB] = imx8m_clk_hw_composite_bus_critical("noc_apb", imx8mq_noc_apb_sels, base + 0x8d80);
>
> @@ -457,71 +424,71 @@ static int imx8mq_clocks_probe(struct platform_device *pdev)
>  	 */
>  	hws[IMX8MQ_CLK_DRAM_CORE] = imx_clk_hw_mux2_flags("dram_core_clk", base + 0x9800, 24, 1, imx8mq_dram_core_sels, ARRAY_SIZE(imx8mq_dram_core_sels), CLK_IS_CRITICAL);
>  	hws[IMX8MQ_CLK_DRAM_ALT] = imx8m_clk_hw_fw_managed_composite("dram_alt", imx8mq_dram_alt_sels, base + 0xa000);
> -	hws[IMX8MQ_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mq_dram_apb_sels, base + 0xa080);
> +	hws[IMX8MQ_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mq_dram_apb_ecspi_sels, base + 0xa080);
>
>  	/* IP */
> -	hws[IMX8MQ_CLK_VPU_G1] = imx8m_clk_hw_composite("vpu_g1", imx8mq_vpu_g1_sels, base + 0xa100);
> -	hws[IMX8MQ_CLK_VPU_G2] = imx8m_clk_hw_composite("vpu_g2", imx8mq_vpu_g2_sels, base + 0xa180);
> -	hws[IMX8MQ_CLK_DISP_DTRC] = imx8m_clk_hw_composite("disp_dtrc", imx8mq_disp_dtrc_sels, base + 0xa200);
> -	hws[IMX8MQ_CLK_DISP_DC8000] = imx8m_clk_hw_composite("disp_dc8000", imx8mq_disp_dc8000_sels, base + 0xa280);
> -	hws[IMX8MQ_CLK_PCIE1_CTRL] = imx8m_clk_hw_composite("pcie1_ctrl", imx8mq_pcie1_ctrl_sels, base + 0xa300);
> +	hws[IMX8MQ_CLK_VPU_G1] = imx8m_clk_hw_composite("vpu_g1", imx8mq_vpu_g1_g2_sels, base + 0xa100);
> +	hws[IMX8MQ_CLK_VPU_G2] = imx8m_clk_hw_composite("vpu_g2", imx8mq_vpu_g1_g2_sels, base + 0xa180);
> +	hws[IMX8MQ_CLK_DISP_DTRC] = imx8m_clk_hw_composite("disp_dtrc", imx8mq_disp_dtrc_dc8000_sels, base + 0xa200);
> +	hws[IMX8MQ_CLK_DISP_DC8000] = imx8m_clk_hw_composite("disp_dc8000", imx8mq_disp_dtrc_dc8000_sels, base + 0xa280);
> +	hws[IMX8MQ_CLK_PCIE1_CTRL] = imx8m_clk_hw_composite("pcie1_ctrl", imx8mq_pcie_ctrl_sels, base + 0xa300);
>  	hws[IMX8MQ_CLK_PCIE1_PHY] = imx8m_clk_hw_composite("pcie1_phy", imx8mq_pcie1_phy_sels, base + 0xa380);
> -	hws[IMX8MQ_CLK_PCIE1_AUX] = imx8m_clk_hw_composite("pcie1_aux", imx8mq_pcie1_aux_sels, base + 0xa400);
> -	hws[IMX8MQ_CLK_DC_PIXEL] = imx8m_clk_hw_composite("dc_pixel", imx8mq_dc_pixel_sels, base + 0xa480);
> -	hws[IMX8MQ_CLK_LCDIF_PIXEL] = imx8m_clk_hw_composite("lcdif_pixel", imx8mq_lcdif_pixel_sels, base + 0xa500);
> -	hws[IMX8MQ_CLK_SAI1] = imx8m_clk_hw_composite("sai1", imx8mq_sai1_sels, base + 0xa580);
> -	hws[IMX8MQ_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mq_sai2_sels, base + 0xa600);
> -	hws[IMX8MQ_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mq_sai3_sels, base + 0xa680);
> -	hws[IMX8MQ_CLK_SAI4] = imx8m_clk_hw_composite("sai4", imx8mq_sai4_sels, base + 0xa700);
> -	hws[IMX8MQ_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mq_sai5_sels, base + 0xa780);
> -	hws[IMX8MQ_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mq_sai6_sels, base + 0xa800);
> -	hws[IMX8MQ_CLK_SPDIF1] = imx8m_clk_hw_composite("spdif1", imx8mq_spdif1_sels, base + 0xa880);
> -	hws[IMX8MQ_CLK_SPDIF2] = imx8m_clk_hw_composite("spdif2", imx8mq_spdif2_sels, base + 0xa900);
> +	hws[IMX8MQ_CLK_PCIE1_AUX] = imx8m_clk_hw_composite("pcie1_aux", imx8mq_pcie_aux_sels, base + 0xa400);
> +	hws[IMX8MQ_CLK_DC_PIXEL] = imx8m_clk_hw_composite("dc_pixel", imx8mq_disp_pixel_sels, base + 0xa480);
> +	hws[IMX8MQ_CLK_LCDIF_PIXEL] = imx8m_clk_hw_composite("lcdif_pixel", imx8mq_disp_pixel_sels, base + 0xa500);
> +	hws[IMX8MQ_CLK_SAI1] = imx8m_clk_hw_composite("sai1", imx8mq_sai1_4_sels, base + 0xa580);
> +	hws[IMX8MQ_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mq_sai2_5_spdif1_sels, base + 0xa600);
> +	hws[IMX8MQ_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mq_sai3_6_spdif2_sels, base + 0xa680);
> +	hws[IMX8MQ_CLK_SAI4] = imx8m_clk_hw_composite("sai4", imx8mq_sai1_4_sels, base + 0xa700);
> +	hws[IMX8MQ_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mq_sai2_5_spdif1_sels, base + 0xa780);
> +	hws[IMX8MQ_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mq_sai3_6_spdif2_sels, base + 0xa800);
> +	hws[IMX8MQ_CLK_SPDIF1] = imx8m_clk_hw_composite("spdif1", imx8mq_sai2_5_spdif1_sels, base + 0xa880);
> +	hws[IMX8MQ_CLK_SPDIF2] = imx8m_clk_hw_composite("spdif2", imx8mq_sai3_6_spdif2_sels, base + 0xa900);
>  	hws[IMX8MQ_CLK_ENET_REF] = imx8m_clk_hw_composite("enet_ref", imx8mq_enet_ref_sels, base + 0xa980);
>  	hws[IMX8MQ_CLK_ENET_TIMER] = imx8m_clk_hw_composite("enet_timer", imx8mq_enet_timer_sels, base + 0xaa00);
>  	hws[IMX8MQ_CLK_ENET_PHY_REF] = imx8m_clk_hw_composite("enet_phy", imx8mq_enet_phy_sels, base + 0xaa80);
>  	hws[IMX8MQ_CLK_NAND] = imx8m_clk_hw_composite("nand", imx8mq_nand_sels, base + 0xab00);
>  	hws[IMX8MQ_CLK_QSPI] = imx8m_clk_hw_composite("qspi", imx8mq_qspi_sels, base + 0xab80);
> -	hws[IMX8MQ_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mq_usdhc1_sels, base + 0xac00);
> -	hws[IMX8MQ_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mq_usdhc2_sels, base + 0xac80);
> -	hws[IMX8MQ_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mq_i2c1_sels, base + 0xad00);
> -	hws[IMX8MQ_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mq_i2c2_sels, base + 0xad80);
> -	hws[IMX8MQ_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mq_i2c3_sels, base + 0xae00);
> -	hws[IMX8MQ_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mq_i2c4_sels, base + 0xae80);
> -	hws[IMX8MQ_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mq_uart1_sels, base + 0xaf00);
> -	hws[IMX8MQ_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mq_uart2_sels, base + 0xaf80);
> -	hws[IMX8MQ_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mq_uart3_sels, base + 0xb000);
> -	hws[IMX8MQ_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mq_uart4_sels, base + 0xb080);
> -	hws[IMX8MQ_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mq_usb_core_sels, base + 0xb100);
> -	hws[IMX8MQ_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mq_usb_phy_sels, base + 0xb180);
> +	hws[IMX8MQ_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mq_usdhc_sels, base + 0xac00);
> +	hws[IMX8MQ_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mq_usdhc_sels, base + 0xac80);
> +	hws[IMX8MQ_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mq_i2c_sels, base + 0xad00);
> +	hws[IMX8MQ_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mq_i2c_sels, base + 0xad80);
> +	hws[IMX8MQ_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mq_i2c_sels, base + 0xae00);
> +	hws[IMX8MQ_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mq_i2c_sels, base + 0xae80);
> +	hws[IMX8MQ_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mq_uart1_3_sels, base + 0xaf00);
> +	hws[IMX8MQ_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mq_uart2_4_sels, base + 0xaf80);
> +	hws[IMX8MQ_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mq_uart1_3_sels, base + 0xb000);
> +	hws[IMX8MQ_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mq_uart2_4_sels, base + 0xb080);
> +	hws[IMX8MQ_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mq_usb_ref_sels, base + 0xb100);
> +	hws[IMX8MQ_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mq_usb_ref_sels, base + 0xb180);
>  	hws[IMX8MQ_CLK_GIC] = imx8m_clk_hw_composite_critical("gic", imx8mq_gic_sels, base + 0xb200);
> -	hws[IMX8MQ_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mq_ecspi1_sels, base + 0xb280);
> -	hws[IMX8MQ_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mq_ecspi2_sels, base + 0xb300);
> -	hws[IMX8MQ_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mq_pwm1_sels, base + 0xb380);
> -	hws[IMX8MQ_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mq_pwm2_sels, base + 0xb400);
> -	hws[IMX8MQ_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mq_pwm3_sels, base + 0xb480);
> -	hws[IMX8MQ_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mq_pwm4_sels, base + 0xb500);
> +	hws[IMX8MQ_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mq_dram_apb_ecspi_sels, base + 0xb280);
> +	hws[IMX8MQ_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mq_dram_apb_ecspi_sels, base + 0xb300);
> +	hws[IMX8MQ_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mq_pwm1_2_sels, base + 0xb380);
> +	hws[IMX8MQ_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mq_pwm1_2_sels, base + 0xb400);
> +	hws[IMX8MQ_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mq_pwm3_4_sels, base + 0xb480);
> +	hws[IMX8MQ_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mq_pwm3_4_sels, base + 0xb500);
>  	hws[IMX8MQ_CLK_GPT1] = imx8m_clk_hw_composite("gpt1", imx8mq_gpt1_sels, base + 0xb580);
>  	hws[IMX8MQ_CLK_WDOG] = imx8m_clk_hw_composite("wdog", imx8mq_wdog_sels, base + 0xb900);
>  	hws[IMX8MQ_CLK_WRCLK] = imx8m_clk_hw_composite("wrclk", imx8mq_wrclk_sels, base + 0xb980);
>  	hws[IMX8MQ_CLK_CLKO1] = imx8m_clk_hw_composite("clko1", imx8mq_clko1_sels, base + 0xba00);
>  	hws[IMX8MQ_CLK_CLKO2] = imx8m_clk_hw_composite("clko2", imx8mq_clko2_sels, base + 0xba80);
> -	hws[IMX8MQ_CLK_DSI_CORE] = imx8m_clk_hw_composite("dsi_core", imx8mq_dsi_core_sels, base + 0xbb00);
> +	hws[IMX8MQ_CLK_DSI_CORE] = imx8m_clk_hw_composite("dsi_core", imx8mq_dsi_csi_core_sels, base + 0xbb00);
>  	hws[IMX8MQ_CLK_DSI_PHY_REF] = imx8m_clk_hw_composite("dsi_phy_ref", imx8mq_dsi_phy_sels, base + 0xbb80);
>  	hws[IMX8MQ_CLK_DSI_DBI] = imx8m_clk_hw_composite("dsi_dbi", imx8mq_dsi_dbi_sels, base + 0xbc00);
> -	hws[IMX8MQ_CLK_DSI_ESC] = imx8m_clk_hw_composite("dsi_esc", imx8mq_dsi_esc_sels, base + 0xbc80);
> -	hws[IMX8MQ_CLK_DSI_AHB] = imx8m_clk_hw_composite("dsi_ahb", imx8mq_dsi_ahb_sels, base + 0x9200);
> +	hws[IMX8MQ_CLK_DSI_ESC] = imx8m_clk_hw_composite("dsi_esc", imx8mq_dsi_ahb_csi_esc_sels, base + 0xbc80);
> +	hws[IMX8MQ_CLK_DSI_AHB] = imx8m_clk_hw_composite("dsi_ahb", imx8mq_dsi_ahb_csi_esc_sels, base + 0x9200);
>  	hws[IMX8MQ_CLK_DSI_IPG_DIV] = imx_clk_hw_divider2("dsi_ipg_div", "dsi_ahb", base + 0x9280, 0, 6);
> -	hws[IMX8MQ_CLK_CSI1_CORE] = imx8m_clk_hw_composite("csi1_core", imx8mq_csi1_core_sels, base + 0xbd00);
> -	hws[IMX8MQ_CLK_CSI1_PHY_REF] = imx8m_clk_hw_composite("csi1_phy_ref", imx8mq_csi1_phy_sels, base + 0xbd80);
> -	hws[IMX8MQ_CLK_CSI1_ESC] = imx8m_clk_hw_composite("csi1_esc", imx8mq_csi1_esc_sels, base + 0xbe00);
> -	hws[IMX8MQ_CLK_CSI2_CORE] = imx8m_clk_hw_composite("csi2_core", imx8mq_csi2_core_sels, base + 0xbe80);
> -	hws[IMX8MQ_CLK_CSI2_PHY_REF] = imx8m_clk_hw_composite("csi2_phy_ref", imx8mq_csi2_phy_sels, base + 0xbf00);
> -	hws[IMX8MQ_CLK_CSI2_ESC] = imx8m_clk_hw_composite("csi2_esc", imx8mq_csi2_esc_sels, base + 0xbf80);
> -	hws[IMX8MQ_CLK_PCIE2_CTRL] = imx8m_clk_hw_composite("pcie2_ctrl", imx8mq_pcie2_ctrl_sels, base + 0xc000);
> +	hws[IMX8MQ_CLK_CSI1_CORE] = imx8m_clk_hw_composite("csi1_core", imx8mq_dsi_csi_core_sels, base + 0xbd00);
> +	hws[IMX8MQ_CLK_CSI1_PHY_REF] = imx8m_clk_hw_composite("csi1_phy_ref", imx8mq_csi_phy_sels, base + 0xbd80);
> +	hws[IMX8MQ_CLK_CSI1_ESC] = imx8m_clk_hw_composite("csi1_esc", imx8mq_dsi_ahb_csi_esc_sels, base + 0xbe00);
> +	hws[IMX8MQ_CLK_CSI2_CORE] = imx8m_clk_hw_composite("csi2_core", imx8mq_dsi_csi_core_sels, base + 0xbe80);
> +	hws[IMX8MQ_CLK_CSI2_PHY_REF] = imx8m_clk_hw_composite("csi2_phy_ref", imx8mq_csi_phy_sels, base + 0xbf00);
> +	hws[IMX8MQ_CLK_CSI2_ESC] = imx8m_clk_hw_composite("csi2_esc", imx8mq_dsi_ahb_csi_esc_sels, base + 0xbf80);
> +	hws[IMX8MQ_CLK_PCIE2_CTRL] = imx8m_clk_hw_composite("pcie2_ctrl", imx8mq_pcie_ctrl_sels, base + 0xc000);
>  	hws[IMX8MQ_CLK_PCIE2_PHY] = imx8m_clk_hw_composite("pcie2_phy", imx8mq_pcie2_phy_sels, base + 0xc080);
> -	hws[IMX8MQ_CLK_PCIE2_AUX] = imx8m_clk_hw_composite("pcie2_aux", imx8mq_pcie2_aux_sels, base + 0xc100);
> -	hws[IMX8MQ_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mq_ecspi3_sels, base + 0xc180);
> +	hws[IMX8MQ_CLK_PCIE2_AUX] = imx8m_clk_hw_composite("pcie2_aux", imx8mq_pcie_aux_sels, base + 0xc100);
> +	hws[IMX8MQ_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mq_dram_apb_ecspi_sels, base + 0xc180);
>
>  	hws[IMX8MQ_CLK_ECSPI1_ROOT] = imx_clk_hw_gate4("ecspi1_root_clk", "ecspi1", base + 0x4070, 0);
>  	hws[IMX8MQ_CLK_ECSPI2_ROOT] = imx_clk_hw_gate4("ecspi2_root_clk", "ecspi2", base + 0x4080, 0);
>
> --
> 2.56.0
>
>
