Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796004916;
	b=ElTdz/0CgWvFSh27qQgnUQ7fDDzQ90IRcvi5KpwiMFLeCTpm26BMZl8Cc33F/F0efpn0
	 UUiglBGuJTm3qP8SuCPzXlGV7DvtdRA5BL2g+JUfB4cKVh69rJu0YgBOqvsAcIjMLJYaq
	 BBMI+FbiU1KB+Jnri6xZ+hHt3FoJBHkUlKoN+hrXS9XGr8rVV9r4BqgqN7YVKKFAAhm2T
	 tn9wvMaV0nTsrZbG83cG5I9aLPFwHI+KDnkMiIjuhyn/CmCqPvHywNuyYoO6bN+7tqjwp
	 qHqOUDD/dXir6TNIAAaAHKA50OjVfpBBSkrOtIQT/WkBHhHwW9IqX6TBPhUHuT0hu2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004916;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=jLv3uJRUSrrPw78CZabKG4P4maARp6JkpZUqcXrujP8=;
	b=sFQuy6Ry3Q2TAYCG2GY0gvlYrflTO0uQ4P+pMXPtgAFp6SWchDA9MJTV6r/PV/IcYeW1
	 XQ5BEMrZRrfYV89VFpd6WBU0vgf2hJ2V+pzRPzi3Y2I6v0GDpvMTasFbHODP4LWULNmtf
	 CnkpAmSnkNgoIZspNse1bxuT5/k/d3XPuqCFgLDlZ9SM6QGMWr4uQ2URpFly4iq3eFXuS
	 spCgHPE79N12I9NhXAmdE0wMQUMVAMFP09R+7E8agY5X052DtlMOhcOXhfsoKer8tGbLd
	 GDbvdy2X03NV96vkbOlOme5Mstr+Pebv7zXl08ma2AtBZLGtPhx6+L7Om5R8U3wzlFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Czj+On5i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013035.outbound.protection.outlook.com [40.107.162.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA59F606A327
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 02:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA59F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Czj+On5i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MzL6O9Eicufi97sSaRr1CH17e+GsXY/aN/Pspb0zpkpbVmj3vc3cDFF/YdYoY7syVa/m/asHRx0vj4iNDrRbNOxh5+XU1Ot4N0THUWINch7tMLNyfDNnb89LDl1UqVqebwGz2SkdMRuMcCgrov6QRcAPoHU+Y1aMo+6Jw54HxZXU6hlPk14aRBFGXLBgjFeeImMnseDUxGPqj/2qAyOiPcG3ZeScAudO2ZzK8W8Ugm3zpGtFkp/BH70aOiNIdJKIIFxlh2XnkwN2UV4Dmo+iJqujxq/rKyxPCKlVKnx40uQ/xSR+XgRgrENwa4vQLy1Fhk5mwoS+mGZVHge+Bn4GYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jLv3uJRUSrrPw78CZabKG4P4maARp6JkpZUqcXrujP8=;
 b=v9ztNlApJNd9BYHp/bjjMKfkJ8nZZsyf96vjn1+j/6ctK/L776/ju9Kd9qJmYXGLqNfovyEpH3E3CVYVtFTf6WdLaIvuWorgHK0hjlhrV0IzhILha0zQd/0KBD4rW7MIrtZBpYhuisv5NWSZz/u32nTOsWoE1wRXlhrGPIw/nqGfcPXeIYfgDMlEcI+nWVCxmRegBW09zck95+/7ZKJFN0jJEILWgQsoGXA2QFx2F5mDXTw+Ja9pBVzaAv05++7CQzAaFpLm3aCEy1B/FDefgIKRVUnfP9SaqOCT7JT+LSG9wqhYhJlfUhkGCbmi0EOHXGSh1eb59rQqE5V0nepdhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jLv3uJRUSrrPw78CZabKG4P4maARp6JkpZUqcXrujP8=;
 b=Czj+On5iyKMlq0MQp3DMfShepMn51jOUN4CD/pGFNBS0kVtkDpXr4HWPHnU0pkSRrGbvc1K7YCLwFqA6rgO0pl92QncockeZzNnSzc0i6ljNNlE4IFn8NrBvVI5WJYI+W6iLQttS7k07Qw2jJrqgUr5XIopHxiFPr9oNk7VBZzqXSDeItBa7zJ1MuurXjKuBgrU4F/BscDPCCdAkU+Ht5IthIwZ7aqApr5Qe72fmrUvKq4ts6uQsWCDeT6+DhjdY68BuK+1e+8ymjJao6RdTagl64MZPoM1nyDE9V5jvUPY4c9KwiiXTWfeZBvKBZsKZsZ/syMf5Xb1ROQSv6Y61Og==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by BESPR04MB272827.eurprd04.prod.outlook.com (2603:10a6:b10:12f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:15:11 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:15:10 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] clk: imx: Drop unnecessary i.MX50 IIM clock toggling
Date: Mon, 30 Nov 2026 10:12:01 +0800
Message-ID: <20261130021202.109098-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0037.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::6)
 To AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|BESPR04MB272827:EE_
X-MS-Office365-Filtering-Correlation-Id: 926941dd-d2ef-49db-bcd5-08df4e87c2b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	TxvL2/zzbBgQDMbOz6zYyo2ZsboLN/mlmrc9+k9hSPO5DqcFRb7Uh3/Vv3NCIqVl1IkG2PZTSTxPzlh/VgK0E8kw7Dj+Xq9gAaMRu51Kv7kzgJPGs+yVKITuemiUwEPXOlTSUaCzygr/MM4cqAGzjAG9M8Qw3GO/zs3kZfX7mSZsR9mgGFRrNZU9PeAE5ZvO0kA1qPwnn0pFqdrH/2MN/NW7Cy/BKZY0FQCV5WwsK3vLMgtx+9CLNxM+iWMB20ABu2rshOeiZEJ26DTSf2iSi4OzAxRvs1N383/2J8A8RtxrVoJCd1ixwcwmeNmjf8cPIb78DmzDmXopoNCBwAv2vKOD+aIUPXxPI6stePUD9vHpwOKqPVS8HNnBox+HNbGen0K7fze/Pmiqz1IR3dQ3p6gCl3wOrbw+UuDwlYKyb4D3+8gX2kk6t1773uIIKEsTe1CPWDshmnW+Yivo88GGC/yVlbTMyW5RX2wBJB9sBckrpSwI0ISSn8at7Arhw3GYTJXsYx1yRNI0RIJ74ALGkQeSDrKq7EvWE6y/2IIPyImZlzCCadtQBUYP4/P1yY528Dww58WHvOiQKM0wYY4BBPX3cU729yX3AG0KL8UN17hILVZd10YWktFc2o8Ty7Bg3ihd8RJ7WLx/GgVY57J84z4inSgCyMFr1LDvdTOg7NA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?y40Q4JN2xpZ+pxI9lQW0h8TytBRotHIP8yoFuDl8Bt2NVzCK0zTV6nBQlxKq?=
 =?us-ascii?Q?d9G/qvnLuqPqX8tyLX6EAYhkY+Xk9WRkqfZtO1L5EjZPYij8YdabhaH5IcJO?=
 =?us-ascii?Q?8Qs4NPfznAPwp709wfRyW1z+71aGBh9nggA9DaIrO6xTgMp8V87hWMQ/EsRx?=
 =?us-ascii?Q?Ut+/Jqm2Qo8wTDFLjxHPRg7sJha2k0+b234rbnodnrqcSjRi12n14iq5WLFB?=
 =?us-ascii?Q?HN+F8G/zIC5MVFx5TMUB5t+uZcTNwbsqNSvjWyIj6rzQAPQNae8Fzlh1PtAe?=
 =?us-ascii?Q?6jrS+UsuULQFDde/sd4VL3lH5aHtdbAh/9aRueS2LOOfEkNcHGBDcg5fEJ8G?=
 =?us-ascii?Q?+pDJ//6Jl7Ew9DHf+w6dkRuqNlws2+c2Ff/CVspwZU24rrWTa85pvzLTIY9b?=
 =?us-ascii?Q?c66Oz0lEEvpmd9fXSsT2Cd+985FsD2whH8PoQ7m6AaNkmJbv7kyfP7Jf32gK?=
 =?us-ascii?Q?ZVF9dPw3ma3StPfPlYEhpav2zl+kqr1NJU8F9coDjNw55Z/mozhpEPO+uoV7?=
 =?us-ascii?Q?SSdnF3aIAO+m7IqzKMuVaWOjux+Y9e8Z2n+2YbZIuMQ6dGh5DW090vwa3w6g?=
 =?us-ascii?Q?+aJStUp5prMr3HKpSBviW93/zyzaiy1kdLG77kX3I+wJVSz/KGV2gaYNLrck?=
 =?us-ascii?Q?3X0Gm1Z9US9dgr5xO3OPuZpPwS8AMsAGqATlGZDnHvcrS7psvFOfyXffl0hs?=
 =?us-ascii?Q?WMmI0nHSEixVFKGgfEuggBxsq4s6VYSgO3q3Yne1guUgEFu6nNAmfFXzxMcz?=
 =?us-ascii?Q?TGsM57No0W9LcWbfRkIGrjpY7eqByItFgASV33mcvQUjdqXhaxDlB8gW6si4?=
 =?us-ascii?Q?jBwLKRLga1qXIMJKOR+Fkj1HyJ5/iAhGUoq/0S7dPK5/rqD3Mm7GbWkY28qJ?=
 =?us-ascii?Q?oj5m49Y1tRUtwbywdZORumhyL7YGqEzw+L+Sg+TCDQqP/3Hd8C5vAedlgaWX?=
 =?us-ascii?Q?dZzq3/hJIH+OxPvJyawyQr2lOLvVJ0+z3wibLybl4UEqF6yQZs05wEoAnYpJ?=
 =?us-ascii?Q?VHGXI44hAT1VNIrdxScD1jH1SrqkH8MQzztnsoRofglzMMyO1xpf84PQNQbL?=
 =?us-ascii?Q?LHK0f4/rka58P2RJukZmqpEx8ZaAPlTdBYLzrSBkO26udQXVMLl9XhHTs6Cw?=
 =?us-ascii?Q?xHTr212Q8JM+Yryrk455RtB8oErV4Wp7Aj5pz6JD99szzHjIOl//ZcVU6GqS?=
 =?us-ascii?Q?oYm+qEemaXowUcWlS9M4L5Pc2sBoIAzHdm5dq2OZDZbsoAokd3HDru/WBuCV?=
 =?us-ascii?Q?4qxdKQSJHqRRj/80lRvukDdpOY9koWxRii20mS15K/SOxKFaD7uOFnS31FJy?=
 =?us-ascii?Q?ghs0aawrvb9PTALqN6x/wAC8vPFgvakxKMDfH9TheV5m6G6BgywT+peZVFnK?=
 =?us-ascii?Q?kgSSsxVNHh6DGMNXTpVnp3274wrekwVGYgSvO4Otv1yKzlxCjcq1NJM5iOdu?=
 =?us-ascii?Q?bbo62Ba6OoEK+zCuBRGFGMMhIxJVMTC/xg+nukPdslcF8Ks24PkCqh3eoK0J?=
 =?us-ascii?Q?nN+/BS46VHYjGuNwh/1rCxiByIXQzx8uDmM77ZCW4f8dT3wL1XhoVHbR2qQ2?=
 =?us-ascii?Q?9GckKe5gcTypNo4sit3gY5GE5seTKbAoyQmYoGnfJKuu0fLGgZFIpGi71GBp?=
 =?us-ascii?Q?MrJz8Yo6399YLZk3iAjSvUGcpJB5N3iQ1Ta/IxAV6jSbnCc9h7ux03ZqI3Fp?=
 =?us-ascii?Q?EWd3PXB1ZJFLzAfr1w2d2kQ2+hxh5S2n8uH1fv3O5/rYZoAthaumFA9plSC5?=
 =?us-ascii?Q?e+UJ1oRxfT8g2JCALim9ah49XQdN/7ZisGB2ULsFI8DoTs+a6jjS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 926941dd-d2ef-49db-bcd5-08df4e87c2b9
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:15:10.6208
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YEjolI2yDFYh9QYggW4B+qG4O4o/vtInGNAHqkR2OXTJoc6GNGusfBeVY27kgCRkLFqWAadS+hbxwtgRsfAzjZyaITBo+F0GqBkf6/Kz7ML1nCVJ4zeeKpweQNCuiNJm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB272827

On Sun, 29 Nov 2026 19:25:33 +0000 Jiawen Liu <liu1298662399@gmail.com> wrote:

> During early boot, mx50_clocks_init() prepares and enables the IIM gate
> to print a fixed silicon revision. If IIM gate registration fails,
> imx_check_clocks() logs the error and initialization continues.
> clk_prepare() then dereferences the error pointer. If preparation of a
> valid gate fails, clk_disable_unprepare() still runs and can warn about
> missing enable and prepare references.
> 
> Drop both IIM clock calls. The revision helper only prints its
> arguments, so it can log the fixed revision without the IIM clock.
> 
> Verified by source and diff review,
> checkpatch, and an ARM imx_v6_v7_defconfig build of clk-imx5.o.
> Runtime or hardware reproduction was not performed.
> 
> Fixes: 7a9cc1ad213d ("ARM: imx: add clocking support code for the IMX50 SoC")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/imx/clk-imx5.c | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
> index 9c5f489b3975d..a012971e6dee7 100644
> --- a/drivers/clk/imx/clk-imx5.c
> +++ b/drivers/clk/imx/clk-imx5.c
> @@ -351,9 +351,7 @@ static void __init mx50_clocks_init(struct device_node *np)
>  	clk_set_rate(clk[IMX5_CLK_ESDHC_A_PODF], 200000000);
>  	clk_set_rate(clk[IMX5_CLK_ESDHC_B_PODF], 200000000);
>  
> -	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
>  	imx_print_silicon_rev("i.MX50", IMX_CHIP_REVISION_1_1);
> -	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
>  

This patch seems generated by LLM tools. Have you read the code? 

Regards
Peng
