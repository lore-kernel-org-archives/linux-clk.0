Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390571;
	b=CnhF4/u6TiWLURzm/5PpVJ6egA7vA/sk7t6jwy/PQPj0VogyTfNmtFOxtMI9pON11d/n
	 RO34FeOuK+3ngD6e3THakddMbblEsZ7aQUfPuBY28o4aPP9c0V9fz5wzZE9zxdNv5W6rS
	 4ZeEmhVeFhl7D1enEXDiXJlvxt7k+yH9vHI6lI88gUPzFspyvxrh0/usYhllT4ebQeT5e
	 y8FgyXanuKkslwBqUTJDCr8zN9+nTza1AGcml0gZI4iSlROKKgl7BXwZJTe+QWuCaJJMO
	 9yT/6ThE0udrJ/IuDCylynQp5vbgYx28rttrgtegk2c/+ergXM8xnUqsBr7zGxn30/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390571;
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
	bh=l9S2kroxndzxX0C6vPQPxjwHP7jGQaLvAh29xrqazDA=;
	b=UHUQhGXUB6cUfkBN9ea7TCk//5VXi6NHd9PqXfyih5zOcWtYjTR8tQEmSj/xRfPKnuMg
	 XB4/D6MbCWy3tuDDSVsDOhQzU0HZ0BkRx8XWbEXqsTa9mVkqzUlM3Lk8SnpeXmaw+vHqn
	 woZOWnK7efUVFzITkpaa8DxV9bD0RfIUTRy4hX144LrCXXqWybFEWP4rT6apzneh6ei03
	 xHzj4hWALsnhp3NBCKEMYHl2hvkAeGhdG1z13JUEXrZRnIQjZ9xplccKy68JOyCXTefBX
	 63x3sc0VnqEPim5ammZ0HDP8sfIOTLnQXUi26g/1uuP7eS9kK4ASPceNdpUsJA7ik+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=W8lnhsJ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.33
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011033.outbound.protection.outlook.com [40.107.74.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC513606A332;
	Fri,  4 Dec 2026 13:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC513606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=W8lnhsJ6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ai6FD1rkWMqa0XeY8f+16DLZaiVopnnEw6G+Nu8b2namcF5PXjPC4XhVxd52/psO3In0AdsEWyH0W5gI4LuTX7VCR1JFHFpRGsKQy6EA4Xa1vQ+cEe1ldiEyvbgIy+9xJp40AUcbQW9Nk9Aln7y4O0sHdvHEn0Rp+UiRoKJgdQ642Rzq4ITNFnMdH9MHwrMa4i28kmm7iYRTgpY+Cccvzadmom+SU+aB/N3JxgthFpj9/lrGBWuyZagOAcTrdpv5ExKxIOmq+yWTukmYnd3hjCA5xXB8jnDlDpJiw39gscWAW76bOFYbO7nxfHzM1SC19R1D4hbc1sPiOncwV5XpGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l9S2kroxndzxX0C6vPQPxjwHP7jGQaLvAh29xrqazDA=;
 b=XaH3nxYD1CMEM4okfsg2PThQgxrxuVBBT4VO3EnA52vFsA5hEbwpIsn9/8LCfQUfHpRWx+GrF6W0WkF1gPWyUjHO2nyJ1FIayCVXE/2F3hyBpoo7XEmhd0k7KgqRTnJIUchSwnjFWVhrKBSwjqTu7ynJ1Xu1REhv82lXZUGEsvqoWcr4D+4pArrzucYayZ8D0DndTSlvADwBS13RZogroRzjqb3OocoN/beQweH+q80CQ5PPIWgRl/gxqOKEY5wOXrceuUj+Nu4fJVYJNv5LcUVM7HJJGnMEh+/g0W2g7JYojGdN/0fTi13gov1shhsUMXGRKlsoxDrDLa9k7cjRCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l9S2kroxndzxX0C6vPQPxjwHP7jGQaLvAh29xrqazDA=;
 b=W8lnhsJ6SvpdjZrfOIpj2XSIaJG5XgUJ7wPT81CbsrV9IlxYxOfUxz/TC8albZGYn4XeCegMx93zxRmwkVaMKf2VMh1AUv/YLT3MzCew3KvEGcHlJIi0KhI5XyJTtcJjG2P3VXEDIY9vwRGPtH1OxM5yYDskUo70ea5GIf4noEI=
Received: from OS7PR01CA0146.jpnprd01.prod.outlook.com (2603:1096:604:25c::16)
 by TY5PR01MB132297.jpnprd01.prod.outlook.com (2603:1096:403:52a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:22:46 +0000
Received: from OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:25c:cafe::76) by OS7PR01CA0146.outlook.office365.com
 (2603:1096:604:25c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:22:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20E.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:22:46 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 9489D300020C;
	Fri,  4 Dec 2026 22:22:39 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:02 +0000
Subject: [PATCH v3 2/6] i3c: renesas: Drop comma after OF match table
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
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-2-f502c6f6947d@renesas.com>
References: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
In-Reply-To: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=1034;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=d9Bqbyh5N/aRJ3PUPyHccrNEw9EZwuZOybBXAwK76QY=;
 b=ysSEkhPS+kY9zTTxSGQ0gUxT7Av779sQSXbB3ZtTk/fsUToe4TLyo0mGHqEETJ5pEmucq5cd6
 TNGBEApkbmjAQM9BdVOgFyQLeDSyRsX1R7ZCGPeEea2lV3a6EgPbLVN
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20E:EE_|TY5PR01MB132297:EE_
X-MS-Office365-Filtering-Correlation-Id: 3938f4dd-029f-4942-931e-08df5209afb2
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|921020|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	GoWyPPxRjvNSCU5yrc4fKffEfeiGyiCWTVEz1nFEJs5d228b3Sd8xmq/bV5DW6ohvGcVTLGZp/leUTShBHDJG2li96lMi26rwoKMTpNvJChhYBOsaAtGw+ZUTyy+8kcUdO9p71yw4dAyy0lnZcqhMZoC+omo9BDwyZOrGF7tnIwFBVrdH9OX6NSgEPa5Avu419o3Jx7EeiQE7EXGgCskyDlMaCD9GwdkSmMsTCkWnc9+uS4Cmr6FLchnTiiMJUr3vz2oMCxHixbRUAQLTGk+VyczQGC8ylWrKv7RY4tYZ76iq1ciCryMX9Gz85pGKe/D83Rc1yksKi6QEESOAor+kVnScu3HxvPGqucq6Z2oThq/7LHGuXFqn7MuZnmi6xDdxd80zaQSICNP3hkcK9YK+vPReejQIIcOoCgHkdEvlZK5cP5Sw+wl7cqcG7J4FXRz/2INpghwvFCIpZU2O4RZ6klcgiM7EYqYGTLB6GV2d/UlT1M7sy7t3FxQjlA9sHXPTaPMB/KKaQLd3lfvVrFRyPGlUoZKlexoLxz9AN+PNKxTBfn3RtH4yW6RuHtUDHTur6tIWzpWEdVQrVv8K4t8pnu+eYASu/++S2FggP1S+kDPVH935XkI3gfjG31Fpsh+pC4wqOvkotCij4fUNo68hdbCfdrdBI88TY4NtU4psq0YLYzemLqhpxiqaEvH4mW0wlaFQG82oMKTebGBW03mA0LfIw7HBygW4PRtVnaJ6PuKcC4pXrqxL97mnOKOCjbL
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(921020)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vXJiEgEDgp7sNOj5PXs8qZ6+xFOtJlrrYRCwct4b9y2wdKy1m/GETN4BroegXwBW+NG29PbtDkQU6WcrL6qDZAKVfCHz3G/mZwsXLTw3m4kx8h90OxO85W7s2vlyGZDuJQu5Kr31xrNuNiFJse+AEAXi5GpZrBEmlbUb8oUt1ul00O5BIBIqB3D1jpAkXf1y24MTnxU0lHXWz5J9ywNN28QVLz7xB3XrPdOTqDDJku1bVERClAhgWGa7JeAE4iKclnJRfYiH3YZamPZkyLi1PTJhbBnoRs3mZQ2/gmv/9mkYSQ3B4ptrCVJfk/mhgGuk4OS/OhU2kOEjmDDxM/5QznvPbkOf84kRgDqqxPC/aKzXkRP8JgWD1XC3y1i/VbeRE+3ILaRfNUhDcc4f3JRlZyXRzDEIHhOyn8bl/nZ7rQVeBzOsCqkZOUvAhE//MpvC
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:22:46.5167
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3938f4dd-029f-4942-931e-08df5209afb2
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB132297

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
index 9ae901008c6c..61991092ede2 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -1623,7 +1623,7 @@ static const struct dev_pm_ops renesas_i3c_pm_ops = {
 static const struct of_device_id renesas_i3c_of_ids[] = {
 	{ .compatible = "renesas,r9a08g045-i3c" },
 	{ .compatible = "renesas,r9a09g047-i3c" },
-	{ /* sentinel */ },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, renesas_i3c_of_ids);
 

-- 
2.56.1

