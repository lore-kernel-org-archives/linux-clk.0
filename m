Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796009035;
	b=Mw7bV9MJckM0xlIPrV6e67tmgq/1ULveNeR9mO17GgcfUOhXJKNYuY+bzBzb2y+SRseT
	 wEwv91DkXi6mG5CHFbKJd8e2cg8WYPYZsqD6zWLQ5AuWoWtF5MqkXvxNBxRHXyKDPoCwN
	 4hXr9ana8hZtx8rJH6+fM/CpOGnvgdZVbuWvzk7ppe6HIjE9g9FnsK7EXDxL/F0INFdDP
	 cDPM0QfSvtmKOCJjees4h2mN0o/Q4JHjfTwQupazR7JukzK0sOL4HtWJd3PZei4al5AgR
	 u23Yj6oTR0HLxDYrFj3M6jhdMgaXu1nSnDSX4arBNuSgkX454oxCDM1/jjlkXCtvjDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009035;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=p2y4aPXmcxHBB7zOJN91QAiC8F2WXdxmXDV7/o/nt9g=;
	b=Oq9ASPlvFBgZ2wtU5LbVJXGT2tRTTJiU3u5xTqrzM7nTW9STr9RhY96nG4ub6Ojpu4Gv
	 1gQ0w981i7jf/qVzDAZb9jsdpFlhfioHUo6LnJ1J07ejO6XiB6uD1lj10/Je0lbXYTiym
	 RhdqVUVkvX0xKliGzCKKtDa6Bn+utHgp77RnL3hlD94loKSDOnj/nq4RktXCddw+M53xh
	 WEnTHOl16SirdtVJoj/XBz6FfYgNE41r6dPMj7JZwzYh9Azo3EFxNF0AnKAfPZgGtk95K
	 wxpTkwoV4G1vrYdKMQBMip64F9anHa7tp+YFJbeOFc8GVFMh9nv42v6EV4pEuUpWWEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FiGvHRJO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010023.outbound.protection.outlook.com [52.101.84.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B883606A31C
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 03:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B883606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FiGvHRJO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o19sbx0V3HaIWl8fpLjRqLbBN2IRW8OY1zzyf3mCZmCN3Jm3rMFppKYiaazo+fpXuxY4jO+JIGMQbT+nIUxZNjo6/89wjcq0FYm65NpGUt9riHX7Iq9puNTl3PF0ThfDtwkQ7I7HbnCR/zpez+rQFIYAqn7D6hcWLKylDqi0rubxCd3H+VhTjqvT8aoI+X0EHmKNXy0AK59QMKCb6hSBas5vinp5K8/CSdtaRc3bp0/iVJfI4Cov0/ixIvpvGF0X580J/aSZK3nxGxsdLkAsViWU3McovkLjgeucdk02hcDnN+naL4hdsPM0irM1m3AewfqEn57Ykj2eazrYVK84gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p2y4aPXmcxHBB7zOJN91QAiC8F2WXdxmXDV7/o/nt9g=;
 b=rldJhJ6ii0HnTXN4EiA7bjaX34gXwqQLl8COl57lZtEd7Rn7E4opAHu43uWU82PAvqFB/HUrTvNpTIr4/hGlUMbPQmSEXf6DhyWIlDyKD+DHfeTIVtm9O0vjzNV2YmrBJHUyIYyhP+aEVJqKeO0y5tsh4zaDVr+/PtpG6YHbSZTiJpVKspZakwVOqGb8uz5oHkSSCj1UwEBzH/3docMO7+E9DlGxUFB5FXNEe0Get/2f3X6gI0YGi2AFzkvolV6XoTFilLE+XowbuF4ZXDnD8fvucB0BTZsccz5KxzoQKbOSwO3eLR1rT+mivEeG02U5I+itdrHh51Zk8/HE6056Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p2y4aPXmcxHBB7zOJN91QAiC8F2WXdxmXDV7/o/nt9g=;
 b=FiGvHRJORtGQ8Kb+QUFPce9ykUUClULXlmJHdt2+2pbQLaL8bbhiY9wLnasd1fNjDjAxGOHsA8iwP9GMaT8PinH8ak+/QCGiLac7gUm1kOqg4uo7VLJ7H/EzGwwlWr/e1iM/hJt5jMndgYEMphfb/iO40nvc36gcjl4t4xUQdHQ4fnzVg3/nlGTgIRSss3VoDJlXUD6V76VOR/J4xDndoyOJzxKO6DVZr7SwZQpffs4EQ6y+AgTGtX/Ua6Zp7ogIF5qrG8yzRuKmW1tr/SUF0w7I0gquTUeiZChKfVwSblh6YD4VRs3Ptg7r3SoOqYaCLs5hgbAxeySc/SNPC5Lvnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DBBPR04MB7706.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 03:23:51 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:23:51 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	m202171776@hust.edu.cn,
	peng.fan@nxp.com,
	dzm91@hust.edu.cn,
	lyx2022@hust.edu.cn,
	zero12113@hust.edu.cn,
	mr.bossman075@gmail.com,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] clk: imx: Manage the OF clock providers for i.MX8M and i.MX93
Date: Mon, 30 Nov 2026 11:20:41 +0800
Message-ID: <20261130032042.109355-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261128-f81b700d6c-u08-1@mail.sdu.edu.cn>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0043.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::12)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DBBPR04MB7706:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9fb70607-325c-4272-8d42-4c7ea28f2d4a
request-id: 675cf996-3362-4b8e-30f9-08df4e915ab5
X-MS-Office365-Filtering-Correlation-Id: 675cf996-3362-4b8e-30f9-08df4e915ab5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|6133799003|18002099003|22082099003|3023799007|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	k47KG8aFJLP1pCCCZapBGGX2Bi/G5AEeilvPmVm9q8PlqywvjCrzo9PqXjo1hYNZt6PwZbQu/xmtsa4ikTrQ0dhtcEp166kEOEY5onSmEGEKM6AWkKQ9z+2uYikWRecFJrcs/Q22pkRwwPuXcm2tPzDg3HybyEHLCUb55ieNajYPjp9lZyC4ct/xYJdsmSH10cUviGqI0F3YZBiOX+N/0ELZY/cKBEq5xp2joviKdSIntNzGzCk2XfBXA87mTP2UcaLNPVfqmf6bcpyHrCPJZPiPmXXhg+Y4TFLQHmrS6GPNy8BOlS6gnfyZ8cRQYqqaARfUIZ5b7A2p0GSlnm6p8ENOb28nGI8WDeIaYBfDzV0sWuw/YT9QE3+rbBS/E4XK1Lrc2cSodrh5n4LSJp5lZfGGNWmQJtgl+bTv6MpSZjwokhCOg1TwzvNQ84DBY2MserbJLD3n8eRbQOTG7VEgMG8DhpJmL4mYiW09l0bG2C3iXKN8o7HpPBP7XJeXtaETTHVhN0c7Rbc+WqxkC1fJBr47GYw75qpiQzcV7XbAEkwJdEy/udi3yRAyBUTEBKXaKi+1/XD8yTVQQIlAclbXOvPRvIPvEgeEHFYeRTb2SyXWVjZssl1tMZxuvzyVr4otIAEDpGXd8CXCDUR7E+dNVw8yB0nazkEV8FU/9QQXLpA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pO5A/epVq0Jq4B44Vi1j2iPNpZTsfsZ+I+IZdQN5p3EB3CS5WtLrRM8dw7SN?=
 =?us-ascii?Q?iBVn8ihTrBAauDBQ4Gd3kWPdP/eOziol528CBBWZg4zOnSElTLn4t2cj8DUj?=
 =?us-ascii?Q?ruHkXfxie/SK3LyvrRCKxmblywEcM1T5fu+0FmzRY60FGzqEMIBfvPONs5Vk?=
 =?us-ascii?Q?f7UxXVlacoihmmRy//MnEz2aebFfvo7BA1OVQUL3vGRFmUxOnVdQ+CxaDxaQ?=
 =?us-ascii?Q?wP/uO7Ek46Y1fFxOrCUzPsB4Hq0KAmEakK4AU+ABheDvX8gqoSAEOhtf3OWd?=
 =?us-ascii?Q?9pUurbaRxr7LVLUZb86LRWZk9QcUvrLihJ/B8yjA/gr+RbFhgv10kHNjCpWV?=
 =?us-ascii?Q?FAm4ybY7XhKFpq200+2Mxr0+FmwO0rD5WaTnSNMc1Tc8Gk7qt3o+d2LXF1VB?=
 =?us-ascii?Q?Lq95Wl5J5t2h99t+8E6CI2CG6jpGS+LTJeqJIPKslbQHng/yZcpcrbrTrpHJ?=
 =?us-ascii?Q?ucyI8qOx9kG18rwbCHtsSGgBj4/GmLMN/2LrV9VjeH4RG+rt4catjWnPjTJN?=
 =?us-ascii?Q?090IzHNmFOJf/ZCiDcsexTHEgdz1Q+1nQgCsPCepYreP5rmkpWRoD2/rppzj?=
 =?us-ascii?Q?sXqkdJsDQrOxq4Mb6QojG0R8ANKcQ6HJtwxegDl6teSsepLg9p87lCDpK3n2?=
 =?us-ascii?Q?v9hgzRHr+8pwh1GUmYldeQPksdaK1aV2QLL6oMk3Ce0/C1DO5Lu3bwXtkaHh?=
 =?us-ascii?Q?cN4oMgLdcRZFIppuv55MjO882pgd3fagxji8/NX/ImuKqpKEKCcR+IaRc1aK?=
 =?us-ascii?Q?Cu/MQUTiHQwB5snyWU515KzHZnE+fixzo6WxLtgdF1R1zJ9uNcT1xCLFRlDE?=
 =?us-ascii?Q?gk7HJBmLxgKVqIg44piMCIy4aKowyPOdWn+QWSJ+2NMG4X9+LzeVFrisgwQm?=
 =?us-ascii?Q?7Y1gvGZMpzBiprTTlPkOn6RIP81dPdIPbjdklBGIHHx59bybDx6A14+vBA/W?=
 =?us-ascii?Q?RP10LQwX4aErs9q65MkzzcCCKFQ3hVyyQKh44EeFReRfjToN8f/CnwQpAvYY?=
 =?us-ascii?Q?k6R6wINesBDRP5GFI8endyxSGBrsoc/FzEPgL72G4FAEnxfDCcO/CXZgn8FH?=
 =?us-ascii?Q?f0/Mx8jP/HdFd/oVAUEX88cCtQAQnJ6gPl9MCg0BlpVWrg/haderIKbUdV9I?=
 =?us-ascii?Q?r/kHEc5ddv1pmBBT/PuXgLe6BJMld1j4qXrmgH67qQ6p389CA46f6FXoeYih?=
 =?us-ascii?Q?EIFzwJRTYJJZTkcyMwq9OPTxuS0af4l04LASx3fAo42GWXaFMVbsGxPkjbQ6?=
 =?us-ascii?Q?X2BSfvFy92CQMCUhl3Vltdyayz3K5jeDPaCkeooxm6RWyZFAsUeO07FGqLC+?=
 =?us-ascii?Q?3x4g2m0iGz05cLfjV1XSAMjvvXkM2plTaSwAfCp2TYUZJ+AHOlKT6lQJc1XU?=
 =?us-ascii?Q?6QGNuWyR94uSXyldf1iT6wYnTBxM0GwOZSg1XCVYf3Fyr3fxMz6EQ4wbU3Ep?=
 =?us-ascii?Q?2AI4bLcGKqlKpiyjzgxCOApSMQ7HjPI9ZXdX8s8DjgiivEOg1XGVfvNtsmF6?=
 =?us-ascii?Q?ikbZAqjLbpEFVURXenT4BWQ+JsgTOQKU8ovy2EUZlBrYD3D8cFV/MClQUVP1?=
 =?us-ascii?Q?0pJp0FaekYxpwSKEDDFOHmd6S6Qokggh+ghw4Rw21BVXRUIXsURWtftWoGee?=
 =?us-ascii?Q?3ypHo6CC0HJRG6t3j2ncW9UqrSJGRwtLik1t56Hqb3objObY0K9PGoMDdhu5?=
 =?us-ascii?Q?jmER2sXVyTd1oeZq4cljDgmbSxpOrJaGNw/cLeldz+8uiXlooRNNvBGs/XaW?=
 =?us-ascii?Q?SJk2IKsRyAYErVNWbVgq/z8Eb/nNZnpExfMxqMOU/eb3AZ0w1cfA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 675cf996-3362-4b8e-30f9-08df4e915ab5
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:23:51.1210
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DpCAHd9eMtg9s+FjpXkxZ/UJOvrc0dc5XTlKiFnRKi0WBH1sxhDENbX+sHD5P+JHydk7gtac5dC2fuNwJSJnQ17miimrwxgUoC2RAaMto8ihAX1DVIuBBJpgw83E20qT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7706

On Sat, 28 Nov 2026 17:45:36 +0800 Guangshuo Li <liguangshuo@mail.sdu.edu.cn> wrote:

> The i.MX8MN, i.MX8MP, i.MX8MQ and i.MX93 clock drivers register an OF
> provider backed by a device-managed lookup table. When a modular
> controller can be unloaded, the provider survives the table it points
> to.
> 
> Manage the provider on the same device so OF stops exposing the clock
> table before devres frees it.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 188d070de913 ("clk: imx: clk-imx8mn: fix memory leak in imx8mn_clocks_probe")
> Fixes: 878b02d5f3b5 ("clk: imx: clk-imx8mp: improve error handling in imx8mp_clocks_probe()")
> Fixes: 577ad169966e ("clk: imx: imx8mq: correct error handling path")
> Fixes: e02ba11b4576 ("clk: imx93: fix memory leak and missing unwind goto in imx93_clocks_probe")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

The clock driver is system critical driver, we should not unload it.

Regards
Peng

> ---
>  drivers/clk/imx/clk-imx8mn.c | 2 +-
>  drivers/clk/imx/clk-imx8mp.c | 2 +-
>  drivers/clk/imx/clk-imx8mq.c | 2 +-
>  drivers/clk/imx/clk-imx93.c  | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/clk/imx/clk-imx8mn.c b/drivers/clk/imx/clk-imx8mn.c
> index 9d4c3064dd2c..3d9f54c00d34 100644
> --- a/drivers/clk/imx/clk-imx8mn.c
> +++ b/drivers/clk/imx/clk-imx8mn.c
> @@ -596,7 +596,7 @@ static int imx8mn_clocks_probe(struct platform_device *pdev)
>  
>  	imx_check_clk_hws(hws, IMX8MN_CLK_END);
>  
> -	ret = of_clk_add_hw_provider(np, of_clk_hw_onecell_get, clk_hw_data);
> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_hw_data);
>  	if (ret < 0) {
>  		dev_err(dev, "failed to register hws for i.MX8MN\n");
>  		goto unregister_hws;
> diff --git a/drivers/clk/imx/clk-imx8mp.c b/drivers/clk/imx/clk-imx8mp.c
> index c621beb1fa0a..a41616776dc7 100644
> --- a/drivers/clk/imx/clk-imx8mp.c
> +++ b/drivers/clk/imx/clk-imx8mp.c
> @@ -866,7 +866,7 @@ static int imx8mp_clocks_probe(struct platform_device *pdev)
>  			imx8mp_clocks_apply_constraints(imx8mp_clock_overdrive_constraints);
>  	}
>  
> -	err = of_clk_add_hw_provider(np, of_clk_hw_onecell_get, clk_hw_data);
> +	err = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_hw_data);
>  	if (err < 0) {
>  		dev_err(dev, "failed to register hws for i.MX8MP\n");
>  		imx_unregister_hw_clocks(hws, IMX8MP_CLK_END);
> diff --git a/drivers/clk/imx/clk-imx8mq.c b/drivers/clk/imx/clk-imx8mq.c
> index a1f34e05ef77..ddb2d4a43ce4 100644
> --- a/drivers/clk/imx/clk-imx8mq.c
> +++ b/drivers/clk/imx/clk-imx8mq.c
> @@ -598,7 +598,7 @@ static int imx8mq_clocks_probe(struct platform_device *pdev)
>  
>  	imx_check_clk_hws(hws, IMX8MQ_CLK_END);
>  
> -	err = of_clk_add_hw_provider(np, of_clk_hw_onecell_get, clk_hw_data);
> +	err = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_hw_data);
>  	if (err < 0) {
>  		dev_err(dev, "failed to register hws for i.MX8MQ\n");
>  		goto unregister_hws;
> diff --git a/drivers/clk/imx/clk-imx93.c b/drivers/clk/imx/clk-imx93.c
> index 1f10833659df..8c7373ca4441 100644
> --- a/drivers/clk/imx/clk-imx93.c
> +++ b/drivers/clk/imx/clk-imx93.c
> @@ -354,7 +354,7 @@ static int imx93_clocks_probe(struct platform_device *pdev)
>  
>  	imx_check_clk_hws(clks, IMX93_CLK_END);
>  
> -	ret = of_clk_add_hw_provider(np, of_clk_hw_onecell_get, clk_hw_data);
> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_hw_data);
>  	if (ret < 0) {
>  		dev_err(dev, "failed to register clks for i.MX93\n");
>  		goto unregister_hws;
> 
> -- 
> 2.43.0

Sent using hkml (https://github.com/sjp38/hackermail)
