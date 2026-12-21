Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797862775;
	b=od0F8VyGhWfQeXlqgMjqn6aR4aIu/b9jQ0Ze05z08I3KIYaFagiWdVgOITVEK1+f60Ge
	 KjcWLMvbnm49AiuENSuQrD/U9tZK4clOrJr2vycqiyFau3w3RMDYZS7dZ8IMZeN4KOJiy
	 y/ROPtYS2mVR6G2l3UucWT7O6zqp5Y5PPG//gRY9XrFEg1KzE93YmqxW9kLWk/WRAoiQ5
	 3FZ5gYYopFtCb97qlA9VohYegbS3RFPQhCSw+MwGjLPUdJ8ICFv11sB8S2gF3c/6UBEwz
	 X+kW7HsXBLPWJz/7K+Pr3ii3b8so4msl/AmbrPINzlXzLe5TOTH+N73a5RHCAnQRoyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x+x/tW1QneJ5O2790w8Yh7KeHfZKMpUQPaZtc5zcmVE=;
	b=3kRseYf/yDUn3vTB+IGP6XesQ0guZv48CGSTnsawhitZYyEnNTw1/FzYyfMSMd+0QFxh
	 m7ig7K63+rDXRSaJ0wJKzg6KtLWceE6+NqeXiP1Qru1DcbVKeb8xeolxvRbb2v6HVazSq
	 eApIDCiU1pDt+7i/WpIuUQ64pfZKLcMWuionNWstG1Hw0O5Qw38PUhXc3K9o+ylPcP91U
	 m0kLvRWMSddcwH7Fo8Y9hipIJ9LYE/mixHCBFeQ6+hj4KvS7yjhJPh4/9BOkYjZ8TAZzM
	 ENthYgE6wsjKHgqwHY9MEViobPOCoXwQ1iSUahDPYEmXNY8ckDmXPjje3A94tIMBhhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tssue6EM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7D4606A338;
	Mon, 21 Dec 2026 14:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tssue6EM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797862775;
	b=IftaZEwRwfeuIZAf1wqGW0K4jOVH2Rl1BIBjWvCOIpqQfCU+Ea4p9ajdD+jkhOA5MHhv
	 hEE2OMqZeSP+RMA1pHgOOzwDIqwqwT8l8WNP1zRFOkW6Ge05JtWR6lyIsSEecULQHHx/T
	 pr5YUVZmSxWn7YlRwuB1n1wf3UFz9PfjgfaUUI7H3/+NmUxdIST1Mi/R9Z3bOGadVzrjE
	 F/eXppNYIiTepXJW8OB7mAAXCYLs/6vmIUifJv4stM1uFm1VUu7IEYUOyw/mH8STnwrlm
	 0qTZzFBjhzcTCiazeHf1Yyge2ZFQS8s0YgqC+PEEGfVTcHf91AeUAusPNUS1a5Pn6PA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797862775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x+x/tW1QneJ5O2790w8Yh7KeHfZKMpUQPaZtc5zcmVE=;
	b=jon2Qd9Iy8dD3Y91SH7ZxCMhiJXC0etfb+pUzeoDssxJo3tARNoBGH3WDhpVsntptPNa
	 OSRaZRIpNCssfvjfKbGijUUvvwRFCVCm1cq6Rp392uhUliimiNGzYUay+8CBd+KYJwx7+
	 LNKMYW+YlRbqVPfJxxJfEn1CuOhsPxrsj/HU9yK5xiW6QNSz1sS6Au6olFAeckKuwWXJE
	 sMmxBQiMYD4FwMfxaHIzH1qi1NuT88gqUNnMye52lzZWakxCRzykS2yRPcrSIJOBXf9Ec
	 4x935bSP+Wb6GLDmSA1uePmn+J+um5S6TT0xX4BjKX4NwLC/+0g31xypV089vXbVmLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E90071F000D9;
	Mon, 21 Dec 2026 14:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862775;
	bh=x+x/tW1QneJ5O2790w8Yh7KeHfZKMpUQPaZtc5zcmVE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Tssue6EMZVUU1z7iWgIPd1TCusBXUerF0HbVTKzJmnMHHyz2grLonrQyDjEhsb8Ie
	 4GNtRkRUj4p3IMavj5dqvv1Sept4rK/lBIA+M1o6rBTP8A8zrPhaY9ZlRfepALn/Lp
	 P/ldEiGRY2QzFv6dAs/F1WY+UMW0cTzlACWbAp8oLcuQg2dF4+dHs6sYEpTjktnG+k
	 wMvPeGQ7+LFzD+k5pssn8VM8KmiZew3RKaTmhjV5zsBrsFtWKb1tqTQAhpgcdF0p4J
	 v3ha6t1e3nK55Ya3SVbuNJVsQOMZEO1cWR8EH9dQ2jUxNlwJe6XtcRF2AgD16gw+Tu
	 /BzSwinGGSuCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78638562E4;
	Mon, 21 Dec 2026 14:19:34 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 21 Dec 2026 15:19:35 +0100
Subject: [PATCH] clk: qcom: mmcc-msm8974: Parent mmss_s0_axi_clk to
 mmss_mmssnoc_axi_clk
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
Message-Id: <20261221-mmssnoc-s0-axi-v1-1-60d7b7c6b508@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIAHY1KWsC/yWN2wqDMBBEf0X2uQu5YCz9ldKHJG7rFowla0tA/
 Pcm+niGmTMbCGUmgVu3QaYfCy+pgr50ECefXoQ8VgajjNPGaJxnkbREFIW+MDozOjso2/d2gDr
 6ZHpyOYT3x8nyDW+Ka7O0RvBCGLJPcWrRgYnKiueFvsK+/wErEF20lwAAAA==
X-Change-ID: 20261221-mmssnoc-s0-axi-62d637035537
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797862774; l=1521;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=dtixFd4a/uQsKoqUBb3RAp4jxSYdfWHeRFyaX1c3jws=;
 b=ya3b0t2bmr+JXT6kXj4UiHPY0V70caheRbj/ktFjjt+Hvrb6Ltkk1MORcaat1rA2lOnbtSbuQ
 5T2136q3CXrAKOvUa4N9AnUISbelZay8E0M5yQCKdUprcqxR+FpjHdy
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

mmss_s0_axi_clk stays halted while mmss_mmssnoc_axi_clk is off, so the
multimedia NoC fails to probe:

  mmss_s0_axi_clk status stuck at 'off'

Make mmss_mmssnoc_axi_clk its parent, matching the dependency in the
downstream driver. On a Fairphone 2 the NoC now probes on 20 of 20
boots, 0 of 20 before.

Fixes: d8b212014e69 ("clk: qcom: Add support for MSM8974's multimedia clock controller (MMCC)")
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Tested on next-20261218 plus the pending smem fix [1]. msm8226 shares
these clocks and has the same downstream dependency, but is untested.

[1] https://lore.kernel.org/r/20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com
---
 drivers/clk/qcom/mmcc-msm8974.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..919de28afd0f 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2162,7 +2162,7 @@ static struct clk_branch mmss_s0_axi_clk = {
 		.hw.init = &(struct clk_init_data){
 			.name = "mmss_s0_axi_clk",
 			.parent_hws = (const struct clk_hw*[]){
-				&mmss_axi_clk_src.clkr.hw
+				&mmss_mmssnoc_axi_clk.clkr.hw
 			},
 			.num_parents = 1,
 			.ops = &clk_branch2_ops,

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-mmssnoc-s0-axi-62d637035537

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


