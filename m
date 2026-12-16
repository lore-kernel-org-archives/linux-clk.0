Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428775;
	b=kquZmwsUswSv4pl8SAFMvJ/htLpOIYFYKjCxjy+BAdHs5Wfj+fEKbOept0TPb9ltsvYl
	 TGBHl/KfqoU1APr4uMofkBwJWSkz62tV2EUOIQq/3WwXF5vwIexQ7e4Fp4AtA6Xd8QuQb
	 8Q3sc8vV69AXo1QNtN/khFWYH4oVj+IBFLP4t1RuytVRzIw7pNWuIBk1hh/FAqqZD0P4z
	 LqBaBPvu8SM575s9qkfN+lGtH+1ZkV/Lgj7qaM543xZ8wWT3HnINaiR1lE+0LocgS3023
	 JB4zAFgVfSbqrunMa7lB77f4VlIMCo+hfb44o1CMm/Mkv6crzK7nCD+5TX3Oqg++CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428775;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IbZ9OY8G7riHOqjGabBUSDW/EDSedemkMAuYBuVAlno=;
	b=L5WasXf7uEKaVrzJBqjDhm0L2IsgK+3fCEimb3Ftlw+RShpxnOr4KISty8J3z3OGJaz/
	 Zd9b0k14Tfl34mAwfP3OwBbPpIEBMI/C/x78DjfLrimKOarTuFjy86ex0Grl/RWgxOUMX
	 xqlTM246IjQi+zsFCm7+bSbjNYts0i7XBsogSRS77h1iAJw1Pcb8XgwtFCMLt7ypQpBjV
	 JKcyfLU2ugNsJ3hNSIP5HWZ8CHV+W3OZ9Id4IckrQ/Qlilp5MC+Ntj17mfDmAEWQCbbvN
	 sNIIuj3z++rvtrHFUaEZSg2F8+REOosxu74U+e17jsfiMy/KwnMxTNt/ooVNSC0mGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vzAf7Iky;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C837D606A329
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 13:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C837D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vzAf7Iky
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428772; x=1797687972;
	bh=IbZ9OY8G7riHOqjGabBUSDW/EDSedemkMAuYBuVAlno=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=vzAf7IkyNTTqe4+piQJBjmQUH2AI5DhwaXSCEhDEvHH2o/S+Vyb+OzSjUtUru4xz7
	 m0osPb4FCnkKOCJyHeqVjinoAvU4pO4swyEKyIu6rJqpjoY3ELhCv6MXugPRd/oVz9
	 4zlgejL1PySF71MZ6PKDMks7JIVClRQrqSZCRwV68lkSZ1DQfVtB8jWb4TsqQ0pIO0
	 MOjzlirkRLAcdiEz1MQvmrHfXvA+jI0xWQ+9qiWeO3Sh5+QPYtJg+HlcRXrm6j+M2G
	 dmOlA9+dYtyfbFoQc3Ipbh5XEX723NUhPccNK8hBwRW2zt+lc9OucVAZko1GxLZYbh
	 027WZuXa/6cvg==
Date: Wed, 16 Dec 2026 13:46:07 +0000
To: Abel Vesa <abelvesa@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Peng Fan <peng.fan@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH] clk: imx: imx6sx: put LCDIF1 device node after checking assigned clock
Message-ID: <TKchf5eIjBfTPsQd0bRV6uzM8KtEJSxHZ6yYQ8KKGvBxFCfhB6F51modzqsQGFGHHcU6Sfp_24NrhAWrJFoxwF7LylrqvuDX8ZYYH-D2uSs=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 91afdf22c173442dc3433e952d87b837ee9f7b8a
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

of_find_node_by_path() takes a reference to the LCDIF1 node. The clock
init code only reads assigned-clock-parents and never releases that
reference. This leaves one extra node reference after initialization.

Put the node immediately after the property check. A KUnit reproducer
running the LCDIF1 lookup in imx6sx_clocks_init() observes the node
reference count rise from 3 to 4 before this change and remain at 3
afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0a22b3a6f446 ("clk: imx: imx6sx: Allow a different LCDIF1 clock pare=
nt")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/clk/imx/clk-imx6sx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-imx6sx.c b/drivers/clk/imx/clk-imx6sx.c
index a7266e20258de1405d6d532e002b4b2776cb3904..db95223bb6be94fe4148d300368=
1f3455246b8ca 100644
--- a/drivers/clk/imx/clk-imx6sx.c
+++ b/drivers/clk/imx/clk-imx6sx.c
@@ -500,6 +500,7 @@ static void __init imx6sx_clocks_init(struct device_nod=
e *ccm_node)
=20
 =09np =3D of_find_node_by_path("/soc/bus@2200000/spba-bus@2240000/lcdif@22=
20000");
 =09lcdif1_assigned_clk =3D of_find_property(np, "assigned-clock-parents", =
NULL);
+=09of_node_put(np);
=20
 =09/* Set parent clock for LCDIF1 pixel clock if not done via devicetree *=
/
 =09if (!lcdif1_assigned_clk) {

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)


