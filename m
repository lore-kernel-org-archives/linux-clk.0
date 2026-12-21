Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839267;
	b=wG92kcdI3K+N7G9ypeLs1X3n3XXIuOPLWk5DcOgNlQ0yhyQSLEaZa/sPhD6VAQfa1yXQ
	 PeKpDjEW3p3dHvVPVBg0M5scXwONdAJjk36Tx3uSdifOUxpJ50yH1U6yNrWJd0cJY/fY6
	 d9e8gUbl7I6K4T3yddSK1pOYcQK3gSq7cRDbJR/6ioNYE3NjvvUDkQBdo0IAnGXuxy+In
	 f/SD+3RBGOYm9EyuYSklJ1Moma8gIhJzk4/f2rlRbCqghERUkaepIBL92sB/QwMyvcxdb
	 kUOSM/c3LaJDgbhwlBkeOTVPnY1yevitvR1jm6JBAY1W6AkqFTK0W7/8NDL3HjmUplg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839267;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2epumVwnIZSCNE9fIXRBt09rFaftQ2o+EKQIekhimSg=;
	b=BMImBzzgd1ch6a0SCwF3dBKSaGuN1g+0D5CEkXWDFTGzvDaCSClZfNHbMmoJ327wtGzH
	 R6hLp7gxStpW5tuPSYFTceX23Gkdi6X178xEAaXLKd7x0YXCe0Wxpmn4fC8yB7Xf7iXXu
	 KNb5c/KKos9KyQA9oBswXROSTaNUCmwbNjQqQYEa+pSH/QnElYpaDbZVuG3oAfi9Caeug
	 YNnvnKJLI0dhixQJH6CDPcXRQiDpQ2Tw+iwb7/Yl38TgkPeksFGGalM4Qf1siZYaU8iNC
	 r9aWCq18EZIy42dE3sCwIE2vlyIbe1AW7QmOH7IP7B4RBoscoAcSsQus1Rjw3hY5dzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjxQl3rX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E880606A31A;
	Mon, 21 Dec 2026 07:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjxQl3rX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839266;
	b=YdgPITjD4OASBm/Xn4rpgYHShHQ5ClgTzyssVrhj8bbLMpuno0BlENtQLzDE6zZOBo7k
	 U5YmrNW2LquXyktT/k0e/BZhZntYdqVr7LIkLUfTalA2PuCjxj21UBt/AsBQ+snoR5nqC
	 Mzfoakvn4mxl5I8mmVdsDf0yzfOn6BMlIf7bZNv5eokFSor0uKFPnP42hdwcC8TXm4SmA
	 Pfq5Dncw5XxoqSV70WkLc/nEtuPOTkQaqj+nGhHVqUDbI2BAZcxL0EKodU+paGHUsmQL3
	 cbCkFV+TgE8xt+hhyjp1FzwcQHS/VLXaF/uHiAnKgVt/yhW/XoKFF/jatEVfsZebNNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2epumVwnIZSCNE9fIXRBt09rFaftQ2o+EKQIekhimSg=;
	b=r+2U/PGbM7zSgrjalilApR8RPR1EeePHm5EZAH1IpohBUPI7LI7XZ+ogZ/Ht4EXfBUPX
	 zGFKT5WwoCwOkGM5VpCvYnz4tuOLjUC9OLlSQ/+GFyDgSxH1ELTaH4R3p0C+1MZjnqaRl
	 jPBh6NHskmB3w+NCcQWQqYzqNmUDkYIwgMYfrhqEefJJ68Tm+0vko3w4Q7/Z6Z9AxccFP
	 XRZrWngZVHhJWjOz4G1+wdN/q9G2g/HjsW5OE+PwZRQWSd2yVtsTtwRbAcg10YwK6YNWn
	 Dxqgz5ZUa4+1LfhpC9Z9bbiZNLXsaQMktzJQs+GGkj78OydjMAIibHlKz8EqA5E7XGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5716B1F000D9;
	Mon, 21 Dec 2026 07:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839266;
	bh=2epumVwnIZSCNE9fIXRBt09rFaftQ2o+EKQIekhimSg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WjxQl3rX3cSUtlA3JPK10KC2k8SwZrz/UKMThygSsOQ2quH7pd4nDqTbDXCaYFE56
	 wIHCrQFp8h2tcISAo9px6qfj9V7oRAeUQM877BuSvZ9p10sgmFAiEi4RYdP4d/j5VV
	 5BlmPaQKOx3a4z+/wJXc97Pp4PEHYdTOmlzjdgRucEeQhmAQZq5XqblFmdc0Gu/j4y
	 y5h3LEZyFVE7RSuBFf3GgOFNPGMPGrjWlRK0f8coQMJoiyIzgyRL+Hts4szv+unavi
	 SZwZ8Lv0os+IJXNUq4peJ7TL8boVdkvcc2wuGPXIKY8aRs7dXqn7xEXh3avlZRXgyi
	 ZSOuyuvRpubFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E007F55FFC;
	Mon, 21 Dec 2026 07:47:45 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:47:12 +0000
Subject: [PATCH] clk: qcom: camcc-sm8250: Keep the GDSC clock on without
 registering it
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
Message-Id: <20261221-b4-camcc-sm8250-gdsc-clk-v1-1-999d287f8fe5@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOTQ6CMBCFr0K6diJtKBCvYly0wwBVKaZTDYb07
 rYal9/L+9sFU3DE4lTtItDLsVt9BnmoBM7GTwRuyCxUrVqpZA+2ATQLIvDSK13DNDAC3m8gu8b
 qdtTYKRQ5/gg0uu1bfb78mJ/2ShhLX3FYwwQ2GI9zkQoePW0R/mPFNDuOa3iXgymlD+DMqPOwA
 AAA
X-Change-ID: 20261218-b4-camcc-sm8250-gdsc-clk-174b56f5c72c
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839265; l=3289;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=CMr2JU8n/U01m2eDMAUEm4L483UlrlrHJuuQb8PBN1I=;
 b=WYMiZ3dLUA86U088ZLhB0xmc9k7z8fIev376Sv3xRa9wHP2BHdY9WhZzxrPHbhMqjfhAaG3lL
 YQTYC8U0rBNDIpQ6hF/KzoC+qYPjJi3vQzPdrhn65d64Of/sfuhu5mN
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

cam_cc_gdsc_clk is registered as a CLK_IS_CRITICAL branch of
cam_cc_xo_clk_src, so the clock framework keeps that RCG enabled for as
long as the system runs, whether or not a camera is in use. That holds
the camera clock controller's bi_tcxo vote, which keeps CXO from being
released in system suspend.

The other camera clock controllers of this generation (sm8150, sc8180x,
sm8450, sm8550) do not register the GDSC clock. They list it in
clk_cbcrs, so qcom_branch_set_clk_en() turns it on once at probe and
nothing holds its parent. Do the same here.

Tested on a Samsung Galaxy Tab S7+ (SM8250). With the cameras off,
cam_cc_gdsc_clk is gone from clk_summary and cam_cc_xo_clk_src is no
longer enabled. With the cameras on, all three sensors bind, and the
rear and front cameras each captured 20 of 20 frames with no camss, CCI
or GDSC errors.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
---
 drivers/clk/qcom/camcc-sm8250.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/clk/qcom/camcc-sm8250.c b/drivers/clk/qcom/camcc-sm8250.c
index 21e942367621..f04991e753c2 100644
--- a/drivers/clk/qcom/camcc-sm8250.c
+++ b/drivers/clk/qcom/camcc-sm8250.c
@@ -1448,24 +1448,6 @@ static struct clk_branch cam_cc_fd_core_uar_clk = {
 	},
 };
 
-static struct clk_branch cam_cc_gdsc_clk = {
-	.halt_reg = 0xc16c,
-	.halt_check = BRANCH_HALT,
-	.clkr = {
-		.enable_reg = 0xc16c,
-		.enable_mask = BIT(0),
-		.hw.init = &(struct clk_init_data){
-			.name = "cam_cc_gdsc_clk",
-			.parent_hws = (const struct clk_hw*[]){
-				&cam_cc_xo_clk_src.clkr.hw
-			},
-			.num_parents = 1,
-			.flags = CLK_IS_CRITICAL | CLK_SET_RATE_PARENT,
-			.ops = &clk_branch2_ops,
-		},
-	},
-};
-
 static struct clk_branch cam_cc_icp_ahb_clk = {
 	.halt_reg = 0xc094,
 	.halt_check = BRANCH_HALT,
@@ -2303,7 +2285,6 @@ static struct clk_regmap *cam_cc_sm8250_clocks[] = {
 	[CAM_CC_FD_CORE_CLK] = &cam_cc_fd_core_clk.clkr,
 	[CAM_CC_FD_CORE_CLK_SRC] = &cam_cc_fd_core_clk_src.clkr,
 	[CAM_CC_FD_CORE_UAR_CLK] = &cam_cc_fd_core_uar_clk.clkr,
-	[CAM_CC_GDSC_CLK] = &cam_cc_gdsc_clk.clkr,
 	[CAM_CC_ICP_AHB_CLK] = &cam_cc_icp_ahb_clk.clkr,
 	[CAM_CC_ICP_CLK] = &cam_cc_icp_clk.clkr,
 	[CAM_CC_ICP_CLK_SRC] = &cam_cc_icp_clk_src.clkr,
@@ -2405,7 +2386,17 @@ static const struct regmap_config cam_cc_sm8250_regmap_config = {
 	.fast_io = true,
 };
 
+static const u32 cam_cc_sm8250_critical_cbcrs[] = {
+	0xc16c, /* CAM_CC_GDSC_CLK */
+};
+
+static const struct qcom_cc_driver_data cam_cc_sm8250_driver_data = {
+	.clk_cbcrs = cam_cc_sm8250_critical_cbcrs,
+	.num_clk_cbcrs = ARRAY_SIZE(cam_cc_sm8250_critical_cbcrs),
+};
+
 static const struct qcom_cc_desc cam_cc_sm8250_desc = {
+	.driver_data = &cam_cc_sm8250_driver_data,
 	.config = &cam_cc_sm8250_regmap_config,
 	.clks = cam_cc_sm8250_clocks,
 	.num_clks = ARRAY_SIZE(cam_cc_sm8250_clocks),

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-camcc-sm8250-gdsc-clk-174b56f5c72c

Best regards,
--  
Erik Peterson <emcp@enser.io>


