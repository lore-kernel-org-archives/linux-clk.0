Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796876678;
	b=cnaqadpx5WNn8pHAfd0yCl6ieo7WeDOXxMagPA4DjzD5ij4lOrSiG/tFiwYA7RECI4CN
	 ir9JR1RxCblSfvpyGSriWPC5kStF9aUue+ZP14vXGRPTIwkQ7aZ+3BOVbfYWAKECkkNjI
	 sLJeV8xzs6QxASD+qvXr3QLrK7xLE0bHA6QGHcCG4/5C1Q53PTzTp6xYWFEKHrYxpA+WI
	 PCWFzXaoYBDMRXLpePEJbCZ62jF83iMXl/BoqP5wMHADZvOIrPVFSjeZNe4/m+snlWOmt
	 gEiODN3Qup2MexyGhU3KAhWuA/hdbyaKVM1xSsN8S5J8UxYW9UebnDzWMLIxibEnpgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876678;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=Tlyq1ON4aOA0WmnWT0e6G76bKlgOXIc1UShVUAHQnfs=;
	b=JXZSptlJOwiWCTjMUCpWdmsi6cZyAOzJj+Pfed4+ig5KrlFUz81HereNSEAZpGKIN/k+
	 Ene9vFvkD4CAYv+0DT1Xcz5xZ6WcoLo5i31DKdnIr5ViFIinSpI7/1TMK17+yRuJUBNA+
	 rxixLsTNG0iui9KyumLxZfReWy3ag1c9C5VP8TNbrCN28/21qF1Y8xHzDJauNJLEnczDw
	 mucKGQFuKm7KJ7wyesj6wQkB36UCcbhB6WE0Qt0VnXobUPO6kumD1Fb0lglYAe8A6XFW4
	 SWJbocIUAYQNklCMMAqZMB7Mv9l6kpnHbtmtAFggOjN7guB7uxsXRgHtwcfG4z55zMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.102
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2102.outbound.protection.partner.outlook.cn [139.219.17.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD21B606A31A;
	Thu, 10 Dec 2026 04:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD21B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=esZLUZdg1HKifzgneVtyI1oDTMmJ6B3BuMwbLKgQdsbLVl+0jy4y8HGDAmAo2ly9trrX9HVDe1etHFYNyCPBdhP29CWTVmP9pS3QW2OMS/gmt9mnwQ5uencqRxQDcLLpFMxP/q4BR+CM7J7N5gpGdxm678uPeVHi6CYIUCvklTmoFUNtA0g8SUYrE2o/qIKw7DUlHxNroBKVUIJdF4M8CRk9nKv10q+a4czWRF8wEbH+twfzB2sYXWZZ83ELdb1dKmXN9V337gxtdwGO2ciOrcu8QYWrv071+IGJuzMzLFm/r9Bl6ktRdwfFiVBbT4hymUVVAnx+Tsct2ilcRgjmew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tlyq1ON4aOA0WmnWT0e6G76bKlgOXIc1UShVUAHQnfs=;
 b=gijRYJv+P/bnPff8nRod3FDK9hI4/RrRT8rSgd8W+nPPs7d8maGR5JKwaXMQngOqbp5+9mvaBe2J7+jPHbl+ALd3AmwGC/kAkqn2+b1yj5iDmRcJLt57niaNgm2kNyn2izt3k5oddca2K2d9eb+s9gIQ1U+BC2d0O/iuUulLjQQYyGCU7INEnru6yNxrwuya+WkcnROF5pSM5mspcQh0BKa45AOttqLaTUg1+kItPFnFAXzklLhSyizWMXdy+z4Z08b2cTA0W1aY1S53CYhMctq1lwY500h8wbqgj9ELSVsRYhdnbuMVlToNSn6af/0n0tVTjpPNHOraAuxj3nx1Gg==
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
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 04:24:23 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Brian Masney <bmasney@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Changhuang Liang <changhuang.liang@starfivetech.com>
Subject: [PATCH v7 0/2] Add basic clocks and resets for JHB100 SoC
Date: Wed,  9 Dec 2026 20:24:11 -0800
Message-Id: <20261210042413.44951-1-changhuang.liang@starfivetech.com>
X-Mailer: git-send-email 2.25.1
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
X-MS-Office365-Filtering-Correlation-Id: b8956b8e-1ca6-410c-22e4-08df567577f8
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|56012099006|13003099007|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|261009220027099003|261009221227099003|261009223327099003|261009221727099003|261022105027099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	PSX2ZFhvSX2+IIvum/Cp2LVmWOO4vannsKQx6TtqKp24Uw/EgBxXP7mv0QPzDVJqqHjDyFsH/1/6JdhTFaRJ4CscpGOor8Jpj5lLi4VwAG8ZfD7ferMVNpsCKJNCmPUhrV9CeJwCVJ/UKgAti+tO+Evo/D5oR21vhMj0ZHp1mye/ownH4ebFc7popE7KGMNUdhp1iHp/32hP6jIVx/i+ekw1B4j0tzTID5r1YtEJ6E8SoMKxuyBqM/YFjD7QZksczgQ4he2ntnmIXNWpZVHNYVgwJxcTs8LPFpU9j/MvTm10Vt82g/VZArHtkwefYT7qO9atTuAb9kqGCcamxj6VXd8ILS75lyEQz9u2eo01EPBbPIH6FpwzuXdf1Yjzd5ZUrg3ibCqIBzsEimz0Jp6QEa6DlIcOq0O7SsWMHSPrOBUw54PiupPdd0WANAGTBlEWU0Qde/xafix7gKMo6tgWg1yA8Q1dbomecSShB6DJ444UJZlx12MIY1siAf23J50bKRaABBhD1ojlGppXaYyZnXpY5c/qxiu6yGb6h4h71yy8dLsRvdCOAkLDRdmmxLZ7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(56012099006)(13003099007)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009221727099003)(261022105027099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mBGHS6DSJEsxuny3hdgH08paURAFaXgOboECyRflc0yD2GQ3tB9CO5yyX1q4?=
 =?us-ascii?Q?obIhTJMwHX0ofnMz5J/r2BJlDuHFboMV+xQa3Y860z3+RIR77IQbvWPdYlHO?=
 =?us-ascii?Q?aViHz2zbLFWpLlAbd9njcwFzOaE791aiYGgvsyujdIhJD7Dg/QhpjnmYxvDi?=
 =?us-ascii?Q?JM3pxSeInam81pSF6LoIqm4wLndhRxVrWACUjWw2unVYGws+CrvH22yBAC5i?=
 =?us-ascii?Q?p27GW2wX9QEll46H0/7P+mvxpbrYRFPpeJJqFyQstpK3fUyR0/cTVue+G+dC?=
 =?us-ascii?Q?E9Ozhr8lcTYVMErdErXpIRLi9BBYP3qtaQnvJElf/gmcZfQIwojhemdu2Npq?=
 =?us-ascii?Q?girujrK3qeZRCv5P99K01BtCvvUZQccnpvET4jYpVBkv6RfwUfbTkAjNsaTR?=
 =?us-ascii?Q?MPsWOMNpPpLzRU8mM07QoVCzVNiEiDasHj0kRjcBBqH5JUfnZfqCISe37QKI?=
 =?us-ascii?Q?ulhTNmtzW6u4G391GkpHqfxTnq72CbiGDgNhfaT2C89i4HsaibDRRtCNDEpq?=
 =?us-ascii?Q?VPVvVcyquHPMStyQC4xauingXS/wj1gkUzQGNVrDYySfSbManXes04kd72X5?=
 =?us-ascii?Q?iXEhCZaY6BDDYry8QgADg32B+/vAedEmESLka+9gZByqUQUF31IdgOv7Pk/K?=
 =?us-ascii?Q?II+rlxc1fHeeoXB0pL4r7L47heewpfFZWUdbpwEo/U9r3fdDL72GZigKMtfr?=
 =?us-ascii?Q?kB8aLObuNeqH/qjBlXpAyGmmaL0nOKLRWr5dCDYTAv/gbnPkL0R3oW6MHIR2?=
 =?us-ascii?Q?QBU5ds3uZqHULNSVKrkF6LKivqarJbj+146i/cwkNWdiPKEeQ50czyo8Yuj7?=
 =?us-ascii?Q?MmqzmsG+jUqrx0SurF7e8qmwbmMUMFdpf0ct9fZrqR1le+Hp2qBwqmZZmOuP?=
 =?us-ascii?Q?0TG0CvSZ3PpZLRuE4uq2hh7fYZruLQgqNVUnF2ZV8p+J7vLPrr716UJqDxaT?=
 =?us-ascii?Q?sOwC3DRoi1oJ2buFAFtjRJQls2V5e0qzY1Yo1QpgjwKM36GJYI67qZaDwE3D?=
 =?us-ascii?Q?BH26k/HOdbQgWt5EEC7Z9ITix+BkTpMRHJS2nsW1M9mDS0gjFH8He+P3qUiO?=
 =?us-ascii?Q?7MMvVTEVS8KTwSZehDFhTJJ20u9r7CwSsF8neMYBA0tYE3EXQkDuKhtp81Qc?=
 =?us-ascii?Q?1DomiS5ISnQNV2d4N561RdLS7Q0Ir0PRmikoxoWGkmdm3kjAptcF7U8DGDR/?=
 =?us-ascii?Q?mRKtlMonfONDSdj4xUsryBKv0qc5afD7fMgG/RwtqHILwucZUiaLxqoP/Ivw?=
 =?us-ascii?Q?ZTkye4ThHHcGCunPnqW5LX+E4ExdevWDapXaggfBxtEbUQcnjGdYJPMe+0j9?=
 =?us-ascii?Q?uDgMKw3tTg9dZs2rX/Z8g8//KbMXFA6+OCABKi50RKSH/2OkjAruMpsudYeE?=
 =?us-ascii?Q?PoUSUqatBnFQtd2CFV0siyDTKpJX6eIYjZZd5pb82Uc1BOoDLLMVPQADKSNz?=
 =?us-ascii?Q?v2EEvzpks8zrrEiRBe8mw/F7dHvcC9BqXhn75OfwELGmYDfcnDbu09G/V1NN?=
 =?us-ascii?Q?+Rh4tzMxmzCCgnoXb3gnhwBmkkfG9yfNzwULe8mGL5660pMfpYhXkiCqW7Pl?=
 =?us-ascii?Q?PA3vafIDjusXG7XrhRl5e0oa2QH2z39Ju5hs18Xn6ub/hiCKOAiJbFOV6X3W?=
 =?us-ascii?Q?AGk3gsNyoSvM7EtrDIMoCRAmIS0z9L47zDQ4V6DMMdXXjtURaQG7joqOb2Mu?=
 =?us-ascii?Q?ur0xbESfG+LlLbgcO339bXC8PNU6cgP2L3rtqCNi8C1JZnygxwcWhdXgRs3p?=
 =?us-ascii?Q?5EaEyr2VlrlLXh4ftmzWI42YjLvs7v6690TSHSzE2dKNEx8zxaIW?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8956b8e-1ca6-410c-22e4-08df567577f8
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:24:23.7173
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cgwg/yayecBiFVCZTzVA6O1sUJQ9GPv0DmSyxITwFLzl0Mg+ANkjq2gY5tNKCjDPu0BPGOCBk9ouqlDPBP4n6vW10KZKhKumJtYI1f+HPwoapbMvgmteld5O7HPl/RkS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1328

The JHB100 SoC includes CRG (Clock and Reset Generator) for multiple
subsystems:

The JHB100 SoC is divided into multiple subsystems, and basically
each subsystem includes a CRG(Clock and Reset Generator):
 - sys0crg/sys1crg/sys2crg/
 - per0crg/per1crg/per2crg/per3crg/
 - voutcrg
 - vcecrg
 - gpu0crg/gpu1crg
 - cpucrg
 - usbcrg
 - host0crg/host1crg
 - pcierpcrg
 - husb0crg/husb1crg
 - husbcmncrg
 - husbd0crg/husbd1crg
 - npucrg

This series adds support for the System-2 Clock and Reset Generator
(SYS2CRG) of the StarFive JHB100 SoC.

It continues the JHB100 CRG series [1]. After v6 that series was split
per CRG to keep each round small; SYS0CRG and SYS1CRG [2] are already in
clk-next. This is the SYS2CRG part, and it keeps the version numbering
of [1].

The reset patch depends on the "Add System-1 reset controller support",
which went through the clk tree in this cycle:

  81385ceba340 reset: starfive: jhb100: Add System-1 reset controller support

So, as with SYS0 and SYS1, both patches need to go through the clk tree,
with Philipp's Ack on patch 1.

This series is based on clk-next.

[1]: https://lore.kernel.org/all/20261008123338.11081-1-changhuang.liang@starfivetech.com/
[2]: https://lore.kernel.org/all/20261128083554.2993-1-changhuang.liang@starfivetech.com/

changes since v6(sys2crg):
- Change RESET_STARFIVE_JHB100 from select to imply.
- Describe each clock parent with a struct jh71x0_parent_data. The clock
  table is now made of struct jh71x0_crg_clk_data entries, filled with
  JH71X0_EXT_PARENT() and JH71X0_INT_PARENT().
- Drop the ext_clk/num_ext_clk/power_domain members of struct jh71x0_crg_domain_info.
- Drop the CLK_IS_CRITICAL and CLK_IGNORE_UNUSED flags.
- Index the reset map by reset ID and drop .discontiguous.

v6: https://lore.kernel.org/all/20261008123338.11081-1-changhuang.liang@starfivetech.com/
v5: https://lore.kernel.org/all/20260930124317.5648-1-changhuang.liang@starfivetech.com/
v4: https://lore.kernel.org/all/20260920120044.194901-1-changhuang.liang@starfivetech.com/
v3: https://lore.kernel.org/all/20260807112923.191627-1-changhuang.liang@starfivetech.com/
v2: https://lore.kernel.org/all/20260508053632.818548-1-changhuang.liang@starfivetech.com/
v1: https://lore.kernel.org/all/20260402105523.447523-1-changhuang.liang@starfivetech.com/

Changhuang Liang (2):
  reset: starfive: jhb100: Add System-2 reset controller support
  clk: starfive: Add JHB100 System-2 clock generator driver

 drivers/clk/starfive/Kconfig                  |  10 ++
 drivers/clk/starfive/Makefile                 |   1 +
 .../clk/starfive/clk-starfive-jhb100-sys2.c   | 113 ++++++++++++++++++
 .../reset/starfive/reset-starfive-jhb100.c    |  37 ++++++
 4 files changed, 161 insertions(+)
 create mode 100644 drivers/clk/starfive/clk-starfive-jhb100-sys2.c


base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c
--
2.25.1
