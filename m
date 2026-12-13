Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189322;
	b=X2lnvhGYRocPqfYvh35BLY3PDKgNlD5H/L+vPe22KLL6OQOeMF0Mz++dlhId+RVGhEIN
	 3zJXF4J0APEcpDvIFI4c+bFMPUHqCDoXP3/3Iv2X3UtLI6IY1bgwt9dHPSGeQE7np0bFI
	 FR0sOVnuYsiU+aqxLvH+5d79E9GVE4L+EPShwtOpuDbMQzxN0ivxJuSfX2SjKL/+nK7KV
	 iwDdseP9y4I1XKcHDdStwBSMDV+s+2pAKEvGZaPvl82YOBnFC266A+NSoL4INCBcqVfTE
	 GXklsYc3eYA0gXPM3E1l3ikjGFxpbfcivXBFzjo+uxjUrWAK7px8bQHkxws9aBnOfJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189322;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=f1fPpmXFjYakMN/6fTQCYytHsyWKv9BQ2pxHRXC/v5Q=;
	b=qOfYPSanOTCHyTY9EBLTNGCXRTjrUK87j/WwNf1n5CJLxUvHfwvBMlbh7qkVmgJWUWJb
	 +qGRqx5Gk13tx96FJ34oN+rrqqAM0MN0lfXyh5COboS1YhFj4ZNQq+wAsOctoE4q/QpjP
	 V4SdC887+8o/xTKdHSh9rC8zD+r6V24K6jMBgfoUYTy4bR37XiIvzs/e061oZ31SM/Qp6
	 h/z7r2NFI8e9Ori157UCLEkuhOgI/uBA+AVtJWaHYSphvJRVNwLgA981QLgqhKoPI8/xD
	 CgGOxQDoKlZ5XNeLPplIMO9iEuxOOQwMOW2jcD79xUp9ZwnJw5rvWd9ifNC4vRsUMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WTRJAnV7;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E8E606A6B0;
	Sun, 13 Dec 2026 19:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E8E606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WTRJAnV7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=f1
	fPpmXFjYakMN/6fTQCYytHsyWKv9BQ2pxHRXC/v5Q=; b=WTRJAnV7oe3rs5u7bA
	guYhtBlME3eQcPkQciznE28EQKxTlwK4APIgq2+16qJNUjSgQku5NKO+u0N2nx7q
	en1hF1zE4LXbQv2pgFOV9+jzmfVQuG1+8du0GnAsqj28eSJnU1+ffGKZ/hH1QsUV
	OwG/JSLj6FSOTK7C3kPCmPxW4=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v3ez7h5rqKfSNw--.34260S2;
	Mon, 14 Dec 2026 03:15:00 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
Date: Mon, 14 Dec 2026 03:14:58 +0800
Message-ID: <20261213191458.29097-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v3ez7h5rqKfSNw--.34260S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCryrGrykWr4fXw1UuFyUWrg_yoW5Gr1fpr
	WxGF15JFWvq3WY9FnrJF1DGF4rKrZ8JFWUKF1DJ3yxA3ZxGry7Krn2ka18CFW5KF4kJrWS
	grW29rZ3Jw1DuFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRknY5UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hRLUGse7rT1JgAA3Z

The byte and pixel RCGs use clk_byte2_ops and clk_pixel_ops, whose
set_rate always waits for the hardware update bit.  That update cannot
complete while the DSI PHY clock, the RCG parent, is off:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Mark the four RCGs with CLK_OPS_PARENT_ENABLE so the parent is enabled
around rate changes, following the sm8750 fix (commit 0acf9e65a47d).
The DSI driver reparents these clocks after the PHY has been enabled, so
the parents can be enabled when the rate is changed.

Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
lock failure occurs, and the display keeps working.

Fixes: 90114ca11476 ("clk: qcom: add SM8550 DISPCC driver")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index 030fc7ef1..7c7711217 100644
--- a/drivers/clk/qcom/dispcc-sm8550.c
+++ b/drivers/clk/qcom/dispcc-sm8550.c
@@ -308,7 +308,7 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src = {
 		.name = "disp_cc_mdss_byte0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -323,7 +323,7 @@ static struct clk_rcg2 disp_cc_mdss_byte1_clk_src = {
 		.name = "disp_cc_mdss_byte1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -636,7 +636,7 @@ static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src = {
 		.name = "disp_cc_mdss_pclk0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_pixel_ops,
 	},
 };
@@ -651,7 +651,7 @@ static struct clk_rcg2 disp_cc_mdss_pclk1_clk_src = {
 		.name = "disp_cc_mdss_pclk1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_pixel_ops,
 	},
 };
-- 
2.56.1

