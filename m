Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447344;
	b=up/32giCYy8jBdI66OoZLNquF8f/UI4O+CH2vXrP1Jnlo8CxNVbuDSjO6c5Dq1MVPaBS
	 tcIlYgD6iBlTAjWtJ2ROzAm/pX3Cztl15bx+amycmjDXFWC5tY9/d8wuxD0wmfz/HvXyK
	 ft9ByPHRe6br9SetbsyuhIGPRgRUOAa9P1DPkIvN9rLCo0rChTGyik28KjAlEkqEvi0lB
	 vnYzNH7wzgVnnd8yswF/pQK6MJiS3I5eZs8TnqgTHSHhAPPrv44d/bp19wVn1YkowGBDC
	 OGuTDFpJB31BiPxCpnzvcPutTTEexMP3k+F6uCNEkyotOvfRu/giAZE73HaqnriAnoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447344;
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
	bh=J3FlmfBajOzui1+HhDWf5jvoIlQdO1YhROxHiI8zNvg=;
	b=JDDelF5pi7NsFd4WCQEsGa/VfVWk2FUGFoCtf7h35CRVamwe6XcaZR65gngFfOa5muFh
	 tKCbSue+vmxS27NS1o3IIQassW/4cfE/dErIYNIiLm1s2QuDgTzkpqHcRCmBiYRhTBm/o
	 b1qeGrNK/dw9lsViDjfoTFI9ck3iBFJiUin/I+n+3QdKFZCTf/hOso2HnePlOe2SD9omu
	 r6xSAh7WzMpQynHMscvTooMF7ED1v7LvwAlOb43UrQSS3146tgqo4ztfNSFOG/j0TseV7
	 oE/JmdRlkEnwsozmBIa8rH0lZljlGJh+i6ZNDb/+HR6+HLJUAN1NiNx4oUjvX7G6x5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ioB3X018;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010054.outbound.protection.outlook.com [52.101.84.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECD5606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 18:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ioB3X018
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=abXoyevGxq6npmWqqhepK3rB/Wd/RCepfXcjUUcA6nZfV7t7DHP5k9AWoWgYjuZRdo7dr+RmAGwKzEVQDYoLVoFvJUxtf0oFOyiVxvOOdb6oTfk/AqqXpi4cuDLgw0Bc+wdZCbDWHVooXUQb1vQCeCkXyJY1WSS/9oISjMGbItZG/PilXNuYtznYuA7G1x2k5srvkm6aae0xYv9K5y5Y8n1ShkYgQiZh0rIXhuJbLKSSEBEbtvq9JpsmiiUjt6C3LWdDfsOale3kifOUCE7RdaMrKwT3EHaLd2SfT6qFRbUcCRux4JRYR3ubUDyjhuqiBQKS9OXcRPjUOAvjzBmsRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J3FlmfBajOzui1+HhDWf5jvoIlQdO1YhROxHiI8zNvg=;
 b=vn0Xyi9MkRUK8u5l4D3t6C1tTnKe48VRaCRimon/CPBUJ/saWS0H7ipZU5bHAE4j23OiHSZH+wDM3T8XUp26tqjryiWQvkct9Cgsgg5zRmToHkFns9lulwqZsHLMa9bQbc2XGEJVN4BFEisM2j3V2nqmLBXAorbAy+XZevXJ/zH437EtOjvCFtoN516p788s/Erq4VJ6ZF43z+ppI+gxiO+mmBl/nFjUN46OfCRhMr6Rsqxdp9Zelb+fXbTgrYi9ZaTqrft9TsklKA99Z38OS4RXUI7yTBP8RtkKapVkcNztxM5/PkYrikuLttdhtdRYu0aj/mgf/Q0j0uXVmy8oag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J3FlmfBajOzui1+HhDWf5jvoIlQdO1YhROxHiI8zNvg=;
 b=ioB3X018GKLQHKk1sxtODHHoybtkKJOjRwjR/fvbwRCDk7vKa+xsTexW3wCfzlwhXmEdwnNjj5N+VpEgeoDjxGne3cSUHEXXW7hgUkR+/PtKZJinU+BLLDwMgYhvxJaZxWnQ8fHdXsm7m/stq2Wiw7PXs31TxoxhgaXXx9DQjGao7fIgoyByfV13szN2CGmtoAe6sBXx3b5zZycMTpDBkR6SgQHZRBMJ/wYgiQQXRZrplvSG5t5g+v5gKmHSqs5V/7m6jGgypkGd/K8nKgxB8tH1XHuKvzNF7pprSXnbTv4gCvhDeK5fYQK6KCEciWGqbYb6Kok1J2F9ULqyQu5puA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8703.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 18:55:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:55:41 +0000
Date: Wed, 16 Dec 2026 12:55:34 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-clk@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 3/3] clk: imx95-blk-ctl: Use pm_ptr() instead of
 #ifdef CONFIG_PM
Message-ID: <ayLepjR78xDpRR1t@SMW015318>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
 <20261216-imx95-blk-ctl-fixes-v2-3-18223aefa39f@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-imx95-blk-ctl-fixes-v2-3-18223aefa39f@oss.nxp.com>
X-ClientProxiedBy: CPAP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8703:EE_
X-MS-PublicTrafficType: Email
client-request-id: 688d619c-1edd-4126-9b5f-ffa60deb1b81
request-id: d8b1efa7-5e6a-4ba2-da17-08df5ba62e3c
X-MS-Office365-Filtering-Correlation-Id: d8b1efa7-5e6a-4ba2-da17-08df5ba62e3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|19092799006|376014|366016|1800799024|56012099006|4143699003|11063799006|261009223027099003|18002099003|22082099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VZPt0WWIYjbt1RjEXZRFcfQwO29U2GHBuIt5xaAKly9zPHEBGAPoZobyyn+n52jSIRCr6HuyMcsTY59hTT+5nGtrBssNFJWLYAs83X3lZ1MkQaT+x5NnjnkaDaU971vqYwo30YUq2euAVNEcqf66W0u8Wqug9L70ibOzr4XAh+oTUSEaCMPyPS1pU13mojqePBkd5E8hbtuvIWkdNj7SaODewW+TIJf4KyQgHtKoeKS7uKkp5Ut3dYBIcNKy7GMZkaT72xm2+b+2xT1av6/vLAaxzw3GGR+OaofMAYp7oRURioSlTGNkbgJtZnt2phi1xDlcyfSw8rGsx7Tnm++YyhLKi1fPqC9/HpAFAwMIsSgaGPqWtFssi5ApH99no3KOnExmC7MJfed28ofABTw/VOv9YQsgriH1DegHdNLTZ20+ETV4d9cl+d3fdYc3fSmBGp9Evmr/3FNWSowjKIirft4wKT0ShoqYfmo2AXGDjpdO65JHTmMGljq06w2zm5+UVBBaDj08wZyseZWuQiQDvUO1lGlGufVMfXLSI4TvjVq1wo1NQSQ4coQKMRVlKP1bOSmGgi5hbQdX5Jf5A1WKLKG+N/DiOz86wg0QSh3k1nphckwZhqgXm8pNm6Rirc0idM0h0CZgSeFOYaeThGVPw0FdLHdqRpdp7uJ9k7nL1VM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(19092799006)(376014)(366016)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XSrfIOmyu+C70pp4uLBNzmAuyGbW3/hhLFTYsWHKvrDDNbwNyJU/zhEOlRII?=
 =?us-ascii?Q?f42+aewg7U+Mi+aezM1fMn72iSc6XQTa4D150W6nVtL9NPtvkAOQZYCk2OhK?=
 =?us-ascii?Q?XbtyQb5FnWAMYI3+lY6WxTPw3+GR+sGSCcrZ7cKlPY8kBRghP3/xELFW7EiQ?=
 =?us-ascii?Q?ZncqMV2xlg7fRlbKwXJSq4/FuENdUli0TM7pINR0XHjYTUgXnmhnk7mmfSGA?=
 =?us-ascii?Q?dN+RMgJpZc9aFomGRRoj05B5wn+yVX+OwnFCZ4YWxm0jnzJxyZ4iGxhGZ7BJ?=
 =?us-ascii?Q?agx1zxq+vtINYxE4HFJcPfeFAxbDn+43q0sfc23DjCiaBg+lHbFHjoIXZNju?=
 =?us-ascii?Q?PmYgWz+5RHp+j6oHRzTQmPhFGi/qfkqSUGn8muOza6C+EyVegRHwQTa0WQ+y?=
 =?us-ascii?Q?XYRTYnIf5mUVyEYQAkEkwQ0YpmRa7ACNMXlcPQiIZWJ6gecr28jwGkYuCVJH?=
 =?us-ascii?Q?X2BrZtM2Xb8XmGBmZh2fzajURayNPbv2N0lmb2fLTK1xQHL6fVLtvtENzJwS?=
 =?us-ascii?Q?4Ns/zwWy7HiH9FXSViXBCyvs4aH/uEiV54WPgZevNvH0Pu9xnQTZfAqJhvpl?=
 =?us-ascii?Q?ju1FH5kGvi06ErsGOVky8rDWpDWnINv0qpQsnWBVhGtQp30yJclwMcmz1wTb?=
 =?us-ascii?Q?QeHpnIXRZO8b4El/N1m8rpUbOPXoDRao0fi523bzrdmJljMMxbnJIVAgkBgN?=
 =?us-ascii?Q?oHYXN4uzfUOeV84qbxz+VnxtS0Lh85TxGEw+aZahqvayH/pCDZX3OBZpSYJB?=
 =?us-ascii?Q?PWhositzdgYSWL1VmVZeBuXDZPEY+Ms12c0ot5hkiovwc1aw8Rmc7l3C/Ekw?=
 =?us-ascii?Q?KZYtrdG2fw61uGLCU86ZtMD3tiK6jEi0HpmwJ3joit9sMjfVfwrj4ptdaR73?=
 =?us-ascii?Q?RfAZB9PXC6esUv/8xsCUtmQlpRXtnjE1Rk5/REO6FiMHrwz70JDCv0oQD9sV?=
 =?us-ascii?Q?9QGeugl1zGTSNEjJWNi+ViRmLNlsH20bzTvkVNhHwQ4CSAKc4yl4JuAIDzXs?=
 =?us-ascii?Q?lIKD1kicjBULxy+vCt0NX6j5t40dkFsED9X9sGGwGeyTWmTLn3hfUSSFaReI?=
 =?us-ascii?Q?ObqBJAr/tWqfrHpk4CA6oJJQNaFEHXcbyLapWLWSxp8vo+Fbzaq/fd+rL3Tj?=
 =?us-ascii?Q?YIStOrEuwiWMfvvgiMc6245CY0xXgi8ph7i1910RXtabW+BpJ1LHM3u6is+x?=
 =?us-ascii?Q?nF08jV/7Ngj4q8AdLRaq54q2Q5+3oAqpB29wxIMA0Tn4XLOwxjEp2UAEdCwa?=
 =?us-ascii?Q?RnaDmcIC3CttoYR4EKYJ8ovVwfgI9j0aq1td+t2Dnuua9ttt/ucIGiyQt8RJ?=
 =?us-ascii?Q?tHLmD+dXFTKlgNoSd3LeHO8Vsj9R6rO8tqXfCEX9SA9CZ6AAC/ho8tT0fFAz?=
 =?us-ascii?Q?eAsC+SNk1FZFkSkZfdgUL6WKR1ENuGx/o76ZIlQqakkNrtY0XxL6sIITsLke?=
 =?us-ascii?Q?wZ/XujtXyKfBjptklFyFCE+Q76AS/iUUaQwQkw01RWfatAWyPYvA6TGk6I7U?=
 =?us-ascii?Q?qj67HY9a3YYtyRvue2APmSBQQAObfBUPS8+PISyog85IQDsRZ0rTY+jX9GHJ?=
 =?us-ascii?Q?/GYNlACKkIWAsTamJGT5bgncPGqPSn+xtJy6irYgs3iVVC2QyuoaQpuGM9c2?=
 =?us-ascii?Q?H5tfzJrMxC3EWmrLDGCyBxlsTfjqVN4r6Aop5lRT5leFXBN0WxNTokTStXzA?=
 =?us-ascii?Q?qmzSw+Jxy9Erf8aJY7KaYBX0pXELYOmAbYtQBLDDn0mJ8Vifu7/yIDNKLc8S?=
 =?us-ascii?Q?oqKongcAkdsYakMP7x3xeISUXkfP3S2IzE9QsK97qQhoL4tsw9O1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8b1efa7-5e6a-4ba2-da17-08df5ba62e3c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:55:41.0510
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aDKz9BKxFTqtJDLECLeJcBTOQ9ApPyPJJCrQJqlizefU+iyYhQ5Xm1VgfGtgq/6cGFIq5WBqK2CN8siE+Lo8NQuw7fos5ldfvokEgzuns539uOYhGw7r9JOeUmGPoO/S
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8703

On Wed, Dec 16, 2026 at 09:23:29AM +0000, Laurentiu Palcu wrote:
> The PM callbacks are guarded by #ifdef CONFIG_PM and CONFIG_PM_SLEEP, so
> they are not even compile-tested when power management is disabled.
>
> Remove the #ifdefs, switch to RUNTIME_PM_OPS(), SYSTEM_SLEEP_PM_OPS()
> and LATE_SYSTEM_SLEEP_PM_OPS() and reference the PM ops with pm_ptr(),
> so that the compiler drops the unused callbacks instead.
>
> No functional change.
>
> Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx95-blk-ctl.c | 12 ++++--------
>  1 file changed, 4 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
> index fec65ca86576d..cea5f23765661 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
> @@ -486,7 +486,6 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  	return ret;
>  }
>
> -#ifdef CONFIG_PM
>  /*
>   * Don't take prepare_lock here: the clk core waits for runtime PM transitions
>   * of this device with prepare_lock held. The APB clock is prepared at probe and
> @@ -518,9 +517,7 @@ static int imx95_bc_runtime_resume(struct device *dev)
>
>  	return 0;
>  }
> -#endif
>
> -#ifdef CONFIG_PM_SLEEP
>  static bool imx95_bc_rpm_enabled(struct imx95_blk_ctl *bc)
>  {
>  	return bc->pdata && bc->pdata->rpm_enabled;
> @@ -596,12 +593,11 @@ static int imx95_bc_resume_early(struct device *dev)
>
>  	return ret ? ret : rpm_ret;
>  }
> -#endif
>
>  static const struct dev_pm_ops imx95_bc_pm_ops = {
> -	SET_RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, NULL)
> -	SET_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
> -	SET_LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_early)
> +	RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, NULL)
> +	SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
> +	LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_early)
>  };
>
>  static const struct of_device_id imx95_bc_of_match[] = {
> @@ -623,7 +619,7 @@ static struct platform_driver imx95_bc_driver = {
>  	.driver = {
>  		.name = "imx95-blk-ctl",
>  		.of_match_table = imx95_bc_of_match,
> -		.pm = &imx95_bc_pm_ops,
> +		.pm = pm_ptr(&imx95_bc_pm_ops),
>  	},
>  };
>  module_platform_driver(imx95_bc_driver);
>
> --
> 2.53.0
>
