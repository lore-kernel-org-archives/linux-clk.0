Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262472;
	b=0WmOD2SOpBBdWkuKGmjyCOnWsQtZ2NORG96DQlwR4a2TC3thCulR3HrI45F67DZV07ze
	 uUCM3JD5D6ziooRLxWU4LTIgwyChcS5cHiwHj5L3dlryFh64swjqIIvDDRtTzBHmds/SG
	 pZpbKUEtMe4gxWyRD1F5P5k3wmPD6Kq7HX3MlyOTVSvXlZYIToBLUbUBBeLWI8V4J8KSh
	 d65Fs6DQuHvF6EX3yFV0f9X+Vtue84xui4ge+pCmYNYAHZB8vP7xvjl34N3V9Ru9fw2rs
	 CJSXo/xgARtQYocqOR470rxqbRgpb2A4BcR78YBnRsGM5gYBipAWrQ1JIBN3iL0WSjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262472;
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
	bh=XXvgcdX76rK2ho2AbD5TwTpT4Bwt+RqWLK4DrsoHZLA=;
	b=wQ+IIHPzA8iydv+1/a2jP8B00reHm8f/wiGzAfDPBIyEqEX/xQgE3skN/+e6F2mQf1mL
	 AHarXkBRtFI6rIidBzlV4ejOSJBpd1Q7b0+V3t+/vCdVpHB9G2kips9Fc7JRskrBx7Ofn
	 XeSqLHBpeT/9z4mRjxmzKCygk/zSfsGUJjEnJEG0lPEZ+++xHpzABG+dGEHfVFKIROH7O
	 dPeP7ghIeqym7G3KbtYcOuHnS37cavbxGD2NbL2IVjQVDP8c/0XdjkkuQc1h0y33v4mI6
	 xgm8W26RhnDz3C9mZ9iI6mIN93eBUDw+YXX/OBkvsvO+fn1WHhnBmIS19olzjmSOEsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="wrp/D6XR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.2
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013002.outbound.protection.outlook.com [52.101.72.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E589D606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E589D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wrp/D6XR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hbJEhurrvMbfAeloT/ywEwiRefmMYAOhY5yJ6fQiCTiONTahhw5HPKhemewZrBEZVpzXcc5fjJBqfiMmL+ijqcjrpR7mR99Frjwc5jac+mD2Ertxr/et2uCimCIkU1R+mttUD398CSyZY4ycJNKR8QxNzkWvz6oh2hZ/dCM5GEYw+yWyE2hhshT2FovSIR/wmzfBUejUCJZ0pNpOOKpzArFm6JadNjUrEYFQAVi6Cce2hBAXMQZy/sKoPTHXM4hcjoFg/ew3ZGh6QnjHqDzbz0Si2ZVQH5IH/wjuDo5Ilsuxz91ixrdwFMU3Dt9yrYiuaMrxgIitw+UWwFyCl68DeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XXvgcdX76rK2ho2AbD5TwTpT4Bwt+RqWLK4DrsoHZLA=;
 b=Wi4FQgHeV+dtUyPCjOos0LnvfJK3PWeoED9DErZ8rAuvHsGfkrZcx+T3h8BjktOa0yMRoDQAkt4AcYNGIOmL+P7fFypw6Wlyaz7en7VwiK9pJMx2aBKEn/7AkxH/kf0prFY1w64bzyqYQC2R125E0KtwxIdb9/XpiKFrXA1P32ObsMu/nwjoMxrk3k5ES9ulM+8MjEahUu9x5DkJ2cr+DzFyD9LFf7VhLpz+9hOsPSIe4NYFQtYcvtSQ/we4eYJcvCgBU0I3mGVI4nPhFFGJu+Uf6nDk4VnqPZ4G3N8D6ZRiUExc8sW31Hk3NoT1dOYj6KqjixyVXcMAvlzWeTO/Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XXvgcdX76rK2ho2AbD5TwTpT4Bwt+RqWLK4DrsoHZLA=;
 b=wrp/D6XRUoridP25eRJNDWQUA9v0FADhMJpCBiYUffom7MWqHFmqoMa83j6rpyXZIz/tPbsOpOzlqd7thruFt1/r9HfsUImZ2iS70A5WSlgkrYh6/U6gUiUEysw/hwbk9+5W3Dq9vaP6yHH8l6H7WwRHNic10ovITp7YyTP8GvBfiXh0vPP1yHCxfgeezBI5CBI2gDqozdZ/uWiiensu0w3aON+6t2J+g/DYkkokIIqh1abRKLqu87AO7i0uCMOfgy4sarfkPHZgd4xOuB0JEKrKf0fMNzsUd4CnAL2OwgXSfFVuPn5Qf4OAezJyqzYKaOoViHlf/TJHRuybveCbbQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI9PR04MB612833.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:34:13 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:34:13 +0000
Date: Mon, 14 Dec 2026 09:34:05 -0600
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
Subject: Re: [PATCH 04/10] clk: imx: imx8mp: Share identical clock parent
 tables
Message-ID: <ayAMbZFYq9XtK9nh@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-4-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-4-847cca65b083@nxp.com>
X-ClientProxiedBy: CPH2EPF0000013D.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::60d) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI9PR04MB612833:EE_
X-MS-PublicTrafficType: Email
client-request-id: dbb41cbc-3a98-47c9-acdb-6572b7167f4d
request-id: 3dc02d2a-171a-4937-f9ec-08df59f7b499
X-MS-Office365-Filtering-Correlation-Id: 3dc02d2a-171a-4937-f9ec-08df59f7b499
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|4143699003|261009223027099003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	j2zYMnGIF+XzrehST1ojuRD9496K+ppOUJ6ZKwJCzSUMz/3x241yeZ+g+0aJoB2KpGIIUA867tQ1HkpJ193kKQc/OvmNIcAY+LMLzA/tKj1Zbcs9Mb19Bk6RotTPbJm1whyKVgHbku6gKAvS/+IGih8rb5nINUXbC3XlQ2EjMrZC29GyXWNGz+RhXgFpqYC8+n+gt9Qy6owb+0gorz/qVEeBkw4ETRUteeNiqDR6eWecMrarMatOroLFrl+6ASuWhXCg+HZ5H9f2a97EcXQ6p2QrM+RYLnHMlbdQ6BkO6ZofJaZ5fxMUnZln4lsAAMyecZn6HQJ/EyQgySN6OkiZj+9nzZPRxWKkLU5g//DkkDQyqcwswoe1S1uL+iaUVbwtZKXwQXhRKeFHjiDZLFJSYUTjJsx6UKfvkyW49oRizAMuU4h8HeX0phFjjxQb9/7ov27Ou8Y1OePzqVWJ3hZRGaE8FWLcC5YVk1CL6+SYKDCWeDimgvNLT2np0XPN698q7EzlltrT2A7b8OAMRKOSoMq7hCsPyGUfzBqMgPp92+TrIraxSNDF0i/aYOyaiK/aLujEz8sHTDulkGgAVOmEqFcVhyMwY28DAoL47kiss6dBoRv0DygWL6H1EMbVOF+FXpx0cj2qVFMdRwY7/Hz3ApbOj4zYAn76CfUx/ehBgUo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(4143699003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LAW7gZ46yDux3xGMU+SLIH7TqWhRtqNEZhY/vcbVBjAVUsm3n0mZa/O0HN9E?=
 =?us-ascii?Q?nfiIo/RJPYYJmfY6U/hdtLdHLmTB8qyKT+OiDzC9C48FFe35kQoW/P2GZDJg?=
 =?us-ascii?Q?oD/3cMlnAo0b/+FETao3RvP4s35u27fTme0i8RWHai48p8Sj2kdYIVHHkGGt?=
 =?us-ascii?Q?sVxnZun9MqrWpEuwzesv6FXljAZORXdFFLbrMjHoupdUArCQ80ijE7hMAK3v?=
 =?us-ascii?Q?GePfJC/ttAYPO/88MX0RKRl0Ft1Yx9+nl5oG7CL/e1Sxx8EOvugX4feGErVx?=
 =?us-ascii?Q?QJiafXtLIKhI+TGNEL9tzJKRl5ZJTgiz0p6EeRAJUQmKCWcJtXF1iAgG4KDy?=
 =?us-ascii?Q?x7qQGyktpN+6lVjGG7vDnWWbM1KFnee8QUjgKBWXwa8YHV/aP08+xph4aozi?=
 =?us-ascii?Q?zmbGcb2Yz6RVqxcvmBx3SrtdmOHn5YKCmmvTGVSxBsB0vxzYfZ6/6DaPY9Qc?=
 =?us-ascii?Q?kZN8Z/Oad3F7LbvXqYtx9uQkAuEug/b0jKgVf4BATvQV/KxwXDB1JKdYp+yN?=
 =?us-ascii?Q?AKVTrgnDL/COeGP6ldlvzxQJx7/IJHHQT26KMpKc3lQdQwNwmvHsDitCO+99?=
 =?us-ascii?Q?5sRkJs8Cz+ctVuz7J3PrkeSs9xVTKBWyVvtfNwkrak4GDf6hEmHDYybgOvOs?=
 =?us-ascii?Q?TCRhSpjvIgQso2y4CWdtIQ0dHLDtUlvr/iGnRDXBN/AyMSRIJtu/E1uNVxSd?=
 =?us-ascii?Q?Kl2QVjLXbqu03+Fr8lCixTh9Oo1vQ9ENhozMHZHKhxHmQSt2d8wz3jsRs7s3?=
 =?us-ascii?Q?oT6ObU+Xcffznpu2FnAnogd9W8tZf8OQp5fob5ymgKbm1qjt3nTpakDfDUQF?=
 =?us-ascii?Q?DeojP0Ur+kk+Qn6VRQDko/mkr4/R6iGcJCwNjH6KntA9mlsCSXC9Smm3r4C4?=
 =?us-ascii?Q?ZsLMjcfxBQlM1l4u5yWIuUfMWaLZMIoGRrFYeECubIi6AhRXKX1DhEkINWr5?=
 =?us-ascii?Q?KhaFpSD5b9w0yHCgCtbBxxH+rk9N8KTUcK+8s8rYA687qAKkHy7q+2Kfs465?=
 =?us-ascii?Q?etnzdPSGUi/oSa7mwX9Io+7lCapb6OezgGLX5GUBm6NAfhrOEFzcBKo5deyI?=
 =?us-ascii?Q?uiAsIdHovyTPlge2yrzEpnqSRhwD/qPxelEGzMbVAU2m8GqR7E/4GYVcviN4?=
 =?us-ascii?Q?NbK881gNQFa+Hd2vMoMPsGjCkhXeF4yPNHRw5Kkd7FoXhb47yF3kgiRc4VGi?=
 =?us-ascii?Q?6RYMus9S67RdTasRNuJ1qiJSBNbUPmKiJxWRfbVvtMAh4bowOJb0sgfFzHf9?=
 =?us-ascii?Q?kJSnh5vIBRx0R1EI9tt54j0MvKueH5DBpbs6GR8cWfKsnmp9ysgwbcYa7Mr1?=
 =?us-ascii?Q?v3DG/ugbUMG9/Ickb61+GFkkuRDgcfp8a76kZaRSkqIfBKz31pmOzk9oJE7A?=
 =?us-ascii?Q?cozX3GnmOY0QnQG+GUC8hHXQLdWVigy7QUpDxB48VUD2KZCFU6sX5EpqZZqH?=
 =?us-ascii?Q?UZkmW1cjkHtR1HqgN8+ePL0QELt+Ga7V+IgIwX4rsHXUC5gPaFzkE0qkzpXa?=
 =?us-ascii?Q?DeC4bpYqFhzF74ScE2xlS73DmL6EjLIM6MrqQD+bL5VFKDboXsY1VKeOefr8?=
 =?us-ascii?Q?dKT0sY+hSLkw5+4QTTiTvVzwydLOZNbuylYQ09yVDE0TFVSjTvMbNVuLZUFJ?=
 =?us-ascii?Q?yfAYUeR1O0mq7WFNg7b0EfxuQGj+7X08vJQM0fKfz+TpBxdIsNQC4L8a23Vr?=
 =?us-ascii?Q?JA8Srds7JjvvJtlyH9xt9u0mJe2KVTQPUwyUhpt5QPvv5Wv1gHMsNAhrkTJR?=
 =?us-ascii?Q?8wRZ3ejKHPGTS3yPeSMKeakfqwNKX6daiRHuB0oM5iayv+Vn0s7x?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dc02d2a-171a-4937-f9ec-08df59f7b499
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:34:13.5956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: whnYMSoBwzoxdcAG9ma1txrkBa72p8Qcbztl93HeiCXImbnUHvA1YJw8sUvJ4T0wT0qXm/cfRAe5PR9M3s4wALCaIZH2UuyALAU2Kw6dzY0IsQ6Yfj6AcEHH4ZbEJfjC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB612833

On Mon, Dec 14, 2026 at 09:41:22PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Keep the mux indices and clock registration arguments
> unchanged while removing 40 eight-entry tables (2560 bytes on arm64).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx8mp.c | 452 +++++++++++++++----------------------------
>  1 file changed, 155 insertions(+), 297 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx8mp.c b/drivers/clk/imx/clk-imx8mp.c
> index c621beb1fa0a..3c51365a65a4 100644
> --- a/drivers/clk/imx/clk-imx8mp.c
> +++ b/drivers/clk/imx/clk-imx8mp.c
> @@ -43,25 +43,10 @@ static const char * const imx8mp_m7_sels[] = {"osc_24m", "sys_pll2_200m", "sys_p
>  					      "vpu_pll_out", "sys_pll1_800m", "audio_pll1_out",
>  					      "video_pll1_out", "sys_pll3_out", };
>
> -static const char * const imx8mp_ml_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m",
> -					      "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -					      "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_gpu3d_core_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m",
> -						      "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						      "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_gpu3d_shader_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m",
> -							"sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -							"video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_gpu2d_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m",
> -						 "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						 "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_audio_axi_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m",
> -						     "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						     "video_pll1_out", "audio_pll2_out", };
> +static const char * const imx8mp_ml_gpu_audio_axi_sels[] = {
> +	"osc_24m", "gpu_pll_out", "sys_pll1_800m", "sys_pll3_out",
> +	"sys_pll2_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out",
> +};
>
>  static const char * const imx8mp_hsio_axi_sels[] = {"osc_24m", "sys_pll2_500m", "sys_pll1_800m",
>  						    "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
> @@ -95,29 +80,15 @@ static const char * const imx8mp_media_apb_sels[] = {"osc_24m", "sys_pll2_125m",
>  						     "sys_pll3_out", "sys_pll1_40m", "audio_pll2_out",
>  						     "clk_ext1", "sys_pll1_133m", };
>
> -static const char * const imx8mp_gpu_axi_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out",
> -						   "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						   "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_gpu_ahb_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out",
> -						   "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						   "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_noc_sels[] = {"osc_24m", "sys_pll1_800m", "sys_pll3_out",
> -					       "sys_pll2_1000m", "sys_pll2_500m", "audio_pll1_out",
> -					       "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_noc_io_sels[] = {"osc_24m", "sys_pll1_800m", "sys_pll3_out",
> -						  "sys_pll2_1000m", "sys_pll2_500m", "audio_pll1_out",
> -						  "video_pll1_out", "audio_pll2_out", };
> -
> -static const char * const imx8mp_ml_axi_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out",
> -						  "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						  "video_pll1_out", "audio_pll2_out", };
> +static const char * const imx8mp_gpu_ml_bus_sels[] = {
> +	"osc_24m", "sys_pll1_800m", "gpu_pll_out", "sys_pll3_out",
> +	"sys_pll2_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out",
> +};
>
> -static const char * const imx8mp_ml_ahb_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out",
> -						  "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						  "video_pll1_out", "audio_pll2_out", };
> +static const char * const imx8mp_noc_noc_io_sels[] = {
> +	"osc_24m", "sys_pll1_800m", "sys_pll3_out", "sys_pll2_1000m",
> +	"sys_pll2_500m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out",
> +};
>
>  static const char * const imx8mp_ahb_sels[] = {"osc_24m", "sys_pll1_133m", "sys_pll1_800m",
>  					       "sys_pll1_400m", "sys_pll2_125m", "sys_pll3_out",
> @@ -127,81 +98,58 @@ static const char * const imx8mp_audio_ahb_sels[] = {"osc_24m", "sys_pll2_500m",
>  						     "sys_pll2_1000m", "sys_pll2_166m", "sys_pll3_out",
>  						     "audio_pll1_out", "video_pll1_out", };
>
> -static const char * const imx8mp_mipi_dsi_esc_rx_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_80m",
> -							   "sys_pll1_800m", "sys_pll2_1000m",
> -							   "sys_pll3_out", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mp_mipi_dsi_esc_rx_memrepair_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_80m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "sys_pll3_out", "clk_ext3", "audio_pll2_out",
> +};
>
>  static const char * const imx8mp_dram_alt_sels[] = {"osc_24m", "sys_pll1_800m", "sys_pll1_100m",
>  						    "sys_pll2_500m", "sys_pll2_1000m", "sys_pll3_out",
>  						    "audio_pll1_out", "sys_pll1_266m", };
>
> -static const char * const imx8mp_dram_apb_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						    "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						    "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mp_vpu_g1_sels[] = {"osc_24m", "vpu_pll_out", "sys_pll1_800m",
> -						  "sys_pll2_1000m", "sys_pll1_100m", "sys_pll2_125m",
> -						  "sys_pll3_out", "audio_pll1_out", };
> -
> -static const char * const imx8mp_vpu_g2_sels[] = {"osc_24m", "vpu_pll_out", "sys_pll1_800m",
> -						  "sys_pll2_1000m", "sys_pll1_100m", "sys_pll2_125m",
> -						  "sys_pll3_out", "audio_pll1_out", };
> -
> -static const char * const imx8mp_can1_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						"sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						"sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mp_can2_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						"sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						"sys_pll2_250m", "audio_pll2_out", };
> +static const char * const imx8mp_dram_apb_can_ecspi_sels[] = {
> +	"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll1_160m",
> +	"sys_pll1_800m", "sys_pll3_out", "sys_pll2_250m", "audio_pll2_out",
> +};
>
> -static const char * const imx8mp_pcie_aux_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll2_50m",
> -						    "sys_pll3_out", "sys_pll2_100m", "sys_pll1_80m",
> -						    "sys_pll1_160m", "sys_pll1_200m", };
> +static const char * const imx8mp_vpu_g1_g2_sels[] = {
> +	"osc_24m", "vpu_pll_out", "sys_pll1_800m", "sys_pll2_1000m",
> +	"sys_pll1_100m", "sys_pll2_125m", "sys_pll3_out", "audio_pll1_out",
> +};
>
> -static const char * const imx8mp_i2c5_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll1_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> +static const char * const imx8mp_pcie_aux_mipi_test_byte_sels[] = {
> +	"osc_24m", "sys_pll2_200m", "sys_pll2_50m", "sys_pll3_out",
> +	"sys_pll2_100m", "sys_pll1_80m", "sys_pll1_160m", "sys_pll1_200m",
> +};
>
> -static const char * const imx8mp_i2c6_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll1_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> +static const char * const imx8mp_i2c_hdmi_24m_sels[] = {
> +	"osc_24m", "sys_pll1_160m", "sys_pll2_50m", "sys_pll3_out",
> +	"audio_pll1_out", "video_pll1_out", "audio_pll2_out", "sys_pll1_133m",
> +};
>
>  static const char * const imx8mp_sai1_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
>  						"video_pll1_out", "sys_pll1_133m", "osc_hdmi",
>  						"clk_ext1", "clk_ext2", };
>
> -static const char * const imx8mp_sai2_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll1_out", "sys_pll1_133m", "osc_hdmi",
> -						"clk_ext2", "clk_ext3", };
> -
> -static const char * const imx8mp_sai3_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll1_out", "sys_pll1_133m", "osc_hdmi",
> -						"clk_ext3", "clk_ext4", };
> -
> -static const char * const imx8mp_sai5_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll1_out", "sys_pll1_133m", "osc_hdmi",
> -						"clk_ext2", "clk_ext3", };
> -
> -static const char * const imx8mp_sai6_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll1_out", "sys_pll1_133m", "osc_hdmi",
> -						"clk_ext3", "clk_ext4", };
> -
> -static const char * const imx8mp_enet_qos_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_50m",
> -						    "sys_pll2_100m", "sys_pll1_160m", "audio_pll1_out",
> -						    "video_pll1_out", "clk_ext4", };
> +static const char * const imx8mp_sai2_5_sels[] = {
> +	"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys_pll1_133m", "osc_hdmi", "clk_ext2", "clk_ext3",
> +};
>
> -static const char * const imx8mp_enet_qos_timer_sels[] = {"osc_24m", "sys_pll2_100m", "audio_pll1_out",
> -							  "clk_ext1", "clk_ext2", "clk_ext3",
> -							  "clk_ext4", "video_pll1_out", };
> +static const char * const imx8mp_sai3_6_7_sels[] = {
> +	"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys_pll1_133m", "osc_hdmi", "clk_ext3", "clk_ext4",
> +};
>
> -static const char * const imx8mp_enet_ref_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_50m",
> -						    "sys_pll2_100m", "sys_pll1_160m", "audio_pll1_out",
> -						    "video_pll1_out", "clk_ext4", };
> +static const char * const imx8mp_enet_ref_sels[] = {
> +	"osc_24m", "sys_pll2_125m", "sys_pll2_50m", "sys_pll2_100m",
> +	"sys_pll1_160m", "audio_pll1_out", "video_pll1_out", "clk_ext4",
> +};
>
> -static const char * const imx8mp_enet_timer_sels[] = {"osc_24m", "sys_pll2_100m", "audio_pll1_out",
> -						      "clk_ext1", "clk_ext2", "clk_ext3",
> -						      "clk_ext4", "video_pll1_out", };
> +static const char * const imx8mp_enet_timer_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "audio_pll1_out", "clk_ext1",
> +	"clk_ext2", "clk_ext3", "clk_ext4", "video_pll1_out",
> +};
>
>  static const char * const imx8mp_enet_phy_ref_sels[] = {"osc_24m", "sys_pll2_50m", "sys_pll2_125m",
>  							"sys_pll2_200m", "sys_pll2_500m", "audio_pll1_out",
> @@ -215,105 +163,54 @@ static const char * const imx8mp_qspi_sels[] = {"osc_24m", "sys_pll1_400m", "sys
>  						"sys_pll2_500m", "audio_pll2_out", "sys_pll1_266m",
>  						"sys_pll3_out", "sys_pll1_100m", };
>
> -static const char * const imx8mp_usdhc1_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m",
> -						  "sys_pll2_500m", "sys_pll3_out", "sys_pll1_266m",
> -						  "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char * const imx8mp_usdhc2_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m",
> -						  "sys_pll2_500m", "sys_pll3_out", "sys_pll1_266m",
> -						  "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char * const imx8mp_i2c1_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll1_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mp_i2c2_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll1_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mp_i2c3_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll1_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mp_i2c4_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll1_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mp_uart1_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext4", "audio_pll2_out", };
> -
> -static const char * const imx8mp_uart2_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext3", "audio_pll2_out", };
> -
> -static const char * const imx8mp_uart3_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext4", "audio_pll2_out", };
> +static const char * const imx8mp_usdhc_sels[] = {
> +	"osc_24m", "sys_pll1_400m", "sys_pll1_800m", "sys_pll2_500m",
> +	"sys_pll3_out", "sys_pll1_266m", "audio_pll2_out", "sys_pll1_100m",
> +};
>
> -static const char * const imx8mp_uart4_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mp_uart1_3_sels[] = {
> +	"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> +	"sys_pll3_out", "clk_ext2", "clk_ext4", "audio_pll2_out",
> +};
>
> -static const char * const imx8mp_usb_core_ref_sels[] = {"osc_24m", "sys_pll1_100m", "sys_pll1_40m",
> -							"sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
> -							"clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mp_uart2_4_sels[] = {
> +	"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> +	"sys_pll3_out", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
> -static const char * const imx8mp_usb_phy_ref_sels[] = {"osc_24m", "sys_pll1_100m", "sys_pll1_40m",
> -						       "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
> -						       "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mp_usb_ref_sels[] = {
> +	"osc_24m", "sys_pll1_100m", "sys_pll1_40m", "sys_pll2_100m",
> +	"sys_pll2_200m", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
>  static const char * const imx8mp_gic_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
>  					       "sys_pll2_100m", "sys_pll1_800m",
>  					       "sys_pll2_500m", "clk_ext4", "audio_pll2_out" };
>
> -static const char * const imx8mp_ecspi1_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						  "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						  "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mp_ecspi2_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						  "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						  "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mp_pwm1_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext1",
> -						"sys_pll1_80m", "video_pll1_out", };
> -
> -static const char * const imx8mp_pwm2_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext1",
> -						"sys_pll1_80m", "video_pll1_out", };
> -
> -static const char * const imx8mp_pwm3_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext2",
> -						"sys_pll1_80m", "video_pll1_out", };
> -
> -static const char * const imx8mp_pwm4_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext2",
> -						"sys_pll1_80m", "video_pll1_out", };
> -
> -static const char * const imx8mp_gpt1_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll1_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1" };
> -
> -static const char * const imx8mp_gpt2_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll1_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext2" };
> +static const char * const imx8mp_pwm1_2_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> +	"sys_pll3_out", "clk_ext1", "sys_pll1_80m", "video_pll1_out",
> +};
>
> -static const char * const imx8mp_gpt3_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll1_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext3" };
> +static const char * const imx8mp_pwm3_4_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> +	"sys_pll3_out", "clk_ext2", "sys_pll1_80m", "video_pll1_out",
> +};
>
> -static const char * const imx8mp_gpt4_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll1_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1" };
> +static const char * const imx8mp_gpt1_4_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_400m", "sys_pll1_40m",
> +	"video_pll1_out", "sys_pll1_80m", "audio_pll1_out", "clk_ext1",
> +};
>
> -static const char * const imx8mp_gpt5_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll1_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext2" };
> +static const char * const imx8mp_gpt2_5_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_400m", "sys_pll1_40m",
> +	"video_pll1_out", "sys_pll1_80m", "audio_pll1_out", "clk_ext2",
> +};
>
> -static const char * const imx8mp_gpt6_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll1_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext3" };
> +static const char * const imx8mp_gpt3_6_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_400m", "sys_pll1_40m",
> +	"video_pll1_out", "sys_pll1_80m", "audio_pll1_out", "clk_ext3",
> +};
>
>  static const char * const imx8mp_wdog_sels[] = {"osc_24m", "sys_pll1_133m", "sys_pll1_160m",
>  						"vpu_pll_out", "sys_pll2_125m", "sys_pll3_out",
> @@ -331,59 +228,24 @@ static const char * const imx8mp_ipp_do_clko2_sels[] = {"osc_24m", "sys_pll2_200
>  							"sys_pll1_166m", "sys_pll3_out", "audio_pll1_out",
>  							"video_pll1_out", "osc_32k" };
>
> -static const char * const imx8mp_hdmi_fdcc_tst_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m",
> -							 "sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
> -							 "audio_pll2_out", "video_pll1_out", };
> -
> -static const char * const imx8mp_hdmi_24m_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						    "sys_pll3_out", "audio_pll1_out", "video_pll1_out",
> -						    "audio_pll2_out", "sys_pll1_133m", };
> +static const char * const imx8mp_hdmi_fdcc_cam_pix_sels[] = {
> +	"osc_24m", "sys_pll1_266m", "sys_pll2_250m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "sys_pll3_out", "audio_pll2_out", "video_pll1_out",
> +};
>
>  static const char * const imx8mp_hdmi_ref_266m_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll3_out",
>  							 "sys_pll2_333m", "sys_pll1_266m", "sys_pll2_200m",
>  							 "audio_pll1_out", "video_pll1_out", };
>
> -static const char * const imx8mp_usdhc3_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m",
> -						  "sys_pll2_500m", "sys_pll3_out", "sys_pll1_266m",
> -						  "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char * const imx8mp_media_cam1_pix_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m",
> -							  "sys_pll1_800m", "sys_pll2_1000m",
> -							  "sys_pll3_out", "audio_pll2_out",
> -							  "video_pll1_out", };
> -
> -static const char * const imx8mp_media_mipi_phy1_ref_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll2_100m",
> -							       "sys_pll1_800m", "sys_pll2_1000m",
> -							       "clk_ext2", "audio_pll2_out",
> -							       "video_pll1_out", };
> +static const char * const imx8mp_mipi_phy1_ref_ldb_sels[] = {
> +	"osc_24m", "sys_pll2_333m", "sys_pll2_100m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out",
> +};
>
>  static const char * const imx8mp_media_disp_pix_sels[] = {"osc_24m", "video_pll1_out", "audio_pll2_out",
>  							   "audio_pll1_out", "sys_pll1_800m",
>  							   "sys_pll2_1000m", "sys_pll3_out", "clk_ext4", };
>
> -static const char * const imx8mp_media_cam2_pix_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m",
> -							  "sys_pll1_800m", "sys_pll2_1000m",
> -							  "sys_pll3_out", "audio_pll2_out",
> -							  "video_pll1_out", };
> -
> -static const char * const imx8mp_media_ldb_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll2_100m",
> -						     "sys_pll1_800m", "sys_pll2_1000m",
> -						     "clk_ext2", "audio_pll2_out",
> -						     "video_pll1_out", };
> -
> -static const char * const imx8mp_memrepair_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_80m",
> -							"sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
> -							"clk_ext3", "audio_pll2_out", };
> -
> -static const char * const imx8mp_media_mipi_test_byte_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll2_50m",
> -								"sys_pll3_out", "sys_pll2_100m",
> -								"sys_pll1_80m", "sys_pll1_160m",
> -								"sys_pll1_200m", };
> -
> -static const char * const imx8mp_ecspi3_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						  "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						  "sys_pll2_250m", "audio_pll2_out", };
> -
>  static const char * const imx8mp_pdm_sels[] = {"osc_24m", "sys_pll2_100m", "audio_pll1_out",
>  					       "sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
>  					       "clk_ext3", "audio_pll2_out", };
> @@ -392,10 +254,6 @@ static const char * const imx8mp_vpu_vc8000e_sels[] = {"osc_24m", "vpu_pll_out",
>  						       "sys_pll2_1000m", "audio_pll2_out", "sys_pll2_125m",
>  						       "sys_pll3_out", "audio_pll1_out", };
>
> -static const char * const imx8mp_sai7_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll1_out", "sys_pll1_133m", "osc_hdmi",
> -						"clk_ext3", "clk_ext4", };
> -
>  static const char * const imx8mp_dram_core_sels[] = {"dram_pll_out", "dram_alt_root", };
>
>  static const char * const imx8mp_clkout_sels[] = {"audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> @@ -659,11 +517,11 @@ static int imx8mp_clocks_probe(struct platform_device *pdev)
>  	hws[IMX8MP_CLK_A53_SRC] = hws[IMX8MP_CLK_A53_DIV];
>  	hws[IMX8MP_CLK_A53_CG] = hws[IMX8MP_CLK_A53_DIV];
>  	hws[IMX8MP_CLK_M7_CORE] = imx8m_clk_hw_composite_core("m7_core", imx8mp_m7_sels, ccm_base + 0x8080);
> -	hws[IMX8MP_CLK_ML_CORE] = imx8m_clk_hw_composite_core("ml_core", imx8mp_ml_sels, ccm_base + 0x8100);
> -	hws[IMX8MP_CLK_GPU3D_CORE] = imx8m_clk_hw_composite_core("gpu3d_core", imx8mp_gpu3d_core_sels, ccm_base + 0x8180);
> -	hws[IMX8MP_CLK_GPU3D_SHADER_CORE] = imx8m_clk_hw_composite("gpu3d_shader_core", imx8mp_gpu3d_shader_sels, ccm_base + 0x8200);
> -	hws[IMX8MP_CLK_GPU2D_CORE] = imx8m_clk_hw_composite("gpu2d_core", imx8mp_gpu2d_sels, ccm_base + 0x8280);
> -	hws[IMX8MP_CLK_AUDIO_AXI] = imx8m_clk_hw_composite("audio_axi", imx8mp_audio_axi_sels, ccm_base + 0x8300);
> +	hws[IMX8MP_CLK_ML_CORE] = imx8m_clk_hw_composite_core("ml_core", imx8mp_ml_gpu_audio_axi_sels, ccm_base + 0x8100);
> +	hws[IMX8MP_CLK_GPU3D_CORE] = imx8m_clk_hw_composite_core("gpu3d_core", imx8mp_ml_gpu_audio_axi_sels, ccm_base + 0x8180);
> +	hws[IMX8MP_CLK_GPU3D_SHADER_CORE] = imx8m_clk_hw_composite("gpu3d_shader_core", imx8mp_ml_gpu_audio_axi_sels, ccm_base + 0x8200);
> +	hws[IMX8MP_CLK_GPU2D_CORE] = imx8m_clk_hw_composite("gpu2d_core", imx8mp_ml_gpu_audio_axi_sels, ccm_base + 0x8280);
> +	hws[IMX8MP_CLK_AUDIO_AXI] = imx8m_clk_hw_composite("audio_axi", imx8mp_ml_gpu_audio_axi_sels, ccm_base + 0x8300);
>  	hws[IMX8MP_CLK_AUDIO_AXI_SRC] = hws[IMX8MP_CLK_AUDIO_AXI];
>  	hws[IMX8MP_CLK_HSIO_AXI] = imx8m_clk_hw_composite("hsio_axi", imx8mp_hsio_axi_sels, ccm_base + 0x8380);
>  	hws[IMX8MP_CLK_MEDIA_ISP] = imx8m_clk_hw_composite("media_isp", imx8mp_media_isp_sels, ccm_base + 0x8400);
> @@ -679,87 +537,87 @@ static int imx8mp_clocks_probe(struct platform_device *pdev)
>  	hws[IMX8MP_CLK_MEDIA_APB] = imx8m_clk_hw_composite_bus("media_apb", imx8mp_media_apb_sels, ccm_base + 0x8a80);
>  	hws[IMX8MP_CLK_HDMI_APB] = imx8m_clk_hw_composite_bus("hdmi_apb", imx8mp_media_apb_sels, ccm_base + 0x8b00);
>  	hws[IMX8MP_CLK_HDMI_AXI] = imx8m_clk_hw_composite_bus("hdmi_axi", imx8mp_media_axi_sels, ccm_base + 0x8b80);
> -	hws[IMX8MP_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mp_gpu_axi_sels, ccm_base + 0x8c00);
> -	hws[IMX8MP_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mp_gpu_ahb_sels, ccm_base + 0x8c80);
> -	hws[IMX8MP_CLK_NOC] = imx8m_clk_hw_composite_bus_critical("noc", imx8mp_noc_sels, ccm_base + 0x8d00);
> -	hws[IMX8MP_CLK_NOC_IO] = imx8m_clk_hw_composite_bus_critical("noc_io", imx8mp_noc_io_sels, ccm_base + 0x8d80);
> -	hws[IMX8MP_CLK_ML_AXI] = imx8m_clk_hw_composite_bus("ml_axi", imx8mp_ml_axi_sels, ccm_base + 0x8e00);
> -	hws[IMX8MP_CLK_ML_AHB] = imx8m_clk_hw_composite_bus("ml_ahb", imx8mp_ml_ahb_sels, ccm_base + 0x8e80);
> +	hws[IMX8MP_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mp_gpu_ml_bus_sels, ccm_base + 0x8c00);
> +	hws[IMX8MP_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mp_gpu_ml_bus_sels, ccm_base + 0x8c80);
> +	hws[IMX8MP_CLK_NOC] = imx8m_clk_hw_composite_bus_critical("noc", imx8mp_noc_noc_io_sels, ccm_base + 0x8d00);
> +	hws[IMX8MP_CLK_NOC_IO] = imx8m_clk_hw_composite_bus_critical("noc_io", imx8mp_noc_noc_io_sels, ccm_base + 0x8d80);
> +	hws[IMX8MP_CLK_ML_AXI] = imx8m_clk_hw_composite_bus("ml_axi", imx8mp_gpu_ml_bus_sels, ccm_base + 0x8e00);
> +	hws[IMX8MP_CLK_ML_AHB] = imx8m_clk_hw_composite_bus("ml_ahb", imx8mp_gpu_ml_bus_sels, ccm_base + 0x8e80);
>
>  	hws[IMX8MP_CLK_AHB] = imx8m_clk_hw_composite_bus_critical("ahb_root", imx8mp_ahb_sels, ccm_base + 0x9000);
>  	hws[IMX8MP_CLK_AUDIO_AHB] = imx8m_clk_hw_composite_bus("audio_ahb", imx8mp_audio_ahb_sels, ccm_base + 0x9100);
> -	hws[IMX8MP_CLK_MIPI_DSI_ESC_RX] = imx8m_clk_hw_composite_bus("mipi_dsi_esc_rx", imx8mp_mipi_dsi_esc_rx_sels, ccm_base + 0x9200);
> +	hws[IMX8MP_CLK_MIPI_DSI_ESC_RX] = imx8m_clk_hw_composite_bus("mipi_dsi_esc_rx", imx8mp_mipi_dsi_esc_rx_memrepair_sels, ccm_base + 0x9200);
>  	hws[IMX8MP_CLK_MEDIA_DISP2_PIX] = imx8m_clk_hw_composite_bus_flags("media_disp2_pix", imx8mp_media_disp_pix_sels, ccm_base + 0x9300, CLK_SET_RATE_PARENT);
>
>  	hws[IMX8MP_CLK_IPG_ROOT] = imx_clk_hw_divider2("ipg_root", "ahb_root", ccm_base + 0x9080, 0, 1);
>
>  	hws[IMX8MP_CLK_DRAM_ALT] = imx8m_clk_hw_fw_managed_composite("dram_alt", imx8mp_dram_alt_sels, ccm_base + 0xa000);
> -	hws[IMX8MP_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mp_dram_apb_sels, ccm_base + 0xa080);
> -	hws[IMX8MP_CLK_VPU_G1] = imx8m_clk_hw_composite("vpu_g1", imx8mp_vpu_g1_sels, ccm_base + 0xa100);
> -	hws[IMX8MP_CLK_VPU_G2] = imx8m_clk_hw_composite("vpu_g2", imx8mp_vpu_g2_sels, ccm_base + 0xa180);
> -	hws[IMX8MP_CLK_CAN1] = imx8m_clk_hw_composite("can1", imx8mp_can1_sels, ccm_base + 0xa200);
> -	hws[IMX8MP_CLK_CAN2] = imx8m_clk_hw_composite("can2", imx8mp_can2_sels, ccm_base + 0xa280);
> -	hws[IMX8MP_CLK_PCIE_AUX] = imx8m_clk_hw_composite("pcie_aux", imx8mp_pcie_aux_sels, ccm_base + 0xa400);
> -	hws[IMX8MP_CLK_I2C5] = imx8m_clk_hw_composite("i2c5", imx8mp_i2c5_sels, ccm_base + 0xa480);
> -	hws[IMX8MP_CLK_I2C6] = imx8m_clk_hw_composite("i2c6", imx8mp_i2c6_sels, ccm_base + 0xa500);
> +	hws[IMX8MP_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mp_dram_apb_can_ecspi_sels, ccm_base + 0xa080);
> +	hws[IMX8MP_CLK_VPU_G1] = imx8m_clk_hw_composite("vpu_g1", imx8mp_vpu_g1_g2_sels, ccm_base + 0xa100);
> +	hws[IMX8MP_CLK_VPU_G2] = imx8m_clk_hw_composite("vpu_g2", imx8mp_vpu_g1_g2_sels, ccm_base + 0xa180);
> +	hws[IMX8MP_CLK_CAN1] = imx8m_clk_hw_composite("can1", imx8mp_dram_apb_can_ecspi_sels, ccm_base + 0xa200);
> +	hws[IMX8MP_CLK_CAN2] = imx8m_clk_hw_composite("can2", imx8mp_dram_apb_can_ecspi_sels, ccm_base + 0xa280);
> +	hws[IMX8MP_CLK_PCIE_AUX] = imx8m_clk_hw_composite("pcie_aux", imx8mp_pcie_aux_mipi_test_byte_sels, ccm_base + 0xa400);
> +	hws[IMX8MP_CLK_I2C5] = imx8m_clk_hw_composite("i2c5", imx8mp_i2c_hdmi_24m_sels, ccm_base + 0xa480);
> +	hws[IMX8MP_CLK_I2C6] = imx8m_clk_hw_composite("i2c6", imx8mp_i2c_hdmi_24m_sels, ccm_base + 0xa500);
>  	hws[IMX8MP_CLK_SAI1] = imx8m_clk_hw_composite("sai1", imx8mp_sai1_sels, ccm_base + 0xa580);
> -	hws[IMX8MP_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mp_sai2_sels, ccm_base + 0xa600);
> -	hws[IMX8MP_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mp_sai3_sels, ccm_base + 0xa680);
> -	hws[IMX8MP_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mp_sai5_sels, ccm_base + 0xa780);
> -	hws[IMX8MP_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mp_sai6_sels, ccm_base + 0xa800);
> -	hws[IMX8MP_CLK_ENET_QOS] = imx8m_clk_hw_composite("enet_qos", imx8mp_enet_qos_sels, ccm_base + 0xa880);
> -	hws[IMX8MP_CLK_ENET_QOS_TIMER] = imx8m_clk_hw_composite("enet_qos_timer", imx8mp_enet_qos_timer_sels, ccm_base + 0xa900);
> +	hws[IMX8MP_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mp_sai2_5_sels, ccm_base + 0xa600);
> +	hws[IMX8MP_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mp_sai3_6_7_sels, ccm_base + 0xa680);
> +	hws[IMX8MP_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mp_sai2_5_sels, ccm_base + 0xa780);
> +	hws[IMX8MP_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mp_sai3_6_7_sels, ccm_base + 0xa800);
> +	hws[IMX8MP_CLK_ENET_QOS] = imx8m_clk_hw_composite("enet_qos", imx8mp_enet_ref_sels, ccm_base + 0xa880);
> +	hws[IMX8MP_CLK_ENET_QOS_TIMER] = imx8m_clk_hw_composite("enet_qos_timer", imx8mp_enet_timer_sels, ccm_base + 0xa900);
>  	hws[IMX8MP_CLK_ENET_REF] = imx8m_clk_hw_composite("enet_ref", imx8mp_enet_ref_sels, ccm_base + 0xa980);
>  	hws[IMX8MP_CLK_ENET_TIMER] = imx8m_clk_hw_composite("enet_timer", imx8mp_enet_timer_sels, ccm_base + 0xaa00);
>  	hws[IMX8MP_CLK_ENET_PHY_REF] = imx8m_clk_hw_composite("enet_phy_ref", imx8mp_enet_phy_ref_sels, ccm_base + 0xaa80);
>  	hws[IMX8MP_CLK_NAND] = imx8m_clk_hw_composite("nand", imx8mp_nand_sels, ccm_base + 0xab00);
>  	hws[IMX8MP_CLK_QSPI] = imx8m_clk_hw_composite("qspi", imx8mp_qspi_sels, ccm_base + 0xab80);
> -	hws[IMX8MP_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mp_usdhc1_sels, ccm_base + 0xac00);
> -	hws[IMX8MP_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mp_usdhc2_sels, ccm_base + 0xac80);
> -	hws[IMX8MP_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mp_i2c1_sels, ccm_base + 0xad00);
> -	hws[IMX8MP_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mp_i2c2_sels, ccm_base + 0xad80);
> -	hws[IMX8MP_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mp_i2c3_sels, ccm_base + 0xae00);
> -	hws[IMX8MP_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mp_i2c4_sels, ccm_base + 0xae80);
> -
> -	hws[IMX8MP_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mp_uart1_sels, ccm_base + 0xaf00);
> -	hws[IMX8MP_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mp_uart2_sels, ccm_base + 0xaf80);
> -	hws[IMX8MP_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mp_uart3_sels, ccm_base + 0xb000);
> -	hws[IMX8MP_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mp_uart4_sels, ccm_base + 0xb080);
> -	hws[IMX8MP_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mp_usb_core_ref_sels, ccm_base + 0xb100);
> -	hws[IMX8MP_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mp_usb_phy_ref_sels, ccm_base + 0xb180);
> +	hws[IMX8MP_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mp_usdhc_sels, ccm_base + 0xac00);
> +	hws[IMX8MP_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mp_usdhc_sels, ccm_base + 0xac80);
> +	hws[IMX8MP_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mp_i2c_hdmi_24m_sels, ccm_base + 0xad00);
> +	hws[IMX8MP_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mp_i2c_hdmi_24m_sels, ccm_base + 0xad80);
> +	hws[IMX8MP_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mp_i2c_hdmi_24m_sels, ccm_base + 0xae00);
> +	hws[IMX8MP_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mp_i2c_hdmi_24m_sels, ccm_base + 0xae80);
> +
> +	hws[IMX8MP_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mp_uart1_3_sels, ccm_base + 0xaf00);
> +	hws[IMX8MP_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mp_uart2_4_sels, ccm_base + 0xaf80);
> +	hws[IMX8MP_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mp_uart1_3_sels, ccm_base + 0xb000);
> +	hws[IMX8MP_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mp_uart2_4_sels, ccm_base + 0xb080);
> +	hws[IMX8MP_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mp_usb_ref_sels, ccm_base + 0xb100);
> +	hws[IMX8MP_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mp_usb_ref_sels, ccm_base + 0xb180);
>  	hws[IMX8MP_CLK_GIC] = imx8m_clk_hw_composite_critical("gic", imx8mp_gic_sels, ccm_base + 0xb200);
> -	hws[IMX8MP_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mp_ecspi1_sels, ccm_base + 0xb280);
> -	hws[IMX8MP_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mp_ecspi2_sels, ccm_base + 0xb300);
> -	hws[IMX8MP_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mp_pwm1_sels, ccm_base + 0xb380);
> -	hws[IMX8MP_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mp_pwm2_sels, ccm_base + 0xb400);
> -	hws[IMX8MP_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mp_pwm3_sels, ccm_base + 0xb480);
> -	hws[IMX8MP_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mp_pwm4_sels, ccm_base + 0xb500);
> -
> -	hws[IMX8MP_CLK_GPT1] = imx8m_clk_hw_composite("gpt1", imx8mp_gpt1_sels, ccm_base + 0xb580);
> -	hws[IMX8MP_CLK_GPT2] = imx8m_clk_hw_composite("gpt2", imx8mp_gpt2_sels, ccm_base + 0xb600);
> -	hws[IMX8MP_CLK_GPT3] = imx8m_clk_hw_composite("gpt3", imx8mp_gpt3_sels, ccm_base + 0xb680);
> -	hws[IMX8MP_CLK_GPT4] = imx8m_clk_hw_composite("gpt4", imx8mp_gpt4_sels, ccm_base + 0xb700);
> -	hws[IMX8MP_CLK_GPT5] = imx8m_clk_hw_composite("gpt5", imx8mp_gpt5_sels, ccm_base + 0xb780);
> -	hws[IMX8MP_CLK_GPT6] = imx8m_clk_hw_composite("gpt6", imx8mp_gpt6_sels, ccm_base + 0xb800);
> +	hws[IMX8MP_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mp_dram_apb_can_ecspi_sels, ccm_base + 0xb280);
> +	hws[IMX8MP_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mp_dram_apb_can_ecspi_sels, ccm_base + 0xb300);
> +	hws[IMX8MP_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mp_pwm1_2_sels, ccm_base + 0xb380);
> +	hws[IMX8MP_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mp_pwm1_2_sels, ccm_base + 0xb400);
> +	hws[IMX8MP_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mp_pwm3_4_sels, ccm_base + 0xb480);
> +	hws[IMX8MP_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mp_pwm3_4_sels, ccm_base + 0xb500);
> +
> +	hws[IMX8MP_CLK_GPT1] = imx8m_clk_hw_composite("gpt1", imx8mp_gpt1_4_sels, ccm_base + 0xb580);
> +	hws[IMX8MP_CLK_GPT2] = imx8m_clk_hw_composite("gpt2", imx8mp_gpt2_5_sels, ccm_base + 0xb600);
> +	hws[IMX8MP_CLK_GPT3] = imx8m_clk_hw_composite("gpt3", imx8mp_gpt3_6_sels, ccm_base + 0xb680);
> +	hws[IMX8MP_CLK_GPT4] = imx8m_clk_hw_composite("gpt4", imx8mp_gpt1_4_sels, ccm_base + 0xb700);
> +	hws[IMX8MP_CLK_GPT5] = imx8m_clk_hw_composite("gpt5", imx8mp_gpt2_5_sels, ccm_base + 0xb780);
> +	hws[IMX8MP_CLK_GPT6] = imx8m_clk_hw_composite("gpt6", imx8mp_gpt3_6_sels, ccm_base + 0xb800);
>  	hws[IMX8MP_CLK_WDOG] = imx8m_clk_hw_composite("wdog", imx8mp_wdog_sels, ccm_base + 0xb900);
>  	hws[IMX8MP_CLK_WRCLK] = imx8m_clk_hw_composite("wrclk", imx8mp_wrclk_sels, ccm_base + 0xb980);
>  	hws[IMX8MP_CLK_IPP_DO_CLKO1] = imx8m_clk_hw_composite("ipp_do_clko1", imx8mp_ipp_do_clko1_sels, ccm_base + 0xba00);
>  	hws[IMX8MP_CLK_IPP_DO_CLKO2] = imx8m_clk_hw_composite("ipp_do_clko2", imx8mp_ipp_do_clko2_sels, ccm_base + 0xba80);
> -	hws[IMX8MP_CLK_HDMI_FDCC_TST] = imx8m_clk_hw_composite("hdmi_fdcc_tst", imx8mp_hdmi_fdcc_tst_sels, ccm_base + 0xbb00);
> -	hws[IMX8MP_CLK_HDMI_24M] = imx8m_clk_hw_composite("hdmi_24m", imx8mp_hdmi_24m_sels, ccm_base + 0xbb80);
> +	hws[IMX8MP_CLK_HDMI_FDCC_TST] = imx8m_clk_hw_composite("hdmi_fdcc_tst", imx8mp_hdmi_fdcc_cam_pix_sels, ccm_base + 0xbb00);
> +	hws[IMX8MP_CLK_HDMI_24M] = imx8m_clk_hw_composite("hdmi_24m", imx8mp_i2c_hdmi_24m_sels, ccm_base + 0xbb80);
>  	hws[IMX8MP_CLK_HDMI_REF_266M] = imx8m_clk_hw_composite("hdmi_ref_266m", imx8mp_hdmi_ref_266m_sels, ccm_base + 0xbc00);
> -	hws[IMX8MP_CLK_USDHC3] = imx8m_clk_hw_composite("usdhc3", imx8mp_usdhc3_sels, ccm_base + 0xbc80);
> -	hws[IMX8MP_CLK_MEDIA_CAM1_PIX] = imx8m_clk_hw_composite("media_cam1_pix", imx8mp_media_cam1_pix_sels, ccm_base + 0xbd00);
> -	hws[IMX8MP_CLK_MEDIA_MIPI_PHY1_REF] = imx8m_clk_hw_composite("media_mipi_phy1_ref", imx8mp_media_mipi_phy1_ref_sels, ccm_base + 0xbd80);
> +	hws[IMX8MP_CLK_USDHC3] = imx8m_clk_hw_composite("usdhc3", imx8mp_usdhc_sels, ccm_base + 0xbc80);
> +	hws[IMX8MP_CLK_MEDIA_CAM1_PIX] = imx8m_clk_hw_composite("media_cam1_pix", imx8mp_hdmi_fdcc_cam_pix_sels, ccm_base + 0xbd00);
> +	hws[IMX8MP_CLK_MEDIA_MIPI_PHY1_REF] = imx8m_clk_hw_composite("media_mipi_phy1_ref", imx8mp_mipi_phy1_ref_ldb_sels, ccm_base + 0xbd80);
>  	hws[IMX8MP_CLK_MEDIA_DISP1_PIX] = imx8m_clk_hw_composite_bus_flags("media_disp1_pix", imx8mp_media_disp_pix_sels, ccm_base + 0xbe00, CLK_SET_RATE_PARENT);
> -	hws[IMX8MP_CLK_MEDIA_CAM2_PIX] = imx8m_clk_hw_composite("media_cam2_pix", imx8mp_media_cam2_pix_sels, ccm_base + 0xbe80);
> -	hws[IMX8MP_CLK_MEDIA_LDB] = imx8m_clk_hw_composite("media_ldb", imx8mp_media_ldb_sels, ccm_base + 0xbf00);
> -	hws[IMX8MP_CLK_MEMREPAIR] = imx8m_clk_hw_composite_critical("mem_repair", imx8mp_memrepair_sels, ccm_base + 0xbf80);
> -	hws[IMX8MP_CLK_MEDIA_MIPI_TEST_BYTE] = imx8m_clk_hw_composite("media_mipi_test_byte", imx8mp_media_mipi_test_byte_sels, ccm_base + 0xc100);
> -	hws[IMX8MP_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mp_ecspi3_sels, ccm_base + 0xc180);
> +	hws[IMX8MP_CLK_MEDIA_CAM2_PIX] = imx8m_clk_hw_composite("media_cam2_pix", imx8mp_hdmi_fdcc_cam_pix_sels, ccm_base + 0xbe80);
> +	hws[IMX8MP_CLK_MEDIA_LDB] = imx8m_clk_hw_composite("media_ldb", imx8mp_mipi_phy1_ref_ldb_sels, ccm_base + 0xbf00);
> +	hws[IMX8MP_CLK_MEMREPAIR] = imx8m_clk_hw_composite_critical("mem_repair", imx8mp_mipi_dsi_esc_rx_memrepair_sels, ccm_base + 0xbf80);
> +	hws[IMX8MP_CLK_MEDIA_MIPI_TEST_BYTE] = imx8m_clk_hw_composite("media_mipi_test_byte", imx8mp_pcie_aux_mipi_test_byte_sels, ccm_base + 0xc100);
> +	hws[IMX8MP_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mp_dram_apb_can_ecspi_sels, ccm_base + 0xc180);
>  	hws[IMX8MP_CLK_PDM] = imx8m_clk_hw_composite("pdm", imx8mp_pdm_sels, ccm_base + 0xc200);
>  	hws[IMX8MP_CLK_VPU_VC8000E] = imx8m_clk_hw_composite("vpu_vc8000e", imx8mp_vpu_vc8000e_sels, ccm_base + 0xc280);
> -	hws[IMX8MP_CLK_SAI7] = imx8m_clk_hw_composite("sai7", imx8mp_sai7_sels, ccm_base + 0xc300);
> +	hws[IMX8MP_CLK_SAI7] = imx8m_clk_hw_composite("sai7", imx8mp_sai3_6_7_sels, ccm_base + 0xc300);
>
>  	hws[IMX8MP_CLK_DRAM_ALT_ROOT] = imx_clk_hw_fixed_factor("dram_alt_root", "dram_alt", 1, 4);
>  	hws[IMX8MP_CLK_DRAM_CORE] = imx_clk_hw_mux2_flags("dram_core_clk", ccm_base + 0x9800, 24, 1, imx8mp_dram_core_sels, ARRAY_SIZE(imx8mp_dram_core_sels), CLK_IS_CRITICAL);
>
> --
> 2.56.0
>
>
