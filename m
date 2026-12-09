Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816260;
	b=pKx/iNUj+StyrzCffTuftel+YBWH14JFL9SRNs5X/BqiCqElnkbe4GpBlmTWBYXEpn2h
	 S1Q4NV37dvZ4SRJjdAvB17c/3qz9y1ENTdi2JPFmJUoNIy7GLQHqJMiMUrj3MR4kR+DJC
	 zbnD4cV+kKcnANgM0T7NWjsTBefsU/ahz3GuYNqWjm018AtQs+pJukqehyBRKfw1+ogHj
	 a6P+xFqHCQueSR1eVhBiOHB8MHYOQWBLVUeoAftSaN/HjT7DSPiw7+9lyFvfZj/k4TEdy
	 s8Lg+JISWKUO34+I82kII81P0pxMB/WfuUBlsJmWNWNc7XzIiukd5drMGYNK7PCTNrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816260;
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
	bh=/o99lyCX1JdLwPxm9Kvs8x7wZQZ3UQZ+HF3UloA2/QU=;
	b=Mh242aNblaucdvDJeMScVP4i2e2fA61UVLhAIfy7S7GVmNgZ1oldsanxW74OVvlacBTJ
	 CJJZWVYihAXVdFxdMm+zK1o9wUB9C6sHqUG0BfSRNCa9li/WkEusWoA7w9fvhrlUUHVyL
	 y5p0GXw1BwB6Zf7uFswzA2m39z8eawobV8I9bnAYXZx21AUUTw7YyAyAFoqa2EJppGP/j
	 v9pxcSJE0Pv14pduBVGWq2l1fUJJHyJcAqxCjqaQYNqgAtWJScCYhhDDn8gMKmedRobaH
	 8JjXjwe7RKBzgh2MTLmJFy5Z6FUTo+/KcfKeWGRvn2dwdZ3J76kvF8rdgwCtQEkhaEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CyGWUjoh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.33
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011033.outbound.protection.outlook.com [40.107.74.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA04606A68D;
	Wed,  9 Dec 2026 11:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA04606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CyGWUjoh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZR9JdvBBbknINKAf8ZqYSV/REEtYnbhu/zxXI3TnDD719iuPK9WbPDxVtogKQKnt+qIj+PBNLL3yTaH+P3IfstTRujQM7ObQ/LhrjEDvj68THEI4QKawgjebNYx1c80VbLcqVec7DsGnVYAOe3nkSLK7U3DzvOqy8VvGKnDs0yhekCLtnzOe7R1G58T9OhcPA7h1YWX013LaIaz0G02v/xBytqlkq7KDvmCe7ETtUkCgvVHYCeLGNBzJ2NyAAQ38jOHNXohpkrYwCVjR0oKVxeUcGcSqdxeTQdcmzigal858noc/1ZvjgvcYYEHiXZlo+i4So0Ok0m4l7Leb2jLGsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/o99lyCX1JdLwPxm9Kvs8x7wZQZ3UQZ+HF3UloA2/QU=;
 b=v5weh4PQw5w7huF69maNX+pMLvGxQW2BvPJpxlw5eOZqV++lcV1cSCdG2nNP1evHYJ2+3DdftLecHQrHXgZX2oRS3MKL2vNvvq+AZIX+U9RwC4qg+nHF3gL46ndvz9E6DkTVF4pVNgwwxe6pEQCmC/3c4ZKfSHgqgG8KM/kMs1VXRm5kr2nr1R8sw0VvIZvth5Tzbp9sDWd4K2xhnd4KAqkg9ovd1OOC2legNeP7yjXJx1K5nrBgUG3ivUZHbm1OdD9NeU38svz7Zt/22i4oi3NIIDY+rOSX3aQN1cr++GrGuQTWB49Dc36TdSVIAGXX1qWFNvs9pXqA3HaDepzkAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/o99lyCX1JdLwPxm9Kvs8x7wZQZ3UQZ+HF3UloA2/QU=;
 b=CyGWUjohJNKdSHR2obyMuEpwj8HZVwFs19mXOsWp3gK7VEjKMsAHPrSQpEngHuRJyp69p+vzlieAfK1mXRZIND67gU2VEk3M2hfY/GwjseUiLUhP0nC5IQPfQtqj5aHKQUzjjUeUxfAXNM8TPKuePbW2j60m0nlFumjw0I1wQxc=
Received: from OS3PR01CA0068.jpnprd01.prod.outlook.com (2603:1096:604:de::19)
 by TYYPR01MB12963.jpnprd01.prod.outlook.com (2603:1096:405:15b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:37:36 +0000
Received: from OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:de:cafe::c) by OS3PR01CA0068.outlook.office365.com
 (2603:1096:604:de::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003C.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:35 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id A574E3000224;
	Wed,  9 Dec 2026 20:37:26 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:00 +0000
Subject: [PATCH v4 2/6] i3c: renesas: Drop comma after OF match table
 sentinel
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
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-2-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=1034;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=ATAH+vQdCxnq7LdGTCbbNvUka4h7G87AK1RFIAXwxgM=;
 b=ntY4w7svJPG1hQ0aKSYEwsHw53mb+aNNOrKg7Mxi/IY4aYu1iS9pxs8+Izx2FdB8pRkQeQWML
 djEPBmKQ3JPAQo8iJMh+qtJTHmF8LsrZTFIh281MeqEq8DawkfqPeIp
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003C:EE_|TYYPR01MB12963:EE_
X-MS-Office365-Filtering-Correlation-Id: fc9e9618-f028-4b42-752d-08df55e8d222
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|7416014|56012099006|11063799006|22082099003|18002099003|921020|10067099003|261022075727099003|261021121427099003|261021123027099003|261009221227099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	+uo7tnM34Lto/VBk/KDg8oLdT9IlcwVh+KGO0jORerjXrY49bqBVfVN+uJ6+Nm1eVNjsknQtCFQyR28TdqOjexL+2IwiuR1i0eTNHtrX3MCWxwxshonn47VgsbYNgbdLsJ1dE7fca56haVV/Kfh6/CzhHMFDb7f/UQJywTYPkPUgyGZr/25BwPgMduApcMPc7uuLDtnOAkqqTq3O5WcZA/9Sq7FYpaiKdeOe8WvfUqeTx67c9YYffsGDCyzI3ZG4hH5utAiGt3/f0ANdYUHDhJ3R42k+wjLUJtmnFjjctWJfO+r6vOGk1zGun/mu2xY5dNKexm/kS0fr+UQkykxgqTjLNKTFBdhQ7En06kNxMOyA1XBrgOSE81jezbsIOaST4+TNQWT87VCzhNYfwRryXpEQRxiDg2W52JKLBH8j7s88fDfhy6ReSbqCrRQV+Dt+V80b/N+ZwlwIKCmCu/sgunGimCWpVpPW5Jy3fPCc8BucZ0cEg5LeA+iYk2BjDYCU4xWO48Ecg6J6Nz+QNZBB9VDfEMvRyU4wnFpkcHNKM0B/bjaYnHjX6qxWm5JvJiCgCO3NZWxklNPiLckS8ZhkTBWB8JD3g6/orO/OuUFkB1RzWqqeUeTLk3jS0/fQgVHpdeH5nzBNwRVd+jAtI/9sdIt1IrXLG4nfy/6m84W8fAdtk4u7WbebkqYMY8FUs08dHelhrScvgaT4w+Zl3YWJWQx4mLIWNFz7yK9STb8h4K0VRGLXfDZpCmhPst/EEcSb
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009221227099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	duq1L4ZP10r616tme0UWoCcG2iBz6NO9rrpOQNUpeWzdr4APNUEzIxXGFxwMiXwlBIEJCx580xFHgNPrUMKYPC1Wtr5MA9GqsBjd7rsRf5IjWodURvRv8twAxpGk7zNg8g9kZBItNxIeJvEKakRJM7THY9JqBTitwqBPe8DX3vtPKGTmJ7qWUJJZjjV7HKXSgCbulPwqWE9JZbvqoDXjVTYYcZnVAASHFHWtHi0VQkr0zFVf0WoeJcjP3Aj7d0EnwW+eUejOGYRttpvRbLbT47JVOjSWYPY7dBK5X68uMHgRnobmzgyBIsoOezy0oGHEXyKFyHmMmciqB/LGazli+Zy2nzW3xTSCY5uTebXo5AF1yAV+m4fuuh3dkOh2aGaFIrjV74q5XnKjygSM/6yvA/fryWYUDpau/J03WvuBNttSCdgefHGweR3SYgGjPtLa
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:35.5508
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc9e9618-f028-4b42-752d-08df55e8d222
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12963

Drop the unnecessary terminator comma on the compatible table.
No functional changes intended.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
 - Picked up R-b from Wolfram Sang and Frank Li
---
 drivers/i3c/master/renesas-i3c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index c92d6fb4a6fb..6eaff56139c6 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -1626,7 +1626,7 @@ static const struct dev_pm_ops renesas_i3c_pm_ops = {
 static const struct of_device_id renesas_i3c_of_ids[] = {
 	{ .compatible = "renesas,r9a08g045-i3c" },
 	{ .compatible = "renesas,r9a09g047-i3c" },
-	{ /* sentinel */ },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, renesas_i3c_of_ids);
 

-- 
2.56.1

