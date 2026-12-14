Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263146;
	b=GEUZ61VHYuDcuFKm5axWpQAkUKmDJwlW3yHNYxZVr/7y11o0sB5kpUBBGY5DEO2mo+gR
	 +zo7Fd0qofVNlJK1MUzR1k019BhsAa7AXa+qcT69/SWc5R7QLFKBTs/PaCbFxBhpE3R4A
	 natH+qHXIsiJOz/szPO4zqLu/HEUI0if5d1yYA1W4u0e+QUkF2HyIZlhJYTXveNISk5nG
	 k2yPPTuzUQLhuPhSnG/FLBtqLj4T+suAvCpGXillPwuucupy3CKs7+cj5y+iO/sY64373
	 NRj9vRsQsDkMpjiowM0qS/F83fhzayystNdlEsQy0XXB2oPRn2jKvmfCyvePK0ADzRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263146;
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
	bh=i2vAWjsvnIsNNJ0+7XPYGoauOdUheMccv3jLOgoPMJM=;
	b=f9Id7gBz4oCmUJpffZPis746pnwd8O7jCAb53HiaGu+fnmy1v0bDAeaFcEmUo5rOJFMO
	 d7CC8irCgF5yPJd4x8Gp58jfihYc6ljL3jWIIyZZCa0/+7rMqZWwTw6sRH32HD22oVWOj
	 Fz5oTxkvBygwiHeJi4D01StGfQGHufeR7Yb8ngFYcg7kZoxu9Lpgk8BrXEGWyYuh7YzTm
	 RmYdlTdetxkV2zJkMtwyVR/7noyY9UVtLmb5o5Stj6RfOqi+wiGf3Yhsmc0/hHMFSCJsG
	 /bFCrTmHODqyiSHkK2PYHTZgI/WJZ+YMJISoeumsQEE6iTkLND1fu6MKHdT06rCGwiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=F3Y1yBJL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.70
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013070.outbound.protection.outlook.com [40.107.162.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E04606A32C
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E04606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=F3Y1yBJL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UmFnbpfg1ofYSF/J7NPdBcMi6eb+LbeyZtXTYlgny/fzuIzJiA+bSM70JCigkQAW3rpZi8/Up5Vzi07gznPjnD+D3H+eX3PPTO5AM45UmEQEUcGvTe40sq5a+KgAfFiN/AzKMUaLqRHGu14c79Blhszh5gF8BJHZsH7CSvK14aZ+wZoh8taX9Og2QAXJwyKdynaAZX76BBjTLoaI35zWdPyImJLbF+M45rOhHDgTLWJUl3MDiMbUhGIA27VOSdlwv5tB7iln/k0KeJiWNWR7OcXWBglHgMLQj+kHXs1IQvsZHXbv9AIyIgVwCTajSIw57904NoHZ6HSGroy6br52RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i2vAWjsvnIsNNJ0+7XPYGoauOdUheMccv3jLOgoPMJM=;
 b=MBB1HR273BvvIgf8qMWKHGISBF81hWsUb6DR9ahk7RnCUsr6TOyyBAwRk1gec9JPdIZ1gbA/v8t6LSx5ZvS06Ge3JzI2VB0q9LEtQcKabUuFMPUGvTHnMggLw09hmpCmXepNhxBOdzTKyitJgLbvtac+XsgfbzoL6NC68PmASaJdQae2MIBAhAbJYeprrH8WLTsIErvxcL9I5/rqhPBtlDX5BFnwKOfL/Y2CVNyG0rF20EmQbXsJ1nfOgFLYLZbv3PEc5+em3CR2zpUJGhy9vDtztL1VPEObpUHT2AsEceVSEZtd64qtrswlw5hIb+GAAcgTPkh/3HmCzP3OhsoK5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i2vAWjsvnIsNNJ0+7XPYGoauOdUheMccv3jLOgoPMJM=;
 b=F3Y1yBJL/bqjqIiQMQFyybVvl05UWf77T1m8D/Nb4ozdHJbmE+RELnIU7OHdzqoNie3dB/LUrIj8hMOEkBmakmvvvHAEtbEuhYaA43nFjLBnfS2fnq68RoN+33KdQOBhZSWmwDxUPkmjDszRcp1fEyjbsp1qagmPOYdexp9//um+tj3libxcOpkUWBoJteloAH1EWAxrb4gyOzeGTS/rPfhkp3Tlv3rKpGJ1mQtnqi07PtXaVtSL7Cx4i4fLpIlMWJ0n7By49AUvtR9p85faqraVZv4wDErmD1vZ9ww/3qwa6xTXGtfiAkePtP7zNfQMTu05ibCjzVUzUdErj1p8pQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8226.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:45:36 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:45:36 +0000
Date: Mon, 14 Dec 2026 09:45:28 -0600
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
Subject: Re: [PATCH 08/10] clk: imx: imx6ul: Share identical clock parent
 tables
Message-ID: <ayAPGOIN2j9_sNOe@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-8-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-8-847cca65b083@nxp.com>
X-ClientProxiedBy: CPBP307CA0019.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::7)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8226:EE_
X-MS-PublicTrafficType: Email
client-request-id: ccec5014-9386-4c74-81ef-4ee68b151616
request-id: 11d240f0-459b-4604-af78-08df59f94b6c
X-MS-Office365-Filtering-Correlation-Id: 11d240f0-459b-4604-af78-08df59f94b6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|19092799006|1800799024|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A24GqNzcdvyXV151bA4eLwTAIkRgSMGmcoC07UKUswpCPb+sc4CT6ASy19DfynnkyN/pzycr71r07dwc3xLMKZX0qRDlOakgrqWNAzAEvc0bfaFjo84M5b85D3cQlkYyk+8076a9c7sS7u3tIH5fWawk0qPCIhkagoZfZ/o04wXc7qjozUkH//yGLtTcB9d5O36eyJIbjw6abvdQBvCCLK1W2lqHhyHCtiCnsYY3Mva3QOlcfFGYO3wzxKBeVjoUQwzOuOovnSgNKoQj/9d5+sLpzDVTAcQxIkwdFyMh/znIR9qT2O5iLCoSRgYKI5YuHv91wbtzFyaQ6mU51PfdEZNSkAzMM8frfI5uPVYZCuw3n8ma9+H08ntOoPHHFH1AZvVDwWDlR5SzNiIS1mfBmVGJDLgjiil+99QsmL/YpgveyP9nuwgoDCfsdA2TtVhREmoHaA+FP4jC1EpRiyOcfH6eku/bnZrK0eosJy5t9qUocbq4HG+fN74lknCm4OOVxOsaqrUD3SgesgSzSXPY+rCOPceS596eONUv/1loN6yDFPCo3YQKov3ScNKKB2x1AJqFfQolX1+gn9MhMgvdlKy0kMH/XG6iE2n2OjxGhoUTseyJ1YeqduGhQliXRGIk/bpCMZekbHkTdeYSvBZAFAF1Fre376Qw2FamB1s2Xy8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(19092799006)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?scrEWu4fk6qg27Y8e7RP/GOSlBztTy3e9a74jAD6Kcag0zuFCiVs4QST1Mdl?=
 =?us-ascii?Q?0Up4rYea9EAX5WKYGRn+dy9RetH6/tGYtR3HUHD+IlvkDF3PYJZ68MIVis6a?=
 =?us-ascii?Q?YJuPzDLKydx3cj+my7VXFZp0AXp6gANXIb8fcCZsbfvx+wrGk/wzG++MXBTt?=
 =?us-ascii?Q?rkkTvGlbrJSb8331gAyEFVxJ4Owy4MKkMdU/vF52WCqQFaBbCzjeB9YNTu3k?=
 =?us-ascii?Q?2MtAJhaNBSsz5vQytlCMn2X2krO9rGV45liLPJG9yWtYJpZ0UOEhC6eHlZKt?=
 =?us-ascii?Q?Chl22J8JqjArngW2x+HxoDzHLC9VHSlmzU+hjptSbVPSEQwI4TUg2lqLgdWQ?=
 =?us-ascii?Q?QwGwie+ZMNKCm9SC9KlEuRwqewNmiXtPLPoNHXYSRy6mDhAr4pjmneSbapyh?=
 =?us-ascii?Q?/vqtEHFOwaqXjR+blCvshdFHSzu0/3Rb6DjnM9v3Q6x+Kls02Ult/qbj0Tdc?=
 =?us-ascii?Q?ayYqU4+oFpIwjeftwM22rxGVRB4rCZM4VLoZcDj1a3WvCOQTa76mwyJsSSSO?=
 =?us-ascii?Q?bXx5wcNk9D+Pw8mr631oCldyuRsz55WpB/uVzNsWJ2rVt7SqYYcf1beiJ55U?=
 =?us-ascii?Q?vSS0lFzke79g+5IOMW+a+eYasW++6ba9D5AZXuY/gICAI0DqMvXfyheWGvUC?=
 =?us-ascii?Q?Gy0B1axlqNhJoHeV+4WFO6B//EXI5EvN0MIhCq49PL+xSuqdb/AsJ2omM4Tb?=
 =?us-ascii?Q?Zt13cEr+lZkq5QivjiNgZbgHIUPUPvDNFEOF1lO0YG/l2mNDCVf+eCu6aOUR?=
 =?us-ascii?Q?uNgIl+pbSV9J/gvIJy18Rvbpd4k4e22lSSWANpY0op+u4SuiaKp5BI9Kot5Z?=
 =?us-ascii?Q?7OoggIutkOd316KAm7YU1odHOAjuYriAdNQ94FskKVQuoXaicPE5zIovlLvU?=
 =?us-ascii?Q?8d7tmcr6001plj7c3fHOzPMFn6G9yIWMqZmrQ452NVOSMhINdr4DR11gTWp5?=
 =?us-ascii?Q?2oGyoSeWhjDwXlzshjBkitp1n9LgWiiEmR/LpbMP8RMyMMmw6dXBl28Q69Rz?=
 =?us-ascii?Q?W8jgrF6XhuWFLsDb9hfgl3xPYa9FFPJkrAmoaGwSp77cRpJhzYbhD/YHDK6z?=
 =?us-ascii?Q?MF74z93nhVziWV8TlwT0KEyqotk71zYX68MAv4GppUvNIl40JLq9rHKC2159?=
 =?us-ascii?Q?y1Ug5uoDE9SMBofEWjsJ5G4GP9wV4XKrUhuj54eZ3AMEd7uNIjnNrqIulsBE?=
 =?us-ascii?Q?1osM0Vepy+iXvTjfgmLRb+Lx7yXw6hqdzjeelhqFFKNt5amW/U/lxnA6KNov?=
 =?us-ascii?Q?u6T9qt8poHcwUfP1OLgZH5fdLTZC2VaMid5w/9ikDiVsXZv4zBxzEYHeH0qS?=
 =?us-ascii?Q?UrS0Byu0EfCSTN/45KlxWbIp2bO6n2Wdh/EoobeTFWok61mu92zHqGPxT3PA?=
 =?us-ascii?Q?yzWlc9kk9XX6GW8Ewf0vPF4v80qszQSp081aZ/N1pCPnu4PhMfKwySDIoTPQ?=
 =?us-ascii?Q?9T1gApk4yD8Gep33olr7sJzUrulQG7p+/75uYxXoZGMcjRAeWqBrF5rpXV+E?=
 =?us-ascii?Q?G+Ic7QodbK0aqyWK/nkDsDfzYCZuG/WSDvoJ4P1eHNjf33Nh3ZmurI6p1o8e?=
 =?us-ascii?Q?mvRLArII7tXmeXVM9SUePa/Ztx+Hxmsz/oBH39njGeL0V0l39+265/LIi9Dz?=
 =?us-ascii?Q?XNr9vGGQ8GGZxKCy86E9yz3YmkxRB9dA1cmFhwnzBecTI6KodnWy1/XKRYmi?=
 =?us-ascii?Q?gHQCnbsRqzs8TPSUbDaQnml1cImLIUjn8IOMcUafUJycTfg4+ouXIsmr2ctw?=
 =?us-ascii?Q?QC99p8N3dzDoTRe2SzoZFDJxJlR0oIdMHIf8VZxyodDzXht2MY1t?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11d240f0-459b-4604-af78-08df59f94b6c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:45:35.9277
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qVE3RkQXrKkX4OW8ea+fV0LeKoFrLWM6iN/+sQKKTEXQucEas9y+04VtyHTHuBWZ6U87dncLsrytYln41tcTD2P6Q38xH6UJn6Zs9jg0vgZmwLumpI8ZxX5EkSPKrKyr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8226

On Mon, Dec 14, 2026 at 09:41:26PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Preserve mux indices and clock registration arguments while
> removing 4 redundant tables (56 bytes on 32-bit ARM).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx6ul.c | 34 ++++++++++++++++++----------------
>  1 file changed, 18 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx6ul.c b/drivers/clk/imx/clk-imx6ul.c
> index c14856e3040f..7d625700ccff 100644
> --- a/drivers/clk/imx/clk-imx6ul.c
> +++ b/drivers/clk/imx/clk-imx6ul.c
> @@ -37,14 +37,18 @@ static const char *periph_clk2_sels[] = { "pll3_usb_otg", "osc", "pll2_bypass_sr
>  static const char *periph2_clk2_sels[] = { "pll3_usb_otg", "osc", };
>  static const char *periph_sels[] = { "periph_pre", "periph_clk2", };
>  static const char *periph2_sels[] = { "periph2_pre", "periph2_clk2", };
> -static const char *usdhc_sels[] = { "pll2_pfd2_396m", "pll2_pfd0_352m", };
> -static const char *bch_sels[] = { "pll2_pfd2_396m", "pll2_pfd0_352m", };
> -static const char *gpmi_sels[] = { "pll2_pfd2_396m", "pll2_pfd0_352m", };
> +static const char * const usdhc_nand_sels[] = { "pll2_pfd2_396m", "pll2_pfd0_352m", };
>  static const char *eim_slow_sels[] =  { "axi", "pll3_usb_otg", "pll2_pfd2_396m", "pll3_pfd0_720m", };
> -static const char *spdif_sels[] = { "pll4_audio_div", "pll3_pfd2_508m", "pll5_video_div", "pll3_usb_otg", };
> +static const char * const spdif_esai_sels[] = {
> +	"pll4_audio_div", "pll3_pfd2_508m", "pll5_video_div",
> +	"pll3_usb_otg",
> +};
>  static const char *sai_sels[] = { "pll3_pfd2_508m", "pll5_video_div", "pll4_audio_div", };
>  static const char *lcdif_pre_sels[] = { "pll2_bus", "pll3_pfd3_454m", "pll5_video_div", "pll2_pfd0_352m", "pll2_pfd1_594m", "pll3_pfd1_540m", };
> -static const char *sim_pre_sels[] = { "pll2_bus", "pll3_usb_otg", "pll5_video_div", "pll2_pfd0_352m", "pll2_pfd2_396m", "pll3_pfd2_508m", };
> +static const char * const sim_epdc_pre_sels[] = {
> +	"pll2_bus", "pll3_usb_otg", "pll5_video_div",
> +	"pll2_pfd0_352m", "pll2_pfd2_396m", "pll3_pfd2_508m",
> +};
>  static const char *ldb_di0_sels[] = { "pll5_video_div", "pll2_pfd0_352m", "pll2_pfd2_396m", "pll2_pfd3_594m", "pll2_pfd1_594m", "pll3_pfd3_454m", };
>  static const char *ldb_di0_div_sels[] = { "ldb_di0_div_3_5", "ldb_di0_div_7", };
>  static const char *ldb_di1_div_sels[] = { "ldb_di1_div_3_5", "ldb_di1_div_7", };
> @@ -57,9 +61,7 @@ static const char *perclk_sels[] = { "ipg", "osc", };
>  static const char *lcdif_sels[] = { "lcdif_podf", "ipp_di0", "ipp_di1", "ldb_di0", "ldb_di1", };
>  static const char *csi_sels[] = { "osc", "pll2_pfd2_396m", "pll3_120m", "pll3_pfd1_540m", };
>  static const char *sim_sels[] = { "sim_podf", "ipp_di0", "ipp_di1", "ldb_di0", "ldb_di1", };
> -/* epdc_pre_sels, epdc_sels, esai_sels only exists on i.MX6ULL */
> -static const char *epdc_pre_sels[] = { "pll2_bus", "pll3_usb_otg", "pll5_video_div", "pll2_pfd0_352m", "pll2_pfd2_396m", "pll3_pfd2_508m", };
> -static const char *esai_sels[] = { "pll4_audio_div", "pll3_pfd2_508m", "pll5_video_div", "pll3_usb_otg", };
> +/* epdc_sels is only used on i.MX6ULL. */
>  static const char *epdc_sels[] = { "epdc_podf", "ipp_di0", "ipp_di1", "ldb_di0", "ldb_di1", };
>  static const char *cko1_sels[] = { "dummy", "dummy", "dummy", "dummy", "dummy", "axi", "enfc", "dummy", "dummy",
>  				   "dummy", "lcdif_pix", "ahb", "ipg", "ipg_per", "ckil", "pll4_audio_div", };
> @@ -257,10 +259,10 @@ static void __init imx6ul_clocks_init(struct device_node *ccm_node)
>  	hws[IMX6UL_CLK_PERIPH_CLK2_SEL]  = imx_clk_hw_mux("periph_clk2_sel",  base + 0x18, 12, 2, periph_clk2_sels, ARRAY_SIZE(periph_clk2_sels));
>  	hws[IMX6UL_CLK_PERIPH2_CLK2_SEL] = imx_clk_hw_mux("periph2_clk2_sel", base + 0x18, 20, 1, periph2_clk2_sels, ARRAY_SIZE(periph2_clk2_sels));
>  	hws[IMX6UL_CLK_EIM_SLOW_SEL]	  = imx_clk_hw_mux("eim_slow_sel", base + 0x1c, 29, 2, eim_slow_sels, ARRAY_SIZE(eim_slow_sels));
> -	hws[IMX6UL_CLK_GPMI_SEL]	  = imx_clk_hw_mux("gpmi_sel",     base + 0x1c, 19, 1, gpmi_sels, ARRAY_SIZE(gpmi_sels));
> -	hws[IMX6UL_CLK_BCH_SEL]	  = imx_clk_hw_mux("bch_sel",	base + 0x1c, 18, 1, bch_sels, ARRAY_SIZE(bch_sels));
> -	hws[IMX6UL_CLK_USDHC2_SEL]	  = imx_clk_hw_mux("usdhc2_sel",   base + 0x1c, 17, 1, usdhc_sels, ARRAY_SIZE(usdhc_sels));
> -	hws[IMX6UL_CLK_USDHC1_SEL]	  = imx_clk_hw_mux("usdhc1_sel",   base + 0x1c, 16, 1, usdhc_sels, ARRAY_SIZE(usdhc_sels));
> +	hws[IMX6UL_CLK_GPMI_SEL]	  = imx_clk_hw_mux("gpmi_sel",     base + 0x1c, 19, 1, usdhc_nand_sels, ARRAY_SIZE(usdhc_nand_sels));
> +	hws[IMX6UL_CLK_BCH_SEL]	  = imx_clk_hw_mux("bch_sel",	base + 0x1c, 18, 1, usdhc_nand_sels, ARRAY_SIZE(usdhc_nand_sels));
> +	hws[IMX6UL_CLK_USDHC2_SEL]	  = imx_clk_hw_mux("usdhc2_sel",   base + 0x1c, 17, 1, usdhc_nand_sels, ARRAY_SIZE(usdhc_nand_sels));
> +	hws[IMX6UL_CLK_USDHC1_SEL]	  = imx_clk_hw_mux("usdhc1_sel",   base + 0x1c, 16, 1, usdhc_nand_sels, ARRAY_SIZE(usdhc_nand_sels));
>  	hws[IMX6UL_CLK_SAI3_SEL]	  = imx_clk_hw_mux("sai3_sel",     base + 0x1c, 14, 2, sai_sels, ARRAY_SIZE(sai_sels));
>  	hws[IMX6UL_CLK_SAI2_SEL]         = imx_clk_hw_mux("sai2_sel",     base + 0x1c, 12, 2, sai_sels, ARRAY_SIZE(sai_sels));
>  	hws[IMX6UL_CLK_SAI1_SEL]	  = imx_clk_hw_mux("sai1_sel",     base + 0x1c, 10, 2, sai_sels, ARRAY_SIZE(sai_sels));
> @@ -268,16 +270,16 @@ static void __init imx6ul_clocks_init(struct device_node *ccm_node)
>  	hws[IMX6UL_CLK_PERCLK_SEL]	  = imx_clk_hw_mux("perclk_sel",	base + 0x1c, 6,  1, perclk_sels, ARRAY_SIZE(perclk_sels));
>  	hws[IMX6UL_CLK_CAN_SEL]	  = imx_clk_hw_mux("can_sel",	base + 0x20, 8,  2, can_sels, ARRAY_SIZE(can_sels));
>  	if (clk_on_imx6ull())
> -		hws[IMX6ULL_CLK_ESAI_SEL]	  = imx_clk_hw_mux("esai_sel",	base + 0x20, 19, 2, esai_sels, ARRAY_SIZE(esai_sels));
> +		hws[IMX6ULL_CLK_ESAI_SEL]	  = imx_clk_hw_mux("esai_sel",	base + 0x20, 19, 2, spdif_esai_sels, ARRAY_SIZE(spdif_esai_sels));
>  	hws[IMX6UL_CLK_UART_SEL]	  = imx_clk_hw_mux("uart_sel",	base + 0x24, 6,  1, uart_sels, ARRAY_SIZE(uart_sels));
>  	hws[IMX6UL_CLK_ENFC_SEL]	  = imx_clk_hw_mux("enfc_sel",	base + 0x2c, 15, 3, enfc_sels, ARRAY_SIZE(enfc_sels));
>  	hws[IMX6UL_CLK_LDB_DI0_SEL]	  = imx_clk_hw_mux("ldb_di0_sel",	base + 0x2c, 9,  3, ldb_di0_sels, ARRAY_SIZE(ldb_di0_sels));
> -	hws[IMX6UL_CLK_SPDIF_SEL]	  = imx_clk_hw_mux("spdif_sel",	base + 0x30, 20, 2, spdif_sels, ARRAY_SIZE(spdif_sels));
> +	hws[IMX6UL_CLK_SPDIF_SEL]	  = imx_clk_hw_mux("spdif_sel",	base + 0x30, 20, 2, spdif_esai_sels, ARRAY_SIZE(spdif_esai_sels));
>  	if (clk_on_imx6ul()) {
> -		hws[IMX6UL_CLK_SIM_PRE_SEL]	= imx_clk_hw_mux("sim_pre_sel",	base + 0x34, 15, 3, sim_pre_sels, ARRAY_SIZE(sim_pre_sels));
> +		hws[IMX6UL_CLK_SIM_PRE_SEL]	= imx_clk_hw_mux("sim_pre_sel",	base + 0x34, 15, 3, sim_epdc_pre_sels, ARRAY_SIZE(sim_epdc_pre_sels));
>  		hws[IMX6UL_CLK_SIM_SEL]		= imx_clk_hw_mux("sim_sel",	base + 0x34, 9, 3, sim_sels, ARRAY_SIZE(sim_sels));
>  	} else if (clk_on_imx6ull()) {
> -		hws[IMX6ULL_CLK_EPDC_PRE_SEL]	= imx_clk_hw_mux("epdc_pre_sel",	base + 0x34, 15, 3, epdc_pre_sels, ARRAY_SIZE(epdc_pre_sels));
> +		hws[IMX6ULL_CLK_EPDC_PRE_SEL]	= imx_clk_hw_mux("epdc_pre_sel",	base + 0x34, 15, 3, sim_epdc_pre_sels, ARRAY_SIZE(sim_epdc_pre_sels));
>  		hws[IMX6ULL_CLK_EPDC_SEL]	= imx_clk_hw_mux("epdc_sel",	base + 0x34, 9, 3, epdc_sels, ARRAY_SIZE(epdc_sels));
>  	}
>  	hws[IMX6UL_CLK_ECSPI_SEL]	  = imx_clk_hw_mux("ecspi_sel",	base + 0x38, 18, 1, ecspi_sels, ARRAY_SIZE(ecspi_sels));
>
> --
> 2.56.0
>
>
