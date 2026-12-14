Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262496;
	b=p+xCn9q9wrcTuLT42Bebr9iN6jhw+xTzw9vSaOvDpEx7IMKbZNMIFhsVoEe/iGDHNkFV
	 nUiw2WLKqbjYqPfyjgzNx9b4Q1QZFWpoGLWN2Ht1/3SbI9o/hLd/0HyGhDW81bbwfcrqN
	 O6FBw/0evcXK3Q5BFmIZgEXNkB2WJyGtw4lLRIB8Om1GQ3GfFY5kRPP7mBOsSYBxQCInM
	 ytmkd4cVclTRCXG1DuUt79o/b9i7E2zZ68cssyE3+rgpM+/pczdN49n7zfGlU6Z7SufL0
	 LIyMDH4hNp49zMYPeij7CajqwjMOttpYn9TbpPsYs7uFBm44ioi8uetv71vkDX/eURg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262496;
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
	bh=dc6gMCB+nhU98UbtpxJ+DBnoZwoogLj/6xFsoqSVX2w=;
	b=GPfNUvvnkZjLLPRXw9WNhTZT9Fnwd5Kr+ANhGyoFD0fTQD+S3dsHlw7xbG9rcVN2xYzY
	 SKXp7BXjdhM4s1jreXJG7bzV965RDeuRDyfA6i2pkZhyta/srMojzhcDAnsFiElbx/rn0
	 EJ9HsAfI371I18nHBHtroXQtX4XjbsNb8bvEoKuKQePJszNwmCKhl9IbjMqtFdeHRAtr5
	 RZYSACAhxN9j2Vol0WmVb83CYSDVNGJqe0L9BACmmefbENCxNMKRhcUN6zuaM8Ec2dDbW
	 baVexYIvS4vC5Y1c4hQNkmj9LRHRyiR95ZL1kgw5O0G2/a8PNOhMNoaX0q81N2AviPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NozLupOf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.43
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010043.outbound.protection.outlook.com [52.101.84.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED198606A330
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED198606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NozLupOf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O0i3acMNeC7PZDeRm7JLlDlKEfFs5f/63Pk+OET7F7dNFVwVTl3WWcEjvZTwQtezzcelN4eULa7a7hlTohVQYxAcNhPro84P9Tn6zFyIpxopBw0Cjdtn2h+0Px097fQN/3asoTZRJAz4CZCZxFBTnblXyKYbKQUu9jsxmSlsxEdrL4CkTVVxFksm1HCO3tQqAsS3CCZCmPoyRar4mm1ioHZH1OEY1RyJrLTyJVbJX5jHOwXqFHVYAGhDmjt7r4RsZ+GZCYakpp5pWH0istx/AF1jQ/kpQuxSI76G82tyP179SZxE3OIe8YlrsYMQzWDi8j8GUlvlTIR9SEpycVdLmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dc6gMCB+nhU98UbtpxJ+DBnoZwoogLj/6xFsoqSVX2w=;
 b=RAnXLGJbhBmk9o7CZb9Ge9VHKhLvdBGcV7cTnDmgQXWV7T9TutzJamBzgMRlIW6jzKN6xmBtZhCCDg9Px9/GlO6XCc39yCVcKppJV1TYRZlu3tJRqEtCnNJk95tW0MyxID6MWl8dwdft03Ftqxd0EsvfQWjh4XKRqbbCpVva+fnK5rHt3veLGFcJAJAF2hGH7XMz5/iAmWn4ZucqNULAvs+nfANHsGxzrl9F1tjYdMCOieDJlj70uoOwtQUON2wFchMmLGzgHH1Xo/q+g1qP5ooEDoHbaR6o3tqEl9m7GivQ6cPm+rNzl1YtWxkB2Pt3MXT2/JO5QRTRNDQAkv426w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dc6gMCB+nhU98UbtpxJ+DBnoZwoogLj/6xFsoqSVX2w=;
 b=NozLupOf7ME3/PMhUFYUI5kFmnTUlHZcFWglGxphLC6weucU7qqu12YA5kaVtPLWrZ1d/s6LocWyPpAY2SC1MgghtPC++yUX1dqzg9wtSjCx7SyCiPKvbUPQ5y8kJ7GpFw0Eb7ym8+t+L7xM4jAY6d/SJ3g87xhxnCYvx4WNv3n5IqcHKY6GILTQ4/5VAukHK7LlBS09cT1FcEaxC1sMX15QqTBVKhPfKcc8zSSmbUSbpRWNvYpzDumNqI8A7QUu/KREAqi8psvq2PHhTBOtRK6q1vudnj9IL8iOecFgzpWp4+WJ/4xYkqc7JZEO86lSvjpmY2mNPtqMBEN/7rEQsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9721.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:34:52 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:34:52 +0000
Date: Mon, 14 Dec 2026 09:34:44 -0600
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
Subject: Re: [PATCH 05/10] clk: imx: imx5: Share identical clock parent tables
Message-ID: <ayAMlAk-v0lBZf9x@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-5-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-5-847cca65b083@nxp.com>
X-ClientProxiedBy: CPH2EPF00000139.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::615) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9721:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4cc091b4-8064-4638-bb49-652041b299ee
request-id: 14a352a6-361f-47bd-1539-08df59f7cbb1
X-MS-Office365-Filtering-Correlation-Id: 14a352a6-361f-47bd-1539-08df59f7cbb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|19092799006|7416014|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|18002099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	JkH4DGZmMdfJ/RqQTBomtp8PodYEWNevkJ8UK+/gWyquI7P3scBZfwHu+enGe0YrLFlKV8YRbRuFdWoVs+AXtJbdcSNntD/cRhaEXPmOocf2/oaQenjpZd54KGOthZ7ewrcIktMDXygT8Eur/6O1X+YXU4BZS2oxTcWuDITNONsFMLT9a1bLCM8403NWKWd43z04ykovC7xPVAsY93778NiNKWXxdnauiI/SCAWhUaH5xquvs4ypm7XBMoiT2zLDZCALQCxe1eoMyMsyd6AHa37JG4eQO3/IJPvMNlfZR3y9WtbrljZL5qPpqr4FW2ZF50i9lDBibwDb8zPywmA040dY0NvyBGRMol9rcTifDP5nOmvXwnPKVgRLhk27PfUkOGAXFeH+VE8frE7Pa8y+FxLq8O4VqqDuyrB4PncrJcmqMsZxQoFDAHPQP9X7QqkdBN7fHDaSzlQQ5gnxm+7U9/Lv4yWp9gJJibzozE3j+NCkf4Ey2qjyBMjIGIf7JbKop8pcU2eyeA1bEbktH8QSEiQxKWZoDrYRuMwX+nJBLxrVAhzc564YncyeHz9Cpfal+xTtW39fv9Zi4x6H7gRXpqBvtDGMvq0oh2ZzxtdYXMqSteuZ73z77CrVHhwW/ortX9RJpbxWlhYS1DV+GUxDfdAckEBMRh4eRxjytmGHKeA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:et;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(19092799006)(7416014)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(18002099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?q2af80NOQiK3LOh6vFLWthYf6mXmYsTHTQxF2z0V8C5Bs1MTnHqiLQcc1H/U?=
 =?us-ascii?Q?lB7/v9DE+172fMRGY5THpTcmD/ZylpkaH5LHnOYs9HrspEsuQf4fMbq3YMfi?=
 =?us-ascii?Q?GqWbDXiVmBbfiGC9ySJQmsH3a3gPUKGYoBVQSZRv0pVcOyBluLNWCMa3YK/W?=
 =?us-ascii?Q?jcSFvhlNP3OynEQBaI3PTgucMU7IKdH5tWvb7oHhkpe/ZqmNi0QieO8xPStm?=
 =?us-ascii?Q?4VrCwMRt2Msn0MG6JqWBYYZZX6MIswZEid6UEksdziKkvq7PlKoQEyLergZx?=
 =?us-ascii?Q?YpYLq/1kxBviAmpGG+NKAesuZVCWm2cl5CdPnkVkX5go2MbCa/XPmrYIBmgS?=
 =?us-ascii?Q?Awx2iaLbzVW7IK2GsAlq8x9EZDeJ+2DrQKP4F5GdVTncW+VZBZshIKcPJlqx?=
 =?us-ascii?Q?HzJHgOAzpv3NCn/NBtNShkyAcMWH0rNr6JLyN/0PYypf4pOWAJ3GXgP79eNh?=
 =?us-ascii?Q?8yRQAxQTgR/WKBnq7N11adv8qRUtQXyVQeQB7M2gYcZ1BgMGFhHEjFYG/EVe?=
 =?us-ascii?Q?8+1ZIRuF8vmU1muVyvv4A0Hv+xpwjJ8xWfC/RhDDSsKctmFkr5yLygYZy6aQ?=
 =?us-ascii?Q?CV8muClCSFIZ4XmUyZLiHwq/s2NBTD/c01L96kUsqFuaNspiBDiCo2J0IlHL?=
 =?us-ascii?Q?X2HGmbwTP+OD3kyREF4kmsbHFQ0NspLnnEFt7le22PneugmXTls7ZP/z+TxU?=
 =?us-ascii?Q?oJMu9FAkESGZS7mU6YIMl6D4qytX0XpOaawceU93+JvEvNnrf1ghqc0ZxxTb?=
 =?us-ascii?Q?5TcVDKh080qG/jUno9493NYB4yWWbi5E6l2NEWKYJA78V4FDY4nZL+kaQMTQ?=
 =?us-ascii?Q?cUqVYd5IxEpQlIpTqwoyRazOIKahi1Hof0jHoC08YEy+sRvotTn+K7w2RVsp?=
 =?us-ascii?Q?S5AJioZiVXqcz8PM7cWOwzcG7Hl3bn52VAmRXT6j0rYNkW1zqdH3KQtA9WPZ?=
 =?us-ascii?Q?m0T5yaqmfiNSi6xo6E/I2IIAlKuYrcWikg9BJkM4ID/oQkJDcIqOdQEGQRDM?=
 =?us-ascii?Q?3zn7EfP7rtG1Ao+TGtKDrsmQFJgJfNKE3uJ1oAvhHHkNgg6b8EIuiT1FkZ3d?=
 =?us-ascii?Q?lzb8C5l8OGARnZjHXwVpcgcejRzVUTMw2+SWB29lR/0CKelW1VpvYrJvtWus?=
 =?us-ascii?Q?lm0yDEVgxWenGF9/cm/5hSnkZUZtJ7ndYLS6+cknEeVaAGVr8zCfkioMRhOd?=
 =?us-ascii?Q?f8eBr4xzINE8ziHqNcBKzR01AEu7CcN8baWIW/xItdqpTv4LsfI7xJtKhtej?=
 =?us-ascii?Q?qiEgAnY76phb4OWctSjw55OgK9dIEudor+v3V2GMho2I675CAoDJlkN10CTP?=
 =?us-ascii?Q?otoUQt9pcGxaozt0HYsby5ii0v3aSSAzll75kNJF5LVPVQGr7jhC02nMZb9T?=
 =?us-ascii?Q?wKtcr1VybUnb9DERHkBBs8LMbNRkzbnFs52sbgF17dMeTLP9hqh7YWfYHdqu?=
 =?us-ascii?Q?0Xr1VH5/yOo2m49IzMQoEFXGJF9wK10BTQXQhI0bi7ZZ5iwQRTUL66Env6Ag?=
 =?us-ascii?Q?5B0fnRPqE3l2bJQ0ZtAkRD98mmOfX8Ghz2iUMyiXaDzJO55oSR2mbF7d33Oe?=
 =?us-ascii?Q?BQjbLcQl9knWbPPXPyoOChH0kJwMS1U+FcoKcXLYjr+Z08vsus4qS76nYHz5?=
 =?us-ascii?Q?yVuLVSejDsMNPAwMCeYBuK2xjbxrCOm6/aUqjCPL1zlEwoj3NVhQ1V94MK9P?=
 =?us-ascii?Q?lydV9FSM3wiB3jSWsPvRdi/QKN8Ivoj35rvbG7DJSoyFJrY9cC/rglIT+/CC?=
 =?us-ascii?Q?AfpK6riu9czMX2RpIUX01CRI6ASg/e3/d41w/tSn91YtP4ekW2O8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14a352a6-361f-47bd-1539-08df59f7cbb1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:34:52.1291
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IR+wT5smgXla+zvLak9rDj54pw784MSUEpUdrMUKpiJV+ehdqbqTqiGFy9vjsHJX+XjWck1IxDPs33exiHLuqMOZE1+FtD6RVvLQKYm6125rUlQsR68Ta1RlHC4JUK3J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9721

On Mon, Dec 14, 2026 at 09:41:23PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Preserve mux indices and clock registration arguments while
> removing 5 redundant tables (64 bytes on 32-bit ARM).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx5.c | 35 +++++++++++++++--------------------
>  1 file changed, 15 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
> index 9c5f489b3975..c7bd0405f5dc 100644
> --- a/drivers/clk/imx/clk-imx5.c
> +++ b/drivers/clk/imx/clk-imx5.c
> @@ -71,8 +71,7 @@ static const char *periph_apm_sel[] = { "pll1_sw", "pll3_sw", "lp_apm", };
>  static const char *main_bus_sel[] = { "pll2_sw", "periph_apm", };
>  static const char *per_lp_apm_sel[] = { "main_bus", "lp_apm", };
>  static const char *per_root_sel[] = { "per_podf", "ipg", };
> -static const char *esdhc_c_sel[] = { "esdhc_a_podf", "esdhc_b_podf", };
> -static const char *esdhc_d_sel[] = { "esdhc_a_podf", "esdhc_b_podf", };
> +static const char * const esdhc_cd_sel[] = { "esdhc_a_podf", "esdhc_b_podf", };
>  static const char *ssi_apm_sels[] = { "ckih1", "lp_amp", "ckih2", };
>  static const char *ssi_clk_sels[] = { "pll1_sw", "pll2_sw", "pll3_sw", "ssi_apm", };
>  static const char *ssi3_clk_sels[] = { "ssi1_root_gate", "ssi2_root_gate", };
> @@ -82,17 +81,13 @@ static const char *emi_slow_sel[] = { "main_bus", "ahb", };
>  static const char *usb_phy_sel_str[] = { "osc", "usb_phy_podf", };
>  static const char *mx51_ipu_di0_sel[] = { "di_pred", "osc", "ckih1", "tve_di", };
>  static const char *mx53_ipu_di0_sel[] = { "di_pred", "osc", "ckih1", "di_pll4_podf", "dummy", "ldb_di0_gate", };
> -static const char *mx53_ldb_di0_sel[] = { "pll3_sw", "pll4_sw", };
> +static const char * const mx53_ldb_di_sel[] = { "pll3_sw", "pll4_sw", };
>  static const char *mx51_ipu_di1_sel[] = { "di_pred", "osc", "ckih1", "tve_di", "ipp_di1", };
>  static const char *mx53_ipu_di1_sel[] = { "di_pred", "osc", "ckih1", "tve_di", "ipp_di1", "ldb_di1_gate", };
> -static const char *mx53_ldb_di1_sel[] = { "pll3_sw", "pll4_sw", };
>  static const char *mx51_tve_ext_sel[] = { "osc", "ckih1", };
>  static const char *mx53_tve_ext_sel[] = { "pll4_sw", "ckih1", };
>  static const char *mx51_tve_sel[] = { "tve_pred", "tve_ext_sel", };
> -static const char *ipu_sel[] = { "axi_a", "axi_b", "emi_slow_gate", "ahb", };
> -static const char *gpu3d_sel[] = { "axi_a", "axi_b", "emi_slow_gate", "ahb" };
> -static const char *gpu2d_sel[] = { "axi_a", "axi_b", "emi_slow_gate", "ahb" };
> -static const char *vpu_sel[] = { "axi_a", "axi_b", "emi_slow_gate", "ahb", };
> +static const char * const ipu_gpu_vpu_sels[] = { "axi_a", "axi_b", "emi_slow_gate", "ahb", };
>  static const char *mx53_can_sel[] = { "ipg", "ckih1", "ckih2", "lp_apm", };
>  static const char *mx53_cko1_sel[] = {
>  	"cpu_podf", "pll1_sw", "pll2_sw", "pll3_sw",
> @@ -217,17 +212,17 @@ static void __init mx5_clocks_common_init(void __iomem *ccm_base)
>  	clk[IMX5_CLK_SDMA_GATE]		= imx_clk_gate2("sdma_gate", "ipg", MXC_CCM_CCGR4, 30);
>  	clk[IMX5_CLK_EMI_FAST_GATE]	= imx_clk_gate2_flags("emi_fast_gate", "dummy", MXC_CCM_CCGR5, 14, CLK_IS_CRITICAL);
>  	clk[IMX5_CLK_EMI_SLOW_GATE]	= imx_clk_gate2_flags("emi_slow_gate", "emi_slow_podf", MXC_CCM_CCGR5, 16, CLK_IS_CRITICAL);
> -	clk[IMX5_CLK_IPU_SEL]		= imx_clk_mux("ipu_sel", MXC_CCM_CBCMR, 6, 2, ipu_sel, ARRAY_SIZE(ipu_sel));
> +	clk[IMX5_CLK_IPU_SEL]		= imx_clk_mux("ipu_sel", MXC_CCM_CBCMR, 6, 2, ipu_gpu_vpu_sels, ARRAY_SIZE(ipu_gpu_vpu_sels));
>  	clk[IMX5_CLK_IPU_GATE]		= imx_clk_gate2("ipu_gate", "ipu_sel", MXC_CCM_CCGR5, 10);
>  	clk[IMX5_CLK_NFC_GATE]		= imx_clk_gate2("nfc_gate", "nfc_podf", MXC_CCM_CCGR5, 20);
>  	clk[IMX5_CLK_IPU_DI0_GATE]	= imx_clk_gate2("ipu_di0_gate", "ipu_di0_sel", MXC_CCM_CCGR6, 10);
>  	clk[IMX5_CLK_IPU_DI1_GATE]	= imx_clk_gate2("ipu_di1_gate", "ipu_di1_sel", MXC_CCM_CCGR6, 12);
> -	clk[IMX5_CLK_GPU3D_SEL]		= imx_clk_mux("gpu3d_sel", MXC_CCM_CBCMR, 4, 2, gpu3d_sel, ARRAY_SIZE(gpu3d_sel));
> -	clk[IMX5_CLK_GPU2D_SEL]		= imx_clk_mux("gpu2d_sel", MXC_CCM_CBCMR, 16, 2, gpu2d_sel, ARRAY_SIZE(gpu2d_sel));
> +	clk[IMX5_CLK_GPU3D_SEL]		= imx_clk_mux("gpu3d_sel", MXC_CCM_CBCMR, 4, 2, ipu_gpu_vpu_sels, ARRAY_SIZE(ipu_gpu_vpu_sels));
> +	clk[IMX5_CLK_GPU2D_SEL]		= imx_clk_mux("gpu2d_sel", MXC_CCM_CBCMR, 16, 2, ipu_gpu_vpu_sels, ARRAY_SIZE(ipu_gpu_vpu_sels));
>  	clk[IMX5_CLK_GPU3D_GATE]	= imx_clk_gate2("gpu3d_gate", "gpu3d_sel", MXC_CCM_CCGR5, 2);
>  	clk[IMX5_CLK_GARB_GATE]		= imx_clk_gate2("garb_gate", "axi_a", MXC_CCM_CCGR5, 4);
>  	clk[IMX5_CLK_GPU2D_GATE]	= imx_clk_gate2("gpu2d_gate", "gpu2d_sel", MXC_CCM_CCGR6, 14);
> -	clk[IMX5_CLK_VPU_SEL]		= imx_clk_mux("vpu_sel", MXC_CCM_CBCMR, 14, 2, vpu_sel, ARRAY_SIZE(vpu_sel));
> +	clk[IMX5_CLK_VPU_SEL]		= imx_clk_mux("vpu_sel", MXC_CCM_CBCMR, 14, 2, ipu_gpu_vpu_sels, ARRAY_SIZE(ipu_gpu_vpu_sels));
>  	clk[IMX5_CLK_VPU_GATE]		= imx_clk_gate2("vpu_gate", "vpu_sel", MXC_CCM_CCGR5, 6);
>  	clk[IMX5_CLK_VPU_REFERENCE_GATE] = imx_clk_gate2("vpu_reference_gate", "osc", MXC_CCM_CCGR5, 8);
>  	clk[IMX5_CLK_GPC_DVFS]		= imx_clk_gate2_flags("gpc_dvfs", "dummy", MXC_CCM_CCGR5, 24, CLK_IS_CRITICAL);
> @@ -313,8 +308,8 @@ static void __init mx50_clocks_init(struct device_node *np)
>  						standard_pll_sel, ARRAY_SIZE(standard_pll_sel));
>  	clk[IMX5_CLK_ESDHC_B_SEL]	= imx_clk_mux("esdhc_b_sel", MXC_CCM_CSCMR1, 16, 2,
>  						standard_pll_sel, ARRAY_SIZE(standard_pll_sel));
> -	clk[IMX5_CLK_ESDHC_C_SEL]	= imx_clk_mux("esdhc_c_sel", MXC_CCM_CSCMR1, 20, 1, esdhc_c_sel, ARRAY_SIZE(esdhc_c_sel));
> -	clk[IMX5_CLK_ESDHC_D_SEL]	= imx_clk_mux("esdhc_d_sel", MXC_CCM_CSCMR1, 19, 1, esdhc_d_sel, ARRAY_SIZE(esdhc_d_sel));
> +	clk[IMX5_CLK_ESDHC_C_SEL]	= imx_clk_mux("esdhc_c_sel", MXC_CCM_CSCMR1, 20, 1, esdhc_cd_sel, ARRAY_SIZE(esdhc_cd_sel));
> +	clk[IMX5_CLK_ESDHC_D_SEL]	= imx_clk_mux("esdhc_d_sel", MXC_CCM_CSCMR1, 19, 1, esdhc_cd_sel, ARRAY_SIZE(esdhc_cd_sel));
>  	clk[IMX5_CLK_ESDHC1_PER_GATE]	= imx_clk_gate2("esdhc1_per_gate", "esdhc_a_podf", MXC_CCM_CCGR3, 2);
>  	clk[IMX5_CLK_ESDHC2_PER_GATE]	= imx_clk_gate2("esdhc2_per_gate", "esdhc_c_sel", MXC_CCM_CCGR3, 6);
>  	clk[IMX5_CLK_ESDHC3_PER_GATE]	= imx_clk_gate2("esdhc3_per_gate", "esdhc_b_podf", MXC_CCM_CCGR3, 10);
> @@ -405,8 +400,8 @@ static void __init mx51_clocks_init(struct device_node *np)
>  						standard_pll_sel, ARRAY_SIZE(standard_pll_sel));
>  	clk[IMX5_CLK_ESDHC_B_SEL]	= imx_clk_mux("esdhc_b_sel", MXC_CCM_CSCMR1, 16, 2,
>  						standard_pll_sel, ARRAY_SIZE(standard_pll_sel));
> -	clk[IMX5_CLK_ESDHC_C_SEL]	= imx_clk_mux("esdhc_c_sel", MXC_CCM_CSCMR1, 19, 1, esdhc_c_sel, ARRAY_SIZE(esdhc_c_sel));
> -	clk[IMX5_CLK_ESDHC_D_SEL]	= imx_clk_mux("esdhc_d_sel", MXC_CCM_CSCMR1, 18, 1, esdhc_d_sel, ARRAY_SIZE(esdhc_d_sel));
> +	clk[IMX5_CLK_ESDHC_C_SEL]	= imx_clk_mux("esdhc_c_sel", MXC_CCM_CSCMR1, 19, 1, esdhc_cd_sel, ARRAY_SIZE(esdhc_cd_sel));
> +	clk[IMX5_CLK_ESDHC_D_SEL]	= imx_clk_mux("esdhc_d_sel", MXC_CCM_CSCMR1, 18, 1, esdhc_cd_sel, ARRAY_SIZE(esdhc_cd_sel));
>  	clk[IMX5_CLK_ESDHC1_PER_GATE]	= imx_clk_gate2("esdhc1_per_gate", "esdhc_a_podf", MXC_CCM_CCGR3, 2);
>  	clk[IMX5_CLK_ESDHC2_PER_GATE]	= imx_clk_gate2("esdhc2_per_gate", "esdhc_b_podf", MXC_CCM_CCGR3, 6);
>  	clk[IMX5_CLK_ESDHC3_PER_GATE]	= imx_clk_gate2("esdhc3_per_gate", "esdhc_c_sel", MXC_CCM_CCGR3, 10);
> @@ -504,12 +499,12 @@ static void __init mx53_clocks_init(struct device_node *np)
>  	clk[IMX5_CLK_LDB_DI1_DIV_3_5]	= imx_clk_fixed_factor("ldb_di1_div_3_5", "ldb_di1_sel", 2, 7);
>  	clk[IMX5_CLK_LDB_DI1_DIV]	= imx_clk_divider_flags("ldb_di1_div", "ldb_di1_div_3_5", MXC_CCM_CSCMR2, 11, 1, 0);
>  	clk[IMX5_CLK_LDB_DI1_SEL]	= imx_clk_mux_flags("ldb_di1_sel", MXC_CCM_CSCMR2, 9, 1,
> -						mx53_ldb_di1_sel, ARRAY_SIZE(mx53_ldb_di1_sel), CLK_SET_RATE_PARENT);
> +						mx53_ldb_di_sel, ARRAY_SIZE(mx53_ldb_di_sel), CLK_SET_RATE_PARENT);
>  	clk[IMX5_CLK_DI_PLL4_PODF]	= imx_clk_divider("di_pll4_podf", "pll4_sw", MXC_CCM_CDCDR, 16, 3);
>  	clk[IMX5_CLK_LDB_DI0_DIV_3_5]	= imx_clk_fixed_factor("ldb_di0_div_3_5", "ldb_di0_sel", 2, 7);
>  	clk[IMX5_CLK_LDB_DI0_DIV]	= imx_clk_divider_flags("ldb_di0_div", "ldb_di0_div_3_5", MXC_CCM_CSCMR2, 10, 1, 0);
>  	clk[IMX5_CLK_LDB_DI0_SEL]	= imx_clk_mux_flags("ldb_di0_sel", MXC_CCM_CSCMR2, 8, 1,
> -						mx53_ldb_di0_sel, ARRAY_SIZE(mx53_ldb_di0_sel), CLK_SET_RATE_PARENT);
> +						mx53_ldb_di_sel, ARRAY_SIZE(mx53_ldb_di_sel), CLK_SET_RATE_PARENT);
>  	clk[IMX5_CLK_LDB_DI0_GATE]	= imx_clk_gate2("ldb_di0_gate", "ldb_di0_div", MXC_CCM_CCGR6, 28);
>  	clk[IMX5_CLK_LDB_DI1_GATE]	= imx_clk_gate2("ldb_di1_gate", "ldb_di1_div", MXC_CCM_CCGR6, 30);
>  	clk[IMX5_CLK_IPU_DI0_SEL]	= imx_clk_mux_flags("ipu_di0_sel", MXC_CCM_CSCMR2, 26, 3,
> @@ -524,8 +519,8 @@ static void __init mx53_clocks_init(struct device_node *np)
>  						standard_pll_sel, ARRAY_SIZE(standard_pll_sel));
>  	clk[IMX5_CLK_ESDHC_B_SEL]	= imx_clk_mux("esdhc_b_sel", MXC_CCM_CSCMR1, 16, 2,
>  						standard_pll_sel, ARRAY_SIZE(standard_pll_sel));
> -	clk[IMX5_CLK_ESDHC_C_SEL]	= imx_clk_mux("esdhc_c_sel", MXC_CCM_CSCMR1, 19, 1, esdhc_c_sel, ARRAY_SIZE(esdhc_c_sel));
> -	clk[IMX5_CLK_ESDHC_D_SEL]	= imx_clk_mux("esdhc_d_sel", MXC_CCM_CSCMR1, 18, 1, esdhc_d_sel, ARRAY_SIZE(esdhc_d_sel));
> +	clk[IMX5_CLK_ESDHC_C_SEL]	= imx_clk_mux("esdhc_c_sel", MXC_CCM_CSCMR1, 19, 1, esdhc_cd_sel, ARRAY_SIZE(esdhc_cd_sel));
> +	clk[IMX5_CLK_ESDHC_D_SEL]	= imx_clk_mux("esdhc_d_sel", MXC_CCM_CSCMR1, 18, 1, esdhc_cd_sel, ARRAY_SIZE(esdhc_cd_sel));
>  	clk[IMX5_CLK_ESDHC1_PER_GATE]	= imx_clk_gate2("esdhc1_per_gate", "esdhc_a_podf", MXC_CCM_CCGR3, 2);
>  	clk[IMX5_CLK_ESDHC2_PER_GATE]	= imx_clk_gate2("esdhc2_per_gate", "esdhc_c_sel", MXC_CCM_CCGR3, 6);
>  	clk[IMX5_CLK_ESDHC3_PER_GATE]	= imx_clk_gate2("esdhc3_per_gate", "esdhc_b_podf", MXC_CCM_CCGR3, 10);
>
> --
> 2.56.0
>
>
