Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052755;
	b=X9FIYdg+Vdvjeq9Ka1ltnfrK++JHVIzfn4UErmExGEqa6LBfI2XGAbomjxLuG+TmVd8e
	 XwfldZk1hRtKndhnybfWj7We/fTHsI1x8tUmWbQEr/PZgI1jXZKUlVbkeozTYGnfkCvDV
	 hjFHuJ8YLPpJN+T889H7qk9MopZaFD2WEpBBLLyTjRC77Jh7K+EKpvO8PUgUVavmsdavv
	 D02efnF7NM3oxB0Y7QQqFyH/5sTEIVO/E7cuBCSv5XC+UFfBu/O0uU1cg0oSmAdQNOwTo
	 LUAGieOjpBykgPJYUZ7Q/eecupMqYK2IVOjWcV7pWeVTgnQAQFl10NsI7TPgsg07zLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052755;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OxpOKKfnrk1cwicA6tk5QljYzhffhP8qqz6hVvVmUg4=;
	b=wUhjriCSQL+mImWC1ESzP4Xbj5Xok/8x6Y0KjsRzw4WejycAtWPWG8vV17GMWiTgW1Oj
	 G6nqZHqclU2RpntVjDo8usdUHmwUHPNHQFl9X0Q/6Lk6BM6W6PslnqZ5BTERVyys1cR1X
	 5H0JjGet+hzmnBAcbeBMw/48bbDX0/EHFrghg4K0B10YY/K3xlu7d4lPoDXoWMVgvoEGA
	 bgi5AWrO96a7VndlogaHhmAf26VRq555hNb0bzpg9zBwpMaS0Wugs+YEizdYroe40lbF0
	 5vZs/J0l1uuoCaqsudI9aOxpBROtqP1cSgKVz10dazFoOUGsAXdiIHdZTvMkQmwKF2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xmUxA3D7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.19
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010019.outbound.protection.outlook.com [52.101.69.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6824606A33B;
	Mon, 30 Nov 2026 15:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6824606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xmUxA3D7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eLJClZFLrF0TR3lvWhSWU+57mB1/NW5go4WuNwLBqIugiM8Qb/W3FxD+sLzu0gFhxG1e5BQsTTJBeeotYychrnveR/txyu50aQaV5X6BislWbXCVbveWhFDPQDOxMnaSmvwxXkw0fVViFKnpu3Jdmpv3UpYX41s+wCx0KrI13bhOvZkNZIMTdz2IvL+Xxval3Tvq8h9ZFzXfUts3OhjRvYtCoxRfzAHXEg2t6ApemvoVUhxzbrp3R2r2PoFcRMhzZQBlww2Kk1gNT3Kisi2c/mudu5v7bnse8bxpl0Nn/M/+ZPlw8iYIBEPzNw3HSIodvj61ngLcfS1tR8ePUEbwsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OxpOKKfnrk1cwicA6tk5QljYzhffhP8qqz6hVvVmUg4=;
 b=E5EhBNlAEiFOnxa1sRAxPeXthkpk02ElB6jZ4UdcDSqXUDv2xbGV7WzUBI/zjSgFunlMtmOv4FbG7lmzjOTr7KjMbDcXRRSq+Tm/OoKpZiOxzQbHZD0uJ2oKOETAHHgWzNbG8TarKN+uIgSYsuJdPaJC7Ouvog09KJOHwDTD6plRW5rAtpWMAyyELZXMuPZMS27oES7oEpSqj2lU8p3yaBmxZUdOvqc3CQUnp48cVeHIdWDW2e2lQBag4j2mjZhMqWIRUhY5zGxQ7SvSuqenEpMg4kRSSkLyn02ZeFPL/LE4YupaPLfdihAEai8Hg/wySpQwjqui15wi9mq8AfaJrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OxpOKKfnrk1cwicA6tk5QljYzhffhP8qqz6hVvVmUg4=;
 b=xmUxA3D7NbBofdwl5ebzLgJxne9ZSccWwpmRd0UW0KnXk29qBQ5/9KW0G+Lq/1apl8FPhw62ms/VzNXJ62+HZ3EoP34Z+fMj62vauWZhO2OojmaHD2Wr32MOyTaWAssK0f6uQh1afaxEUJC6CBIfUA3tcUE2ZrZXDhOCb4pMnmRnXNef0H9Vi/z67GSEVbisx0Z4PxNL39iiHH3Ut/qqeDmOotGiiryQ3BR1rLXXnqpJceVrc39eYCUKj2mgzs4RtozXhOcjE809+m3utFoEiO0RY2IHXcwppvMnmw6C56dISzYQZHsNmaHMDsX3GZMZssHoxapeo5dItng4gU7lrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21) by DB9PR04MB9353.eurprd04.prod.outlook.com
 (2603:10a6:10:36d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:32:31 +0000
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06]) by AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:32:31 +0000
Date: Mon, 30 Nov 2026 09:32:24 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: abelvesa@kernel.org, peng.fan@nxp.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, Frank.Li@nxp.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	linux-clk@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: imx8ulp: select REGMAP_MMIO
Message-ID: <aw2XCMRUjQ5rFX4G@SMW015318>
References: <20261130130348.78719-1-hppiscas@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130130348.78719-1-hppiscas@163.com>
X-ClientProxiedBy: CPBP307CA0013.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::17) To AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBPR04MB12445:EE_|DB9PR04MB9353:EE_
X-MS-Office365-Filtering-Correlation-Id: e1674a38-0f1c-43b1-a2bf-08df4ef72644
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|261009223027099003|22082099003|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	MH5WXXsaDaBgbB45DFV83LQBGL4gBZLg9C5b3PY46XJKUSP2VpvMuVrkEAMFV1w8suZgPGH42vf5vo1ZDdEsvOSBgY+2bi+0TFFNks4sBQLgntzLs+R6rHudYfhYctooWb1zRNejM9DdcRBywhV71bYB8kenjLmEAMAUDak5G/5eLz5zIKmH8TfVVpZTb7VufHHGZq/1EmgKjFYFOgdecor0WWDoDjtM7qKMtBXhWFZpchevzUt45cI61/klzScjMBtAh/l/7gEvhKdPrKUSEN15mu2G0BOoty+mJOgtzmWrJPqWdmLy6LyUKsgerB1jwpVTwxfd7c4WypbjGNuH3SKE+fmq/jHyDzqS2XF//reB0N/OkhORt4BXk69QU9V4q2x54pu/lUz77v529et65qDkwQ5JeNnHVqAp5geB/R0DdC1dYdkH8PsvsghjjP3t4TBcWyasci77OlzNohSrwRrjlCXVLylNFOD8uhXEuNM3vW9gkPPBX8qmKqI4PEUcd3oVkad7rZnIbnRmR5p4I2oa/ZzRKue/6wkPfsp+4XK86QHb9VbkRSwrIn1L+45rVAeIhQoeuyZl4twybIpTL+KkSLQNNMAKZX4H384iJko5OCKduHycM9ueTJh/Ejjuo5OzvyWZoVS5cipmal8byan8/EbjQpFRvtU45Ahs2So=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMBPR04MB12445.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CXTmei2XxdOSkYivlvs2boKZ7iM34w3jRGdixYHX9nGsTat2CJsVspsKIyEz?=
 =?us-ascii?Q?TkqXMAWmLag9sw0l48tFqghEpnDfRJguLizJwTROJz61uPZ+uMwQEz56NoZl?=
 =?us-ascii?Q?AA6aDb1ApZnrmohROdYN7jfqVGXO6KjoZpDfLOUIkQPf5KgPyCScAw+bAAhJ?=
 =?us-ascii?Q?1Kv7sOML9BY+xN00a79IxR3LyPyXAFVT6GAjlc32F0cw5IJ61yZVua2U5kiv?=
 =?us-ascii?Q?SFvmic7REdntOvBZnammndq1eVJTy6C65op7Z2H1U+l/5YinV9Fs/+s0xz/c?=
 =?us-ascii?Q?bgwq4/Rz++dbFdOSrOO0qrXfK0TU49Phi87v/kz5ZpAe5QeFSPMUGuiVafex?=
 =?us-ascii?Q?jkJ6cOyEfmmnwF2u1Vef93JiUcjJNJUbk/fPRwyCP6a+4WPI/750iXX9Jbiu?=
 =?us-ascii?Q?T3inRMoiHPpBcECsEkxanM6rF0PSc0KWFd1vj643op2rTSyAr/rVdgEhddPO?=
 =?us-ascii?Q?J5vyLvgIuwyTn+rUDmNSyH256nwDWi3fTF/n3MsW5J9zrJjSuztWeu/5bpPS?=
 =?us-ascii?Q?K+pcg33ZftSHKVo8OM4laTIaVFE/fRZp/CbgXJ26Y8uPp1C/DyDL8Fz2XfSs?=
 =?us-ascii?Q?Ydrrb41xKSOcw8oiJlzIChqgTyDLOF0rBZDOL8/LHrgEIZKFNNuJX3B1vLOf?=
 =?us-ascii?Q?rVVjAxYZuEFjip9Kj0yusViBCaf5YU5cH3lEKVbxMtbC5vFDylps3mxurph3?=
 =?us-ascii?Q?B969M2w//xugIrlCVfwHFGW5XH1cl1pKpi8Ol2M7mozOIfW0rrT7oBtBtUhW?=
 =?us-ascii?Q?S9XawbiAa5Bi7vYM5F2k6R6CeTKxtcl0SOwboJotlsS1QL96+rzdmntYJl5a?=
 =?us-ascii?Q?8ajVms4wUKJU0ZuwtjzqPC0gk3H14io+K+bcIM1cqBAm1+SdKWNrDHkuOGdS?=
 =?us-ascii?Q?B/XD1yKtsKxLsoEkA650b+98qopNlcv0HDT1jbDzeYJSJ7mz0xtzEc56U9RK?=
 =?us-ascii?Q?7EPBJhRUYOmtZ/yuOkjqsC+zzoIbXjCnSHup9ARO+Cx9KJC8jhNfmuhsn6GM?=
 =?us-ascii?Q?b78DoAs7jAiHjedwWB+L/Bb4UR1V7fgNsXffUpgfREBZpb4qWclgTcVCURn4?=
 =?us-ascii?Q?B881DxaCPhC+xHQzECTtaV85fiUkjhIGH7Nxa9oJO6lpprto+OJLiD4x9guO?=
 =?us-ascii?Q?i+wN9Gu65ZD2fCUhnWoecIPxGSW7L8W33fDtbVJpY8sFbgGO94awK8ch7FI9?=
 =?us-ascii?Q?SkydiDh1k0FICo3KzDHDN3hlPU84j6zuvonuftfxKtPSzCKczWL50VlQFoBC?=
 =?us-ascii?Q?wtGT4R4AbNfLOH36XYbQaw+Hkb65GXXU8mzi42K/a6MWi8oFePeHDyqPaYRW?=
 =?us-ascii?Q?4lcMxQZD6N9PsCK4wuCbdJ+We74rekbGO6xpUnmGr/wjUWGg5ZssFQd7OHlZ?=
 =?us-ascii?Q?yDytShiVrM6KzUY3QAg30sh2ZauRkKxe0M+BKvkdbZC+r26/ORKKYehKmcJT?=
 =?us-ascii?Q?OL+ExScKgqgnlFhV3hTsY8hyUzwonOjT5iAf+D1T4Kxw1U9KOSgeYey2ol/a?=
 =?us-ascii?Q?Qzd4R5ebH31DziMNuPjxf00R27RI6Q5My47TEgU3JUybxJP4xvACC7IpJFIh?=
 =?us-ascii?Q?VuX4uKbaYXY/9xMb4i7wHiUJM3xDwneyABxJBZyUy39/QbxG/NQnqFYfTDV9?=
 =?us-ascii?Q?DYmRs1dIJIir2mz0fYMKQXz0lAUaYl+QVEJuXn1uHoes4g229O1BiOlaE8mO?=
 =?us-ascii?Q?zy8J9AvgMWa2Q+WKPK2QzwXMxxZQwC5z8yqj+mGPeYq951YLRkgg/OwIkaat?=
 =?us-ascii?Q?iKzH9rqaY+r7+e+h8ETvDulLIVKiWq60wr/z4Wnvsbur+DOUe4h+?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1674a38-0f1c-43b1-a2bf-08df4ef72644
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:32:31.8067
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FsfX35J2IwloazobS7zQ3eGqxyr8+iIcm1kpEkbicPe/Hcd50OFlf7LrHCz4eKgnv3xhw4XqSXe1j5HU/1lj9olmgqkLALq5N/hxU8r+PAnALuOykwaNNErPTBgxivE6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9353

On Mon, Nov 30, 2026 at 09:03:48PM +0800, Pengpeng Hou wrote:
> [You don't often get email from hppiscas@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> clk-imx8ulp-sim-lpav.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but CLK_IMX8ULP does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: fdc1dc7dd53b ("clk: imx: add driver for imx8ulp's sim lpav")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
>  drivers/clk/imx/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/clk/imx/Kconfig b/drivers/clk/imx/Kconfig
> index b292e7c..c27e0cb 100644
> --- a/drivers/clk/imx/Kconfig
> +++ b/drivers/clk/imx/Kconfig
> @@ -106,6 +106,7 @@ config CLK_IMX8ULP
>         depends on ARCH_MXC || COMPILE_TEST
>         select MXC_CLK
>         select AUXILIARY_BUS
> +       select REGMAP_MMIO
>         help
>             Build the driver for i.MX8ULP CCM Clock Driver
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>
>
