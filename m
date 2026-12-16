Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438344;
	b=F2MlFbtUAaZ4wIjbrIUqTK2Y2H+LRQzPTQPoHUpm9hHp6hXm8YlW+L6agi4IeNk7CzOL
	 VD231j8Ot+81Fb0LVxjSWybGtNbcRFG8bvMCuiGlydN+tvQLLvvwDvtm1QXoKCFt1el/R
	 zEjMXpS/weMLHvpSX7VgCeXZMrEs4B6uHYNyKptVRz0acLvNygFfuOhj6XxLT7PCLbBBI
	 fMT55v0TcMdtRVSwImJfaLtpzJYx3uFt/mdVJfnDbHxKRzU8OvOxlCuArWH6dvAvd6bbo
	 j25o2arsCGKKoEjtLerMbx7sCho7bw3S9nQwMU2rhFKVNQ3d5CpwWHU6ovI7vephmRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438344;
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
	bh=mrQFEpC1M0/nJxn1IQFX9WbP55Z/jIT80ebKwuTsa5I=;
	b=hSDmwS6ETk1wFkje/c7wRbkD9k0TYVyr997GuBhoJfzlsmtDSF1Kinwmw6TM6Lgrw+Dw
	 CBix8avn5wwh8yXGZhzOXObale3G0sqqWk8iWIoi77g1epFxqdA6v3Ba84D4/ZnMkcLHN
	 cgO663h8yTG+39XjIkRiqq6Gzv65MKM0ZGIcTdpvj9Ex/lV1TnjoPXZhaDUwC7BIZDYu9
	 W/1/jP8DXmECrLlapHkucOR2JYuoCcBU/8QS9b7zbPC35EDRLF7Q7oUnA4MdyOaN+4szK
	 /A0slU4ocHmi1290uUvitBFO8PDlZOuc1pZ3uznMZ4hmk7fLwzDVMBk/qlbRVukc4HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aTLquY35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.9
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013009.outbound.protection.outlook.com [52.101.83.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F265606A320
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 16:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F265606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aTLquY35
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YesKI2FSrv/mYRb3V0JOWNRE/8Lb2GaBQsu7QW3Gbi0WJp7ztuuErYXhrslPYUqHf59xDKa+ozUzWtS6Gq32WFOY/vUMwTbQs61Tma7nBtAjeaUAQ0y9pLzbpb17v/WrlRn8BWsgB3Qt9xqpXLzFruQgKcGdOA1CphMuq/hXzHKdZEpfhUqeYN5rarZFsVfCK9b7fnMEXsxj2vT6ecVSwqZblrg+5EfmeIBEvIM8lnuW/lNZ5oy4Un4niq7IhoIj5D1XIxFU4LyNjzvCJU4gWA1aW746BI2b1xIjS2R4oE2QVTTRFEZ4CqomeCl/pUBwdTOGpi0iLiNExThL17pryw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mrQFEpC1M0/nJxn1IQFX9WbP55Z/jIT80ebKwuTsa5I=;
 b=AsBXlCaOWj8g/HtZ3fOum72qhrnE0ZXwrEn8vg8NmI4xcB93r5cEtMPfcFAgaQVcW8nCN55fex+jLNW/3Whb9B6VyBQX/CbQPTToKHX8Bd2RRe6BoD5pCz8sBuNnTh1Rd013/B1Q5LWtB22ZUSyUna+vgzvniLJY8eXaeCJWovbRRndsd5AaVxX0Hz7aoJbizcSHk+2z6Ffc91GphdSri+r7JyM1VHQvaiHWylljy0TMWydqwAJjqe37hliktL/ZDjEGcc79bTCTIqBbzFKa/N4e/3s4sm6kbbdDXcYEt3UPPfEs2WWArqeuB1fyzWL+bqnDcog4y4tkkAC72Kz90g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mrQFEpC1M0/nJxn1IQFX9WbP55Z/jIT80ebKwuTsa5I=;
 b=aTLquY35lPke8286vfiVMqrF6UHZPXBiY0h81XVYr7zslpbfsoNcoNByqOvk85ojJv4GjdlBiYWpMI7MhYbmQEC7ij9dw6TjsMr6vDVLYI57HDtXERvobg44DyabLSPZDoNcibECDawtKO4Bz2RRhBrHLWJE/oB8pnOyRzBGi73zK8EhsSVoC3Y0r6+x6DdEMoH/z94g6iArIClp93XPhBvDke3c0+FxaiTjkAiXb5ZWQXmmHY9jLUG+1o9eWHojQdRiBFr2+9aYNlop6Lvm20IWu1mf92PPqtuwWPHpHifsyhmlq7I/9gmKuCHxvqE1qEoKzYBGpAUcU/6gbrUaWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI7PR04MB154706.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:25:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 16:25:41 +0000
Date: Wed, 16 Dec 2026 10:25:33 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] clk: imx: imx6sx: put LCDIF1 device node after checking
 assigned clock
Message-ID: <ayK7fWAiQ_wwTnsj@SMW015318>
References: <TKchf5eIjBfTPsQd0bRV6uzM8KtEJSxHZ6yYQ8KKGvBxFCfhB6F51modzqsQGFGHHcU6Sfp_24NrhAWrJFoxwF7LylrqvuDX8ZYYH-D2uSs=@proton.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <TKchf5eIjBfTPsQd0bRV6uzM8KtEJSxHZ6yYQ8KKGvBxFCfhB6F51modzqsQGFGHHcU6Sfp_24NrhAWrJFoxwF7LylrqvuDX8ZYYH-D2uSs=@proton.me>
X-ClientProxiedBy: CPBP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI7PR04MB154706:EE_
X-MS-PublicTrafficType: Email
client-request-id: b3a68353-3220-42ae-b9c7-da9ba5611b30
request-id: 8c17abea-77fe-49a7-85fa-08df5b913a00
X-MS-Office365-Filtering-Correlation-Id: 8c17abea-77fe-49a7-85fa-08df5b913a00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|7416014|11063799006|22082099003|18002099003|56012099006|6133799003|10067099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	BUFdhnNVg10PXnbB07K7zYYlKyzWUMVxSWZYj5LIrTDCD8EDV0HqteD1JKWbtKJYV3VKT2+CL6PV5tw/YNGBQsSaxU1C5pmoP7fpAUl8iqP5dNBc2m6QZcNw3CTxkAG5JvIm9M/Mz+piWxWmsCOmF7izovUhyeyxGZUTIw+fYmZDJlijOYtEKddjx1x5g8V6CzggmzDewFxPeD3xSCDQluMTDPIB6etc8v6vMHQ5PPkircleodgjQbIjdlNKi+x5ehV0zDKeyWsfCpuQB3l3EmHzD1SLNg0lxeO2BFxLxBf4jHjl/dbzEJvqlPLmiygTDG61cYD7DdEdknL/ifEGlFP5fPdvJKxjbWX2VgWr7zuLB2pwzT/kMJF9RUbLrh+8XtGMyRMyHKb3qzeJF7zfhQLqqJHH8ZXleEhilH2+R0Wb1d3eQaE5uzBMhXqByQ5kT1on5elctkSBd/TFzHb4gU3S8GtNCuAs8YG6ma4CMbGLiUqF71UXC43ju/FXVmv0T3+mZL2tGPkePxNKw5dnD4NOVuna8/MbB+eOGIAmET6w3LiRyqqQVqvVAEBRIVrK8i/etdE9kH4veNbPrIoZGQExqVL0EIqMZCRIiJ1/zvTzqsDWp0WHJEzTsWnOT7sb1clLfQlI7BwfrLm6bvirgEDNGhAD3ipInnHYpW39Bjk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(7416014)(11063799006)(22082099003)(18002099003)(56012099006)(6133799003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R6VPIlDAYtuGSeXPws/3sCkYgMjk7IEzIid5Y4G+Pw+oK29pvRLG+u/XmaF3?=
 =?us-ascii?Q?aJxhJpPx5lDenfpNTl+sK8fzcRm+Tmt8lc2gi9yjhiJzv83J6OORo7YSjP+b?=
 =?us-ascii?Q?t+Bg91YZBSEDS6n+Xguy6rTlj9NDxp7Q+h9Rg5UP5rFQBo9gVyYka2kauo9P?=
 =?us-ascii?Q?v5E3hbK8TLnYzRqyM/QzEZhuy6jpt97HEPIn7504FvD+m7vZQJTu4zaZsOd7?=
 =?us-ascii?Q?qUPSONZ7nxC8mk1olPSbCmMracHpXAfqtKsKjQ5fyAhISoyCfBtXTwBVygFP?=
 =?us-ascii?Q?hXdfnH3CFOEi/KfAIlr7WxSTfwtxdM2EQq4EphRXWGE6m4iX8B7wsUCxhCGg?=
 =?us-ascii?Q?onmtoHcQBv9iP7h7owNPK+lL7wqd6LxM/m58efRUc6Q8CgqZMiDvP9rhSJOx?=
 =?us-ascii?Q?0hg0hOVWPdH1yVEuYrToVeymh+6V8kg0zYDEkVaMo+FDQTOk6afo+i8V5xtK?=
 =?us-ascii?Q?qOYwiMe+a7if4WB51vFqZDs/MjvytcKdPkmPt+XxxfRrqzZZ8f88NKGI+IcK?=
 =?us-ascii?Q?4srv8FtCBDMeExZ+A2lrA3iRfYvJn0UhYJy/ZwQzdqeguLty9VdgJMuVnfYQ?=
 =?us-ascii?Q?vCuWjHWaqnKeg4lQukb9rkTW2ouhAvcNmDFbNlUNZXhiP+gx1VaUceb3aFNA?=
 =?us-ascii?Q?csMKT5ENGZdkCHIeaYOt2KjfUWLPvDK596VpL3fUbQ2P81xOOipENCmmVqnU?=
 =?us-ascii?Q?rCnLPWwiOLYgont92CHtdpctjx7AzYCxJ+BVvCgIq+9TkA6YKuBWdPJfbxy4?=
 =?us-ascii?Q?AyK79t96p+8r5FC7iC6+rKWHAL5lNiD5pEQ3ukqYwufcb4vBvxGA6fsbOMLw?=
 =?us-ascii?Q?qbuMs6ET/UHxnxggl6fBlw0Iaop4n/6MMJFZPNvj8IEclGVDorQWR9DwwpJi?=
 =?us-ascii?Q?h9TEQBy3i+O0AH9ki99pWZm3HDG2199gr8u0veCqVID0C8ahUrMmZcxYzT0o?=
 =?us-ascii?Q?Y86A9SJBnuIgIrfOt/H4LQBEYN8YtO4WNvJ5VV0t4MUWHfqjdkESL6PFhRi/?=
 =?us-ascii?Q?vBZnUI47qrNCeyVX3lI9CK3tX0tg3Zh58cbfRX/W0DCBSpgYeWGXA5g3nlGZ?=
 =?us-ascii?Q?8yxWMmMqTM+VXNNhRKGmzBOOO78ERA6P9701L8JzVI97jicSTOGct9X5TzrI?=
 =?us-ascii?Q?QPCxj1DYXbLCxmDOE/zXGBTs3sCddTl5Eo+GRFvS+lVSjdJ8/2zdbz1jC3Iu?=
 =?us-ascii?Q?SQWkohmdgS9RgrGYTB51EfvCYnj8QgY92canH2MJDIC2KmuGb+V6yHpDB/Tm?=
 =?us-ascii?Q?3Hztb3rofaWg8Bv93sDn1Ti7smtoibwP0lPkM9yN9u+3VjoU5nIaE9bbwSui?=
 =?us-ascii?Q?OzvXTGlNSRmbni1iQ6+VZqGpsA6cL/aC+6ZkpkDI9XBP7tNK0XkdhMa+UMlF?=
 =?us-ascii?Q?U2WUfotmIFnEntHWivKRWQbAXlov8JkuMsagdSMv7STu4Zu8BHPmtLWseRc4?=
 =?us-ascii?Q?ucXB2cCY2M0qurWtV/eXEzaneGgcj7Cm/2OPNca8hvD8g9o/7CZc/EYpPrB8?=
 =?us-ascii?Q?gsoTj95w7w3FeAIBoISgaCT+QOkgQGg0y+QQVWa+bLq1ziECvCYMH8Bt/sS7?=
 =?us-ascii?Q?fY1ao2ytoPVpRW/Ms4Vaypk29wkfmhPzWDjLGX1LMXxVPjuoAl/W8AmdU5Og?=
 =?us-ascii?Q?XlpPqsmCusbsX3Vgw7gi+yzFvxO3Z0/Em9OYARDfM9ZC5Zc+6tOXmd4KRhvn?=
 =?us-ascii?Q?ouBmvK7jM8HQPOnkOhBITUQEYoViIzpjUVKNe4x11lirZEp+4Jlvgsll/K1B?=
 =?us-ascii?Q?oe4dGs7+5VZpyo1DI52gaxdqLYFhE2tDfXpWLcF2nfoIlSNdDp0t?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c17abea-77fe-49a7-85fa-08df5b913a00
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:25:41.3714
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MWs9R8kDp1w5BRSNyJm1CyV5r5kxXTQlfxxExfc1ZwWYmxGQH9T7xv3pRkQhUCAhdlpa2gb28nDhXxHDFx7LpGVv3AYG4XSaY6bZLLIZVULDmXLcEN/tbdg9XzgpS7fK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB154706

On Wed, Dec 16, 2026 at 01:46:07PM +0000, Minwoo Choi wrote:
> [You don't often get email from binast.c@proton.me. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> of_find_node_by_path() takes a reference to the LCDIF1 node. The clock
> init code only reads assigned-clock-parents and never releases that
> reference. This leaves one extra node reference after initialization.
>
> Put the node immediately after the property check. A KUnit reproducer
> running the LCDIF1 lookup in imx6sx_clocks_init() observes the node
> reference count rise from 3 to 4 before this change and remain at 3
> afterward.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.

Move after ---, needn't record in commit message

Frank

>
> Fixes: 0a22b3a6f446 ("clk: imx: imx6sx: Allow a different LCDIF1 clock parent")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/clk/imx/clk-imx6sx.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/clk/imx/clk-imx6sx.c b/drivers/clk/imx/clk-imx6sx.c
> index a7266e20258de1405d6d532e002b4b2776cb3904..db95223bb6be94fe4148d3003681f3455246b8ca 100644
> --- a/drivers/clk/imx/clk-imx6sx.c
> +++ b/drivers/clk/imx/clk-imx6sx.c
> @@ -500,6 +500,7 @@ static void __init imx6sx_clocks_init(struct device_node *ccm_node)
>
>         np = of_find_node_by_path("/soc/bus@2200000/spba-bus@2240000/lcdif@2220000");
>         lcdif1_assigned_clk = of_find_property(np, "assigned-clock-parents", NULL);
> +       of_node_put(np);
>
>         /* Set parent clock for LCDIF1 pixel clock if not done via devicetree */
>         if (!lcdif1_assigned_clk) {
>
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> --
> 2.54.0 (Apple Git-157)
>
>
>
