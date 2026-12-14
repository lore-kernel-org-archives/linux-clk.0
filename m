Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261926;
	b=4xGR6mjtAJsDjSFwaKZWsurLAbW7iDsy+1XYp+D/SMH5N1wa4ODLqGpBYEXQ8TREYsx9
	 elGqn1YumCv9ZWcgvIhjldFqGB0qeXh6H6PuMi6w1DmOC06kV8a53B8P61ov3fV4j7pSc
	 EF6am7xs/zk/wixVftjzUTsSz34dTY2A4mrZvH0dz097rctbL13YCT8rssmHUvPNwJnV8
	 gyelWmdrWwDLiY+dLswO5I4XRJ0sUPEFatiofiLlY7LqP+3GIkGRHQIZaj7GSnFB5XB0M
	 hAoVxe0RaVKyYyfk0DzE07eCEFiW3zVMLDXZikdZTC0DHhjAd946hZBh+GbCgcgfxFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261926;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=nBNf+8DJLw1CiO+VAzgbpCevsGTva6h1oXl5c26U/l8=;
	b=GApHm4Sq97yqlpoM6Ifjfl8ijipc2SLP+0ZFN9UzxNo1XD9zdSu0XhFifaR97yc+W1GH
	 cEp/uQ+yWfJGlkeuTPIkMDoHRvlsh7gIFRyak42PEzHWy3WizUsg13fnU5JWNcQxpxhm7
	 3SwVNJJKI6ScRd2eCd2ZEP2P2M56aP70aBym5Q/F2RQBAHr6xoLn7YEcNclWlQB24lv5k
	 7ElL/+NwMKXf8N7W55NaQPyVoWJOfVcYEIXHVw0SlyJM/NKjZFZ2m/z0x9HGiM3PzIZPj
	 C/uZxWewEdltiGl+kV19TFajkm7dyzCNCvJKUvHBwKSztSSWDpN7yiq7Wc1KotG0T7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SwowMNNi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.23
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011023.outbound.protection.outlook.com [52.101.65.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D09606A327
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D09606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SwowMNNi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XkVGSfQ35L+MDk43uQNLIgB4ZrcF3FWjwbWfbR80X9iL3wrKeiBHLW2jJVSO5zw06NcOVEUrqAHUQc+UpfBjd66Xl8DKLJSnFBNWJ0xOYXHiJuMTejOBcZPcW7FUfdYiTMcnJnTthjaNvKx5F9n8MsoS7L46vafuALiE5UsXjaCjVjVgtFQPmk/CAWZlkyATAtNqorcv1+nTZhmJSkxvzavLULDEscl3q9pNxfkFTg3pYvXkzDAO14PdN/7cPdV0ukiVV6r0JlmRuMjJy5d3OWoLECMstSdCVWi3AmwYRhALVcOrgbLUufu/Bf75TNgfIja5O/SdYpT/NLIaMNwgSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nBNf+8DJLw1CiO+VAzgbpCevsGTva6h1oXl5c26U/l8=;
 b=gjdEgM5xh2N7GOEE2xUBeb7YZyey1ch0oADXCaFbWpgUym3OCKwblI9WON/23+CcJaE/o6T+8Ctf/TOStlUXnmaL2/VkQ0OTClnFdGmpT/92FpTu7K2prAoqdpMO98C6mBOsAmIHAMJitzoKHWo2bxh5bQRcyGVccv6/H/SekjSn4uAAfBMMRGns+MoZb1oTeqUWfGYJzSfBlNYnWdRPXPK+uwb+k8k0CATuLx2tuvbMQMaINttKvRsq22ZdC+lOMGV5X4BDB8RzyxtIokfc4klUxTe5h6IbYHIgDlxi5jVq4eFI1TatOkWjSzQbO6A76E6i6xjno0xs/tcmw+0Y3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nBNf+8DJLw1CiO+VAzgbpCevsGTva6h1oXl5c26U/l8=;
 b=SwowMNNiKg7u9mrRx8CXdRSE1Zuzaq/CC74wm4zPEiZ+CnJVWKNMz/YRKvpzeKEmShnYWnpuZn011ZxYzg0DO5mNaGUTXLzNJeqb4LZ15TidkzRqKZ9LjM13eusbIvcg1UmtO4qVo3gwTTD3dyXnnN3Ow2n4k/07td2pT1YtDbe8dzIfIoCkxiplwFPG5kZwB8+WwrJ+SPJFatpGTEkWEwPMnHC1UjBUl6WLWX4E8UyMb6qaPlA3P1HQvj0oCS8z1cQb0MXYv8lma1IZXhjOvmNNrsPanEO1qUDZXuXtqxOMZ5kdLRo0m4nQOYRwIwEBjj6tInCxkhnq0bn7aUql3Q==
Received: from DB9PR04MB9499.eurprd04.prod.outlook.com (2603:10a6:10:362::10)
 by GV2PR04MB11239.eurprd04.prod.outlook.com (2603:10a6:150:27a::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:25:19 +0000
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;dkim=none
 (message not signed) header.d=none;dmarc=none action=none
 header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9499.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:24:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:24:50 +0000
Date: Mon, 14 Dec 2026 09:24:42 -0600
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
Message-ID: <ayAKOqcy91KAY5Vj@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-1-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-1-847cca65b083@nxp.com>
X-ClientProxiedBy: CPCP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::14)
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
X-MS-TrafficTypeDiagnostic:
	MI3PR04MB12438:EE_|DB9PR04MB9499:EE_|GV2PR04MB11239:EE_
X-MS-PublicTrafficType: Email
client-request-id: a70b4d67-8428-4ebc-bc21-7669d2f4270f
request-id: 04e79c5f-7b69-4a92-edce-08df59f664d1
X-MS-Office365-Filtering-Correlation-Id: 04e79c5f-7b69-4a92-edce-08df59f664d1
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	04e79c5f-7b69-4a92-edce-08df59f664d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|35042699022|19092799006|23010399003|366016|14060799003|1800799024|11063799006|4143699003|261009223027099003|261009223327099003|261009221227099003|261009221727099003|261009220027099003|18002099003|22082099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	igfnFTwSJ11BhV+hFgCl986e///LAehiReH0ysQFDb6NmnHmexryZy9/9TGfii41Ty7HI7SM4HHCfXFSovUuUdWrJrZFT9iHrAGQ/XAF7dJMF9jfEZaneV+tA86DMYXpK/7uh0r9NYHEB3oSsqbPFpeASNvLPCDl2XzFdKTLHZaZnx8ttYd2FRAOCfNylF01suTgMHfLsayxVPru1rx1SBYO+Q7nBOjIBhuU6pHIfqzmbtyF3QWZN29uKQdrWJWrsrbDOJSuVJg/5fCxMnuZBN5m8WszjXS0oO/oYsVs1HOx2ZKSRPhuMoOvvO2sjSwAcJbNWWW0wOsE5vdPetMnOYz+FCZnC+DjUL+ajscn6fdHuHzeHkyPGFJ7Tn+RJWm1Wu46Z5ZxvGAvublmwBhbaKy5GqFSqQlKlpxTL+SpLsbx8ASTTMYhSWGVGg6fhJxAhBUxKKZ01dEVyQpgF/VpDmeJbw/K3p9aar6V7Oafap507qBRDp5QW3UCzAMa2qoYSww28bzGYVKPZR5O61RmRJCHsrsHM/sESHlotQBea2CFNfqLS5wOABMqa6AbyZk0eHnqlybeJojjjgWL+Y6WORdA3f2jlHrrgB1Mi/ceMz3CNXsTyQQL4xJ2odqMevlB7w4ku2yGueyc0Ov1WtkhxXgdsEDeG8X+akzI6+e8RZk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB9PR04MB9499.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(35042699022)(19092799006)(23010399003)(366016)(14060799003)(1800799024)(11063799006)(4143699003)(261009223027099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009220027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bnTAjqQNXiW/yoonmNfZq68mM+oOgKLbbEQTfRH7/BCHGnngZT/k+bEFTa9f?=
 =?us-ascii?Q?tY0KS2/2Gmxsw6d7cOVXmgTFbDZ2lGV4jF0EhrSogz5XGvHiMAOHWdqnllsM?=
 =?us-ascii?Q?wg/q6mOQguGAMGvUnqr2p7Tz7gl9wNseRXuO1oIa9yKyQeEvBDZAgyLR0of4?=
 =?us-ascii?Q?TV/B2mn7U4hvrVBuTe9BCA/v1fbXNjxMax+ezA8Zxhy6v4K8Du7yjnb50LlK?=
 =?us-ascii?Q?a1iuRORVzZELOqKc9rXKOFjabExEaGBRzSGLIdb5xOuNLvlK1h72W+O017ze?=
 =?us-ascii?Q?dMfZ8c2CmZW+NXTJsHpCyO+eAWkcnyKNgWlBWqPQwtmj7vlX/YA8LdrchEWT?=
 =?us-ascii?Q?iN3N3Qtcdl9S5nLNnCWWADeGKisukIUbXe64geQlfYjf2JItQeDfoUS/T0dI?=
 =?us-ascii?Q?js0+JlnaynkopyzMqMMhke1YT/To9sR+kWgUbD6yFu6LPpjwGiSuMB4gUn+q?=
 =?us-ascii?Q?+JLRENxooM/2oWgX/rihwJR9yz5AijlfQjs/ZIrr6kqMTGtKJb2sSSQnQiQo?=
 =?us-ascii?Q?eFT2i/qO2AWT4ZY9HcXL5lmO9BT+VfmgNhlVmzg+sTqiUcSX9dJOHuRX0nmt?=
 =?us-ascii?Q?1tRoVwDvIdW21De3zhnjGy/5rtAFs1A64Zrao7EOyI44sX9cRz6xne9x5i/I?=
 =?us-ascii?Q?8a8o2EWDyA+sao6qAfH6T8drHhnZcPKNzmV7xbgyihM/VpBr+yt48W1VGhSe?=
 =?us-ascii?Q?OJOB/e6oT3dpma9DOeDX5DAkMvRG4QMMwfuqlYRV+WoI45MXLIcnDDEMsUnF?=
 =?us-ascii?Q?fRrp5Hbk76ISyx6pK0cLhuNC3UvPWR4Uq2vjicv+h3eMko+YgZqPfKMu3fHC?=
 =?us-ascii?Q?m/ImJJqvdCG5ivFyKUsCUKji/sPtdqOOxAGo/0NtJhes1fNGYHYolUJUj3BX?=
 =?us-ascii?Q?bUXOKeHK+6p1+XHNTnRnclUuEVIcCixBXm/iraOW4rvgmzPdFmmNyeriGlFh?=
 =?us-ascii?Q?tBJ2ihGGx6qlKCyCz5QYAUXEX7pmBLK48qaU7swwhfdK8fQNErVsCWVE0J2q?=
 =?us-ascii?Q?vmHKlr5pI4kxmp+DgthFh28Qg4EQm6Ei7gV02gRGrfjFnA5HnmdJfUWfhfyR?=
 =?us-ascii?Q?IxepffW+vhWLPAJMgffRh+cqYi9rcfU9VDngkr2bF3ocqCrZfwvtOsqHpu5k?=
 =?us-ascii?Q?DLD6W7hOfb9vj19QEXJf5lQgb08Pzigw83Xsbl1XHLF+jGAJjbmwsvLHkCaJ?=
 =?us-ascii?Q?ft95TF7Mwv4tH6bKDRZxnf7s8hp6n+F+nSLqbX59rK/PqwhGeMjDod7+sIV7?=
 =?us-ascii?Q?Yy0idMAnRFqQlTfOva6v0fBl7KtjquoLwCz7pgk/IV0e4VuxWgXVLpqho9nK?=
 =?us-ascii?Q?yZ87lkx/mifEtLMTpf+P1HHDdke4DbF3WcWjlzXIRAxgdJNWfrVeiGcHshBm?=
 =?us-ascii?Q?Joq8blryzyUtaS34159nZ6uTF/xmE16QiwtL+dzL+GuwqwnIFPm/WGQFsdjk?=
 =?us-ascii?Q?E4VPxGa0D2bqZZOPq3S/FJTx1om9wltRG1RAuikG2ukoXUOtihG/i8RD6sKF?=
 =?us-ascii?Q?2qd4wYJ5RsxrJlRagvJ0+tOJdpWdkSZ3RobS1fvfbrHa9r52hdl3aU1oqf93?=
 =?us-ascii?Q?S50pRoNMCb/Hpm08g9G7Hyqy7VP91hSV+/mVHWsIv//MYd3HqK5ORkLirXwc?=
 =?us-ascii?Q?rDbVDQLLqVZ9sqm8mwTzAGu5CtSmi6IB2C64fIf1NWb0DYfZj+4Y9UeDjc0h?=
 =?us-ascii?Q?VIv8t83CdP30hX1hZeOuLe0N0DV+RSvbhe4PeNJyh5GFfTbdKCD8iEfTusPP?=
 =?us-ascii?Q?8MTQDU8MFG66jhGgLkwPLkxvk8QNKA+fHQhEEZoBEO12z8fvF7SZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04e79c5f-7b69-4a92-edce-08df59f664d1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:24:50.0643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CdQyFO6JEhjSj/aZY4m7q9Bg3n9LLSb7nl5FKnR13QTYu/170iwO3/Qdh3geKzkbi4OOsKiw7jyh1ng/aYCiClyVpyUH80VAbpPQMnhn0L7u5WA0J/YC2BWh+dHihHHp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11239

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
