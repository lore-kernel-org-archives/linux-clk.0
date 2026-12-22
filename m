Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797930476;
	b=AkDeIR1wRliW1z8URj00sS+gkSiDo6nCRZ8eRWV/5N/j35VZD7ZkSMzZrZbeZnfg7fXn
	 TJquQv+2IO3k/p142uvtInrMRZDmO0s6eCGvDJ1pi2E5H8s5H/JtaRKD4wxK9yGoG0M6R
	 Tl3jHpFClkAdVNJqeov1RcQH1DlQ73ETJ1m7pYFfBWctUUDgYXMtidQMNqm/+oOw+ntor
	 hjo22BTHFfFs0uofL6mJxjTdIKPA2DW8rx8qnG+ib+HWm698qwBvHjw8iSCiv4anvEbyO
	 VenbEpqHh1GAXD9fMf92Ldn7sNx8gNEwe/2dyz3hv18eOsLEgkwH51GMW+5xZ2IitGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930476;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WP2DFKGU4mhgE1/nr+r+MAuAdjRzLdacdX3mHewsVXc=;
	b=AmieXmA6X0s4y6I0u2N8lszowdr/GPFxGgmlBPlz4yrZDOmVKrTbwNqfVECiASKPxG8f
	 UvoZ5pE9ZeiSyqIBeqWbmFlfpuuxp5DRnvfD6BXgWa4x3czPovl4WTYRQePtFmj7RXeIR
	 N9/4+Sgy2d3EAutKcT8PcXZg4RkNnortTpmyv/gnCFim+jQR+zopELTQjUxcD3pzCXIgJ
	 fiNMKKccFEsJFggxEj1Lq/UPpYxPlQWSocIOqEffZ0FB0ZcQRhu7OG648RjI70NPhA/Wr
	 rSWIQ0Dj6RgM+JYmpoDDgoiyVxJDi9G7aB1cqqnYOhgFLxhWxacd+lx5wRMIBAspuBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoGmITt9;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6066B606A684;
	Tue, 22 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoGmITt9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930476;
	b=ucdAJ5IXVxR7g3ueWTZhc3l1jFRgxYcDe1IqBlZXC+sEMcBgL3ZX2CwrtZAtk3lLWHSH
	 2vxOOQM4QcaMRJ2LCetgi/MoK+Ye2asUrEQASp3BaabIenfQHCCS+x7Uv6V00Ie7lkz9l
	 ETQpVHHLXZpP7TjfT4mV2zQHwLlevMQMdDdtd+qGAly6k4qUhLSRngjt5j0um1f424Dx/
	 ECYP0TXFC8zLISbxP4WxM0q6A7iB4JGNaPwYfIl7pVMhORdgygt3lt/wGpmEv7YzyHs8H
	 0Td+cV7ooP6Ja+X1CduGQxANAKDDdur2gtG2mrxcyFewizQBs+3RY6a8rk0S7vISU+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WP2DFKGU4mhgE1/nr+r+MAuAdjRzLdacdX3mHewsVXc=;
	b=mveUH1Nognc6Gp7baAndjGIOy+rzDztbT+Zkhd4oF9PtFv3i5VsJu2J6IT5S8CxJ4Oer
	 vGvSZUJLBhwEi9LxmL9QUhb1vmh/8XpN66xmkrgIhhUB1K0rTLrjQCrEf97xOERBkTZxk
	 K7TVGqlW5TrZ1KFp7JXklGvEAj1IuXTdDs0Gbu3dC8deX8aD3TMnZgSJUf6vHI6PzZLl9
	 T7iP7WdxV+kfJgPCJ2hy4hTLdp86WoGXDw7MkZ26CY7BRsT2sQWOhqEn38kuMCQacmInt
	 bYc64q7nGYhT6TT7R8O5bTtkESXcSIsxfXwFTW2LW+723N8KHgxH8TdAlu5DXvHbYgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7ECA51F000E8;
	Tue, 22 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930476;
	bh=WP2DFKGU4mhgE1/nr+r+MAuAdjRzLdacdX3mHewsVXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QoGmITt9FPLrtjPJIhfCmoue24NPXYsmzw9Razz9lirK4A0xq6LRxRBmUWzjeQmtY
	 RgRrAYOhJyuyqypnPoFh1nxk+Gjy5WxciL/zvoPFjD46kH9oLp+Ok3dPY5C/aOr+8G
	 9iFW1mXWZAMdFrp0qojl49j2XFM7uh+pN5X8R/A6QCZL5MMsEoZzYEbH8w2DYcZVVH
	 fn1nkYfgslxnjVHUCNJIdWijDiDazAv6gTDW4S7WcDTZjaJd2KUpSgG4B06ZjuRjsX
	 2Rq+MNqL7pyOXcrpelvutOk2FJuLA8conLk1bDsJLep0LkkuT7RQpGITa1MdB7rhy2
	 BqamAjGT6qRMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06D13566ED;
	Tue, 22 Dec 2026 09:07:55 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:56 +0000
Subject: [PATCH v2 4/4] clk: meson: s4: Add SC2 peripheral controller data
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
Message-Id: <20261222-sc2-clk-v2-4-028b71d9e1a6@gmail.com>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
In-Reply-To: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930473; l=3718;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=dNb/G9/+7d16Ldo3xiDbLO8doZ22+rj5Hb1PQDPIaP4=;
 b=sjmW7mrv2zSdvAhYx1SaQjh/mX5VMxBE/tQmRLq10joV9Lo9BquStqbziYVFvmYh/nR/5g1bU
 3x90iUkM72cDL6L1q0sRTYiIhcx7didDBHGph6lCvd4URD8+yQYDP3L
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

SC2 lacks the demodulator control register (0x200), which on S4 also
drives the external ADC clock. Keep the demodulator gate and both clock
paths on S4 only, leave their IDs empty on SC2 and share the remaining
definitions. This includes the HDCP22 gate and the HDCP22 ESM and SKP
clocks, which SC2 has at the same registers as S4.

Only expose the common subset for initial SC2 support. SC2-specific
peripherals can be added separately as their consumers are enabled.

Link: https://lore.kernel.org/r/e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com
Link: https://lore.kernel.org/r/25249fa0-cb0c-4102-be2c-9e37f225ef1b@amlogic.com
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/clk/meson/s4-peripherals.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..5742b8fec18a 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -2999,8 +2999,8 @@ static S4_PCLK(s4_pwm_ef,	CLKCTRL_SYS_CLK_EN0_REG3,  9, CLK_IGNORE_UNUSED);
 static S4_PCLK(s4_pwm_gh,	CLKCTRL_SYS_CLK_EN0_REG3, 10, CLK_IGNORE_UNUSED);
 static S4_PCLK(s4_pwm_ij,	CLKCTRL_SYS_CLK_EN0_REG3, 11, CLK_IGNORE_UNUSED);
 
-/* Array of all clocks provided by this provider */
-static struct clk_hw *s4_peripherals_hw_clks[] = {
+/* Clocks shared by S4 and SC2 */
+static struct clk_hw *s4_peripherals_hw_clks[CLKID_ADC_EXTCLK_IN + 1] = {
 	[CLKID_RTC_32K_CLKIN]		= &s4_rtc_32k_by_oscin_clkin.hw,
 	[CLKID_RTC_32K_DIV]		= &s4_rtc_32k_by_oscin_div.hw,
 	[CLKID_RTC_32K_SEL]		= &s4_rtc_32k_by_oscin_sel.hw,
@@ -3211,7 +3211,6 @@ static struct clk_hw *s4_peripherals_hw_clks[] = {
 	[CLKID_RSA]			= &s4_rsa.hw,
 	[CLKID_CPU_DEBUG]		= &s4_cpu_debug.hw,
 	[CLKID_VPU_INTR]		= &s4_vpu_intr.hw,
-	[CLKID_DEMOD]			= &s4_demod.hw,
 	[CLKID_SAR_ADC]			= &s4_sar_adc.hw,
 	[CLKID_GIC]			= &s4_gic.hw,
 	[CLKID_PWM_AB]			= &s4_pwm_ab.hw,
@@ -3230,6 +3229,10 @@ static struct clk_hw *s4_peripherals_hw_clks[] = {
 	[CLKID_CDAC_SEL]		= &s4_cdac_sel.hw,
 	[CLKID_CDAC_DIV]		= &s4_cdac_div.hw,
 	[CLKID_CDAC]			= &s4_cdac.hw,
+};
+
+static struct clk_hw *s4_peripherals_soc_clks[ARRAY_SIZE(s4_peripherals_hw_clks)] = {
+	[CLKID_DEMOD]			= &s4_demod.hw,
 	[CLKID_DEMOD_CORE_SEL]		= &s4_demod_core_sel.hw,
 	[CLKID_DEMOD_CORE_DIV]		= &s4_demod_core_div.hw,
 	[CLKID_DEMOD_CORE]		= &s4_demod_core.hw,
@@ -3239,6 +3242,14 @@ static struct clk_hw *s4_peripherals_hw_clks[] = {
 };
 
 static const struct meson_clkc_data s4_peripherals_clkc_data = {
+	.hw_clks = {
+		.hws = s4_peripherals_hw_clks,
+		.num = ARRAY_SIZE(s4_peripherals_hw_clks),
+		.soc_hws = s4_peripherals_soc_clks,
+	},
+};
+
+static const struct meson_clkc_data sc2_peripherals_clkc_data = {
 	.hw_clks = {
 		.hws = s4_peripherals_hw_clks,
 		.num = ARRAY_SIZE(s4_peripherals_hw_clks),
@@ -3250,6 +3261,10 @@ static const struct of_device_id s4_peripherals_clkc_match_table[] = {
 		.compatible = "amlogic,s4-peripherals-clkc",
 		.data = &s4_peripherals_clkc_data,
 	},
+	{
+		.compatible = "amlogic,sc2-peripherals-clkc",
+		.data = &sc2_peripherals_clkc_data,
+	},
 	{}
 };
 MODULE_DEVICE_TABLE(of, s4_peripherals_clkc_match_table);
@@ -3263,7 +3278,7 @@ static struct platform_driver s4_peripherals_clkc_driver = {
 };
 module_platform_driver(s4_peripherals_clkc_driver);
 
-MODULE_DESCRIPTION("Amlogic S4 Peripherals Clock Controller driver");
+MODULE_DESCRIPTION("Amlogic S4 and SC2 Peripherals Clock Controller driver");
 MODULE_AUTHOR("Yu Tu <yu.tu@amlogic.com>");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("CLK_MESON");

-- 
2.43.0


