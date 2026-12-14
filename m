Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263185;
	b=fWj0HIEh/i4GaTMrIjTkE79O5tnzwEGrriJ5svDezqkAD06y2TXVbyzR3zBKfmUK4afC
	 M+cZT/lxBNq+gPqcBg1z9BXhjwjJEFJbq9O82pMjgkoscBIW3O1RXn19KUl2uc76tvWtO
	 KB7wcQFEzPEcJ9zfrltjt2tb2oqSYJC6MBIG6Zq+TryQus56K6JPYpRwaI7Rc6P6g3Qtq
	 IZRv9WqHxi4j4ftRsY9sj5w5t+n8NuvUShCbLEM7eRw7+0TU9ZqFy4qGqEaGtCh+Us26i
	 /GcsZur1hRDmbHC4/u/nkIfapAGSbfN0JUCd+ilfRk4WbZLl4ziuMv+5AnwyucYBHLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263185;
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
	bh=uDAt7uLSZJSs98HwoN2dGu8TXHWWoW/4UF1BSYIebRc=;
	b=WRsCVw8XY3egfjO2uvz9rUYsnTxom9y6UsjTmCXoUEbvpDhnr1uG7b0l2iZtvfO18s29
	 oGQ6vdATWgaO+m4DPmd4XU1k9aKL391PRDe9+scuTUuFWX4VD+cF299USXH3iOntUfUhs
	 o55V3bjIrVG/yoBFFHR6fDyMPs9l6rfOfYZfKjaGdHqmt3DB8J3bPwyOXCBdTVqTnkQjl
	 B6PHHV2FgNdhyeac5BlTKFboOLX85qs5kDNyEJDbb6ts74nssuHrGZf0WnvBYzgGsY2nS
	 JpTbj3IpsdUQfuSBPvi7B+wEZ6RCjpwDa+j1xo3HrfLzeeBL3CAyOZTptdbQ/+tmhig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=x04Fjzpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.26
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013026.outbound.protection.outlook.com [52.101.83.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34BF606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=x04Fjzpa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RAQ2s4B6BQNNvOXCsKJmn3RnNLcevLITAGNZkViftbQA8gWi0uFsjMTHLL+KGtKVZCApJB5dU17uQegGBRUjWjW8aapkDXWCNe9YzNpXJ22fiMvHW2sbVvLBDUJbrnoKRtegTw6L4HCJ23GTlof4VNKlOpIh7jOMFhZ4nmqYVCTQ0c0bmm7MXvl8OmYGilkauMuGXAvopCZltaz2ErqZZsngZDx5omLLlTXMv+z3aGVma4yrtoMYND6qIyc5ZM9kKl1MPE6Ze3ThCGpRnuJ0XKcIlPibWuHe2anfWUj1rOBEyymt2tH0IzDrJEg5v/+NRRwHl6ZykQUN7uSWJb+ONw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uDAt7uLSZJSs98HwoN2dGu8TXHWWoW/4UF1BSYIebRc=;
 b=pQ+uxaYwl1iT4XW1ggrYLYlakQuOeDRUtWZGuWb87H/qziPYW/RzoSxe74okBtJB8bdaFTqfwF3Yvdfz8U55tp0HY5OS/7RCsY4Br077wFe219n0PeUz9pbSkoVL/116miTx3RWTfA9CV2x74xIByYKBDTMslwkw05kZo0+WvgzI0WC8Bntsw4f70iioPJ2v19hr/bbyRQvs40slWNMy2Kx4f0ooy9IvrZy/xFnaUw2Hvb1ealAk7LqSJzJ6KJAqOrzP2ktrAYIrayjpjyPVKpNzJQ6ye0m+AcU29vwdZrwDtE5O0lTPBdTXEQEbaFarZ3b29h8D012xKlufpjfU0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uDAt7uLSZJSs98HwoN2dGu8TXHWWoW/4UF1BSYIebRc=;
 b=x04Fjzpah+fUmIzaPKNjefXAkiqYX7MIatU3GU8jqwdV3ceb6wYfQwtsIm0ZtK8QRBoB5P7ZdG5rPJ+APD8ZgvYLe7uj+ts6+/RXbOLjE5BpjW6XJ/CCKMA7TNoKx47xSi5DoYD43vLqbtBZUm0yQ4bd5IQVTtc85UtHNRECO7lGqO5j8nEvsAuUGG6/5n+XQPyupT2k1qBH07F/twtt7DM3WWsY7RUNi4gRYsKuIRr4TFBLi5/dqPp2IoU7q3s3Oeh2Y1p2U3qa9r3mF2okOSll+gnsII9HTxr9fh5yZaObr/IfQwHR/yM59jLDuchxwBTvC32gOloEcnwex2vE7w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9283.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:46:20 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:46:20 +0000
Date: Mon, 14 Dec 2026 09:46:13 -0600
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
Subject: Re: [PATCH 09/10] clk: imx: imx7d: Share identical clock parent
 tables
Message-ID: <ayAPRV2TBcwsFNp3@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-9-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-9-847cca65b083@nxp.com>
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9283:EE_
X-MS-PublicTrafficType: Email
client-request-id: e7f84034-f0f5-4494-870e-4230b9e7752e
request-id: a971b484-fd21-478d-a09b-08df59f96607
X-MS-Office365-Filtering-Correlation-Id: a971b484-fd21-478d-a09b-08df59f96607
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+IZU1CLyqymhgvlknoz90hc3ZbLBcyyABrziXW+P+oOdt3EVkVUaSpRtazYDaQt71K3eIOkKF3yAfOyxNwObnuQf//SEUo5Mf2rxdeq7UQUY6gwlF751W6skWDfEAiU8+e5+1SMBFMRoNQnmH3qY1Q2UrX5FtQOfojvqA/my46jNBU3/oulB2FMlrKpNFdkuDXFWv1H51hIEKXprqhOeqC6ukiUta+fsouTGFn5TQ3PSaigTxKJNnWSb9Yb7I2uGgY0cri1FZQhEYypCVYbHQmAAqQ57UK4411GRfausP077Z33W+gnTZxDhZybE9gepcq3I21FPk/VN99Vl9bDQ8kEd+brj4kIeO9MOKAvkr85GSAWTIT1mcWaudIq9h4OfRvWZEuo0R+htSweZ2ljV/E6pWSR6SUN7f/MBXuXSEJY7r/3jjFvKudhX3SIaU6V60axjPsg+Z3EeLVz4omJ9o4Uqg7dgkQT+bpoL1Rcd6IuaNdUwKvu2Py5nQgYGcz0tctYEbPHMXe8XTGQXO/WMurDFkIEsn4oC0rEy1GlncnVXJz5vaJp1KvtwwG98xEdY1urrs3Q06B8zN/+Bs3GOeE7W5h+M0C8YxMen+w6gdBxzwtyPIqbvKkzqRxgq6GU9eisNUnU0hI3zrdWCiFvSv1IgAVeQiKt3F7+uE1JooAQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6Rs6x9tl2HmmJghwx2bbwDR3UcN/O3Ay/3ere8V92w/L0LaVZj9CB7yBYN2n?=
 =?us-ascii?Q?lpkek/HWR8As5OrIQQXRWZACuSbT4pXla1sCVs3nKA8/lXSJRb05xZrpi2Mb?=
 =?us-ascii?Q?ZA9IycDyPM1i4x76YLi60Pb9M6vLKZNiT8ugpQyLk7L892/iFdBcwdARM9v0?=
 =?us-ascii?Q?HvSY2KSXG5wzhpCeCOLJS7i/IB/0s9EBw3xIQfnnMqriv4CBEQvmae/jxjIY?=
 =?us-ascii?Q?qYOZNvEYmvEUW6SxE9LHPgE54VXES6mg9agssFMNaxY3JqPixsCFTIfqkE7M?=
 =?us-ascii?Q?4cJZAtm4e00BrP+QIioUfmqK2s0kp28eooRwTSqz2CC5KFWxm6OfOOzXmkYQ?=
 =?us-ascii?Q?w0WXcBC6nZNK5mmMrFamoo/OajJ0wI/IQTqMog3Opg9nMGUCp0dmLwQXZS6E?=
 =?us-ascii?Q?jjl6ryoCxXgmU1/HN5tWlhjOjM/AAVfv181JyPsYs+jAeXUbuE0upe4oU3/C?=
 =?us-ascii?Q?VkTIIIk5jr3ocGENV9awDyQ5F6x3bv/DPJpcIFkoveHjCoNk0ua97mlMv667?=
 =?us-ascii?Q?AsFgxSyB7cFvQKkz6t2sqXj77RMdDeIrYoXufnwCz4SzyNApnZ5wAqMoF8//?=
 =?us-ascii?Q?63BqcLjF/sNwjSlbd1gNHmRZa4qg1Ba0PXPjGRbVCVp8pZTnhv3b3hl/4PlL?=
 =?us-ascii?Q?1/aDZc3/9THaLNOTXKqA1HfpUBa8PkbZDjS6Npr7JIGkaLg7w0lDv3RbG/mv?=
 =?us-ascii?Q?1ucwyfIsvFghIqdBZXkn8kHukkFyOEWTkVzG7R5qrRHiXWlii7Uqc0AEjvTk?=
 =?us-ascii?Q?jsXNAb3pF6CSWUD0e4Zl828HALqwvZLKSipg0YWSCCmVLwTpdwZUTifel2Vc?=
 =?us-ascii?Q?/jm+zGAO/1InO8G2jR9hw+g3PZzFrNm21LWDKbC6vnsj+9vwkw2gGNpRoYJU?=
 =?us-ascii?Q?oml4Q2PgIvdTGYDMLS+AvDGPPx8EIP+SveqvKhswadBokcSOQXxFzg8huubK?=
 =?us-ascii?Q?gCEPKXnGtXtzxjxoWTzFdfS25QwCgr61hhR0LRz7hkPPBlKm6TLHIZhX0CEg?=
 =?us-ascii?Q?OBXg5flJyCh2YFc+s8r3LADfVgUxECMnQeANpNcsqg//gw/t1vRRXD+DEiw3?=
 =?us-ascii?Q?UdJtmaAIwt2SAl2L7ph0tjA8FZkY9ucnyBDRnd9ifbAiXmasHRqIunKrXQZb?=
 =?us-ascii?Q?xYqaXDe4K04551SyzO4txngWP6mUdCNHfz+RCqkSSZI4kUjAvnpaEa8A4AD+?=
 =?us-ascii?Q?vyFoq9JpRVZ+v9UdQi0KfoZa49qMZhoGjd1m/V7uy5ee4nPRvkR7JX5Y1x4Y?=
 =?us-ascii?Q?Fxur1Vf6ZTg4790NI9Wg5eSCG6OANZ8BIJ1A5F/XHbGERbOY57iyzmCfbgNG?=
 =?us-ascii?Q?w1lpWGGrCvppG1laZKjWG4bfitesJFgRXD4LYDEBipSXsRV0sgJSDw1JbN14?=
 =?us-ascii?Q?mGDWq01stOxfiPdAMcSsREy9fMZ4hQOMA9aysg/X0o/T7IZA2qFNqv1zyMB0?=
 =?us-ascii?Q?gE221O8FlULGqQ0cZ996UEchZLfGlNI4OH+RVUCLooX7CZuGt4KtSa42Elir?=
 =?us-ascii?Q?IC4k1aFytcNFjmw0O5NcgV23yTay4TmJFd5Nzs7l4lBnupaqciV1rrh4NKrN?=
 =?us-ascii?Q?iu7xXnarZdedsbQBF8gg0hRtb+QIJLzZQr+0k+JdN5TUJjcoV5RiTn0OOWDt?=
 =?us-ascii?Q?zgshfZKJJpVoe6WdhuXIQ8mc+qv1sKURk8UHJWea2Xgyohoj5slZOqdwIF9/?=
 =?us-ascii?Q?sa8uu7rn+x+gtV0dsW2FaS9lA6Ss4nnkXWUaLTvIohO37aKXsZv2B4e03mLT?=
 =?us-ascii?Q?Q4uykTYckb7sCSIT4N4s5ZvWpyiRxcWjIHZenetcz+PXkwIbWqvh?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a971b484-fd21-478d-a09b-08df59f96607
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:46:20.5972
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8AGe2XePSGIWsWPrnr3bE1qebgWUb63CKCu8t2ecmJDxZA4Z7/WJ5S+R/1kpOCGIUusWbkKhy1s9PlyCh8bLuhdqz7aZuEmvjC0l9ZfjneXIrkDeP7ZQD2E5uKcHpvYo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9283

On Mon, Dec 14, 2026 at 09:41:27PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Preserve mux indices and clock registration arguments while
> removing 20 redundant tables (640 bytes on 32-bit ARM).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx7d.c | 259 ++++++++++++++++----------------------------
>  1 file changed, 92 insertions(+), 167 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx7d.c b/drivers/clk/imx/clk-imx7d.c
> index ebf482bfca7a..7bccf13d76a1 100644
> --- a/drivers/clk/imx/clk-imx7d.c
> +++ b/drivers/clk/imx/clk-imx7d.c
> @@ -124,13 +124,11 @@ static const char *mipi_dphy_sel[] = { "osc", "pll_sys_main_120m_clk",
>  	"pll_dram_533m_clk", "pll_sys_pfd5_clk", "ref_1m_clk", "ext_clk_2",
>  	"pll_video_post_div", "ext_clk_3", };
>
> -static const char *sai1_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
> -	"pll_audio_post_div", "pll_dram_533m_clk", "pll_video_post_div",
> -	"pll_sys_pfd4_clk", "pll_enet_125m_clk", "ext_clk_2", };
> -
> -static const char *sai2_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
> -	"pll_audio_post_div", "pll_dram_533m_clk", "pll_video_post_div",
> -	"pll_sys_pfd4_clk", "pll_enet_125m_clk", "ext_clk_2", };
> +static const char * const sai1_2_sel[] = {
> +	"osc", "pll_sys_pfd2_135m_clk", "pll_audio_post_div",
> +	"pll_dram_533m_clk", "pll_video_post_div", "pll_sys_pfd4_clk",
> +	"pll_enet_125m_clk", "ext_clk_2",
> +};
>
>  static const char *sai3_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
>  	"pll_audio_post_div", "pll_dram_533m_clk", "pll_video_post_div",
> @@ -140,23 +138,17 @@ static const char *spdif_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
>  	"pll_audio_post_div", "pll_dram_533m_clk", "pll_video_post_div",
>  	"pll_sys_pfd4_clk", "pll_enet_125m_clk", "ext_3_clk", };
>
> -static const char *enet1_ref_sel[] = { "osc", "pll_enet_125m_clk",
> -	"pll_enet_50m_clk", "pll_enet_25m_clk",
> -	"pll_sys_main_120m_clk", "pll_audio_post_div", "pll_video_post_div",
> -	"ext_clk_4", };
> -
> -static const char *enet1_time_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_audio_post_div", "ext_clk_1", "ext_clk_2", "ext_clk_3",
> -	"ext_clk_4", "pll_video_post_div", };
> -
> -static const char *enet2_ref_sel[] = { "osc", "pll_enet_125m_clk",
> -	"pll_enet_50m_clk", "pll_enet_25m_clk",
> -	"pll_sys_main_120m_clk", "pll_audio_post_div", "pll_video_post_div",
> -	"ext_clk_4", };
> +static const char * const enet_ref_sel[] = {
> +	"osc", "pll_enet_125m_clk", "pll_enet_50m_clk",
> +	"pll_enet_25m_clk", "pll_sys_main_120m_clk", "pll_audio_post_div",
> +	"pll_video_post_div", "ext_clk_4",
> +};
>
> -static const char *enet2_time_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_audio_post_div", "ext_clk_1", "ext_clk_2", "ext_clk_3",
> -	"ext_clk_4", "pll_video_post_div", };
> +static const char * const enet_time_sel[] = {
> +	"osc", "pll_enet_100m_clk", "pll_audio_post_div",
> +	"ext_clk_1", "ext_clk_2", "ext_clk_3",
> +	"ext_clk_4", "pll_video_post_div",
> +};
>
>  static const char *enet_phy_ref_sel[] = { "osc", "pll_enet_25m_clk",
>  	"pll_enet_50m_clk", "pll_enet_125m_clk",
> @@ -177,17 +169,11 @@ static const char *qspi_sel[] = { "osc", "pll_sys_pfd4_clk",
>  	"pll_dram_533m_clk", "pll_enet_500m_clk", "pll_sys_pfd3_clk",
>  	"pll_sys_pfd2_270m_clk", "pll_sys_pfd6_clk", "pll_sys_pfd7_clk", };
>
> -static const char *usdhc1_sel[] = { "osc", "pll_sys_pfd0_392m_clk",
> -	"pll_dram_533m_clk", "pll_enet_500m_clk", "pll_sys_pfd4_clk",
> -	"pll_sys_pfd2_270m_clk", "pll_sys_pfd6_clk", "pll_sys_pfd7_clk", };
> -
> -static const char *usdhc2_sel[] = { "osc", "pll_sys_pfd0_392m_clk",
> -	"pll_dram_533m_clk", "pll_enet_500m_clk", "pll_sys_pfd4_clk",
> -	"pll_sys_pfd2_270m_clk", "pll_sys_pfd6_clk", "pll_sys_pfd7_clk", };
> -
> -static const char *usdhc3_sel[] = { "osc", "pll_sys_pfd0_392m_clk",
> -	"pll_dram_533m_clk", "pll_enet_500m_clk", "pll_sys_pfd4_clk",
> -	"pll_sys_pfd2_270m_clk", "pll_sys_pfd6_clk", "pll_sys_pfd7_clk", };
> +static const char * const usdhc_sel[] = {
> +	"osc", "pll_sys_pfd0_392m_clk", "pll_dram_533m_clk",
> +	"pll_enet_500m_clk", "pll_sys_pfd4_clk", "pll_sys_pfd2_270m_clk",
> +	"pll_sys_pfd6_clk", "pll_sys_pfd7_clk",
> +};
>
>  static const char *can1_sel[] = { "osc", "pll_sys_main_120m_clk",
>  	"pll_dram_533m_clk", "pll_sys_main_clk",
> @@ -199,104 +185,47 @@ static const char *can2_sel[] = { "osc", "pll_sys_main_120m_clk",
>  	"pll_enet_40m_clk", "pll_usb_main_clk", "ext_clk_1",
>  	"ext_clk_3", };
>
> -static const char *i2c1_sel[] = { "osc", "pll_sys_main_120m_clk",
> -	"pll_enet_50m_clk", "pll_dram_533m_clk",
> -	"pll_audio_post_div", "pll_video_post_div", "pll_usb_main_clk",
> -	"pll_sys_pfd2_135m_clk", };
> -
> -static const char *i2c2_sel[] = { "osc", "pll_sys_main_120m_clk",
> -	"pll_enet_50m_clk", "pll_dram_533m_clk",
> -	"pll_audio_post_div", "pll_video_post_div", "pll_usb_main_clk",
> -	"pll_sys_pfd2_135m_clk", };
> -
> -static const char *i2c3_sel[] = { "osc", "pll_sys_main_120m_clk",
> -	"pll_enet_50m_clk", "pll_dram_533m_clk",
> -	"pll_audio_post_div", "pll_video_post_div", "pll_usb_main_clk",
> -	"pll_sys_pfd2_135m_clk", };
> -
> -static const char *i2c4_sel[] = { "osc", "pll_sys_main_120m_clk",
> -	"pll_enet_50m_clk", "pll_dram_533m_clk",
> -	"pll_audio_post_div", "pll_video_post_div", "pll_usb_main_clk",
> -	"pll_sys_pfd2_135m_clk", };
> -
> -static const char *uart1_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_enet_100m_clk",
> -	"pll_sys_main_clk", "ext_clk_2", "ext_clk_4",
> -	"pll_usb_main_clk", };
> -
> -static const char *uart2_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_enet_100m_clk",
> -	"pll_sys_main_clk", "ext_clk_2", "ext_clk_3",
> -	"pll_usb_main_clk", };
> -
> -static const char *uart3_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_enet_100m_clk",
> -	"pll_sys_main_clk", "ext_clk_2", "ext_clk_4",
> -	"pll_usb_main_clk", };
> -
> -static const char *uart4_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_enet_100m_clk",
> -	"pll_sys_main_clk", "ext_clk_2", "ext_clk_3",
> -	"pll_usb_main_clk", };
> -
> -static const char *uart5_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_enet_100m_clk",
> -	"pll_sys_main_clk", "ext_clk_2", "ext_clk_4",
> -	"pll_usb_main_clk", };
> -
> -static const char *uart6_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_enet_100m_clk",
> -	"pll_sys_main_clk", "ext_clk_2", "ext_clk_3",
> -	"pll_usb_main_clk", };
> -
> -static const char *uart7_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_enet_100m_clk",
> -	"pll_sys_main_clk", "ext_clk_2", "ext_clk_4",
> -	"pll_usb_main_clk", };
> -
> -static const char *ecspi1_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_sys_main_120m_clk",
> -	"pll_sys_main_clk", "pll_sys_pfd4_clk", "pll_enet_250m_clk",
> -	"pll_usb_main_clk", };
> -
> -static const char *ecspi2_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_sys_main_120m_clk",
> -	"pll_sys_main_clk", "pll_sys_pfd4_clk", "pll_enet_250m_clk",
> -	"pll_usb_main_clk", };
> -
> -static const char *ecspi3_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_sys_main_120m_clk",
> -	"pll_sys_main_clk", "pll_sys_pfd4_clk", "pll_enet_250m_clk",
> -	"pll_usb_main_clk", };
> -
> -static const char *ecspi4_sel[] = { "osc", "pll_sys_main_240m_clk",
> -	"pll_enet_40m_clk", "pll_sys_main_120m_clk",
> -	"pll_sys_main_clk", "pll_sys_pfd4_clk", "pll_enet_250m_clk",
> -	"pll_usb_main_clk", };
> +static const char * const i2c_sel[] = {
> +	"osc", "pll_sys_main_120m_clk", "pll_enet_50m_clk",
> +	"pll_dram_533m_clk", "pll_audio_post_div", "pll_video_post_div",
> +	"pll_usb_main_clk", "pll_sys_pfd2_135m_clk",
> +};
>
> -static const char *pwm1_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_sys_main_120m_clk", "pll_enet_40m_clk", "pll_audio_post_div",
> -	"ext_clk_1", "ref_1m_clk", "pll_video_post_div", };
> +static const char * const uart_odd_sel[] = {
> +	"osc", "pll_sys_main_240m_clk", "pll_enet_40m_clk",
> +	"pll_enet_100m_clk", "pll_sys_main_clk", "ext_clk_2",
> +	"ext_clk_4", "pll_usb_main_clk",
> +};
>
> -static const char *pwm2_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_sys_main_120m_clk", "pll_enet_40m_clk", "pll_audio_post_div",
> -	"ext_clk_1", "ref_1m_clk", "pll_video_post_div", };
> +static const char * const uart_even_sel[] = {
> +	"osc", "pll_sys_main_240m_clk", "pll_enet_40m_clk",
> +	"pll_enet_100m_clk", "pll_sys_main_clk", "ext_clk_2",
> +	"ext_clk_3", "pll_usb_main_clk",
> +};
>
> -static const char *pwm3_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_sys_main_120m_clk", "pll_enet_40m_clk", "pll_audio_post_div",
> -	"ext_clk_2", "ref_1m_clk", "pll_video_post_div", };
> +static const char * const ecspi_sel[] = {
> +	"osc", "pll_sys_main_240m_clk", "pll_enet_40m_clk",
> +	"pll_sys_main_120m_clk", "pll_sys_main_clk", "pll_sys_pfd4_clk",
> +	"pll_enet_250m_clk", "pll_usb_main_clk",
> +};
>
> -static const char *pwm4_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_sys_main_120m_clk", "pll_enet_40m_clk", "pll_audio_post_div",
> -	"ext_clk_2", "ref_1m_clk", "pll_video_post_div", };
> +static const char * const pwm1_2_sel[] = {
> +	"osc", "pll_enet_100m_clk", "pll_sys_main_120m_clk",
> +	"pll_enet_40m_clk", "pll_audio_post_div", "ext_clk_1",
> +	"ref_1m_clk", "pll_video_post_div",
> +};
>
> -static const char *flextimer1_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_sys_main_120m_clk", "pll_enet_40m_clk", "pll_audio_post_div",
> -	"ext_clk_3", "ref_1m_clk", "pll_video_post_div", };
> +static const char * const pwm3_4_sel[] = {
> +	"osc", "pll_enet_100m_clk", "pll_sys_main_120m_clk",
> +	"pll_enet_40m_clk", "pll_audio_post_div", "ext_clk_2",
> +	"ref_1m_clk", "pll_video_post_div",
> +};
>
> -static const char *flextimer2_sel[] = { "osc", "pll_enet_100m_clk",
> -	"pll_sys_main_120m_clk", "pll_enet_40m_clk", "pll_audio_post_div",
> -	"ext_clk_3", "ref_1m_clk", "pll_video_post_div", };
> +static const char * const flextimer_sel[] = {
> +	"osc", "pll_enet_100m_clk", "pll_sys_main_120m_clk",
> +	"pll_enet_40m_clk", "pll_audio_post_div", "ext_clk_3",
> +	"ref_1m_clk", "pll_video_post_div",
> +};
>
>  static const char *sim1_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
>  	"pll_sys_main_120m_clk", "pll_dram_533m_clk",
> @@ -334,15 +263,11 @@ static const char *wdog_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
>  	"pll_enet_125m_clk", "pll_usb_main_clk", "ref_1m_clk",
>  	"pll_sys_pfd1_166m_clk", };
>
> -static const char *csi_mclk_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
> -	"pll_sys_main_120m_clk", "pll_dram_533m_clk",
> -	"pll_enet_125m_clk", "pll_audio_post_div", "pll_video_post_div",
> -	"pll_usb_main_clk", };
> -
> -static const char *audio_mclk_sel[] = { "osc", "pll_sys_pfd2_135m_clk",
> -	"pll_sys_main_120m_clk", "pll_dram_533m_clk",
> -	"pll_enet_125m_clk", "pll_audio_post_div", "pll_video_post_div",
> -	"pll_usb_main_clk", };
> +static const char * const csi_audio_mclk_sel[] = {
> +	"osc", "pll_sys_pfd2_135m_clk", "pll_sys_main_120m_clk",
> +	"pll_dram_533m_clk", "pll_enet_125m_clk", "pll_audio_post_div",
> +	"pll_video_post_div", "pll_usb_main_clk",
> +};
>
>  static const char *wrclk_sel[] = { "osc", "pll_enet_40m_clk",
>  	"pll_dram_533m_clk", "pll_usb_main_clk",
> @@ -508,44 +433,44 @@ static void __init imx7d_clocks_init(struct device_node *ccm_node)
>  	hws[IMX7D_MIPI_DSI_ROOT_SRC] = imx_clk_hw_mux2_flags("mipi_dsi_src", base + 0xa380, 24, 3,  mipi_dsi_sel, ARRAY_SIZE(mipi_dsi_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_MIPI_CSI_ROOT_SRC] = imx_clk_hw_mux2_flags("mipi_csi_src", base + 0xa400, 24, 3, mipi_csi_sel, ARRAY_SIZE(mipi_csi_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_MIPI_DPHY_ROOT_SRC] = imx_clk_hw_mux2_flags("mipi_dphy_src", base + 0xa480, 24, 3, mipi_dphy_sel, ARRAY_SIZE(mipi_dphy_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_SAI1_ROOT_SRC] = imx_clk_hw_mux2_flags("sai1_src", base + 0xa500, 24, 3, sai1_sel, ARRAY_SIZE(sai1_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_SAI2_ROOT_SRC] = imx_clk_hw_mux2_flags("sai2_src", base + 0xa580, 24, 3, sai2_sel, ARRAY_SIZE(sai2_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_SAI1_ROOT_SRC] = imx_clk_hw_mux2_flags("sai1_src", base + 0xa500, 24, 3, sai1_2_sel, ARRAY_SIZE(sai1_2_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_SAI2_ROOT_SRC] = imx_clk_hw_mux2_flags("sai2_src", base + 0xa580, 24, 3, sai1_2_sel, ARRAY_SIZE(sai1_2_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_SAI3_ROOT_SRC] = imx_clk_hw_mux2_flags("sai3_src", base + 0xa600, 24, 3, sai3_sel, ARRAY_SIZE(sai3_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_SPDIF_ROOT_SRC] = imx_clk_hw_mux2_flags("spdif_src", base + 0xa680, 24, 3, spdif_sel, ARRAY_SIZE(spdif_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ENET1_REF_ROOT_SRC] = imx_clk_hw_mux2_flags("enet1_ref_src", base + 0xa700, 24, 3, enet1_ref_sel, ARRAY_SIZE(enet1_ref_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ENET1_TIME_ROOT_SRC] = imx_clk_hw_mux2_flags("enet1_time_src", base + 0xa780, 24, 3, enet1_time_sel, ARRAY_SIZE(enet1_time_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ENET2_REF_ROOT_SRC] = imx_clk_hw_mux2_flags("enet2_ref_src", base + 0xa800, 24, 3, enet2_ref_sel, ARRAY_SIZE(enet2_ref_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ENET2_TIME_ROOT_SRC] = imx_clk_hw_mux2_flags("enet2_time_src", base + 0xa880, 24, 3, enet2_time_sel, ARRAY_SIZE(enet2_time_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ENET1_REF_ROOT_SRC] = imx_clk_hw_mux2_flags("enet1_ref_src", base + 0xa700, 24, 3, enet_ref_sel, ARRAY_SIZE(enet_ref_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ENET1_TIME_ROOT_SRC] = imx_clk_hw_mux2_flags("enet1_time_src", base + 0xa780, 24, 3, enet_time_sel, ARRAY_SIZE(enet_time_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ENET2_REF_ROOT_SRC] = imx_clk_hw_mux2_flags("enet2_ref_src", base + 0xa800, 24, 3, enet_ref_sel, ARRAY_SIZE(enet_ref_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ENET2_TIME_ROOT_SRC] = imx_clk_hw_mux2_flags("enet2_time_src", base + 0xa880, 24, 3, enet_time_sel, ARRAY_SIZE(enet_time_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_ENET_PHY_REF_ROOT_SRC] = imx_clk_hw_mux2_flags("enet_phy_ref_src", base + 0xa900, 24, 3, enet_phy_ref_sel, ARRAY_SIZE(enet_phy_ref_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_EIM_ROOT_SRC] = imx_clk_hw_mux2_flags("eim_src", base + 0xa980, 24, 3, eim_sel, ARRAY_SIZE(eim_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_NAND_ROOT_SRC] = imx_clk_hw_mux2_flags("nand_src", base + 0xaa00, 24, 3, nand_sel, ARRAY_SIZE(nand_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_QSPI_ROOT_SRC] = imx_clk_hw_mux2_flags("qspi_src", base + 0xaa80, 24, 3, qspi_sel, ARRAY_SIZE(qspi_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_USDHC1_ROOT_SRC] = imx_clk_hw_mux2_flags("usdhc1_src", base + 0xab00, 24, 3, usdhc1_sel, ARRAY_SIZE(usdhc1_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_USDHC2_ROOT_SRC] = imx_clk_hw_mux2_flags("usdhc2_src", base + 0xab80, 24, 3, usdhc2_sel, ARRAY_SIZE(usdhc2_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_USDHC3_ROOT_SRC] = imx_clk_hw_mux2_flags("usdhc3_src", base + 0xac00, 24, 3, usdhc3_sel, ARRAY_SIZE(usdhc3_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_USDHC1_ROOT_SRC] = imx_clk_hw_mux2_flags("usdhc1_src", base + 0xab00, 24, 3, usdhc_sel, ARRAY_SIZE(usdhc_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_USDHC2_ROOT_SRC] = imx_clk_hw_mux2_flags("usdhc2_src", base + 0xab80, 24, 3, usdhc_sel, ARRAY_SIZE(usdhc_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_USDHC3_ROOT_SRC] = imx_clk_hw_mux2_flags("usdhc3_src", base + 0xac00, 24, 3, usdhc_sel, ARRAY_SIZE(usdhc_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_CAN1_ROOT_SRC] = imx_clk_hw_mux2_flags("can1_src", base + 0xac80, 24, 3, can1_sel, ARRAY_SIZE(can1_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_CAN2_ROOT_SRC] = imx_clk_hw_mux2_flags("can2_src", base + 0xad00, 24, 3, can2_sel, ARRAY_SIZE(can2_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_I2C1_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c1_src", base + 0xad80, 24, 3, i2c1_sel, ARRAY_SIZE(i2c1_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_I2C2_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c2_src", base + 0xae00, 24, 3, i2c2_sel, ARRAY_SIZE(i2c2_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_I2C3_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c3_src", base + 0xae80, 24, 3, i2c3_sel, ARRAY_SIZE(i2c3_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_I2C4_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c4_src", base + 0xaf00, 24, 3, i2c4_sel, ARRAY_SIZE(i2c4_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_UART1_ROOT_SRC] = imx_clk_hw_mux2_flags("uart1_src", base + 0xaf80, 24, 3, uart1_sel, ARRAY_SIZE(uart1_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_UART2_ROOT_SRC] = imx_clk_hw_mux2_flags("uart2_src", base + 0xb000, 24, 3, uart2_sel, ARRAY_SIZE(uart2_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_UART3_ROOT_SRC] = imx_clk_hw_mux2_flags("uart3_src", base + 0xb080, 24, 3, uart3_sel, ARRAY_SIZE(uart3_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_UART4_ROOT_SRC] = imx_clk_hw_mux2_flags("uart4_src", base + 0xb100, 24, 3, uart4_sel, ARRAY_SIZE(uart4_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_UART5_ROOT_SRC] = imx_clk_hw_mux2_flags("uart5_src", base + 0xb180, 24, 3, uart5_sel, ARRAY_SIZE(uart5_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_UART6_ROOT_SRC] = imx_clk_hw_mux2_flags("uart6_src", base + 0xb200, 24, 3, uart6_sel, ARRAY_SIZE(uart6_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_UART7_ROOT_SRC] = imx_clk_hw_mux2_flags("uart7_src", base + 0xb280, 24, 3, uart7_sel, ARRAY_SIZE(uart7_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ECSPI1_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi1_src", base + 0xb300, 24, 3, ecspi1_sel, ARRAY_SIZE(ecspi1_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ECSPI2_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi2_src", base + 0xb380, 24, 3, ecspi2_sel, ARRAY_SIZE(ecspi2_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ECSPI3_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi3_src", base + 0xb400, 24, 3, ecspi3_sel, ARRAY_SIZE(ecspi3_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_ECSPI4_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi4_src", base + 0xb480, 24, 3, ecspi4_sel, ARRAY_SIZE(ecspi4_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_PWM1_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm1_src", base + 0xb500, 24, 3, pwm1_sel, ARRAY_SIZE(pwm1_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_PWM2_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm2_src", base + 0xb580, 24, 3, pwm2_sel, ARRAY_SIZE(pwm2_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_PWM3_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm3_src", base + 0xb600, 24, 3, pwm3_sel, ARRAY_SIZE(pwm3_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_PWM4_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm4_src", base + 0xb680, 24, 3, pwm4_sel, ARRAY_SIZE(pwm4_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_FLEXTIMER1_ROOT_SRC] = imx_clk_hw_mux2_flags("flextimer1_src", base + 0xb700, 24, 3, flextimer1_sel, ARRAY_SIZE(flextimer1_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_FLEXTIMER2_ROOT_SRC] = imx_clk_hw_mux2_flags("flextimer2_src", base + 0xb780, 24, 3, flextimer2_sel, ARRAY_SIZE(flextimer2_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_I2C1_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c1_src", base + 0xad80, 24, 3, i2c_sel, ARRAY_SIZE(i2c_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_I2C2_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c2_src", base + 0xae00, 24, 3, i2c_sel, ARRAY_SIZE(i2c_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_I2C3_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c3_src", base + 0xae80, 24, 3, i2c_sel, ARRAY_SIZE(i2c_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_I2C4_ROOT_SRC] = imx_clk_hw_mux2_flags("i2c4_src", base + 0xaf00, 24, 3, i2c_sel, ARRAY_SIZE(i2c_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_UART1_ROOT_SRC] = imx_clk_hw_mux2_flags("uart1_src", base + 0xaf80, 24, 3, uart_odd_sel, ARRAY_SIZE(uart_odd_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_UART2_ROOT_SRC] = imx_clk_hw_mux2_flags("uart2_src", base + 0xb000, 24, 3, uart_even_sel, ARRAY_SIZE(uart_even_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_UART3_ROOT_SRC] = imx_clk_hw_mux2_flags("uart3_src", base + 0xb080, 24, 3, uart_odd_sel, ARRAY_SIZE(uart_odd_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_UART4_ROOT_SRC] = imx_clk_hw_mux2_flags("uart4_src", base + 0xb100, 24, 3, uart_even_sel, ARRAY_SIZE(uart_even_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_UART5_ROOT_SRC] = imx_clk_hw_mux2_flags("uart5_src", base + 0xb180, 24, 3, uart_odd_sel, ARRAY_SIZE(uart_odd_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_UART6_ROOT_SRC] = imx_clk_hw_mux2_flags("uart6_src", base + 0xb200, 24, 3, uart_even_sel, ARRAY_SIZE(uart_even_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_UART7_ROOT_SRC] = imx_clk_hw_mux2_flags("uart7_src", base + 0xb280, 24, 3, uart_odd_sel, ARRAY_SIZE(uart_odd_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ECSPI1_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi1_src", base + 0xb300, 24, 3, ecspi_sel, ARRAY_SIZE(ecspi_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ECSPI2_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi2_src", base + 0xb380, 24, 3, ecspi_sel, ARRAY_SIZE(ecspi_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ECSPI3_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi3_src", base + 0xb400, 24, 3, ecspi_sel, ARRAY_SIZE(ecspi_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_ECSPI4_ROOT_SRC] = imx_clk_hw_mux2_flags("ecspi4_src", base + 0xb480, 24, 3, ecspi_sel, ARRAY_SIZE(ecspi_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_PWM1_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm1_src", base + 0xb500, 24, 3, pwm1_2_sel, ARRAY_SIZE(pwm1_2_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_PWM2_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm2_src", base + 0xb580, 24, 3, pwm1_2_sel, ARRAY_SIZE(pwm1_2_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_PWM3_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm3_src", base + 0xb600, 24, 3, pwm3_4_sel, ARRAY_SIZE(pwm3_4_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_PWM4_ROOT_SRC] = imx_clk_hw_mux2_flags("pwm4_src", base + 0xb680, 24, 3, pwm3_4_sel, ARRAY_SIZE(pwm3_4_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_FLEXTIMER1_ROOT_SRC] = imx_clk_hw_mux2_flags("flextimer1_src", base + 0xb700, 24, 3, flextimer_sel, ARRAY_SIZE(flextimer_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_FLEXTIMER2_ROOT_SRC] = imx_clk_hw_mux2_flags("flextimer2_src", base + 0xb780, 24, 3, flextimer_sel, ARRAY_SIZE(flextimer_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_SIM1_ROOT_SRC] = imx_clk_hw_mux2_flags("sim1_src", base + 0xb800, 24, 3, sim1_sel, ARRAY_SIZE(sim1_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_SIM2_ROOT_SRC] = imx_clk_hw_mux2_flags("sim2_src", base + 0xb880, 24, 3, sim2_sel, ARRAY_SIZE(sim2_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_GPT1_ROOT_SRC] = imx_clk_hw_mux2_flags("gpt1_src", base + 0xb900, 24, 3, gpt1_sel, ARRAY_SIZE(gpt1_sel), CLK_SET_PARENT_GATE);
> @@ -554,8 +479,8 @@ static void __init imx7d_clocks_init(struct device_node *ccm_node)
>  	hws[IMX7D_GPT4_ROOT_SRC] = imx_clk_hw_mux2_flags("gpt4_src", base + 0xba80, 24, 3, gpt4_sel, ARRAY_SIZE(gpt4_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_TRACE_ROOT_SRC] = imx_clk_hw_mux2_flags("trace_src", base + 0xbb00, 24, 3, trace_sel, ARRAY_SIZE(trace_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_WDOG_ROOT_SRC] = imx_clk_hw_mux2_flags("wdog_src", base + 0xbb80, 24, 3, wdog_sel, ARRAY_SIZE(wdog_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_CSI_MCLK_ROOT_SRC] = imx_clk_hw_mux2_flags("csi_mclk_src", base + 0xbc00, 24, 3, csi_mclk_sel, ARRAY_SIZE(csi_mclk_sel), CLK_SET_PARENT_GATE);
> -	hws[IMX7D_AUDIO_MCLK_ROOT_SRC] = imx_clk_hw_mux2_flags("audio_mclk_src", base + 0xbc80, 24, 3, audio_mclk_sel, ARRAY_SIZE(audio_mclk_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_CSI_MCLK_ROOT_SRC] = imx_clk_hw_mux2_flags("csi_mclk_src", base + 0xbc00, 24, 3, csi_audio_mclk_sel, ARRAY_SIZE(csi_audio_mclk_sel), CLK_SET_PARENT_GATE);
> +	hws[IMX7D_AUDIO_MCLK_ROOT_SRC] = imx_clk_hw_mux2_flags("audio_mclk_src", base + 0xbc80, 24, 3, csi_audio_mclk_sel, ARRAY_SIZE(csi_audio_mclk_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_WRCLK_ROOT_SRC] = imx_clk_hw_mux2_flags("wrclk_src", base + 0xbd00, 24, 3, wrclk_sel, ARRAY_SIZE(wrclk_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_CLKO1_ROOT_SRC] = imx_clk_hw_mux2_flags("clko1_src", base + 0xbd80, 24, 3, clko1_sel, ARRAY_SIZE(clko1_sel), CLK_SET_PARENT_GATE);
>  	hws[IMX7D_CLKO2_ROOT_SRC] = imx_clk_hw_mux2_flags("clko2_src", base + 0xbe00, 24, 3, clko2_sel, ARRAY_SIZE(clko2_sel), CLK_SET_PARENT_GATE);
>
> --
> 2.56.0
>
>
