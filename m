Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796876678;
	b=ZZMfuuIqckncShcImoX5nSPhV6tgTVLY1h4arqDbEMlHqPsw5p+X4KCp6IeIRLOag32/
	 0DqO2zq0sQfnLi6Ha7T6OMuAiAEcO8FbcurOZhyVXyWyV+WWNNs7cN2Ayd0Pf5U/TWtCC
	 FcvvFtg7MhbJ/GN6ezX0xVdRmdXn4fHdV/tYNt7GtkWyD/8WGeCmxjaX1cf7ycpwvKFSK
	 P9f162wZZRbCaZoaA6t/l+hrEq9ZqadwAQ/Uca05ipV/jrnmcNvXUN4JnnB4buDZn+LRM
	 6j9FsAi1ucFAq6QXGkC5ZRVb73Bq1bESKENNz8N390m21h+TCHwhFEh9FBqCWzIyxqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876678;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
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
	bh=7eBDP4Kc8egU9qT5sSRm4VEgOoB+MswikgjZgi1vrrA=;
	b=UEvHaml66qybrxfL3OYnw4HfR+3Bz75IGwT/nFsDuZlkmBETHvfu5CgVn5GINXMBybas
	 4OEQRAUVYGSXZ2Ja1Mv6m/eoqtzdow7btyBH02AjOUyD3yA5KoaKNvj67NC4dlvDMksow
	 R0xC1V8Vrh7NUrOj8RuuEciOiTrshtkT9vhKsMqrpGPfPnwVjGBe2ZbbGGC11jbbyL70S
	 c3t18HKKDUeHFlMKb8oZg6cAckv36MU/FseI8U23ADf64qQZuepCV+Tt3ZrKVhsxHYcqC
	 uFB/jHZQ+LxmHbYZoDHHIxPDL8Rktg4ITBjgVbZegg8H1tfsvqW4TLJdY+PAHjE6fTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.102
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2102.outbound.protection.partner.outlook.cn [139.219.17.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A7F606A325;
	Thu, 10 Dec 2026 04:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A7F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=UCECZsRwRJxnJEr2idDjVJfHeupA6YmNX1i817phemjN5fZhr3Xhc1DBdmalpjz61IGGnhgEWL/8FKVRqwUA0q+deGG7RPspbtMD1BxM5XPKj2A1brDjk+7uDMVFjYkJtLOVKeWBYTd2t1YGgjJ/xVdAvSbRCtyhO6HOfzlQ5g+kkfhNL0N5ykPrZ5426IJdou0jaLGNQFoH8co5c/zZhuQ7GbsUj4YGi4IrYKwibfzjajjX83ihyLl0vE4EkPdNIvpijzzY3Xk9dwExh3BnNkGJaxIGrbQla6FjJo5BPlByQlWonsCg6YizPWjncn3KN4NpT8HKEZuTf+N/KiqDQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7eBDP4Kc8egU9qT5sSRm4VEgOoB+MswikgjZgi1vrrA=;
 b=Bu715n9dVCgC+AwsMABLR4jazXiqdl6+BdUN+0uR96sdZDyhp21Dy6Q7/n7vqFYnArwUcWIVC/zKvZSM6Nm4YwLdxv+KnUVYCooPY47156XzBtZqBJpbT0A7rYdB59ADulRxp1lkJvpHN7SzIkddXNO9StOyoUEIpauY93rfztR7cSrwXhjWnaHr+kHvC+oqmKqeFm7tO7wkQz0jcBAnfPvXBMNJ0vyN84sntVu2bBmAZmrAyaBi92Dt7vWroJ7iEzHju4jnCPWhA1Sm8VH9+1cLm8FX/by6mFaH17ntOox5sHvZJh8r+fl50IOlLJzlD5y0OVc/uw3k3XAygEpvyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:11::9) by NT0PR01MB1328.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:11::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 04:24:24 +0000
Received: from NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
 ([fe80::1666:48e8:19e9:ad29]) by
 NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn ([fe80::1666:48e8:19e9:ad29%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 04:24:24 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Brian Masney <bmasney@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Changhuang Liang <changhuang.liang@starfivetech.com>
Subject: [PATCH v7 1/2] reset: starfive: jhb100: Add System-2 reset controller support
Date: Wed,  9 Dec 2026 20:24:12 -0800
Message-Id: <20261210042413.44951-2-changhuang.liang@starfivetech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210042413.44951-1-changhuang.liang@starfivetech.com>
References: <20261210042413.44951-1-changhuang.liang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::21) To NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:11::9)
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
X-MS-TrafficTypeDiagnostic: NT0PR01MB1216:EE_|NT0PR01MB1328:EE_
X-MS-Office365-Filtering-Correlation-Id: 7486bc92-08a8-4df8-63f0-08df56757879
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|56012099006|18002099003|22082099003|10067099003|261026135527099003|261026140227099003|261026121527099003|261026130827099003|261028144727099003|261021133027099003|261021121427099003|261021135927099003|261021130227099003|261021123027099003|261009223027099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	gfk5gMfh5ia9r3GDPnIt7JiaFqm2Tz0mGLHBKZtK6YliKjajcMZcHXqDycMNRNhoKgOY7KTX9lz2DENP/+v0YW7h7D2rAg/SHEN9QuPKaF2VFx+wiF+RrY+lt92dxLuR0Oes69xjZVkveHcroGoFND2SHnGeXjSaY4UKLXYPMaKtXBh/n4nn7PXpd4lRW/typRzpaiPt2bWkvgGdlALpd8LOszPYeiBMg41KG5K3w3bGyIa+aKwEDkTv5j1dnR3j2KNXiSdPmKYHpXHBPfiHCGiInMIWdK1NIqvAj+0Jrah1tUmcr83oVg4rTqK6KwqKLdQF4Wr/YTWnkTblY+MEXktCFtsHVsAmOPuxOVayZ6PZT8GsRZLNchhS2O2q5JWnsHLA0AdU2rtugLYln2RPn+QmBpFBCHNwCTzsbbp0Bhs5K1DzwWHFOk+uwPLCb1t0ok6oMyWLGrl4DRNn1tTWVQ7vCGiyiWhLXzZmB2A0lZXTdfCv2vHplOaxvgeVCo5VhZXLdXnNxocFPUMlhK6JOx42lZvy8P4tQGFwwZsAWXcUq9pOD68aow8+9RkZdCwq
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(56012099006)(18002099003)(22082099003)(10067099003)(261026135527099003)(261026140227099003)(261026121527099003)(261026130827099003)(261028144727099003)(261021133027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0SRya4DVdYDfCx9Kb8PU31yyNBUUZyt79rV5kIO5296E9XS9VKNkHu3g3HRo?=
 =?us-ascii?Q?laXfvDvFAlCb7pYjDeaDZ2bHipm6nGt7avqBUaAJbHKPTH8/P/GYu1oCce9H?=
 =?us-ascii?Q?T9gAmA/zy2bdHMJkjIsgmVRL25jvoXI4tBZofuYY46I3z/Q05quiHaf28bCr?=
 =?us-ascii?Q?WIQa3dHFOKj8W/dr0UgY9Py44obB4lKAWdy42hYaJK0kiT7oul/EXWXyZh3v?=
 =?us-ascii?Q?org6+1wXcgOZa+hUoqkGRSxXkIkx7VD2nqmEOlEZx1ceqHM0NB+fpVpqSUlq?=
 =?us-ascii?Q?xbO5PAomtLrQL5wVxI1fGPcEzO96ATVk5vp/peRFOTRj1FMH+vYBTNy0hn/y?=
 =?us-ascii?Q?bqguanf8cj1CDtjIsMT2PZUoROXKCMTgB7LMhPrh2X+0Z491J4Mk1n8K37eQ?=
 =?us-ascii?Q?Fu5bh5uOgCIqNMAgSN+WQ6coruMJPOADpEii1I36c2ZH1hhBqjpiiQIvyvfS?=
 =?us-ascii?Q?ylJh4XP5PvGBdQDoCWkYRVpadOEg43JRaKGkfhR2E6cqJzy8J1QGCZmT0fVx?=
 =?us-ascii?Q?NIYSdUD3n1D4Op2aIPsLHrsAO0FxN4g8C36B1M+LJZRmOste3OXug57hWkrK?=
 =?us-ascii?Q?bBc280LsT+bLH9nl0j3eWEnaUZele6GcMqizxVDU2044L0Cq5CdJlVDflA/w?=
 =?us-ascii?Q?mbHuhAFwxV7E/plbK+IcIjtYtqav0U3sFahJZKhXx5KL/LVVkd0k0tEYrKX3?=
 =?us-ascii?Q?KNAbCfKaYVwmwLPGNuzjaLY/5AmvQa3M63U6gXotwsx+eUa9H3Koktpumb5w?=
 =?us-ascii?Q?3hLZ1gBzeoKWrLiS1qVzz5R7K8doKAvNlNwwSmHP26PovZttpxLF8gz60A5o?=
 =?us-ascii?Q?VaAUz7gSs6E7Nb96CJwfVshtyWBz/fpaNMuUbm0rUNqqGXTr3FIfocPmACeQ?=
 =?us-ascii?Q?6MslwPH+p8bTuOF5JCsqseji6DT2L643GdZiwjRdrxTzJuYzMMUzixFcTcoa?=
 =?us-ascii?Q?oaa6n1tOmFrxcyvRyBF/KMK+LoS+KsnBVRvElSo7S4gmw90WoscL4R6KIdMj?=
 =?us-ascii?Q?l6HO5UmQXIRtmv/I1QFYZH/18dQ8ScNtobdXLbY/To9d9v47PV6ZfYGTdzBt?=
 =?us-ascii?Q?+BFbVOVJDmwKH+GfKQyRb7Sh0DOPIqDmSEQRpR0lmXTUhY421OBBo/8sVwvb?=
 =?us-ascii?Q?1pdqaL+8E8XkXkHES0r4zFU92WszbsJ/wdxwaE/O5ZYO460wQYSwbAHKjrXw?=
 =?us-ascii?Q?eucwEp/Ohr4n3jZbZwX9DDx2HocgWJkvhjZ1MdoeLrgvtn6fVkbYoQLnSuUZ?=
 =?us-ascii?Q?nahbhu0YxT4EKJzJ5yM+XwL3UDVYY+VYTKn8SZiaQs+Om2gJ+CxQssctgJ6H?=
 =?us-ascii?Q?g4UByP1qGsrNuieRF73neJscB5rhH0rRIKTxTykuyhOWSHQCJCMVvHu43FqI?=
 =?us-ascii?Q?L+cmNkjGlfVdK9P8lJUNW0JrpVxwYF+mZBxmRTPyQH3UOmj5moRjO3fBN2Xl?=
 =?us-ascii?Q?LWroxof5EdV89ASwC43GADaZ9skTZMP6+ae9gacqE9CDdWoqCB/KFYX1QNL+?=
 =?us-ascii?Q?zkNpslLg+7wGzTpWn2OwQ4mwyZo5Jn5UNdfupR605zYbKEYpv8eG0UWpYjSZ?=
 =?us-ascii?Q?RQAnaEXPKWho6GUeviNZnEe0w9nm3Cu13KR06zRIqV8aapz4QangVGjYb6uX?=
 =?us-ascii?Q?td71ZAbENBbKJPHqHvOcjUHiky5QAIgTSkb2sP2ZeWW7RoND1U4QXl2YlzsH?=
 =?us-ascii?Q?ABGPptobTQd93BTze8mLLVuSRFsKVIhpp1syGEUy8zWd1436J+IBjFC1Zzbq?=
 =?us-ascii?Q?LaQAK7Nz78Hx6dHfnRjrERMtVPU3mS0T59nugXmCZpA7uReX/c6z?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7486bc92-08a8-4df8-63f0-08df56757879
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:24:24.2962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7J4lhQT95n6x8ICBIEwR/uDMEhqrIbUgpN2Ps0dt5878nxRgmuJeWKaDLsClqWr0wRDUA/VCmR5i801kpO6dmnQNXePPKei87AQqCHbYpPqTJ1E9aSiiOXydGCXbIDFy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1328

Add the reset controller of the JHB100 System-2 clock and reset
generator (SYS2CRG) to the JHB100 reset driver. Its reset IDs do not map
one-to-one to the hardware reset bits, so the controller is registered
with a reset ID map.

Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
---
 .../reset/starfive/reset-starfive-jhb100.c    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/reset/starfive/reset-starfive-jhb100.c b/drivers/reset/starfive/reset-starfive-jhb100.c
index 2170c88810db..df3285fe34a2 100644
--- a/drivers/reset/starfive/reset-starfive-jhb100.c
+++ b/drivers/reset/starfive/reset-starfive-jhb100.c
@@ -57,6 +57,39 @@ static const struct jh71x0_reset_info jhb100_sys1_info = {
 	.map = jhb100_sys1_map,
 };
 
+static const unsigned int jhb100_sys2_map[] = {
+	[JHB100_SYS2RST_JTAG0_MST_WRAP_HRESETN]				= 2,
+	[JHB100_SYS2RST_JTAG0_MST_WRAP_APB_PRESETN]			= 3,
+	[JHB100_SYS2RST_JTAG1_MST_WRAP_HRESETN]				= 4,
+	[JHB100_SYS2RST_JTAG1_MST_WRAP_APB_PRESETN]			= 5,
+	[JHB100_SYS2RST_HUSBCMN_HOSTCMN_RSTN_BUS_NCNOC_INIT]		= 8,
+	[JHB100_SYS2RST_HUSBCMN_RSTN_HOSTCMN_CRG]			= 9,
+	[JHB100_SYS2RST_HUSBCMN_HOSTUSB0_RSTN_BUS_NCNOC_BMC_TARG]	= 10,
+	[JHB100_SYS2RST_HUSBCMN_HOSTUSB0_RSTN_BUS_NCNOC_HOST_TARG]	= 11,
+	[JHB100_SYS2RST_HUSBCMN_RSTN_BMC_CRG]				= 12,
+	[JHB100_SYS2RST_HUSBCMN_RSTN_HOSTUSB0_CRG]			= 13,
+	[JHB100_SYS2RST_HUSBCMN_HOSTUSB1_RSTN_BUS_NCNOC_BMC_TARG]	= 14,
+	[JHB100_SYS2RST_HUSBCMN_HOSTUSB1_RSTN_BUS_NCNOC_HOST_TARG]	= 15,
+	[JHB100_SYS2RST_HUSBCMN_RSTN_HOSTUSB1_CRG]			= 16,
+	[JHB100_SYS2RST_BMCPERIPH1_RSTN_CRG]				= 17,
+	[JHB100_SYS2RST_BMCPERIPH1_RSTN_BUS]				= 18,
+	[JHB100_SYS2RST_BMCPERIPH0_RSTN_CRG]				= 19,
+	[JHB100_SYS2RST_BMCPERIPH0_RSTN_BUS]				= 20,
+	[JHB100_SYS2RST_GPU0_RSTN_CRG]					= 21,
+	[JHB100_SYS2RST_GPU0_RSTN_BUS]					= 22,
+	[JHB100_SYS2RST_GPU0_HOST_PCIE_RST_N]				= 23,
+	[JHB100_SYS2RST_GPU1_RSTN_CRG]					= 24,
+	[JHB100_SYS2RST_GPU1_RSTN_BUS]					= 25,
+	[JHB100_SYS2RST_GPU1_HOST_PCIE_RST_N]				= 26,
+};
+
+static const struct jh71x0_reset_info jhb100_sys2_info = {
+	.nr_resets = ARRAY_SIZE(jhb100_sys2_map),
+	.assert_offset = 0x88,
+	.status_offset = 0x8c,
+	.map = jhb100_sys2_map,
+};
+
 static int jhb100_reset_probe(struct auxiliary_device *adev,
 			      const struct auxiliary_device_id *id)
 {
@@ -82,6 +115,10 @@ static const struct auxiliary_device_id jhb100_reset_ids[] = {
 		.name = "clk_starfive_jh71x0.jhb100-r-sys1",
 		.driver_data = (kernel_ulong_t)&jhb100_sys1_info,
 	},
+	{
+		.name = "clk_starfive_jh71x0.jhb100-r-sys2",
+		.driver_data = (kernel_ulong_t)&jhb100_sys2_info,
+	},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(auxiliary, jhb100_reset_ids);
-- 
2.25.1

