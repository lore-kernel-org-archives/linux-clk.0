Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421362;
	b=cqPe2wV6/Dkt6s5cqpai4drOEEyZUHO/7WI4YImt7AshLhYE36DUGrqU1IhwNvFa91Dr
	 LLmVfJJW0/EMGVdtYOCLVXvCI3qe+RrRhSg8GBNSU0fQBkOjM1JnebOqvDmeWe8L/szlC
	 9f5p5MQ8UPmNOh4urSQGo1vsHwEKsCErQcAcwix7M+/sVw22Alt6zs1JUGTqPuRpyfqbz
	 lZuW39+o31WbgNVv2eL+Ppvfdg1mWlEJxB4HdGuNKwII2joQc6BFOxbkPo1zINMYw23lT
	 k+TacE+MJlZwPN/5Zmmn9vrB3jDqxKAp+c6msMIpwpNt4sBAYD71JG6TO2Tvfs3SyaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421362;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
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
	bh=BM15vvZussrenFmSZN1FdYaKWm+ljKCyDPop7uPPctQ=;
	b=HMHiOfuRexxaqwx6i8LbRkdfrVYZc9G3OY3qs7xaPYBm8MEViIISVoO7MKCEYXSuts9C
	 SlOo84xiHm7j6f4z7FAb5BFhPjTUTDlp/U9JjjomEONM0oXXgIs7wYZXnGmPyuNtW+FsW
	 mDc/JKiOeNb4YmuA2UwthnoiaIIcPPu1wz/RcDFc7Gu+9LmCQQZlxtbKTUCmhQGk7mn2c
	 0QMH+6wwTkU+vM+lrc1mJqsJauCJl59CAjNHf6B292xpxoQluJ2u2RzZ0IYqUpOTk81yp
	 NTNjj+Va2MrY4gnG4MMy5/FdlOl3zJL5UWXj4EsoNJjyc4SRWopF8OyQZT/uV9V2Bmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KhWYQtId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011030.outbound.protection.outlook.com [40.107.74.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D789606A31D;
	Wed, 16 Dec 2026 11:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D789606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KhWYQtId
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mY+YKqAHHEn95oGK7cy29yt2P8nok+Jz1ROQ2jZ2EoyHwvVZ4NKWXC0rFwbmjyJKHVITHmw2FHcd2pvNv8JSGZUjOC2KYzMfEBNNODsfKyRmw4TTmpNP+Qu+ThFqzmuFhg0mk8MzIMQOKvJft3x/AbhBtWTyzv0iW6a3Ybxp5cPKzQrdPf3ti7GB2qpvzuB3w9iojwS4zVZZX/r0iG+FP1fTsas0anWo1evd/PdpcEima93zVElaDTY/1HgWV/vKbEvyzGdsp9X79PrlfoBlMT6Pypr1/2guMKST16P4eUWmp2Snc/Y7d+B6TQS45OWjepbtBxdAutjy3kx5McM1Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BM15vvZussrenFmSZN1FdYaKWm+ljKCyDPop7uPPctQ=;
 b=VGQ/TwcOUGwO6UuoqwMUVYaO77kaC/epkzzOijaqANfCM6UdnOgKn68Xa2CqWrj0MfcdN+wPiz6ugUfw37jkq8Cgfzzxf8OcFHGWiXG/JoC7YnXTqdni13ZMhVsDLS/SmcjUUpOLfco8eVVlMqf6nUhR/za3EMeO/W5IyFekTv0t/q8jW8jTV3Q8ySgZjgbAbKzZ7sKnSU317NIVM+JAq3uzh3859aXAjA1lKeeh0dSCPdRRP5246ZZDk6dbzJf9cDwabu4Y4Pq8sSm4UWBT1nGAIbAgTzp4LXLy6+Bw2PS5k33GCTKGGtYIVABxz7BXvSrXaAnDlV5OHQXxlo4etg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BM15vvZussrenFmSZN1FdYaKWm+ljKCyDPop7uPPctQ=;
 b=KhWYQtIdWkVKCefTGPkhwqChEJCFAEwgwrZjtTpl6IjOuBnj3gXxOCtieNA35TvhH5f0KhMZB32LJc3gG05O5kP4CUxsND9z9yCL1FJd0jnOfBICcILSWkHJO/C2yni54yU/9cS5maVMEWz1H8IleODrJvXhIiQWmvfd1zZudB0=
Received: from TY6PR01CA0020.jpnprd01.prod.outlook.com (2603:1096:405:3bb::12)
 by TY4PR01MB17263.jpnprd01.prod.outlook.com (2603:1096:405:332::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 11:42:39 +0000
Received: from TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3bb:cafe::3c) by TY6PR01CA0020.outlook.office365.com
 (2603:1096:405:3bb::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:42:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4D.mail.protection.outlook.com (10.167.253.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:42:39 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id C0DB6300024B;
	Wed, 16 Dec 2026 20:42:32 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 16 Dec 2026 11:42:08 +0000
Subject: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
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
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=1018;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=A3BjF6jT3Ub+d+DcU6qdZ/Scae7R1SfS2ZCWl5rOwRY=;
 b=3JLcwp3EY/ctb8qoB83tlHT5iahkkDHHC28il0ztTkUUVDWDRsG/Ko+VzPqLEHRFzO6QeqFnS
 DE7caOlI813B3JvUyY3pRw6+G4ai5Rvomf5F2iuPZg7ntO6QfUXlu0f
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4D:EE_|TY4PR01MB17263:EE_
X-MS-Office365-Filtering-Correlation-Id: a6a93913-eca4-4096-5b13-08df5b69b032
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|1800799024|376014|23010399003|36860700016|22082099003|18002099003|921020|10067099003|261009223027099003|56012099006|261102123227099003|261021121427099003|261026121527099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	T/LlnzcTt2S/vVHaCtZhB+uy6AGmonr0Go6a3mw18IwdYvPM0S1LtGtZJR9TWJxbBUL2bxaIIcjGx/cYMbC5V54CxHu6uTJk5PCib/mgDZfjBOC9ZvirlqVg/PT0IcL7mqJ5mTppl9KqHz/XB17BjLmsc4/ODPj3MMUow5vuWpW6J2n215q/Z8U9Kx/tqAk24xWg+SL7jNQvM5SF+OXco/8w6T5HhwYqI/pQHYVD0kEoPZUmnRiGXYLvzV9Mg07y2pa7mjTpH07v+1c9Ne8p8XZdVZRII3+CM8J+Ujno8spfDMsGoKoR09vgjyRLB6n0mSYPLoupY348oZzU20Z8pw1YJqaYuE1apuweQe0Egvxyiwae+FipRzUtdzocMEe82sAPewQT0nNYfe65iCPns1IzrhUz2gHXPs/gRWILOu4Uu3vL8ZcL9J+vkJS/a1CCOrCPkMLw5KmQR8kxziPlzrzWj929r8nESiTyEfW0UZuIpAGEK0rBB8Aj+SajxzOoz0mIYzcatHHkOCvWpv/rfMVI+duO4sT6pRqikQMOhjwnFO7n+uESJjupoTRQ11TNOIoq4fBaMO527pG32+cjy4IopLlVQE/ul2TXKLgvv/EK7CLSeYO+GuqmbNC+PJC0SMKORS4Yc8zZfq9/zwpyB2b4PI5OU55oBaAiOoZDtb50clgtgCvAdZyJMJrcipbPB/0djKv1sFhwWPdg4O30DOmP8foqyAxvRKyNH9SKz/MMYc1hXQ3PGX0st6lvPz7n
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(1800799024)(376014)(23010399003)(36860700016)(22082099003)(18002099003)(921020)(10067099003)(261009223027099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HQaMLAAzC0YNcPloRd/li9qdU+Z66r4RetPmgV9GRdFyeMXLpVxAunji15Zp1n9ee9PBS3haz9QscNi0tU0W6usk5XSvyClvqTOR6PN9DNxXFX4URKRtsSd49Xsxe+ynWeKGPBWs9YQ/kGTvfvt2L2H+hanFRqkdeSKgYOFFBehFYLvmDTm9IPhGOkdgSTDLVgdxkPKVOE57eiLmwTEbTo0FGIByfjz7oSvXJqke+m7e+tAYyW5A8oknGHUekOG6gD7gCySiYWToYjN5NNWvCdOgIVhtlqYpcB83cEHBGBdFhXA6ytR5ZcDle0OAkXvMh29PWeHXDuQw96jpBHol2iQfgxBfQQHY+HbeYequrfhr4f+wvrbW6CgyQmYxnX3lOeKNao3oG2ktrUaC22CPAVONNGtmBQkA5yT7Gq6gmqVGxFV1+kZqut071+7Tvh7p
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:39.5173
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6a93913-eca4-4096-5b13-08df5b69b032
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17263

Document the CRU IP found in Renesas RZ/G3L SoC.

The CRU block found on the Renesas RZ/G3L is compatible with the one found
on the RZ/G3E.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
index 47e18690fa57..8ad70cceb261 100644
--- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
+++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
@@ -24,6 +24,9 @@ properties:
               - renesas,r9a07g044-cru       # RZ/G2{L,LC}
               - renesas,r9a07g054-cru       # RZ/V2L
           - const: renesas,rzg2l-cru
+      - items:
+          - const: renesas,r9a08g046-cru    # RZ/G3L
+          - const: renesas,r9a09g047-cru
       - const: renesas,r9a09g047-cru        # RZ/G3E
 
   reg:

-- 
2.56.1

