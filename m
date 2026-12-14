Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261806;
	b=NGCMfJo81Vw0EmmyHMaNNWFYGD3M1MKFhkQrD7DlSrkKvSiUtYbqUFGDT/0EjItXQy4r
	 C6p6sv+A9w8aVBr3dT3rFo5syAPd3sFIZx/T7q0tw0kGaPcQIuXnyO08bTI3jLXL6Yv09
	 IrTozDkagXuREc9cUC0TUGIRPiOfNufqPuMVYX//odI4VWHgvsklVsCsfaenmL4NIGenR
	 /cPqAtDrhnRMYxoej4rhAB96n0MwSihz3gITjWo6riUDjhu6IzyMWEOSGuRb1OMFC364J
	 d/IGqwSZ9a4IjnOeJp6mLezVe5uNLPYuvf37A7hj6WfNac5VExdj59PeRZprN2oqYzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261806;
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
	bh=nBNf+8DJLw1CiO+VAzgbpCevsGTva6h1oXl5c26U/l8=;
	b=cPCRXDPTbfOzNGiG92/OzSITzfWUB2r1ngqm5FuhV9rThPb5dM0W7z59ZKcRy+mCcKFR
	 zyJbq4eNBSpGn06+XtO75L4HxsFxHL2e7HIBXyx/3SLVutEUaD8c4V5scIDe940s7oD9u
	 /GiEM/qQ3O3Mh4KEteLXOalzfaLIPrhQ1U8dSz4p0zheZszksPc/++X0uEtNIJrYtF4L5
	 glErAq+tqsTf7PrHd56ECR/DtQbpQ15zwos8uLuHLDwrvm/vPF4h8KGlcUt5pGgNWt1fM
	 BRvw+hbKV0WxMKRTnm2BFXcY60txnTrIhlcFrGom8z4O8v4L7ThQAegDPSS21h1LYOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Plop7v3b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010036.outbound.protection.outlook.com [52.101.84.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80E3606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Plop7v3b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c7J1BcdrA4KGNTQ4dmwEdzcgVGq3OpeGvp71Oxp0h4i17JF6d5cGIlJ4/r4DJMyE2sS4pJNcTU9tPma6yJ786Y4bAPq1qHjte57Up+971/EAtL0S8I1sOYqAwGM4s2Mz0Nsm8GTeBQu265bJHwDYx9u5KewwqvATC3iYBzbA0FDBhoekKlW/rBZ2W+cQY1nhlCvaeGIzkqIXvPfImocHmIth6tS8tDnAcGozFbHoFzSyg3jUJPooWW9tBw+mqXS4uPBOSiqZNwJyi6Kn0XH6RXXNbYOzYHTALcNpf8tZ5aabY6FRhGXfIz+2uX8biF7oDFiCwa8V9yQ2iFvPCsXOvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nBNf+8DJLw1CiO+VAzgbpCevsGTva6h1oXl5c26U/l8=;
 b=gXWZ67xrZVLKvj3UEObPUHZ2hkofPGuRKoA6nv9szlt33rYqBtaebCDwORhGL1XplSW6qKKxz4y5wAPmP6QcSCz2i8syZRB8y4A4zNkfMUu3xhay9f90xDeaegrvRNx43t8rjuXsSHx1UO0YiQ6PjJe5b0HHcgRqEnEgopSINvh/SUOLKYBBfpnBgxwuaw+6RiXKzWvSZM8kegae+4FjdX3lr33N7bFEFk7ezVtdsEXA2qyienPHemtJb0DPqBRptgX+2CfDJjKvVfIFEf+AnTXmG8/gmlTRr1HK6UkbSL/zlRvu1SfkSKqzXcVTdkwhXZzTJsbfyxfyg9rd96g05A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nBNf+8DJLw1CiO+VAzgbpCevsGTva6h1oXl5c26U/l8=;
 b=Plop7v3bZEjmgig9kC7tI56rES0lCQl7I93LgOkfGxIbFwuhbTD+WoUoG0JONsoYRSLMfi5D7CEe6gzSYeHjDpsjvFNzycfX5+7lPkNeEyQjNL03FuSKGDm3QK4UCK3qUeLPEPl5V5Didq/NaanrZ5pdlAf7/f8+OL9YfLpJjp6lzIEPDPtuRdGScLtCOKAKfRP5ocwEiNbHBh99F5N2Q2/coGtNoxQ9TDAtfOccNpt82QwimfRJ1eGwOhohARY7lk2ZNbtjiKRW26Qv+bJz3ZeXaudzdgOoOOw8lWwI5EunK4HfNDuVHLbF3nXPLj7I3BUmJPBYxxMrx/+OmA9CNg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8689.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:23:18 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:23:18 +0000
Date: Mon, 14 Dec 2026 09:23:10 -0600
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
Subject: Re: [PATCH 01/10] clk: imx: imx8mm: Share identical clock parent
 tables
Message-ID: <ayAJ3vm20kjnExyV@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-1-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-1-847cca65b083@nxp.com>
X-ClientProxiedBy: CPBP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8689:EE_
X-MS-PublicTrafficType: Email
client-request-id: b359ba0f-b74e-4753-b3e8-e2fb9731c71f
request-id: 921f6e68-41f5-4cfc-56ff-08df59f62e13
X-MS-Office365-Filtering-Correlation-Id: 921f6e68-41f5-4cfc-56ff-08df59f62e13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	3oa52p/i870j9jJvtxB2jx52YVoEWG6cDYumc0r4tk+r+0xXDgEfyvGTXC59FVEHMwwvK0KPZ77Jif+919f2+pnb86pFYji2G6JIcoFnKJaw+RGSzRrz3bZ8K4rCe3xe2h7+MPHzvZeyMiaLHVB+AqWYHqAVNiScIyB0zGO6reIoNVNeXE0uungKSWH8XBxu8sVQijOChL9HUHyQGNVQxUrpeAdWqj+RqqPuPwr3g2gke61QJhj5nY8E6GAtkN/082GiW5/cPDIzHTciWXiL2nFRxYr+D3YusSpJMt/L9bt2I30Ow5RO4iy19cjiVCe+gppHnBEu5s/v4O2jS34RzEFPDXwrN6mNS1ncEuqPU85015CBK8j30+wUPGIVkMXtfnkXS1Rf2uKWAf4nnhtv3eHpQqQSJtNZ1x4Hzspa9WZEUBMo8uPlkKGVReuv4i0WvKizeC/JAmX6/iDGVS0FeAa9J61kzj+LpgT698hagIZL+vt8f2OZFTzLxqPcf5Sc37wnPyOsVimKuIRjKs9OVQacmQ2Qp6iN0MN0X4nStFq8ibPFOyOoc4BYLv6LOIUwUTfxCLZNQhd6Ao0c2VHvZiNDdxNiBJwxK5sScaSxJ6ZRDTyVO6NSfougrPTxPEPho0zOOLYOWgePK169K0DkQ1rCwCR65GgZTE6QBI4/UR4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?I0bo1A36TlmXPUarcW8Zm31f8VoJidiQ+zmrXxejUe+RcaOmOJjDYILsC58P?=
 =?us-ascii?Q?Xgidxifu7Bw7Qnnzy6GH6Uwb6Zc0KNaA+kJZDV80ewfu5RrCSCTKZR+DAG+T?=
 =?us-ascii?Q?EoYzN8CS+RHZI4rIRM7VjGpBfHbqihovqs1cAeyr8Mp+LTJjxiZRziUAk5Uc?=
 =?us-ascii?Q?j3Gs1dZsG3C3HNyJuH+BVUQR0D8OBzeoKpdW+p/IkgiGImecp5Pcedm+vdWN?=
 =?us-ascii?Q?WJxSwMRvCSRZqVX2jIpCQfWfhkzKMVTZVWtpJf3C93eHthXmgv53IPMyPDo1?=
 =?us-ascii?Q?SDXueAVV0sKkyv4GhCQZdk71Gb3gE+2Dch7Y3GZhtOiQYD/1Ct9Cj0HMipKG?=
 =?us-ascii?Q?5K1BHHZvhrxKZtcZchdHiflqKP8qF3jnPV+bPFSWe7yzwIgC49VwP0fmhaHS?=
 =?us-ascii?Q?TvWi3zrd3t2IB7mut3cFwgaoAsE0gkWQ82WVW6FzYu9XvZENSfaOwNZxKOan?=
 =?us-ascii?Q?jyJ9QVcGM06XoCsWblnstkDZ/iUOztUC1Yk2meiiXQAJX03Q6DIWnlqqX7Jt?=
 =?us-ascii?Q?RurfkA5Hy3Tc66wQagwAWzvhzaS1lgbSXzOGxfdrrt85aewX1iHkeKwFI9CL?=
 =?us-ascii?Q?mFQitZ7gABwH53AGjusijfVwgxbpaZMA8CVeoJivwrA/MMumm7F/OEFa8JTi?=
 =?us-ascii?Q?cB9qIjpNY2v6Epjz6MhF0jaz5sRWG1u4XLqCgXGNezH+Rli4EcYfIwudlNFU?=
 =?us-ascii?Q?UA8RZhhMz9b0UDc33F0X+sbi7wASWUSfx2kYyseMpa1TgkfJzd66i7AmvuLR?=
 =?us-ascii?Q?6AgdepdmpD0rYVC78+Z5wEGxDlSYU6j3rx3J5pgtHHBNrF7QaIiBDidsWDmu?=
 =?us-ascii?Q?n3VAdPup5v42cUY7gssF5Xbfum5SYp9jqjFtGDROj+VeWXdTthrn68I5xlQQ?=
 =?us-ascii?Q?QzSgh1boa/7X/JRzs+uio0DVfxxCMNdJFfmzgi/eB9fcQPbN3MLsfDnjDKqk?=
 =?us-ascii?Q?cN5tGNL8yaKNzi5IL/ITFajOCN6UBqW3IRsRLJyQUaE7NYfbNOb8JIAn/KhK?=
 =?us-ascii?Q?nNknqafvYpmmOlb20r8tdAfaBCxIcYKtBdfMkWqYqxL6iWbijNn4EPbPy6uU?=
 =?us-ascii?Q?HJqxGcqdF4Bqx3XKlCPZYlqurgpkQWLugozm8Oj+Ej23pmphqm91zjafDerH?=
 =?us-ascii?Q?6Njgg0vc0HHqGqdzm2qWA8XSe6whuDbYV9PzLTFIcuegPdIzUQ3wzAOUi1XF?=
 =?us-ascii?Q?hObzZdPE5EFpgWNmtDdGdCtDTQDDfDhUBG7CC29V0ghnv/u9ZTW0pG5GcQ/q?=
 =?us-ascii?Q?uMAm7Q/cWShxNTv3kYr3h+wLygfwX7lkExPR/gVMVXfHjANGE3Qgger1ld1P?=
 =?us-ascii?Q?onOmFFJNUNtl7Lzo0tzpDb/LLbs+2hE6hS4TsQFBo3QECk+LyqGtPTZocC2j?=
 =?us-ascii?Q?fXJhtx+vcOOH+OwgSfFrIm+vOYQp0dslCzdhLOaZYWFbzXVpkJQ94N//oFDf?=
 =?us-ascii?Q?vrW5Wv9Ule0b1f/ux/y+2Pzg38GNCm3HVR/CgrnQjvQugyNU0Swmi9/pQg9k?=
 =?us-ascii?Q?xaBj56RjpOSuy8OaSvtarkNs/D9VU9LlxAa6IHdyx+cw+4WULWUdjbwRM0LC?=
 =?us-ascii?Q?oVgPSAKU0CpmdPyA2gqwAHV/+bhMgcYLVdeH2s+7IGcjv8Dnz902Tbvhv8Yo?=
 =?us-ascii?Q?DDRABcWQCI6NsGC9wTymz6JZdxscnAjXeZ9e9h69tOp3fkr7F1cRqP3bZzn7?=
 =?us-ascii?Q?EZ/n8uLQDFyxPSrtf6QHAA9W/XNanaVMav1fJgvYf0iGKTkQXHQ4FMSmLG8u?=
 =?us-ascii?Q?DWnP3grJ4guR4gP1vVm/Yej5w/pWxUD0gcyuwrG0Oxqat+Uy7+Pk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 921f6e68-41f5-4cfc-56ff-08df59f62e13
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:23:18.2182
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nKvADAHZeJ+tnegCw02CtdeHbviw59EReiu+jBjXzAPO2lR0P37s5AxjK7DKCyeNyQ9XFK6Ay+Ip/UAE42/ARKMIgw7+dSdZzIOd6gKzVhXW5CNV5w87njBwRuIyIQq9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8689

On Mon, Dec 14, 2026 at 09:41:19PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Keep the mux indices and clock registration arguments
> unchanged while removing 30 eight-entry tables (1920 bytes on arm64).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx8mm.c | 326 +++++++++++++++++++------------------------
>  1 file changed, 140 insertions(+), 186 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx8mm.c b/drivers/clk/imx/clk-imx8mm.c
> index 89d442415a01..d3547926b216 100644
> --- a/drivers/clk/imx/clk-imx8mm.c
> +++ b/drivers/clk/imx/clk-imx8mm.c
> @@ -47,11 +47,10 @@ static const char *imx8mm_m4_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll2_250
>  static const char *imx8mm_vpu_sels[] = {"osc_24m", "arm_pll_out", "sys_pll2_500m", "sys_pll2_1000m",
>  					"sys_pll1_800m", "sys_pll1_400m", "audio_pll1_out", "vpu_pll_out", };
>
> -static const char *imx8mm_gpu3d_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m", "sys_pll3_out",
> -					  "sys_pll2_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> -
> -static const char *imx8mm_gpu2d_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m", "sys_pll3_out",
> -					  "sys_pll2_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> +static const char * const imx8mm_gpu_core_sels[] = {
> +	"osc_24m", "gpu_pll_out", "sys_pll1_800m", "sys_pll3_out",
> +	"sys_pll2_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out",
> +};
>
>  static const char *imx8mm_main_axi_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll1_800m", "sys_pll2_250m",
>  					     "sys_pll2_1000m", "audio_pll1_out", "video_pll1_out", "sys_pll1_100m",};
> @@ -77,11 +76,10 @@ static const char *imx8mm_disp_rtrm_sels[] = {"osc_24m", "sys_pll1_800m", "sys_p
>  static const char *imx8mm_usb_bus_sels[] = {"osc_24m", "sys_pll2_500m", "sys_pll1_800m", "sys_pll2_100m",
>  					    "sys_pll2_200m", "clk_ext2", "clk_ext4", "audio_pll2_out", };
>
> -static const char *imx8mm_gpu_axi_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out", "sys_pll3_out", "sys_pll2_1000m",
> -					    "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> -
> -static const char *imx8mm_gpu_ahb_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out", "sys_pll3_out", "sys_pll2_1000m",
> -					    "audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> +static const char * const imx8mm_gpu_bus_sels[] = {
> +	"osc_24m", "sys_pll1_800m", "gpu_pll_out", "sys_pll3_out",
> +	"sys_pll2_1000m", "audio_pll1_out", "video_pll1_out", "audio_pll2_out",
> +};
>
>  static const char *imx8mm_noc_sels[] = {"osc_24m", "sys_pll1_800m", "sys_pll3_out", "sys_pll2_1000m", "sys_pll2_500m",
>  					"audio_pll1_out", "video_pll1_out", "audio_pll2_out", };
> @@ -98,59 +96,55 @@ static const char *imx8mm_audio_ahb_sels[] = {"osc_24m", "sys_pll2_500m", "sys_p
>  static const char *imx8mm_dram_alt_sels[] = {"osc_24m", "sys_pll1_800m", "sys_pll1_100m", "sys_pll2_500m",
>  					     "sys_pll2_1000m", "sys_pll3_out", "audio_pll1_out", "sys_pll1_266m", };
>
> -static const char *imx8mm_dram_apb_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll1_160m",
> -					     "sys_pll1_800m", "sys_pll3_out", "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char *imx8mm_vpu_g1_sels[] = {"osc_24m", "vpu_pll_out", "sys_pll1_800m", "sys_pll2_1000m",
> -					   "sys_pll1_100m", "sys_pll2_125m", "sys_pll3_out", "audio_pll1_out", };
> -
> -static const char *imx8mm_vpu_g2_sels[] = {"osc_24m", "vpu_pll_out", "sys_pll1_800m", "sys_pll2_1000m",
> -					   "sys_pll1_100m", "sys_pll2_125m", "sys_pll3_out", "audio_pll1_out", };
> -
> -static const char *imx8mm_disp_dtrc_sels[] = {"osc_24m", "dummy", "sys_pll1_800m", "sys_pll2_1000m",
> -					      "sys_pll1_160m", "video_pll1_out", "sys_pll3_out", "audio_pll2_out", };
> -
> -static const char *imx8mm_disp_dc8000_sels[] = {"osc_24m", "dummy", "sys_pll1_800m", "sys_pll2_1000m",
> -						"sys_pll1_160m", "video_pll1_out", "sys_pll3_out", "audio_pll2_out", };
> -
> -static const char *imx8mm_pcie1_ctrl_sels[] = {"osc_24m", "sys_pll2_250m", "sys_pll2_200m", "sys_pll1_266m",
> -					       "sys_pll1_800m", "sys_pll2_500m", "sys_pll2_333m", "sys_pll3_out", };
> -
> -static const char *imx8mm_pcie1_phy_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll2_500m", "clk_ext1", "clk_ext2",
> -					      "clk_ext3", "clk_ext4", "sys_pll1_400m", };
> -
> -static const char *imx8mm_pcie1_aux_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll2_50m", "sys_pll3_out",
> -					      "sys_pll2_100m", "sys_pll1_80m", "sys_pll1_160m", "sys_pll1_200m", };
> -
> -static const char *imx8mm_dc_pixel_sels[] = {"osc_24m", "video_pll1_out", "audio_pll2_out", "audio_pll1_out",
> -					     "sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out", "clk_ext4", };
> +static const char * const imx8mm_dram_apb_ecspi_sels[] = {
> +	"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll1_160m",
> +	"sys_pll1_800m", "sys_pll3_out", "sys_pll2_250m", "audio_pll2_out",
> +};
>
> -static const char *imx8mm_lcdif_pixel_sels[] = {"osc_24m", "video_pll1_out", "audio_pll2_out", "audio_pll1_out",
> -						"sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out", "clk_ext4", };
> +static const char * const imx8mm_vpu_g1_g2_sels[] = {
> +	"osc_24m", "vpu_pll_out", "sys_pll1_800m", "sys_pll2_1000m",
> +	"sys_pll1_100m", "sys_pll2_125m", "sys_pll3_out", "audio_pll1_out",
> +};
>
> -static const char *imx8mm_sai1_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					 "sys_pll1_133m", "osc_hdmi", "clk_ext1", "clk_ext2", };
> +static const char * const imx8mm_disp_dtrc_dc8000_sels[] = {
> +	"osc_24m", "dummy", "sys_pll1_800m", "sys_pll2_1000m",
> +	"sys_pll1_160m", "video_pll1_out", "sys_pll3_out", "audio_pll2_out",
> +};
>
> -static const char *imx8mm_sai2_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					 "sys_pll1_133m", "osc_hdmi", "clk_ext2", "clk_ext3", };
> +static const char * const imx8mm_pcie_ctrl_sels[] = {
> +	"osc_24m", "sys_pll2_250m", "sys_pll2_200m", "sys_pll1_266m",
> +	"sys_pll1_800m", "sys_pll2_500m", "sys_pll2_333m", "sys_pll3_out",
> +};
>
> -static const char *imx8mm_sai3_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					 "sys_pll1_133m", "osc_hdmi", "clk_ext3", "clk_ext4", };
> +static const char * const imx8mm_pcie_phy_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll2_500m", "clk_ext1",
> +	"clk_ext2", "clk_ext3", "clk_ext4", "sys_pll1_400m",
> +};
>
> -static const char *imx8mm_sai4_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					 "sys_pll1_133m", "osc_hdmi", "clk_ext1", "clk_ext2", };
> +static const char * const imx8mm_pcie_aux_sels[] = {
> +	"osc_24m", "sys_pll2_200m", "sys_pll2_50m", "sys_pll3_out",
> +	"sys_pll2_100m", "sys_pll1_80m", "sys_pll1_160m", "sys_pll1_200m",
> +};
>
> -static const char *imx8mm_sai5_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					 "sys_pll1_133m", "osc_hdmi", "clk_ext2", "clk_ext3", };
> +static const char * const imx8mm_disp_pixel_sels[] = {
> +	"osc_24m", "video_pll1_out", "audio_pll2_out", "audio_pll1_out",
> +	"sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out", "clk_ext4",
> +};
>
> -static const char *imx8mm_sai6_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					 "sys_pll1_133m", "osc_hdmi", "clk_ext3", "clk_ext4", };
> +static const char * const imx8mm_sai1_4_sels[] = {
> +	"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys_pll1_133m", "osc_hdmi", "clk_ext1", "clk_ext2",
> +};
>
> -static const char *imx8mm_spdif1_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					   "sys_pll1_133m", "osc_hdmi", "clk_ext2", "clk_ext3", };
> +static const char * const imx8mm_sai2_5_spdif1_sels[] = {
> +	"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys_pll1_133m", "osc_hdmi", "clk_ext2", "clk_ext3",
> +};
>
> -static const char *imx8mm_spdif2_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> -					   "sys_pll1_133m", "osc_hdmi", "clk_ext3", "clk_ext4", };
> +static const char * const imx8mm_sai3_6_spdif2_sels[] = {
> +	"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll1_out",
> +	"sys_pll1_133m", "osc_hdmi", "clk_ext3", "clk_ext4",
> +};
>
>  static const char *imx8mm_enet_ref_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_50m", "sys_pll2_100m",
>  					     "sys_pll1_160m", "audio_pll1_out", "video_pll1_out", "clk_ext4", };
> @@ -167,62 +161,43 @@ static const char *imx8mm_nand_sels[] = {"osc_24m", "sys_pll2_500m", "audio_pll1
>  static const char *imx8mm_qspi_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll2_333m", "sys_pll2_500m",
>  					 "audio_pll2_out", "sys_pll1_266m", "sys_pll3_out", "sys_pll1_100m", };
>
> -static const char *imx8mm_usdhc1_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m", "sys_pll2_500m",
> -					   "sys_pll3_out", "sys_pll1_266m", "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char *imx8mm_usdhc2_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m", "sys_pll2_500m",
> -					   "sys_pll3_out", "sys_pll1_266m", "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char *imx8mm_i2c1_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m", "sys_pll3_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char *imx8mm_i2c2_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m", "sys_pll3_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char *imx8mm_i2c3_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m", "sys_pll3_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char *imx8mm_i2c4_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m", "sys_pll3_out", "audio_pll1_out",
> -					 "video_pll1_out", "audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char *imx8mm_uart1_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> -					  "sys_pll3_out", "clk_ext2", "clk_ext4", "audio_pll2_out", };
> -
> -static const char *imx8mm_uart2_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> -					  "sys_pll3_out", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mm_usdhc_sels[] = {
> +	"osc_24m", "sys_pll1_400m", "sys_pll1_800m", "sys_pll2_500m",
> +	"sys_pll3_out", "sys_pll1_266m", "audio_pll2_out", "sys_pll1_100m",
> +};
>
> -static const char *imx8mm_uart3_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> -					  "sys_pll3_out", "clk_ext2", "clk_ext4", "audio_pll2_out", };
> +static const char * const imx8mm_i2c_sels[] = {
> +	"osc_24m", "sys_pll1_160m", "sys_pll2_50m", "sys_pll3_out",
> +	"audio_pll1_out", "video_pll1_out", "audio_pll2_out", "sys_pll1_133m",
> +};
>
> -static const char *imx8mm_uart4_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> -					  "sys_pll3_out", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mm_uart1_3_sels[] = {
> +	"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> +	"sys_pll3_out", "clk_ext2", "clk_ext4", "audio_pll2_out",
> +};
>
> -static const char *imx8mm_usb_core_sels[] = {"osc_24m", "sys_pll1_100m", "sys_pll1_40m", "sys_pll2_100m",
> -					     "sys_pll2_200m", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mm_uart2_4_sels[] = {
> +	"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> +	"sys_pll3_out", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
> -static const char *imx8mm_usb_phy_sels[] = {"osc_24m", "sys_pll1_100m", "sys_pll1_40m", "sys_pll2_100m",
> -					     "sys_pll2_200m", "clk_ext2", "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mm_usb_ref_sels[] = {
> +	"osc_24m", "sys_pll1_100m", "sys_pll1_40m", "sys_pll2_100m",
> +	"sys_pll2_200m", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
>  static const char *imx8mm_gic_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll2_100m",
>  					"sys_pll1_800m", "clk_ext2", "clk_ext4", "audio_pll2_out" };
>
> -static const char *imx8mm_ecspi1_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll1_160m",
> -					   "sys_pll1_800m", "sys_pll3_out", "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char *imx8mm_ecspi2_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll1_160m",
> -					   "sys_pll1_800m", "sys_pll3_out", "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char *imx8mm_pwm1_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> -					 "sys_pll3_out", "clk_ext1", "sys_pll1_80m", "video_pll1_out", };
> -
> -static const char *imx8mm_pwm2_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> -					 "sys_pll3_out", "clk_ext1", "sys_pll1_80m", "video_pll1_out", };
> -
> -static const char *imx8mm_pwm3_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> -					 "sys_pll3_out", "clk_ext2", "sys_pll1_80m", "video_pll1_out", };
> +static const char * const imx8mm_pwm1_2_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> +	"sys_pll3_out", "clk_ext1", "sys_pll1_80m", "video_pll1_out",
> +};
>
> -static const char *imx8mm_pwm4_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> -					 "sys_pll3_out", "clk_ext2", "sys_pll1_80m", "video_pll1_out", };
> +static const char * const imx8mm_pwm3_4_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> +	"sys_pll3_out", "clk_ext2", "sys_pll1_80m", "video_pll1_out",
> +};
>
>  static const char *imx8mm_gpt1_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m", "sys_pll1_40m",
>  					 "video_pll1_out", "sys_pll1_80m", "audio_pll1_out", "clk_ext1" };
> @@ -233,8 +208,10 @@ static const char *imx8mm_wdog_sels[] = {"osc_24m", "sys_pll1_133m", "sys_pll1_1
>  static const char *imx8mm_wrclk_sels[] = {"osc_24m", "sys_pll1_40m", "vpu_pll_out", "sys_pll3_out", "sys_pll2_200m",
>  					  "sys_pll1_266m", "sys_pll2_500m", "sys_pll1_100m", };
>
> -static const char *imx8mm_dsi_core_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m", "sys_pll1_800m",
> -					     "sys_pll2_1000m", "sys_pll3_out", "audio_pll2_out", "video_pll1_out", };
> +static const char * const imx8mm_dsi_csi_core_sels[] = {
> +	"osc_24m", "sys_pll1_266m", "sys_pll2_250m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "sys_pll3_out", "audio_pll2_out", "video_pll1_out",
> +};
>
>  static const char *imx8mm_dsi_phy_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_100m", "sys_pll1_800m",
>  					    "sys_pll2_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out", };
> @@ -242,38 +219,15 @@ static const char *imx8mm_dsi_phy_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll
>  static const char *imx8mm_dsi_dbi_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_100m", "sys_pll1_800m",
>  					    "sys_pll2_1000m", "sys_pll3_out", "audio_pll2_out", "video_pll1_out", };
>
> -static const char *imx8mm_usdhc3_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m", "sys_pll2_500m",
> -					   "sys_pll3_out", "sys_pll1_266m", "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char *imx8mm_csi1_core_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m", "sys_pll1_800m",
> -					      "sys_pll2_1000m", "sys_pll3_out", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char *imx8mm_csi1_phy_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll2_100m", "sys_pll1_800m",
> -					     "sys_pll2_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char *imx8mm_csi1_esc_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_80m", "sys_pll1_800m",
> -					     "sys_pll2_1000m", "sys_pll3_out", "clk_ext3", "audio_pll2_out", };
> -
> -static const char *imx8mm_csi2_core_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m", "sys_pll1_800m",
> -					      "sys_pll2_1000m", "sys_pll3_out", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char *imx8mm_csi2_phy_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll2_100m", "sys_pll1_800m",
> -					     "sys_pll2_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out", };
> -
> -static const char *imx8mm_csi2_esc_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_80m", "sys_pll1_800m",
> -					     "sys_pll2_1000m", "sys_pll3_out", "clk_ext3", "audio_pll2_out", };
> -
> -static const char *imx8mm_pcie2_ctrl_sels[] = {"osc_24m", "sys_pll2_250m", "sys_pll2_200m", "sys_pll1_266m",
> -					       "sys_pll1_800m", "sys_pll2_500m", "sys_pll2_333m", "sys_pll3_out", };
> -
> -static const char *imx8mm_pcie2_phy_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll2_500m", "clk_ext1",
> -					      "clk_ext2", "clk_ext3", "clk_ext4", "sys_pll1_400m", };
> -
> -static const char *imx8mm_pcie2_aux_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll2_50m", "sys_pll3_out",
> -					      "sys_pll2_100m", "sys_pll1_80m", "sys_pll1_160m", "sys_pll1_200m", };
> +static const char * const imx8mm_csi_phy_sels[] = {
> +	"osc_24m", "sys_pll2_333m", "sys_pll2_100m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "clk_ext2", "audio_pll2_out", "video_pll1_out",
> +};
>
> -static const char *imx8mm_ecspi3_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll1_160m",
> -					   "sys_pll1_800m", "sys_pll3_out", "sys_pll2_250m", "audio_pll2_out", };
> +static const char * const imx8mm_csi_esc_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_80m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "sys_pll3_out", "clk_ext3", "audio_pll2_out",
> +};
>
>  static const char *imx8mm_pdm_sels[] = {"osc_24m", "sys_pll2_100m", "audio_pll1_out", "sys_pll1_800m",
>  					"sys_pll2_1000m", "sys_pll3_out", "clk_ext3", "audio_pll2_out", };
> @@ -409,8 +363,8 @@ static int imx8mm_clocks_probe(struct platform_device *pdev)
>
>  	hws[IMX8MM_CLK_M4_CORE] = imx8m_clk_hw_composite_core("arm_m4_core", imx8mm_m4_sels, base + 0x8080);
>  	hws[IMX8MM_CLK_VPU_CORE] = imx8m_clk_hw_composite_core("vpu_core", imx8mm_vpu_sels, base + 0x8100);
> -	hws[IMX8MM_CLK_GPU3D_CORE] = imx8m_clk_hw_composite_core("gpu3d_core", imx8mm_gpu3d_sels, base + 0x8180);
> -	hws[IMX8MM_CLK_GPU2D_CORE] = imx8m_clk_hw_composite_core("gpu2d_core", imx8mm_gpu2d_sels, base + 0x8200);
> +	hws[IMX8MM_CLK_GPU3D_CORE] = imx8m_clk_hw_composite_core("gpu3d_core", imx8mm_gpu_core_sels, base + 0x8180);
> +	hws[IMX8MM_CLK_GPU2D_CORE] = imx8m_clk_hw_composite_core("gpu2d_core", imx8mm_gpu_core_sels, base + 0x8200);
>
>  	/* For backwards compatibility */
>  	hws[IMX8MM_CLK_M4_SRC] = hws[IMX8MM_CLK_M4_CORE];
> @@ -438,8 +392,8 @@ static int imx8mm_clocks_probe(struct platform_device *pdev)
>  	hws[IMX8MM_CLK_DISP_APB] = imx8m_clk_hw_composite_bus("disp_apb", imx8mm_disp_apb_sels, base + 0x8a80);
>  	hws[IMX8MM_CLK_DISP_RTRM] = imx8m_clk_hw_composite_bus("disp_rtrm", imx8mm_disp_rtrm_sels, base + 0x8b00);
>  	hws[IMX8MM_CLK_USB_BUS] = imx8m_clk_hw_composite_bus("usb_bus", imx8mm_usb_bus_sels, base + 0x8b80);
> -	hws[IMX8MM_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mm_gpu_axi_sels, base + 0x8c00);
> -	hws[IMX8MM_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mm_gpu_ahb_sels, base + 0x8c80);
> +	hws[IMX8MM_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mm_gpu_bus_sels, base + 0x8c00);
> +	hws[IMX8MM_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mm_gpu_bus_sels, base + 0x8c80);
>  	hws[IMX8MM_CLK_NOC] = imx8m_clk_hw_composite_bus_critical("noc", imx8mm_noc_sels, base + 0x8d00);
>  	hws[IMX8MM_CLK_NOC_APB] = imx8m_clk_hw_composite_bus_critical("noc_apb", imx8mm_noc_apb_sels, base + 0x8d80);
>
> @@ -457,69 +411,69 @@ static int imx8mm_clocks_probe(struct platform_device *pdev)
>  	 * as div value should always be read from hardware
>  	 */
>  	hws[IMX8MM_CLK_DRAM_ALT] = imx8m_clk_hw_fw_managed_composite("dram_alt", imx8mm_dram_alt_sels, base + 0xa000);
> -	hws[IMX8MM_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mm_dram_apb_sels, base + 0xa080);
> +	hws[IMX8MM_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mm_dram_apb_ecspi_sels, base + 0xa080);
>
>  	/* IP */
> -	hws[IMX8MM_CLK_VPU_G1] = imx8m_clk_hw_composite("vpu_g1", imx8mm_vpu_g1_sels, base + 0xa100);
> -	hws[IMX8MM_CLK_VPU_G2] = imx8m_clk_hw_composite("vpu_g2", imx8mm_vpu_g2_sels, base + 0xa180);
> -	hws[IMX8MM_CLK_DISP_DTRC] = imx8m_clk_hw_composite("disp_dtrc", imx8mm_disp_dtrc_sels, base + 0xa200);
> -	hws[IMX8MM_CLK_DISP_DC8000] = imx8m_clk_hw_composite("disp_dc8000", imx8mm_disp_dc8000_sels, base + 0xa280);
> -	hws[IMX8MM_CLK_PCIE1_CTRL] = imx8m_clk_hw_composite("pcie1_ctrl", imx8mm_pcie1_ctrl_sels, base + 0xa300);
> -	hws[IMX8MM_CLK_PCIE1_PHY] = imx8m_clk_hw_composite("pcie1_phy", imx8mm_pcie1_phy_sels, base + 0xa380);
> -	hws[IMX8MM_CLK_PCIE1_AUX] = imx8m_clk_hw_composite("pcie1_aux", imx8mm_pcie1_aux_sels, base + 0xa400);
> -	hws[IMX8MM_CLK_DC_PIXEL] = imx8m_clk_hw_composite("dc_pixel", imx8mm_dc_pixel_sels, base + 0xa480);
> -	hws[IMX8MM_CLK_LCDIF_PIXEL] = imx8m_clk_hw_composite_flags("lcdif_pixel", imx8mm_lcdif_pixel_sels, base + 0xa500, CLK_SET_RATE_PARENT);
> -	hws[IMX8MM_CLK_SAI1] = imx8m_clk_hw_composite("sai1", imx8mm_sai1_sels, base + 0xa580);
> -	hws[IMX8MM_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mm_sai2_sels, base + 0xa600);
> -	hws[IMX8MM_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mm_sai3_sels, base + 0xa680);
> -	hws[IMX8MM_CLK_SAI4] = imx8m_clk_hw_composite("sai4", imx8mm_sai4_sels, base + 0xa700);
> -	hws[IMX8MM_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mm_sai5_sels, base + 0xa780);
> -	hws[IMX8MM_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mm_sai6_sels, base + 0xa800);
> -	hws[IMX8MM_CLK_SPDIF1] = imx8m_clk_hw_composite("spdif1", imx8mm_spdif1_sels, base + 0xa880);
> -	hws[IMX8MM_CLK_SPDIF2] = imx8m_clk_hw_composite("spdif2", imx8mm_spdif2_sels, base + 0xa900);
> +	hws[IMX8MM_CLK_VPU_G1] = imx8m_clk_hw_composite("vpu_g1", imx8mm_vpu_g1_g2_sels, base + 0xa100);
> +	hws[IMX8MM_CLK_VPU_G2] = imx8m_clk_hw_composite("vpu_g2", imx8mm_vpu_g1_g2_sels, base + 0xa180);
> +	hws[IMX8MM_CLK_DISP_DTRC] = imx8m_clk_hw_composite("disp_dtrc", imx8mm_disp_dtrc_dc8000_sels, base + 0xa200);
> +	hws[IMX8MM_CLK_DISP_DC8000] = imx8m_clk_hw_composite("disp_dc8000", imx8mm_disp_dtrc_dc8000_sels, base + 0xa280);
> +	hws[IMX8MM_CLK_PCIE1_CTRL] = imx8m_clk_hw_composite("pcie1_ctrl", imx8mm_pcie_ctrl_sels, base + 0xa300);
> +	hws[IMX8MM_CLK_PCIE1_PHY] = imx8m_clk_hw_composite("pcie1_phy", imx8mm_pcie_phy_sels, base + 0xa380);
> +	hws[IMX8MM_CLK_PCIE1_AUX] = imx8m_clk_hw_composite("pcie1_aux", imx8mm_pcie_aux_sels, base + 0xa400);
> +	hws[IMX8MM_CLK_DC_PIXEL] = imx8m_clk_hw_composite("dc_pixel", imx8mm_disp_pixel_sels, base + 0xa480);
> +	hws[IMX8MM_CLK_LCDIF_PIXEL] = imx8m_clk_hw_composite_flags("lcdif_pixel", imx8mm_disp_pixel_sels, base + 0xa500, CLK_SET_RATE_PARENT);
> +	hws[IMX8MM_CLK_SAI1] = imx8m_clk_hw_composite("sai1", imx8mm_sai1_4_sels, base + 0xa580);
> +	hws[IMX8MM_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mm_sai2_5_spdif1_sels, base + 0xa600);
> +	hws[IMX8MM_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mm_sai3_6_spdif2_sels, base + 0xa680);
> +	hws[IMX8MM_CLK_SAI4] = imx8m_clk_hw_composite("sai4", imx8mm_sai1_4_sels, base + 0xa700);
> +	hws[IMX8MM_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mm_sai2_5_spdif1_sels, base + 0xa780);
> +	hws[IMX8MM_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mm_sai3_6_spdif2_sels, base + 0xa800);
> +	hws[IMX8MM_CLK_SPDIF1] = imx8m_clk_hw_composite("spdif1", imx8mm_sai2_5_spdif1_sels, base + 0xa880);
> +	hws[IMX8MM_CLK_SPDIF2] = imx8m_clk_hw_composite("spdif2", imx8mm_sai3_6_spdif2_sels, base + 0xa900);
>  	hws[IMX8MM_CLK_ENET_REF] = imx8m_clk_hw_composite("enet_ref", imx8mm_enet_ref_sels, base + 0xa980);
>  	hws[IMX8MM_CLK_ENET_TIMER] = imx8m_clk_hw_composite("enet_timer", imx8mm_enet_timer_sels, base + 0xaa00);
>  	hws[IMX8MM_CLK_ENET_PHY_REF] = imx8m_clk_hw_composite("enet_phy", imx8mm_enet_phy_sels, base + 0xaa80);
>  	hws[IMX8MM_CLK_NAND] = imx8m_clk_hw_composite("nand", imx8mm_nand_sels, base + 0xab00);
>  	hws[IMX8MM_CLK_QSPI] = imx8m_clk_hw_composite("qspi", imx8mm_qspi_sels, base + 0xab80);
> -	hws[IMX8MM_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mm_usdhc1_sels, base + 0xac00);
> -	hws[IMX8MM_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mm_usdhc2_sels, base + 0xac80);
> -	hws[IMX8MM_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mm_i2c1_sels, base + 0xad00);
> -	hws[IMX8MM_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mm_i2c2_sels, base + 0xad80);
> -	hws[IMX8MM_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mm_i2c3_sels, base + 0xae00);
> -	hws[IMX8MM_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mm_i2c4_sels, base + 0xae80);
> -	hws[IMX8MM_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mm_uart1_sels, base + 0xaf00);
> -	hws[IMX8MM_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mm_uart2_sels, base + 0xaf80);
> -	hws[IMX8MM_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mm_uart3_sels, base + 0xb000);
> -	hws[IMX8MM_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mm_uart4_sels, base + 0xb080);
> -	hws[IMX8MM_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mm_usb_core_sels, base + 0xb100);
> -	hws[IMX8MM_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mm_usb_phy_sels, base + 0xb180);
> +	hws[IMX8MM_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mm_usdhc_sels, base + 0xac00);
> +	hws[IMX8MM_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mm_usdhc_sels, base + 0xac80);
> +	hws[IMX8MM_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mm_i2c_sels, base + 0xad00);
> +	hws[IMX8MM_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mm_i2c_sels, base + 0xad80);
> +	hws[IMX8MM_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mm_i2c_sels, base + 0xae00);
> +	hws[IMX8MM_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mm_i2c_sels, base + 0xae80);
> +	hws[IMX8MM_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mm_uart1_3_sels, base + 0xaf00);
> +	hws[IMX8MM_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mm_uart2_4_sels, base + 0xaf80);
> +	hws[IMX8MM_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mm_uart1_3_sels, base + 0xb000);
> +	hws[IMX8MM_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mm_uart2_4_sels, base + 0xb080);
> +	hws[IMX8MM_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mm_usb_ref_sels, base + 0xb100);
> +	hws[IMX8MM_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mm_usb_ref_sels, base + 0xb180);
>  	hws[IMX8MM_CLK_GIC] = imx8m_clk_hw_composite_critical("gic", imx8mm_gic_sels, base + 0xb200);
> -	hws[IMX8MM_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mm_ecspi1_sels, base + 0xb280);
> -	hws[IMX8MM_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mm_ecspi2_sels, base + 0xb300);
> -	hws[IMX8MM_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mm_pwm1_sels, base + 0xb380);
> -	hws[IMX8MM_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mm_pwm2_sels, base + 0xb400);
> -	hws[IMX8MM_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mm_pwm3_sels, base + 0xb480);
> -	hws[IMX8MM_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mm_pwm4_sels, base + 0xb500);
> +	hws[IMX8MM_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mm_dram_apb_ecspi_sels, base + 0xb280);
> +	hws[IMX8MM_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mm_dram_apb_ecspi_sels, base + 0xb300);
> +	hws[IMX8MM_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mm_pwm1_2_sels, base + 0xb380);
> +	hws[IMX8MM_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mm_pwm1_2_sels, base + 0xb400);
> +	hws[IMX8MM_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mm_pwm3_4_sels, base + 0xb480);
> +	hws[IMX8MM_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mm_pwm3_4_sels, base + 0xb500);
>  	hws[IMX8MM_CLK_GPT1] = imx8m_clk_hw_composite("gpt1", imx8mm_gpt1_sels, base + 0xb580);
>  	hws[IMX8MM_CLK_WDOG] = imx8m_clk_hw_composite("wdog", imx8mm_wdog_sels, base + 0xb900);
>  	hws[IMX8MM_CLK_WRCLK] = imx8m_clk_hw_composite("wrclk", imx8mm_wrclk_sels, base + 0xb980);
>  	hws[IMX8MM_CLK_CLKO1] = imx8m_clk_hw_composite("clko1", imx8mm_clko1_sels, base + 0xba00);
>  	hws[IMX8MM_CLK_CLKO2] = imx8m_clk_hw_composite("clko2", imx8mm_clko2_sels, base + 0xba80);
> -	hws[IMX8MM_CLK_DSI_CORE] = imx8m_clk_hw_composite("dsi_core", imx8mm_dsi_core_sels, base + 0xbb00);
> +	hws[IMX8MM_CLK_DSI_CORE] = imx8m_clk_hw_composite("dsi_core", imx8mm_dsi_csi_core_sels, base + 0xbb00);
>  	hws[IMX8MM_CLK_DSI_PHY_REF] = imx8m_clk_hw_composite("dsi_phy_ref", imx8mm_dsi_phy_sels, base + 0xbb80);
>  	hws[IMX8MM_CLK_DSI_DBI] = imx8m_clk_hw_composite("dsi_dbi", imx8mm_dsi_dbi_sels, base + 0xbc00);
> -	hws[IMX8MM_CLK_USDHC3] = imx8m_clk_hw_composite("usdhc3", imx8mm_usdhc3_sels, base + 0xbc80);
> -	hws[IMX8MM_CLK_CSI1_CORE] = imx8m_clk_hw_composite("csi1_core", imx8mm_csi1_core_sels, base + 0xbd00);
> -	hws[IMX8MM_CLK_CSI1_PHY_REF] = imx8m_clk_hw_composite("csi1_phy_ref", imx8mm_csi1_phy_sels, base + 0xbd80);
> -	hws[IMX8MM_CLK_CSI1_ESC] = imx8m_clk_hw_composite("csi1_esc", imx8mm_csi1_esc_sels, base + 0xbe00);
> -	hws[IMX8MM_CLK_CSI2_CORE] = imx8m_clk_hw_composite("csi2_core", imx8mm_csi2_core_sels, base + 0xbe80);
> -	hws[IMX8MM_CLK_CSI2_PHY_REF] = imx8m_clk_hw_composite("csi2_phy_ref", imx8mm_csi2_phy_sels, base + 0xbf00);
> -	hws[IMX8MM_CLK_CSI2_ESC] = imx8m_clk_hw_composite("csi2_esc", imx8mm_csi2_esc_sels, base + 0xbf80);
> -	hws[IMX8MM_CLK_PCIE2_CTRL] = imx8m_clk_hw_composite("pcie2_ctrl", imx8mm_pcie2_ctrl_sels, base + 0xc000);
> -	hws[IMX8MM_CLK_PCIE2_PHY] = imx8m_clk_hw_composite("pcie2_phy", imx8mm_pcie2_phy_sels, base + 0xc080);
> -	hws[IMX8MM_CLK_PCIE2_AUX] = imx8m_clk_hw_composite("pcie2_aux", imx8mm_pcie2_aux_sels, base + 0xc100);
> -	hws[IMX8MM_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mm_ecspi3_sels, base + 0xc180);
> +	hws[IMX8MM_CLK_USDHC3] = imx8m_clk_hw_composite("usdhc3", imx8mm_usdhc_sels, base + 0xbc80);
> +	hws[IMX8MM_CLK_CSI1_CORE] = imx8m_clk_hw_composite("csi1_core", imx8mm_dsi_csi_core_sels, base + 0xbd00);
> +	hws[IMX8MM_CLK_CSI1_PHY_REF] = imx8m_clk_hw_composite("csi1_phy_ref", imx8mm_csi_phy_sels, base + 0xbd80);
> +	hws[IMX8MM_CLK_CSI1_ESC] = imx8m_clk_hw_composite("csi1_esc", imx8mm_csi_esc_sels, base + 0xbe00);
> +	hws[IMX8MM_CLK_CSI2_CORE] = imx8m_clk_hw_composite("csi2_core", imx8mm_dsi_csi_core_sels, base + 0xbe80);
> +	hws[IMX8MM_CLK_CSI2_PHY_REF] = imx8m_clk_hw_composite("csi2_phy_ref", imx8mm_csi_phy_sels, base + 0xbf00);
> +	hws[IMX8MM_CLK_CSI2_ESC] = imx8m_clk_hw_composite("csi2_esc", imx8mm_csi_esc_sels, base + 0xbf80);
> +	hws[IMX8MM_CLK_PCIE2_CTRL] = imx8m_clk_hw_composite("pcie2_ctrl", imx8mm_pcie_ctrl_sels, base + 0xc000);
> +	hws[IMX8MM_CLK_PCIE2_PHY] = imx8m_clk_hw_composite("pcie2_phy", imx8mm_pcie_phy_sels, base + 0xc080);
> +	hws[IMX8MM_CLK_PCIE2_AUX] = imx8m_clk_hw_composite("pcie2_aux", imx8mm_pcie_aux_sels, base + 0xc100);
> +	hws[IMX8MM_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mm_dram_apb_ecspi_sels, base + 0xc180);
>  	hws[IMX8MM_CLK_PDM] = imx8m_clk_hw_composite("pdm", imx8mm_pdm_sels, base + 0xc200);
>  	hws[IMX8MM_CLK_VPU_H1] = imx8m_clk_hw_composite("vpu_h1", imx8mm_vpu_h1_sels, base + 0xc280);
>
>
> --
> 2.56.0
>
>
