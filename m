Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262063;
	b=DQUuAXxHoEgkPYx4ktERdLkUzLrpbAcLM0wVA5loZjpCXtx9A62QsGCdPpyBlNrc5Oov
	 R41BoRTwShVqd7o/soCs9KLEHzftybHQvQ4Ca5i8MK29y5T7K9QtpSuNt8INCwBAyL6Vy
	 5QfD4xyIbJrm8qmOnp9b9ul3VPA7HarOpXHWhaexyVJf8LIoO7HEjiEx7RGvLepHDNwBp
	 T2ENK+kKp50Y3Jw8dp83guZG6DrrtRY9XmsI1W0qM5JgtGGAvZXZ8iy5YRW/ghjWqJRfh
	 a72E02B7VqPKiyf4Usy2zTJTrU8Hbo+1O02F6Gxsvsiyjxoh4wXzeN4avne4rOJFPxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262063;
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
	bh=zK5UErztUg3SFwvzGtoJuVGpMYfBnjGz3wXD9pb96HU=;
	b=b8v09T7F/xyRjYG9o3Xi1Kw7ZjoBUwN2pXpl8EG6pxL1ylB2rl3NUljBFM0LSbxcexO4
	 CRVA5272fEF13j4BEFuokytTT2DzGrORfNocvNedE61gwF1+V7emFNFRqfbSnn/Gd0ZvJ
	 3Wn/3QxWueZUQHjMd9BjtGcA9K/v+AJ/ZZSck79l+cOwGmL07h7Cbrt/0TLBlKRQL2x/z
	 +Emb9V+705i8aNDF3E1AyFXFxe5ZPIi6BQ8wW9iFA3s+zUjWE86F7lpa/FicRl8+1by1m
	 ip6JoQxqN1L36OuDgXPHtG9/isXePJfeagF0OTq9zy/aEXG42M2eTVEB6xt0Jh6VEow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hc9tb6gO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.27
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011027.outbound.protection.outlook.com [52.101.65.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DE0606A32E
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DE0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hc9tb6gO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ARnlBX29FtZbvPoVLzX3J/llNcgkiiYt2Dh3ol9QU+aZmx/3EAlX49faKTKCzObwtWmfJnNWpiWohpx56Zi9VBnXV4rp+oJurX8qsuVeTHgLmlssz9RJr7Yx5mvS+hcplR47Pnc16AbxDbJhlk/zfivOytpdYgBhvQ68etmO0/d+hQLVacG4DB0XbCatZvCTeh25Y9yRtAohOXwaKyZWtYdDn2YEqYExwMqFRj0YBbV/HDkIafaGPujTV8i7dB44SBlbZUAHksTRNrsypMX3inJupZRJxQ/HcUz59zf4xICpE97Qfdv7MBM4eOLWypcfC89MfVukfrUVx/47t1wrRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zK5UErztUg3SFwvzGtoJuVGpMYfBnjGz3wXD9pb96HU=;
 b=QLmm28fn4+XhkjuzrSSfLZvDWou7f05iHiGNpNjTs6XI729y9NwYEF0/qrivL3rfo0rMs3pmAX0hlIQJiBuh+x5brfoCcOFd7V19ml15bXDN7pfCDEwJAYn31EhxTcKdj7G5l5Nq5Sh0eLEWUbO9/OgQfPn5i2b10YHikvJR4rBqOGuTypkA8pNTjEcYjs9EQfvDky2M98Hu2r9h5TH0Vl52NZiT7pvzagNPMfZ7B8BcyuYhwLji5LOwd6xAXiHn/zRoVeRNLL1+vGgmX0RvuoBUXgMCp/T9WVb0K72ZEWfHrr7DMeTZBGucZR/hlD3YN1Ha3RF7+rfw8EMyZt+eyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zK5UErztUg3SFwvzGtoJuVGpMYfBnjGz3wXD9pb96HU=;
 b=Hc9tb6gOc9Bd3A9sYUIEwM8Bjnf6qt9L1NJVtGLGD+CJEfAh4XQGSwjr1Q4o4zymoRAGpPFla867JdSbG0djJaA86shu5qa+UkYqb+nMYDhbGA+0LYNvzFZZWJdjd3KaK1aZvpbs6o5VqIuy6uJsp92DTdZ3qXckejnsscKc5W4dYfXPMj0uDQ5KSzc1gFZT1lvfj7Zv6CSHzKLAEpD9lzG4KRgfcW+Iix8VR4kpOR49qBVNFJ6LPOHNk+Szx4zwWVoqKQ/YXrce3sgvUqgT3Hsaj3KFmhLIl3seW8FpTz9/30Up/7zKZOtl+WDIlbyAaxLrLvAmkJDXdcKkx4yqrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA3PPF3ED87B6EF.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:27:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:27:38 +0000
Date: Mon, 14 Dec 2026 09:27:29 -0600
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
Subject: Re: [PATCH 03/10] clk: imx: imx8mn: Share identical clock parent
 tables
Message-ID: <ayAK4ZO3W4x54Jop@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-3-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-3-847cca65b083@nxp.com>
X-ClientProxiedBy: PH0P220CA0026.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:d3::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA3PPF3ED87B6EF:EE_
X-MS-PublicTrafficType: Email
client-request-id: f3341d38-13d2-4ac2-a841-72e32174718c
request-id: 0e192b7f-7875-4eae-e937-08df59f6c973
X-MS-Office365-Filtering-Correlation-Id: 0e192b7f-7875-4eae-e937-08df59f6c973
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|376014|7416014|1800799024|4143699003|11063799006|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|56012099006|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1CEr+U1iJKMKJuQrJG1+9dBhhyg5fsER4K7kSAhbG9S8CsGPit8fHGml57OWEVOY5ZpZNVa6bLgO8vJbm6NYorJcStp2Zb/k7D+/E1dUjAbg1zB9Uz++Ts/NYFaIVlUYaWDfYix47aYO06ZMBB+SF9UndEsLP4NlT7KCHHSIcPLZ04aDxmL9MyJ8WJY5K8jz8o/LKC9v5bCrSojuA09FWt7/+0xl580thog4eePK8kFMjcyaUARmkvoE3jdxLMtk4yUTYorXN2rWIjTXYrOd5dSLSFgng0IWQpVOw2u5fFXKiPX4Dz7nQHZNpq2u09eq5bQdtK1inb5fg9nlVfZSOUdd32CFMML8fWGxscry2GpNiV7/yZ0gY6i6R58MniYAKoItLQgUfj5MixmvrK/MTQcb2Sd1CZy14p/EckmoQPnEMt8MecvpnUzTegrwheOMdE2nNnEuQWxlYg/qIGicm5vhzL6gLo4fCiAE82HIkMnsb3RoLK01rZN6kB/e1ZoO4Nh11rnxO7N1nBlxNXYiQZVYmVcF/6cYx4Jl/RA7jeVWVkm29WfYeCWRwhLwqkO2FIm16EaetGHnPsCJPY4FLJGnctZqGSG4+SC1hqSkgdDp/WjAJqWOxGjDuuWsM2SBB5f0+1ltN/NBQiin3gg4blNl/aetRvf1ILlrbvcgceY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(11063799006)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yY1eLF0bvZJjfphFrXw+pducoznoVUEOUafnCPbnI1onPfN4JodR4paLZzPt?=
 =?us-ascii?Q?knAChPtjkIImZEJAYMSTKumzJXkz0w6b6oTKPxvwc1ZYBOysUQrKay3rEAH1?=
 =?us-ascii?Q?dAeP39DtfU/Gd183ls4zsURnWuTN/+X9aZ5JhWWK/Ce+/D6e6exY8MdIg9HU?=
 =?us-ascii?Q?glKcOqxnaBbHfAgNpzp+PPMNcTE0Xs0QWVPFKva0hVxuUtDbOqt2hBV8j8vp?=
 =?us-ascii?Q?d4r4tUe4JRNu/EIIfTl532sIfzioISqFxjLYsx86UvhgtyLiJEm1bNSf9CUv?=
 =?us-ascii?Q?Qf+EXWeLrFEF3KIikGxQEHvOxNfdjge3c/HnOkT12o98hvrkoZDVeVw2Pr8g?=
 =?us-ascii?Q?3fMLEpoNnBx3lVQPD4XRCbv6LrLQxtVmGWTP947pfON9RbYCZCwgCRm/o7Q4?=
 =?us-ascii?Q?U0mIiFnYkS4cCmWhcwwKqA0g9tLxNVk+Re6m7185GLN7f2gjr+BSw5riT+pf?=
 =?us-ascii?Q?EZPSfarMvAQc1hKCHTdne2r5/gloziXVREPDk1SEiCI79pwz2xmcuMHqruNL?=
 =?us-ascii?Q?vQ+6RKWAnrGrMPIsk+NI5TndeEyDdreGuK8znWjlao1TqW2w6fWsqsyaWDnE?=
 =?us-ascii?Q?+BCnZGsQR0EGAObSKrz+A3HwB86mqXdsIEmlPQunaO+msC8vIbbGkQpzCX6L?=
 =?us-ascii?Q?9TjRs3zDHKAft3NFzmWejxSi7p0pWOUxhQ9gGwpco3GNs9GBFVCcbZ127zmw?=
 =?us-ascii?Q?rlaI4p3zSjbw+76ihn2I/pCoGN0FnyRztuLRHBEXYV1wnLMkp5M6OFuqPSFR?=
 =?us-ascii?Q?x/WyrDfVSDLs7jbhFhqmQqeY2EZp/zSeGLYe+ZgQWRg5WomiuosSAMCuzmq3?=
 =?us-ascii?Q?xTQrFx77Mz2S3fwaG3JsekonQGutvr4VCW/Db2G3R7E6wT7OJpPxrfauux0S?=
 =?us-ascii?Q?IJktYOAGyT7TSYJHY6CFZTaFZ9GPhWv5vV5NDqDcDN/2I39wUOkQZ8YyS6/h?=
 =?us-ascii?Q?IMnH33W/0W18WCiDMwiPZc1xPz38klIOuTxLgOC9OT9lw0N2JwkFttKPYGim?=
 =?us-ascii?Q?yAefLgvW6LmQGgwkzuGxp/Wzl/GNGijk6vxLf5ZL5GhEBP4FhWHXC8D5M1sn?=
 =?us-ascii?Q?Yt4IzB7qmKp7uh0v1Hd/4vwmC8TwCOBSPWJmuWDhr0I8i2h8qo6asOflX75p?=
 =?us-ascii?Q?ebRr8b5EptzRvsNBQnW2LYbGiqf/IC4g8oXBRClsXnYm54dgKHh3GRATxtrz?=
 =?us-ascii?Q?y+cHRDvOV5EJe1VpvNagHyrZN1DQWNZ6VcOVxpCKlCLkaECUe2odcMhZnSBT?=
 =?us-ascii?Q?B65+j8aa1FxxgslzPkYELh0Bjcnydd0Gii5jDjy/ltHHeSk0gS6Sm2ojG77d?=
 =?us-ascii?Q?L98ol3HfuxRVcaLaLHMA5primmLTWvX/8YO5M6InzppV2JJU+w+9K4Zbnyvx?=
 =?us-ascii?Q?JYYh7qfMxpIgulbK+e1S1aI3L4HK3Mhcu8COktZMLm6SUJYEbFYlKChM8dXJ?=
 =?us-ascii?Q?PbVSfkg/Yedp/d0PrfypcPPPEVReCPpo8MCUJ+qpJcHylM/KXFV0CzlBwrax?=
 =?us-ascii?Q?y4ltDMyiOLdpMbv6LOMqYbp0tXSB28pRx5ltm5IoZEtr9039junjNN+3Q1Hj?=
 =?us-ascii?Q?EM3Q6OVB5kpBjvUuA59mUoo1ynjxvZMe+AI5Seak87m3dwADsCVm7F132rqk?=
 =?us-ascii?Q?+S3UWlSidpt8AeVvPqkYq2ZVbjXQ5/pZyijE+rDOfPG8KLabLNx989DEtPfR?=
 =?us-ascii?Q?WOBuYYj/GexNTcT3BTASadC/HxMmUxy8EUXO75FXXYOM+7ccPMW/JN6W/YaM?=
 =?us-ascii?Q?FCT7bzxs384fIenLDggFhqn1f1ncSmHRvxQD0cZOX+Q88QiDSTBc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e192b7f-7875-4eae-e937-08df59f6c973
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:27:38.8982
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OFNjzCg74YiDgLfPEQz7lC8V4zC73UrXY3F2JYGiEopwVJOPPuoCYtAhP9bgnttqx4fIZr+JZxFcuEGeDn0+9gkQeFLcNpc8u5KW37EibaIcxm+9rNneUoW6B+4brv3T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PPF3ED87B6EF

On Mon, Dec 14, 2026 at 09:41:21PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Keep the mux indices and clock registration arguments
> unchanged while removing 26 eight-entry tables (1664 bytes on arm64).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx8mn.c | 291 +++++++++++++++----------------------------
>  1 file changed, 101 insertions(+), 190 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx8mn.c b/drivers/clk/imx/clk-imx8mn.c
> index 9d4c3064dd2c..24c4c3765e63 100644
> --- a/drivers/clk/imx/clk-imx8mn.c
> +++ b/drivers/clk/imx/clk-imx8mn.c
> @@ -43,13 +43,10 @@ static const char * const imx8mn_a53_core_sels[] = {"arm_a53_div", "arm_pll_out"
>  static const char * const imx8mn_m7_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll2_250m", "m7_alt_pll_out",
>  				       "sys_pll1_800m", "audio_pll1_out", "video_pll_out", "sys_pll3_out", };
>
> -static const char * const imx8mn_gpu_core_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m",
> -						    "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						    "video_pll_out", "audio_pll2_out", };
> -
> -static const char * const imx8mn_gpu_shader_sels[] = {"osc_24m", "gpu_pll_out", "sys_pll1_800m",
> -						      "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						      "video_pll_out", "audio_pll2_out", };
> +static const char * const imx8mn_gpu_core_shader_sels[] = {
> +	"osc_24m", "gpu_pll_out", "sys_pll1_800m", "sys_pll3_out",
> +	"sys_pll2_1000m", "audio_pll1_out", "video_pll_out", "audio_pll2_out",
> +};
>
>  static const char * const imx8mn_main_axi_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll1_800m",
>  						    "sys_pll2_250m", "sys_pll2_1000m", "audio_pll1_out",
> @@ -75,13 +72,10 @@ static const char * const imx8mn_usb_bus_sels[] = {"osc_24m", "sys_pll2_500m", "
>  						   "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
>  						   "clk_ext4", "audio_pll2_out", };
>
> -static const char * const imx8mn_gpu_axi_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out",
> -						   "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						   "video_pll_out", "audio_pll2_out", };
> -
> -static const char * const imx8mn_gpu_ahb_sels[] = {"osc_24m", "sys_pll1_800m", "gpu_pll_out",
> -						   "sys_pll3_out", "sys_pll2_1000m", "audio_pll1_out",
> -						   "video_pll_out", "audio_pll2_out", };
> +static const char * const imx8mn_gpu_bus_sels[] = {
> +	"osc_24m", "sys_pll1_800m", "gpu_pll_out", "sys_pll3_out",
> +	"sys_pll2_1000m", "audio_pll1_out", "video_pll_out", "audio_pll2_out",
> +};
>
>  static const char * const imx8mn_noc_sels[] = {"osc_24m", "sys_pll1_800m", "sys_pll3_out",
>  					       "sys_pll2_1000m", "sys_pll2_500m", "audio_pll1_out",
> @@ -99,37 +93,24 @@ static const char * const imx8mn_dram_alt_sels[] = {"osc_24m", "sys_pll1_800m",
>  						    "sys_pll2_500m", "sys_pll2_1000m", "sys_pll3_out",
>  						    "audio_pll1_out", "sys_pll1_266m", };
>
> -static const char * const imx8mn_dram_apb_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						    "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						    "sys_pll2_250m", "audio_pll2_out", };
> +static const char * const imx8mn_dram_apb_ecspi_sels[] = {
> +	"osc_24m", "sys_pll2_200m", "sys_pll1_40m", "sys_pll1_160m",
> +	"sys_pll1_800m", "sys_pll3_out", "sys_pll2_250m", "audio_pll2_out",
> +};
>
>  static const char * const imx8mn_disp_pixel_sels[] = {"osc_24m", "video_pll_out", "audio_pll2_out",
>  						      "audio_pll1_out", "sys_pll1_800m", "sys_pll2_1000m",
>  						      "sys_pll3_out", "clk_ext4", };
>
> -static const char * const imx8mn_sai2_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll_out", "sys_pll1_133m", "dummy",
> -						"clk_ext2", "clk_ext3", };
> -
> -static const char * const imx8mn_sai3_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll_out", "sys_pll1_133m", "dummy",
> -						"clk_ext3", "clk_ext4", };
> -
> -static const char * const imx8mn_sai5_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll_out", "sys_pll1_133m", "dummy",
> -						"clk_ext2", "clk_ext3", };
> -
> -static const char * const imx8mn_sai6_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll_out", "sys_pll1_133m", "dummy",
> -						"clk_ext3", "clk_ext4", };
> -
> -static const char * const imx8mn_sai7_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						"video_pll_out", "sys_pll1_133m", "dummy",
> -						"clk_ext3", "clk_ext4", };
> +static const char * const imx8mn_sai2_5_spdif1_sels[] = {
> +	"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll_out",
> +	"sys_pll1_133m", "dummy", "clk_ext2", "clk_ext3",
> +};
>
> -static const char * const imx8mn_spdif1_sels[] = {"osc_24m", "audio_pll1_out", "audio_pll2_out",
> -						  "video_pll_out", "sys_pll1_133m", "dummy",
> -						  "clk_ext2", "clk_ext3", };
> +static const char * const imx8mn_sai3_6_7_sels[] = {
> +	"osc_24m", "audio_pll1_out", "audio_pll2_out", "video_pll_out",
> +	"sys_pll1_133m", "dummy", "clk_ext3", "clk_ext4",
> +};
>
>  static const char * const imx8mn_enet_ref_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_50m",
>  						    "sys_pll2_100m", "sys_pll1_160m", "audio_pll1_out",
> @@ -151,105 +132,49 @@ static const char * const imx8mn_qspi_sels[] = {"osc_24m", "sys_pll1_400m", "sys
>  						"sys_pll2_500m", "audio_pll2_out", "sys_pll1_266m",
>  						"sys_pll3_out", "sys_pll1_100m", };
>
> -static const char * const imx8mn_usdhc1_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m",
> -						  "sys_pll2_500m", "sys_pll3_out", "sys_pll1_266m",
> -						  "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char * const imx8mn_usdhc2_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m",
> -						  "sys_pll2_500m", "sys_pll3_out", "sys_pll1_266m",
> -						  "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char * const imx8mn_i2c1_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mn_i2c2_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mn_i2c3_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out", "audio_pll1_out", "video_pll_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mn_i2c4_sels[] = {"osc_24m", "sys_pll1_160m", "sys_pll2_50m",
> -						"sys_pll3_out",	"audio_pll1_out", "video_pll_out",
> -						"audio_pll2_out", "sys_pll1_133m", };
> -
> -static const char * const imx8mn_uart1_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext4", "audio_pll2_out", };
> -
> -static const char * const imx8mn_uart2_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mn_usdhc_sels[] = {
> +	"osc_24m", "sys_pll1_400m", "sys_pll1_800m", "sys_pll2_500m",
> +	"sys_pll3_out", "sys_pll1_266m", "audio_pll2_out", "sys_pll1_100m",
> +};
>
> -static const char * const imx8mn_uart3_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext4", "audio_pll2_out", };
> +static const char * const imx8mn_i2c_sels[] = {
> +	"osc_24m", "sys_pll1_160m", "sys_pll2_50m", "sys_pll3_out",
> +	"audio_pll1_out", "video_pll_out", "audio_pll2_out", "sys_pll1_133m",
> +};
>
> -static const char * const imx8mn_uart4_sels[] = {"osc_24m", "sys_pll1_80m", "sys_pll2_200m",
> -						 "sys_pll2_100m", "sys_pll3_out", "clk_ext2",
> -						 "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mn_uart1_3_sels[] = {
> +	"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> +	"sys_pll3_out", "clk_ext2", "clk_ext4", "audio_pll2_out",
> +};
>
> -static const char * const imx8mn_usb_core_sels[] = {"osc_24m", "sys_pll1_100m", "sys_pll1_40m",
> -						    "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
> -						    "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mn_uart2_4_sels[] = {
> +	"osc_24m", "sys_pll1_80m", "sys_pll2_200m", "sys_pll2_100m",
> +	"sys_pll3_out", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
> -static const char * const imx8mn_usb_phy_sels[] = {"osc_24m", "sys_pll1_100m", "sys_pll1_40m",
> -						   "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
> -						   "clk_ext3", "audio_pll2_out", };
> +static const char * const imx8mn_usb_ref_sels[] = {
> +	"osc_24m", "sys_pll1_100m", "sys_pll1_40m", "sys_pll2_100m",
> +	"sys_pll2_200m", "clk_ext2", "clk_ext3", "audio_pll2_out",
> +};
>
>  static const char * const imx8mn_gic_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
>  					"sys_pll2_100m", "sys_pll1_800m", "clk_ext2",
>  					"clk_ext4", "audio_pll2_out" };
>
> -static const char * const imx8mn_ecspi1_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						  "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						  "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mn_ecspi2_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						  "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						  "sys_pll2_250m", "audio_pll2_out", };
> -
> -static const char * const imx8mn_pwm1_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext1",
> -						"sys_pll1_80m", "video_pll_out", };
> -
> -static const char * const imx8mn_pwm2_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext1",
> -						"sys_pll1_80m", "video_pll_out", };
> -
> -static const char * const imx8mn_pwm3_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext2",
> -						"sys_pll1_80m", "video_pll_out", };
> -
> -static const char * const imx8mn_pwm4_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_160m",
> -						"sys_pll1_40m", "sys_pll3_out", "clk_ext2",
> -						"sys_pll1_80m", "video_pll_out", };
> -
> -static const char * const imx8mn_gpt1_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1", };
> -
> -static const char * const imx8mn_gpt2_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1", };
> -
> -static const char * const imx8mn_gpt3_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1", };
> -
> -static const char * const imx8mn_gpt4_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1", };
> +static const char * const imx8mn_pwm1_2_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> +	"sys_pll3_out", "clk_ext1", "sys_pll1_80m", "video_pll_out",
> +};
>
> -static const char * const imx8mn_gpt5_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1", };
> +static const char * const imx8mn_pwm3_4_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_160m", "sys_pll1_40m",
> +	"sys_pll3_out", "clk_ext2", "sys_pll1_80m", "video_pll_out",
> +};
>
> -static const char * const imx8mn_gpt6_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_400m",
> -						"sys_pll1_40m", "video_pll_out", "sys_pll1_80m",
> -						"audio_pll1_out", "clk_ext1", };
> +static const char * const imx8mn_gpt_sels[] = {
> +	"osc_24m", "sys_pll2_100m", "sys_pll1_400m", "sys_pll1_40m",
> +	"video_pll_out", "sys_pll1_80m", "audio_pll1_out", "clk_ext1",
> +};
>
>  static const char * const imx8mn_wdog_sels[] = {"osc_24m", "sys_pll1_133m", "sys_pll1_160m",
>  						"m7_alt_pll_out", "sys_pll2_125m", "sys_pll3_out",
> @@ -259,9 +184,10 @@ static const char * const imx8mn_wrclk_sels[] = {"osc_24m", "sys_pll1_40m", "m7_
>  						 "sys_pll3_out", "sys_pll2_200m", "sys_pll1_266m",
>  						 "sys_pll2_500m", "sys_pll1_100m", };
>
> -static const char * const imx8mn_dsi_core_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m",
> -						    "sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
> -						    "audio_pll2_out", "video_pll_out", };
> +static const char * const imx8mn_dsi_camera_pixel_sels[] = {
> +	"osc_24m", "sys_pll1_266m", "sys_pll2_250m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "sys_pll3_out", "audio_pll2_out", "video_pll_out",
> +};
>
>  static const char * const imx8mn_dsi_phy_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_100m",
>  						   "sys_pll1_800m", "sys_pll2_1000m", "clk_ext2",
> @@ -271,30 +197,15 @@ static const char * const imx8mn_dsi_dbi_sels[] = {"osc_24m", "sys_pll1_266m", "
>  						   "sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
>  						   "audio_pll2_out", "video_pll_out", };
>
> -static const char * const imx8mn_usdhc3_sels[] = {"osc_24m", "sys_pll1_400m", "sys_pll1_800m",
> -						  "sys_pll2_500m", "sys_pll3_out", "sys_pll1_266m",
> -						  "audio_pll2_out", "sys_pll1_100m", };
> -
> -static const char * const imx8mn_camera_pixel_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll2_250m",
> -							"sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
> -							"audio_pll2_out", "video_pll_out", };
> -
> -static const char * const imx8mn_csi1_phy_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll2_100m",
> -						    "sys_pll1_800m", "sys_pll2_1000m", "clk_ext2",
> -						    "audio_pll2_out", "video_pll_out", };
> -
> -static const char * const imx8mn_csi2_phy_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll2_100m",
> -						    "sys_pll1_800m", "sys_pll2_1000m", "clk_ext2",
> -						    "audio_pll2_out", "video_pll_out", };
> +static const char * const imx8mn_csi_phy_sels[] = {
> +	"osc_24m", "sys_pll2_333m", "sys_pll2_100m", "sys_pll1_800m",
> +	"sys_pll2_1000m", "clk_ext2", "audio_pll2_out", "video_pll_out",
> +};
>
>  static const char * const imx8mn_csi2_esc_sels[] = {"osc_24m", "sys_pll2_100m", "sys_pll1_80m",
>  						    "sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
>  						    "clk_ext3", "audio_pll2_out", };
>
> -static const char * const imx8mn_ecspi3_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
> -						  "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
> -						  "sys_pll2_250m", "audio_pll2_out", };
> -
>  static const char * const imx8mn_pdm_sels[] = {"osc_24m", "sys_pll2_100m", "audio_pll1_out",
>  					       "sys_pll1_800m", "sys_pll2_1000m", "sys_pll3_out",
>  					       "clk_ext3", "audio_pll2_out", };
> @@ -431,8 +342,8 @@ static int imx8mn_clocks_probe(struct platform_device *pdev)
>
>  	hws[IMX8MN_CLK_M7_CORE] = imx8m_clk_hw_composite_core("arm_m7_core", imx8mn_m7_sels, base + 0x8080);
>
> -	hws[IMX8MN_CLK_GPU_CORE] = imx8m_clk_hw_composite_core("gpu_core", imx8mn_gpu_core_sels, base + 0x8180);
> -	hws[IMX8MN_CLK_GPU_SHADER] = imx8m_clk_hw_composite_core("gpu_shader", imx8mn_gpu_shader_sels, base + 0x8200);
> +	hws[IMX8MN_CLK_GPU_CORE] = imx8m_clk_hw_composite_core("gpu_core", imx8mn_gpu_core_shader_sels, base + 0x8180);
> +	hws[IMX8MN_CLK_GPU_SHADER] = imx8m_clk_hw_composite_core("gpu_shader", imx8mn_gpu_core_shader_sels, base + 0x8200);
>
>  	hws[IMX8MN_CLK_GPU_CORE_SRC] = hws[IMX8MN_CLK_GPU_CORE];
>  	hws[IMX8MN_CLK_GPU_CORE_CG] = hws[IMX8MN_CLK_GPU_CORE];
> @@ -451,8 +362,8 @@ static int imx8mn_clocks_probe(struct platform_device *pdev)
>  	hws[IMX8MN_CLK_DISP_AXI] = imx8m_clk_hw_composite_bus("disp_axi", imx8mn_disp_axi_sels, base + 0x8a00);
>  	hws[IMX8MN_CLK_DISP_APB] = imx8m_clk_hw_composite_bus("disp_apb", imx8mn_disp_apb_sels, base + 0x8a80);
>  	hws[IMX8MN_CLK_USB_BUS] = imx8m_clk_hw_composite_bus("usb_bus", imx8mn_usb_bus_sels, base + 0x8b80);
> -	hws[IMX8MN_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mn_gpu_axi_sels, base + 0x8c00);
> -	hws[IMX8MN_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mn_gpu_ahb_sels, base + 0x8c80);
> +	hws[IMX8MN_CLK_GPU_AXI] = imx8m_clk_hw_composite_bus("gpu_axi", imx8mn_gpu_bus_sels, base + 0x8c00);
> +	hws[IMX8MN_CLK_GPU_AHB] = imx8m_clk_hw_composite_bus("gpu_ahb", imx8mn_gpu_bus_sels, base + 0x8c80);
>  	hws[IMX8MN_CLK_NOC] = imx8m_clk_hw_composite_bus_critical("noc", imx8mn_noc_sels, base + 0x8d00);
>
>  	hws[IMX8MN_CLK_AHB] = imx8m_clk_hw_composite_bus_critical("ahb", imx8mn_ahb_sels, base + 0x9000);
> @@ -467,59 +378,59 @@ static int imx8mn_clocks_probe(struct platform_device *pdev)
>  	 * as div value should always be read from hardware
>  	 */
>  	hws[IMX8MN_CLK_DRAM_ALT] = imx8m_clk_hw_fw_managed_composite("dram_alt", imx8mn_dram_alt_sels, base + 0xa000);
> -	hws[IMX8MN_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mn_dram_apb_sels, base + 0xa080);
> +	hws[IMX8MN_CLK_DRAM_APB] = imx8m_clk_hw_fw_managed_composite_critical("dram_apb", imx8mn_dram_apb_ecspi_sels, base + 0xa080);
>
>  	hws[IMX8MN_CLK_DISP_PIXEL] = imx8m_clk_hw_composite_flags("disp_pixel", imx8mn_disp_pixel_sels, base + 0xa500, CLK_SET_RATE_PARENT);
> -	hws[IMX8MN_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mn_sai2_sels, base + 0xa600);
> -	hws[IMX8MN_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mn_sai3_sels, base + 0xa680);
> -	hws[IMX8MN_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mn_sai5_sels, base + 0xa780);
> -	hws[IMX8MN_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mn_sai6_sels, base + 0xa800);
> -	hws[IMX8MN_CLK_SPDIF1] = imx8m_clk_hw_composite("spdif1", imx8mn_spdif1_sels, base + 0xa880);
> +	hws[IMX8MN_CLK_SAI2] = imx8m_clk_hw_composite("sai2", imx8mn_sai2_5_spdif1_sels, base + 0xa600);
> +	hws[IMX8MN_CLK_SAI3] = imx8m_clk_hw_composite("sai3", imx8mn_sai3_6_7_sels, base + 0xa680);
> +	hws[IMX8MN_CLK_SAI5] = imx8m_clk_hw_composite("sai5", imx8mn_sai2_5_spdif1_sels, base + 0xa780);
> +	hws[IMX8MN_CLK_SAI6] = imx8m_clk_hw_composite("sai6", imx8mn_sai3_6_7_sels, base + 0xa800);
> +	hws[IMX8MN_CLK_SPDIF1] = imx8m_clk_hw_composite("spdif1", imx8mn_sai2_5_spdif1_sels, base + 0xa880);
>  	hws[IMX8MN_CLK_ENET_REF] = imx8m_clk_hw_composite("enet_ref", imx8mn_enet_ref_sels, base + 0xa980);
>  	hws[IMX8MN_CLK_ENET_TIMER] = imx8m_clk_hw_composite("enet_timer", imx8mn_enet_timer_sels, base + 0xaa00);
>  	hws[IMX8MN_CLK_ENET_PHY_REF] = imx8m_clk_hw_composite("enet_phy", imx8mn_enet_phy_sels, base + 0xaa80);
>  	hws[IMX8MN_CLK_NAND] = imx8m_clk_hw_composite("nand", imx8mn_nand_sels, base + 0xab00);
>  	hws[IMX8MN_CLK_QSPI] = imx8m_clk_hw_composite("qspi", imx8mn_qspi_sels, base + 0xab80);
> -	hws[IMX8MN_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mn_usdhc1_sels, base + 0xac00);
> -	hws[IMX8MN_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mn_usdhc2_sels, base + 0xac80);
> -	hws[IMX8MN_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mn_i2c1_sels, base + 0xad00);
> -	hws[IMX8MN_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mn_i2c2_sels, base + 0xad80);
> -	hws[IMX8MN_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mn_i2c3_sels, base + 0xae00);
> -	hws[IMX8MN_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mn_i2c4_sels, base + 0xae80);
> -	hws[IMX8MN_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mn_uart1_sels, base + 0xaf00);
> -	hws[IMX8MN_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mn_uart2_sels, base + 0xaf80);
> -	hws[IMX8MN_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mn_uart3_sels, base + 0xb000);
> -	hws[IMX8MN_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mn_uart4_sels, base + 0xb080);
> -	hws[IMX8MN_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mn_usb_core_sels, base + 0xb100);
> -	hws[IMX8MN_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mn_usb_phy_sels, base + 0xb180);
> +	hws[IMX8MN_CLK_USDHC1] = imx8m_clk_hw_composite("usdhc1", imx8mn_usdhc_sels, base + 0xac00);
> +	hws[IMX8MN_CLK_USDHC2] = imx8m_clk_hw_composite("usdhc2", imx8mn_usdhc_sels, base + 0xac80);
> +	hws[IMX8MN_CLK_I2C1] = imx8m_clk_hw_composite("i2c1", imx8mn_i2c_sels, base + 0xad00);
> +	hws[IMX8MN_CLK_I2C2] = imx8m_clk_hw_composite("i2c2", imx8mn_i2c_sels, base + 0xad80);
> +	hws[IMX8MN_CLK_I2C3] = imx8m_clk_hw_composite("i2c3", imx8mn_i2c_sels, base + 0xae00);
> +	hws[IMX8MN_CLK_I2C4] = imx8m_clk_hw_composite("i2c4", imx8mn_i2c_sels, base + 0xae80);
> +	hws[IMX8MN_CLK_UART1] = imx8m_clk_hw_composite("uart1", imx8mn_uart1_3_sels, base + 0xaf00);
> +	hws[IMX8MN_CLK_UART2] = imx8m_clk_hw_composite("uart2", imx8mn_uart2_4_sels, base + 0xaf80);
> +	hws[IMX8MN_CLK_UART3] = imx8m_clk_hw_composite("uart3", imx8mn_uart1_3_sels, base + 0xb000);
> +	hws[IMX8MN_CLK_UART4] = imx8m_clk_hw_composite("uart4", imx8mn_uart2_4_sels, base + 0xb080);
> +	hws[IMX8MN_CLK_USB_CORE_REF] = imx8m_clk_hw_composite("usb_core_ref", imx8mn_usb_ref_sels, base + 0xb100);
> +	hws[IMX8MN_CLK_USB_PHY_REF] = imx8m_clk_hw_composite("usb_phy_ref", imx8mn_usb_ref_sels, base + 0xb180);
>  	hws[IMX8MN_CLK_GIC] = imx8m_clk_hw_composite_critical("gic", imx8mn_gic_sels, base + 0xb200);
> -	hws[IMX8MN_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mn_ecspi1_sels, base + 0xb280);
> -	hws[IMX8MN_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mn_ecspi2_sels, base + 0xb300);
> -	hws[IMX8MN_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mn_pwm1_sels, base + 0xb380);
> -	hws[IMX8MN_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mn_pwm2_sels, base + 0xb400);
> -	hws[IMX8MN_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mn_pwm3_sels, base + 0xb480);
> -	hws[IMX8MN_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mn_pwm4_sels, base + 0xb500);
> -	hws[IMX8MN_CLK_GPT1] = imx8m_clk_hw_composite("gpt1", imx8mn_gpt1_sels, base + 0xb580);
> -	hws[IMX8MN_CLK_GPT2] = imx8m_clk_hw_composite("gpt2", imx8mn_gpt2_sels, base + 0xb600);
> -	hws[IMX8MN_CLK_GPT3] = imx8m_clk_hw_composite("gpt3", imx8mn_gpt3_sels, base + 0xb680);
> -	hws[IMX8MN_CLK_GPT4] = imx8m_clk_hw_composite("gpt4", imx8mn_gpt4_sels, base + 0xb700);
> -	hws[IMX8MN_CLK_GPT5] = imx8m_clk_hw_composite("gpt5", imx8mn_gpt5_sels, base + 0xb780);
> -	hws[IMX8MN_CLK_GPT6] = imx8m_clk_hw_composite("gpt6", imx8mn_gpt6_sels, base + 0xb800);
> +	hws[IMX8MN_CLK_ECSPI1] = imx8m_clk_hw_composite("ecspi1", imx8mn_dram_apb_ecspi_sels, base + 0xb280);
> +	hws[IMX8MN_CLK_ECSPI2] = imx8m_clk_hw_composite("ecspi2", imx8mn_dram_apb_ecspi_sels, base + 0xb300);
> +	hws[IMX8MN_CLK_PWM1] = imx8m_clk_hw_composite("pwm1", imx8mn_pwm1_2_sels, base + 0xb380);
> +	hws[IMX8MN_CLK_PWM2] = imx8m_clk_hw_composite("pwm2", imx8mn_pwm1_2_sels, base + 0xb400);
> +	hws[IMX8MN_CLK_PWM3] = imx8m_clk_hw_composite("pwm3", imx8mn_pwm3_4_sels, base + 0xb480);
> +	hws[IMX8MN_CLK_PWM4] = imx8m_clk_hw_composite("pwm4", imx8mn_pwm3_4_sels, base + 0xb500);
> +	hws[IMX8MN_CLK_GPT1] = imx8m_clk_hw_composite("gpt1", imx8mn_gpt_sels, base + 0xb580);
> +	hws[IMX8MN_CLK_GPT2] = imx8m_clk_hw_composite("gpt2", imx8mn_gpt_sels, base + 0xb600);
> +	hws[IMX8MN_CLK_GPT3] = imx8m_clk_hw_composite("gpt3", imx8mn_gpt_sels, base + 0xb680);
> +	hws[IMX8MN_CLK_GPT4] = imx8m_clk_hw_composite("gpt4", imx8mn_gpt_sels, base + 0xb700);
> +	hws[IMX8MN_CLK_GPT5] = imx8m_clk_hw_composite("gpt5", imx8mn_gpt_sels, base + 0xb780);
> +	hws[IMX8MN_CLK_GPT6] = imx8m_clk_hw_composite("gpt6", imx8mn_gpt_sels, base + 0xb800);
>  	hws[IMX8MN_CLK_WDOG] = imx8m_clk_hw_composite("wdog", imx8mn_wdog_sels, base + 0xb900);
>  	hws[IMX8MN_CLK_WRCLK] = imx8m_clk_hw_composite("wrclk", imx8mn_wrclk_sels, base + 0xb980);
>  	hws[IMX8MN_CLK_CLKO1] = imx8m_clk_hw_composite("clko1", imx8mn_clko1_sels, base + 0xba00);
>  	hws[IMX8MN_CLK_CLKO2] = imx8m_clk_hw_composite("clko2", imx8mn_clko2_sels, base + 0xba80);
> -	hws[IMX8MN_CLK_DSI_CORE] = imx8m_clk_hw_composite("dsi_core", imx8mn_dsi_core_sels, base + 0xbb00);
> +	hws[IMX8MN_CLK_DSI_CORE] = imx8m_clk_hw_composite("dsi_core", imx8mn_dsi_camera_pixel_sels, base + 0xbb00);
>  	hws[IMX8MN_CLK_DSI_PHY_REF] = imx8m_clk_hw_composite("dsi_phy_ref", imx8mn_dsi_phy_sels, base + 0xbb80);
>  	hws[IMX8MN_CLK_DSI_DBI] = imx8m_clk_hw_composite("dsi_dbi", imx8mn_dsi_dbi_sels, base + 0xbc00);
> -	hws[IMX8MN_CLK_USDHC3] = imx8m_clk_hw_composite("usdhc3", imx8mn_usdhc3_sels, base + 0xbc80);
> -	hws[IMX8MN_CLK_CAMERA_PIXEL] = imx8m_clk_hw_composite("camera_pixel", imx8mn_camera_pixel_sels, base + 0xbd00);
> -	hws[IMX8MN_CLK_CSI1_PHY_REF] = imx8m_clk_hw_composite("csi1_phy_ref", imx8mn_csi1_phy_sels, base + 0xbd80);
> -	hws[IMX8MN_CLK_CSI2_PHY_REF] = imx8m_clk_hw_composite("csi2_phy_ref", imx8mn_csi2_phy_sels, base + 0xbf00);
> +	hws[IMX8MN_CLK_USDHC3] = imx8m_clk_hw_composite("usdhc3", imx8mn_usdhc_sels, base + 0xbc80);
> +	hws[IMX8MN_CLK_CAMERA_PIXEL] = imx8m_clk_hw_composite("camera_pixel", imx8mn_dsi_camera_pixel_sels, base + 0xbd00);
> +	hws[IMX8MN_CLK_CSI1_PHY_REF] = imx8m_clk_hw_composite("csi1_phy_ref", imx8mn_csi_phy_sels, base + 0xbd80);
> +	hws[IMX8MN_CLK_CSI2_PHY_REF] = imx8m_clk_hw_composite("csi2_phy_ref", imx8mn_csi_phy_sels, base + 0xbf00);
>  	hws[IMX8MN_CLK_CSI2_ESC] = imx8m_clk_hw_composite("csi2_esc", imx8mn_csi2_esc_sels, base + 0xbf80);
> -	hws[IMX8MN_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mn_ecspi3_sels, base + 0xc180);
> +	hws[IMX8MN_CLK_ECSPI3] = imx8m_clk_hw_composite("ecspi3", imx8mn_dram_apb_ecspi_sels, base + 0xc180);
>  	hws[IMX8MN_CLK_PDM] = imx8m_clk_hw_composite("pdm", imx8mn_pdm_sels, base + 0xc200);
> -	hws[IMX8MN_CLK_SAI7] = imx8m_clk_hw_composite("sai7", imx8mn_sai7_sels, base + 0xc300);
> +	hws[IMX8MN_CLK_SAI7] = imx8m_clk_hw_composite("sai7", imx8mn_sai3_6_7_sels, base + 0xc300);
>
>  	hws[IMX8MN_CLK_ECSPI1_ROOT] = imx_clk_hw_gate4("ecspi1_root_clk", "ecspi1", base + 0x4070, 0);
>  	hws[IMX8MN_CLK_ECSPI2_ROOT] = imx_clk_hw_gate4("ecspi2_root_clk", "ecspi2", base + 0x4080, 0);
>
> --
> 2.56.0
>
>
