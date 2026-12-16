Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421350;
	b=Lck3udt5a6hqNhJW2XO+SHscRnSkJysswyuV1d2dHrGv6EGwb5xL8kv21gVuHlE2L0Q2
	 5fVmFT1INQn/CGRgFE3ZN/CPIe7CanFFtHuOZKZk6tyuILJrBfZHMF0+M6cqX2FxPXGeg
	 MuhOq8871QqB4TGJ3B5kQE3nK62Y4cY5JtR5vJon+Za3m/uXxMYEsGWujZqk4gAeMxugb
	 1TmG5oS/A5oLwg2GBuC1yNlA0iG6IEtbQtoMTF23YvHxCTcqofHqfS6heVRSm7mG+9ZKR
	 1z0+mB+hNxAy9aFSrnljEgJ4do4HNQNwOXBa00mkSnp3tCb5dEPfvh3adP4wvP/Q+lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421350;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+4UXXx7tuLzP/7DGe6QOBAP0XIpx0Q7jKHVscNr3K6E=;
	b=1pRLgX5m3cAvhURYpWCN+VZrFiPN3caBrE1Y/THJ9B6wCT3FWJ5MLfWpjtNdqQYZI/XH
	 3vbq9r3d+nGsBtasnghGshxC9jl4U/c0c+QQMrM3L8CbCPpuR2mOfnLCuYnKHZ3yB62kx
	 2Ps4DfQYUUOxeII3XYPauOosyc+hgQNJi3S897Nrko4TgAd6jLnTI37RkkvvMBdn5l303
	 evzM0dhW4izuhmPX0gbIv8xJJACZbe8fFTDEoSYp4mKlDodjJbFVmvIZ1g5pN8wQtTi2w
	 Wxblj3PX7Q0Ra5MGfM7ABDPOUpRXq8G3THDfP5HQCvQPhKrX+QoJ1zrYtKrhARa8oOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=h3x0FEz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.11
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011011.outbound.protection.outlook.com [40.107.74.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CFE606A322;
	Wed, 16 Dec 2026 11:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CFE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=h3x0FEz4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=arRzvFaJvOQaVgUTJEcAyuTyDLjfjqKF05FIDl4TIX4fUElOw2IB7SFP0kzIIglyJWULTGWnPgoMQXV7Ojxmy2eWztBqS/McKPyt8WUDWn6bAe7BLUu+p6RpXdwOyig/ON7vrRrXhgOkwWt/VSm2stOUBgB1y9u31P13CP5OnAeKjxlKNNHs8TQcJumffE0qN06uL2JRW4pz7vMg+AhSsryF1vlJieHavNZ0K3DOjrBxkXYByQjO9g+1Ac25poL2Z4Y2WzUTEbOWI7a9N1D472o4APNWUoHv1erYBHLV+1BDnnBAxlt+sodsVips3F1b0sF/vcYjxpIbCSeUAgY1dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+4UXXx7tuLzP/7DGe6QOBAP0XIpx0Q7jKHVscNr3K6E=;
 b=nMIQYvsN0V8uj030yJKHnOWi0XPXfYFXe9+Vq9cYYr87qZpBH/wUF193hIQ0H7ZcjD5KTacsRWzrgbpTFe+o/EbouQCaFaR2gqqjOm957lovBpbfXNMyTFW/4rFcDIeAiO60wIsncOEV+bDpsNY60ve2NOt6F+g6q3oNdxT/kW65rkqpA2LjFVb8LC5ucGVkkjl6uo4PBlu0t9YBPSdtiVkYGeB6kalUQKddAslCUnSQAFXp1yGswYddly7/bpuqPN8jjg933Boot9clVpycpZM9DsM4JXEpL/T6AZWNUk942jqA/lvKW0stNbSqXZfawb+VVSS/r4+YP8ftcHgEAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+4UXXx7tuLzP/7DGe6QOBAP0XIpx0Q7jKHVscNr3K6E=;
 b=h3x0FEz4IuCy1EQL+9CKcwPC1ekEqw6up4ImxCmGr45dPoMhqBpIdpKUjrjpgdGJsICPHJKnSvPHm9Kbmcwkq2vrpNbW4TqARhoB5AzKh7CMW9RZcRUtMoyvPBLODjO5YMDuzRAq4ws7YZgwxPc2yMoGY2FhAfX0LYwkTaSE4O8=
Received: from TY4PR01CA0037.jpnprd01.prod.outlook.com (2603:1096:405:2bd::10)
 by TYVPR01MB11294.jpnprd01.prod.outlook.com (2603:1096:400:36a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 11:42:16 +0000
Received: from TYO1EPF0000501F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2bd:cafe::9e) by TY4PR01CA0037.outlook.office365.com
 (2603:1096:405:2bd::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:42:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF0000501F.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:42:15 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 65679300024B;
	Wed, 16 Dec 2026 20:42:08 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH 0/7] media: rzg2l-cru: Add support for RZ/G3L (CSI2, CRU)
Date: Wed, 16 Dec 2026 11:42:05 +0000
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEf0X2uQHdmnj5leJDLhubUi/NqhTEf
 29a+zQcmDmzA1MMxNBmO0TaAodpTFBcMrB3PfYkgksMmKMqsFDChW0SzH18zpajFdjIUti4Cuc
 qL7XyRksJaT5H8uH9U9+6k3k1D7LL1/dvRHqt6XM5a2A0k7DTMISlzVDStUblXU4oU6rS+NooV
 Wp0WpJuqtwi+Ry64/gAvzXXGsgAAAA=
X-Change-ID: 20261216-divo-ssgrlpcsrc-2954-cru-dd7f5a6fba55
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=2565;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=1TpSK1P2NYV8aG4P2nmDbsJlG+u/yZEB+ls8qUMhqgY=;
 b=M4KKcIBXKN4lqh+QhWSL0PbiGWg2GxdCQDsXB0zkj53qQeEgD4e7DKeIyEeuMImKNugIMnb98
 f+p8kJ5JW4iC9nlq3LFDkaeWBJz3iyPy1+QLfaDWBmAZDBIJPSneFx+
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF0000501F:EE_|TYVPR01MB11294:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fc7c81b-28e6-4f2b-1eef-08df5b69a1d1
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|18002099003|921020|10067099003|261021121427099003|261021123027099003|261022075727099003|261022115727099003|261026121527099003|261009223027099003|261009221227099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	DlDxoFdOM0VF43TjsWBu8c38nbtkUGbd9VJgLRIiOEPhQz80VuGv33vv+Cz9zNHVSgdJYPd0zZpPiienIntK9l20H76iqsf/S+pvkuMdAfGB+OUQ9s+7WcXJttwzxYM7KQYj1lTqcygxm0ddN3g59Tt/Dglc6Pi5C4lpzOZVZZeBbNgGtaor8qGXUxN/85Sdxhy0LtXS07DYSla+MWxqjnmMG/MWIL1MY0RvlfSquDqxAcYA1h64qWkSYy1ndtxkh5Oj6e4wz3KeKSH0JzzW1HJkY1kDOASDTk7VbEZ5sHMIzhTCJACnRqd0rPnV22RioUEGEtLnFfczvBuy3giQ06BhtGcy9Q0tKasyqUCMUUkTB2ZJ0j0l0K9fk/s3P5i81YNgoBR/el+FIaPcM8MFm+v9lA7F9r3rvo9Ox4hdxvhNwDnTE8GJLWJUw++C3JRTTcgrdX/J/1+YJRDHoCqiU8P1Z3sIWe3eZbFMp/a1KuWpPrhRPl9w0ZZ3kWaCgC6MzKRYvHHRskjVx1SPZ1WmMf8vQvePpammhQbFiPDG8Df81n/esSdSK+iQyOzsDgO5ShpFsc1OjqsP1Eta2PKbDNYBp0IKr1ZeoxhIrjj3KzjsC09fCsQPHaUac4kcTs7YQ4pDBXz2elYUdwry3NfQxetVix2zQLNm0WC1ETP6kn88xlRMvSWR4ZQQC5PC3j5zdRdv2L9qdRStYNpzWeNwAYT8lE4GJcX7JtQ3OfsrwKw=
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(18002099003)(921020)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261009223027099003)(261009221227099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	I2wM8gTntZBFbfoBb11j5FehWdGXs4N5gPqlzYbzqwYc+UboLO6cj1TcQzwOKiE+RNtMQ9jkxD5pSpmHFcfiFx2e05T5fXTrbH43DcglEvW36CKB+wa0g0ErXjl/tdU5Uhc2a+u8zu+DhZihnNDJjcCufi+GHDG3jO1KdSsOE9jnJ7K7BJZGxCBLaDMQ7vvDaCqBNYr+9H/oSrHFuZP1fPeTYimis+c5QHYl7qjyqh+MAy9Wk6PcAxEmngbip78rhPXgzU/lVBHyeX5BhfL8s1CfdvDUj9JVvY6wlLIJxkxgeH8RELXFbTC0oGus4x5jB+vD+dFbI0BUjwoyai3QGq8/ZpVtsoP0WGGWNQPUBvd5hqvnNCHrY5FT5IfR3CnZVw0UGoKMt1IoVpcDR+UU+OxD7kDxiGZ72xJfGlAFjaSIXMRKXWOFAL9hzL46dcjW
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:15.3923
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fc7c81b-28e6-4f2b-1eef-08df5b69a1d1
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF0000501F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYVPR01MB11294

Hi all,

This series adds support for the CRU/CSI-2 IP blocks found on the RZ/G3L
SoC.

It is split as follows:

- Patch 1: add CRU/CSI-2 modules clocks and resets

- Patch 2: add a new compatible for the CSI-2 block in DT binding.
	   RZ/G3L requires a different set of timing values for the D-PHY
	   block, supports higher maximum width and height in comparison
	   to the RZ/G2L, only supports up to 2 data lanes and does not
	   have the CSIDPHYSKW0 register.

- Patch 3: add a fallback compatible for the CRU block in DT binding.
	   The CRU block on the RZ/G3L is compatible with the CRU block
	   found on the RZ/G3E SoC.

- Patch 4: move bool has_system_clk to the end of struct
	   rzg2l_csi2_info in order to avoid holes in memory.

- Patch 5: prepare CSI-2 driver for more generic G2L-like support.
	   Allow SoC-specific D-PHY timings and make the write to
	   CSIDPHYSKW0 conditional on the SoC having this register.

- Patch 6: add RZ/G3L support to the CSI-2 driver. Define the D-PHY
	   timings and SoC-specific parameters.

- Patch 7: add CRU and CSI-2 to the RZ/G3L SoC DT.

The series was tested with the following HW pipeline with working 1080p
capture, using a local board DT that enables CSI-2 and CRU:

IMX219 image sensor (Pi PiNoir Camera Module V2.1) -> RZ/G3L CSI-2 -> RZ/G3L CRU

The submitted SoC DTS leaves both blocks disabled by default.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Diogo Ivo (7):
      clk: renesas: r9a08g046: Add CRU and CSI-2 clocks and resets
      media: dt-bindings: renesas,rzg2l-csi2: Document Renesas RZ/G3L CSI-2 block
      media: dt-bindings: renesas,rzg2l-cru: Document Renesas RZ/G3L CRU block
      media: rzg2l-cru: csi-2: Reorder struct rzg2l_csi2_info to avoid holes
      media: rzg2l-cru: csi-2: Prepare driver for more generic G2L-like support
      media: rzg2l-cru: csi-2: Add RZ/G3L support
      arm64: dts: renesas: r9a08g046: Add CSI-2 and CRU nodes

 .../bindings/media/renesas,rzg2l-cru.yaml          |   3 +
 .../bindings/media/renesas,rzg2l-csi2.yaml         |  23 +++-
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  70 +++++++++++++
 drivers/clk/renesas/r9a08g046-cpg.c                |  16 +++
 .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 116 +++++++++++++++++++--
 5 files changed, 219 insertions(+), 9 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-divo-ssgrlpcsrc-2954-cru-dd7f5a6fba55

Best regards,
--  
Diogo Ivo <diogo.ivo.sx@renesas.com>

