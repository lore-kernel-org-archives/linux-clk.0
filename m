Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938936;
	b=ySkwi46UjMaBtTgm51Jr83VlUUGlwskPxbu/Ke+H2JVMGAamJW5kPVnMK8lD1tLclk//
	 Eb9rZJ91bXIur50zbBSQj1uFGsR5gGDer+teOzegLf4Bjmtd+hZMz0YruyvN3P44dMhOH
	 ziQYGf+JGVS3eqFtbWT7n1JDCOC7TEq7oAkI2p+w3rrToj3th32N2THBUgq0JJw06/2fy
	 nl0BuNPK8sJ7FLQ4olhHffJZ3z0EuiiWss/o0zWMgXxjO4IUiaxsL0xs+h1RF8drePov+
	 bVboXobsldUn69fGa2g7wyomUyZ3Uho5DlPCl4+abge/Jm3VAxU4TA6QS10IdoHNhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MS04/LiSWsvRdtcxZXZ7PX/9f7gTCo/RQ9Qv3cNDnyQ=;
	b=NQe5mSk5+a7xARiVkosAiq4Krg1QVKK1AhN6c1v8pO5ebA42UJ5M1nKsAPwDpXJhRxSO
	 fszJU5qBhnTCnW1+QET+YLf8zEKimvBeIQM3SBV8PX/nH3ActB0nvjygr8kMIWeZXosp7
	 bydXQJSxRBaDysI9Bdn+Sjrk/U6UTYV2sO8uno68t64sPlVWClb7pPA68Fbs1pp9wmCU1
	 mCQ4datq1HKsnuo9LjpQTJABj/HQicFLlx8UfSEz/mOr8VRbp4gpsfExsLBcM326F+f9F
	 lnOmxIQy6ChAYILkQJB3eO0XJSOoJxoerYM33uyk4F2gtPUuc9SS3J8WUduw15yvbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rfx6INAS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122D9606A68E
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122D9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rfx6INAS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so495729f8f.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 03:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938934; x=1798543734; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS04/LiSWsvRdtcxZXZ7PX/9f7gTCo/RQ9Qv3cNDnyQ=;
        b=Rfx6INAS4bPaWfF66Bfl5dnroRuJ+307OuJyQ4Z6IEds+NEeckeecgD9fTcHbXE44k
         TZVKf2ZvwweyWBlMJ7gVOFR/2+BRAdnn4ronME0d8moLyfuQEeH7XlFvXtQk4AXFxOYY
         9tZmvJepCagTlQpEMWD0FBEw9d60l1MMi0pv10iC0rZJW18GGaczrFXJ5h5w8tkWEFN3
         XJKndDlO6GrWcYSGN6a0xdQwQQ+tvk7SetCNTqhXCqE5fl9GWCVpJq2v2eHGt0PGj+kQ
         CqLY3i2+krArsTPnwWGbRsizWbg0tAP5rGX/tri+laQkWu3fsjYVBi7/kfiD0Z5Q8TVf
         FEXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938934; x=1798543734;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS04/LiSWsvRdtcxZXZ7PX/9f7gTCo/RQ9Qv3cNDnyQ=;
        b=hQG9n3D095mqLPEWwJuw0IOGGW/GuBzGQFUEdEcaOjGZd65yR+3Yvb0MZCXWBHqlwY
         C3UMe6WtY42Y5bluBPaTIVB6QjQHa3b0qd5ROdSKFfxqX9pT2t4DrBho7EqkDzT2oZsw
         /gW5/+yglVSaVI3gXv45+erMD6XwXJlKOW2X6x5NeFdR3wGXAhK7OMM0gIOSFElt6qCb
         p7izk3FRZtuGg0ADsqyySRQmxb8n1dxfM3qthyfJRarS34IvQ1C0YTNkuYiRMlKWHKqm
         5Pm3zo0YJxgjMghKIq9Nn+WBuvPBb/lHUWD0kVjVaH8CwKatie5sWLCGz/O83GPM7eIu
         ozPQ==
X-Forwarded-Encrypted: i=1; AL+hErHl7Mchvi0AfXpV0oemNWZCqdiTekSr3rbMyMDM4Xn8LNJxoMAYsJYEFB49qDVfV6hSqrv30rUdbCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC7hMgjhYUmW4tYXcu/4O4Pv8ay/Qw8IozP9gUFLxwYdLoinm3
	4swYa5uCZxI1Bv1s4rs9wahA4b33vVdBEViTjz8f/2jvp5XHw0pXm9iK
X-Gm-Gg: AZFdTZe/yg8pQwLVEbVMpsX9AcIOCL7syqa4PcfkZ4ULha5UpTcTLinPIKbNXTgBVIE
	BvhlGZlmcoli1pSPxAla2UaJQaQP1+clAmLzel8gCmBJe2cmmrEFirZ+Mny6lOXtIJl7g8Wy00Z
	NbLGXI3Z9HGJpeTD+6TpZgFo7f9hXbKxqhXcR4CEgcF4v3OqFYgM3mC8a0mWTY9cyilcNReSB7G
	38D1lgZh/qCaEXApOT3K4q0d8hunkH1s6qv7KzfWYcziZMprrjC2uVSo1CAxoLWkrhiQDyxPF4L
	StSbTPSokwScHLodyvsxw6qQSU6hYD+kczgCQx7lZEzdNedMCuM2gZRNgvw2JW5iO0zih2Ja21g
	tfeLel4B8aiS9iCTz2RosbCVFMr5hr3EcE5xlIY34R8wn7Lw1PzZVJgVC2d3/4M8MbgL33PhSXq
	63nVr4c3Ye7maEZLzoDT36bUHLDRHKHPzatPrBqGOEZOgTuVXl2QouZOkUYEizz1u3Oddnn2vxA
	JuLDhTn0XZS+4mV/udGAk4jdV1l9QAMBEbvJMIwL94KNmqWSty91/5XW+fXdszkqIDYKzNwvfgJ
	tSFMzu1/aZDntdDnlNalWsq55DJvWW1ULpxGooffERBnpJE/y02d6kTcE4LW22xiLVMER3aNVzk
	U8s6RQaYIv3Wt
X-Received: by 2002:a5d:5d87:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4f00dc04243mr3290600f8f.37.1797938934222;
        Tue, 22 Dec 2026 03:28:54 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:52 +0000
Subject: [PATCH 2/6] clk: renesas: r9a08g046: Add XSPI clocks and resets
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
Message-Id: <20261222-xspi_rzg3l-v1-2-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=7984;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=dUGbGeiQEZTw4V8ovXOKcrPdR2qsc+IHLd49IVgtl4Y=;
 b=PmpC9yoYMxXjmh0dRNPxohe+az8figr9IJHCeuFOKF/Jvr+S1D5Oizl4ZrMrh2wpaXlI/X+Lq
 jC0lqKqhc7cDLACUX/N5DcjhgnNQhbQ0YbtFkoWxgNA3NR6xs5j2miV
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the clocks and resets needed by the XSPI controller on the
RZ/G3L SoC.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/clk/renesas/r9a08g046-cpg.c | 39 +++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/clk/renesas/r9a08g046-cpg.c b/drivers/clk/renesas/r9a08g046-cpg.c
index 6980a6a8513e..6000a6006edf 100644
--- a/drivers/clk/renesas/r9a08g046-cpg.c
+++ b/drivers/clk/renesas/r9a08g046-cpg.c
@@ -18,6 +18,7 @@
 #define G3L_CPG_PL2_DDIV		(0x204)
 #define G3L_CPG_PL3_DDIV		(0x208)
 #define G3L_CPG_SDHI_DDIV		(0x218)
+#define G3L_CPG_XSPI_DDIV		(0x220)
 #define G3L_CPG_GE3D_DDIV		(0x224)
 #define G3L_CPG_DSI_DDIV		(0x228)
 #define G3L_CPG_CA55CORE_DDIV		(0x234)
@@ -26,6 +27,7 @@
 #define G3L_CPG_SDHI_DSEL		(0x244)
 #define G3L_CLKDIVSTATUS		(0x280)
 #define G3L_CLKSELSTATUS		(0x284)
+#define G3L_CPG_XSPI_SSEL		(0x404)
 #define G3L_CPG_DSI_SSEL		(0x408)
 #define G3L_CPG_GE3D_SSEL		(0x40c)
 #define G3L_CPG_ETH_SSEL		(0x410)
@@ -37,6 +39,7 @@
 /* RZ/G3L Specific division configuration.  */
 #define G3L_DIVPL2A		DDIV_PACK(G3L_CPG_PL2_DDIV, 0, 2)
 #define G3L_DIVPL2B		DDIV_PACK(G3L_CPG_PL2_DDIV, 4, 2)
+#define G3L_DIVCLKQSPI		DDIV_PACK(G3L_CPG_PL2_DDIV, 8, 2)
 #define G3L_DIVPL3A		DDIV_PACK(G3L_CPG_PL3_DDIV, 0, 2)
 #define G3L_DIVPL3B		DDIV_PACK(G3L_CPG_PL3_DDIV, 4, 2)
 #define G3L_DIV_CA55_CORE0	DDIV_PACK(G3L_CPG_CA55CORE_DDIV, 0, 3)
@@ -55,6 +58,7 @@
 #define G3L_DIV_SDHI0		DDIV_PACK(G3L_CPG_SDHI_DDIV, 0, 2)
 #define G3L_DIV_SDHI1		DDIV_PACK(G3L_CPG_SDHI_DDIV, 4, 2)
 #define G3L_DIV_SDHI2		DDIV_PACK(G3L_CPG_SDHI_DDIV, 8, 2)
+#define G3L_DIV_XSPI		DDIV_PACK(G3L_CPG_XSPI_DDIV, 0, 3)
 #define G3L_SDIV_DSI_C_SET	DDIV_PACK(G3L_CPG_DSI_SDIV, 8, 1)
 #define G3L_SDIV_ETH_A		DDIV_PACK(G3L_CPG_ETH_SDIV, 0, 2)
 #define G3L_SDIV_ETH_B		DDIV_PACK(G3L_CPG_ETH_SDIV, 4, 1)
@@ -64,6 +68,7 @@
 /* RZ/G3L Clock status configuration. */
 #define G3L_DIVPL2A_STS		DDIV_PACK(G3L_CLKDIVSTATUS, 4, 1)
 #define G3L_DIVPL2B_STS		DDIV_PACK(G3L_CLKDIVSTATUS, 5, 1)
+#define G3L_DIVCLKQSPI_STS	DDIV_PACK(G3L_CLKDIVSTATUS, 6, 1)
 #define G3L_DIVPL3A_STS		DDIV_PACK(G3L_CLKDIVSTATUS, 8, 1)
 #define G3L_DIVPL3B_STS		DDIV_PACK(G3L_CLKDIVSTATUS, 9, 1)
 #define G3L_DIV_CA55_CORE0_STS	DDIV_PACK(G3L_CLKDIVSTATUS, 12, 1)
@@ -82,6 +87,7 @@
 #define G3L_DIV_SDHI2_STS	DDIV_PACK(G3L_CLKDIVSTATUS, 26, 1)
 #define G3L_DIV_GE3D_STS	DDIV_PACK(G3L_CLKDIVSTATUS, 27, 1)
 #define G3L_DIV_DSI_STS		DDIV_PACK(G3L_CLKDIVSTATUS, 28, 1)
+#define G3L_DIV_XSPI_STS	DDIV_PACK(G3L_CLKDIVSTATUS, 29, 1)
 
 #define G3L_SEL_SDHI0_STS	SEL_PLL_PACK(G3L_CLKSELSTATUS, 16, 1)
 #define G3L_SEL_SDHI1_STS	SEL_PLL_PACK(G3L_CLKSELSTATUS, 17, 1)
@@ -110,6 +116,7 @@
 #define G3L_SEL_SDHI0		SEL_PLL_PACK(G3L_CPG_SDHI_DSEL, 0, 2)
 #define G3L_SEL_SDHI1		SEL_PLL_PACK(G3L_CPG_SDHI_DSEL, 4, 2)
 #define G3L_SEL_SDHI2		SEL_PLL_PACK(G3L_CPG_SDHI_DSEL, 8, 2)
+#define G3L_SEL_XSPI		SEL_PLL_PACK(G3L_CPG_XSPI_SSEL, 0, 2)
 
 enum clk_ids {
 	/* Core Clock Outputs exported to DT */
@@ -128,6 +135,7 @@ enum clk_ids {
 	CLK_PLL2,
 	CLK_PLL2_DIV2,
 	CLK_PLL2_DIV2_4,
+	CLK_PLL2_DIV3,
 	CLK_PLL2_DIV5,
 	CLK_PLL2_DIV6,
 	CLK_PLL2_DIV7,
@@ -157,6 +165,7 @@ enum clk_ids {
 	CLK_SEL_SDHI0,
 	CLK_SEL_SDHI1,
 	CLK_SEL_SDHI2,
+	CLK_SEL_XSPI,
 	CLK_ETH0_TR,
 	CLK_ETH0_RM,
 	CLK_ETH1_TR,
@@ -217,6 +226,18 @@ static const struct clk_div_table dtable_2_16[] = {
 	{ 0, 0 },
 };
 
+static const struct clk_div_table xspi_dtable_2_16[] = {
+	{ 0, 2 },
+	{ 1, 4 },
+	{ 2, 6 },
+	{ 3, 8 },
+	{ 4, 10 },
+	{ 5, 12 },
+	{ 6, 14 },
+	{ 7, 16 },
+	{ 0, 0 },
+};
+
 static const struct clk_div_table dtable_4_128[] = {
 	{ 0, 4 },
 	{ 1, 8 },
@@ -263,6 +284,7 @@ static const char * const sel_eth0_clk_tx_i[] = { ".sel_eth0_tx", ".div_eth0_rm"
 static const char * const sel_eth0_clk_rx_i[] = { ".sel_eth0_rx", ".div_eth0_rm" };
 static const char * const sel_eth1_clk_tx_i[] = { ".sel_eth1_tx", ".div_eth1_rm" };
 static const char * const sel_eth1_clk_rx_i[] = { ".sel_eth1_rx", ".div_eth1_rm" };
+static const char * const sel_xspi[] = { ".pll2_div2", ".pll1_div2", ".pll2_div3", ".pll6" };
 
 /* Mux clock indices tables. */
 static const u32 mtable_sd[] = { 0, 1, 2, 3 };
@@ -286,6 +308,7 @@ static const struct cpg_core_clk r9a08g046_core_clks[] __initconst = {
 	DEF_G3L_PLLDSI(".pll7", CLK_PLL7, CLK_EXTAL, CPG_PLL_CONF(0x80, 0)),
 	DEF_FIXED(".pll2_div2", CLK_PLL2_DIV2, CLK_PLL2, 1, 2),
 	DEF_FIXED(".pll2_div2_4", CLK_PLL2_DIV2_4, CLK_PLL2_DIV2, 1, 4),
+	DEF_FIXED(".pll2_div3", CLK_PLL2_DIV3, CLK_PLL2, 1, 3),
 	DEF_FIXED(".pll2_div5", CLK_PLL2_DIV5, CLK_PLL2, 1, 5),
 	DEF_FIXED(".pll2_div6", CLK_PLL2_DIV6, CLK_PLL2, 1, 6),
 	DEF_FIXED(".pll2_div7", CLK_PLL2_DIV7, CLK_PLL2, 1, 7),
@@ -308,6 +331,7 @@ static const struct cpg_core_clk r9a08g046_core_clks[] __initconst = {
 	DEF_MUX(".sel_rspi0", CLK_SEL_RSPI0, G3L_SEL_RSPI0, sel_rsci_rspi),
 	DEF_MUX(".sel_rspi1", CLK_SEL_RSPI1, G3L_SEL_RSPI1, sel_rsci_rspi),
 	DEF_MUX(".sel_rspi2", CLK_SEL_RSPI2, G3L_SEL_RSPI2, sel_rsci_rspi),
+	DEF_MUX(".sel_xspi", CLK_SEL_XSPI, G3L_SEL_XSPI, sel_xspi),
 	DEF_MUX_FLAGS(".sel_eth0_tx", CLK_SEL_ETH0_TX, G3L_SEL_ETH0_TX, sel_eth0_tx,
 		      CLK_SET_RATE_PARENT),
 	DEF_MUX(".sel_eth0_rx", CLK_SEL_ETH0_RX, G3L_SEL_ETH0_RX, sel_eth0_rx),
@@ -341,6 +365,8 @@ static const struct cpg_core_clk r9a08g046_core_clks[] __initconst = {
 	DEF_FIXED("P4", R9A08G046_CLK_P4, CLK_PLL2_DIV2, 1, 5),
 	DEF_FIXED(".p4_div2", CLK_P4_DIV2, R9A08G046_CLK_P4, 1, 2),
 	DEF_FIXED("P5", R9A08G046_CLK_P5, CLK_PLL2_DIV2, 1, 4),
+	DEF_G3S_DIV("P7", R9A08G046_CLK_P7, CLK_PLL2_DIV2, G3L_DIVCLKQSPI, G3L_DIVCLKQSPI_STS,
+		    dtable_4_128, 0, 0, 0, NULL),
 	DEF_FIXED("P8", R9A08G046_CLK_P8, CLK_PLL3_DIV2, 1, 8),
 	DEF_FIXED("P9", R9A08G046_CLK_P9, CLK_PLL3_DIV6, 1, 1),
 	DEF_FIXED("P10", R9A08G046_CLK_P10, CLK_PLL3_DIV6, 1, 2),
@@ -371,6 +397,9 @@ static const struct cpg_core_clk r9a08g046_core_clks[] __initconst = {
 	DEF_FIXED(".sd0_div2", CLK_SD0_DIV2, R9A08G046_CLK_SD0, 1, 2),
 	DEF_FIXED(".sd1_div2", CLK_SD1_DIV2, R9A08G046_CLK_SD1, 1, 2),
 	DEF_FIXED(".sd2_div2", CLK_SD2_DIV2, R9A08G046_CLK_SD2, 1, 2),
+	DEF_G3S_DIV("SPI0", R9A08G046_CLK_SPI0, CLK_SEL_XSPI, G3L_DIV_XSPI, G3L_DIV_XSPI_STS,
+		    xspi_dtable_2_16, 0, 0, CLK_SET_RATE_PARENT, NULL),
+	DEF_FIXED("SPI1", R9A08G046_CLK_SPI1, R9A08G046_CLK_SPI0, 1, 2),
 	DEF_G3S_DIV("M1", R9A08G046_CLK_M1, CLK_PLL2_DIV6, G3L_DIV_DSI, G3L_DIV_DSI_STS,
 		    dtable_16_128, 0, 0, 0, NULL),
 	DEF_DIV_FLAGS("M2", R9A08G046_CLK_M2, CLK_PLL7, G3L_SDIV_DSI_C_SET, dtable_1_2,
@@ -419,6 +448,14 @@ static const struct rzg2l_mod_clk r9a08g046_mod_clks[] = {
 					MSTOP(BUS_REG0, BIT(0))),
 	DEF_MOD("wdt0_clk",		R9A08G046_WDT0_CLK, R9A08G046_OSCCLK, 0x548, 1,
 					MSTOP(BUS_REG0, BIT(0))),
+	DEF_MOD("xspi_hclk",		R9A08G046_XSPI_HCLK, R9A08G046_CLK_P7, 0x550, 0,
+					MSTOP(BUS_PERI_CPU2, BIT(13))),
+	DEF_MOD("xspi_aclk",		R9A08G046_XSPI_ACLK, R9A08G046_CLK_P7, 0x550, 1,
+					MSTOP(BUS_PERI_CPU2, BIT(13))),
+	DEF_MOD("xspi_clk",		R9A08G046_XSPI_CLK, R9A08G046_CLK_SPI1, 0x550, 2,
+					MSTOP(BUS_PERI_CPU2, BIT(13))),
+	DEF_MOD("xspi_clkx2",		R9A08G046_XSPI_CLKX2, R9A08G046_CLK_SPI0, 0x550, 3,
+					MSTOP(BUS_PERI_CPU2, BIT(13))),
 	DEF_MOD("sdhi0_imclk",		R9A08G046_SDHI0_IMCLK, CLK_SD0_DIV2, 0x554, 0,
 					MSTOP(BUS_PERI_COM, BIT(0))),
 	DEF_MOD("sdhi0_imclk2",		R9A08G046_SDHI0_IMCLK2, CLK_SD0_DIV2, 0x554, 1,
@@ -629,6 +666,8 @@ static const struct rzg2l_reset r9a08g046_resets[] = {
 	DEF_RST(R9A08G046_DMAC_RST_ASYNC, 0x82c, 1),
 	DEF_RST(R9A08G046_MTU_X_PRESET_MTU3, 0x838, 0),
 	DEF_RST(R9A08G046_WDT0_PRESETN, 0x848, 0),
+	DEF_RST(R9A08G046_XSPI_HRESETN, 0x850, 0),
+	DEF_RST(R9A08G046_XSPI_ARESETN, 0x850, 1),
 	DEF_RST(R9A08G046_SDHI0_IXRST, 0x854, 0),
 	DEF_RST(R9A08G046_SDHI1_IXRST, 0x854, 1),
 	DEF_RST(R9A08G046_SDHI2_IXRST, 0x854, 2),

-- 
2.43.0

