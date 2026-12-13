Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182266;
	b=gKLM+JSVLYe6j0UshJYwS/HbLtrpin0D3SPhzG/0jLFS9v354kXL8EmwKa6dGwFcLB9e
	 TXD0R7IqFOZPHKhANFEI9H0shImaFa0R2ycxIcoYsGCfWquFjHCruup00q/IiBptNaxmP
	 PyhchwPRr9k5vqZRzmqUTj6Fvel7eHeOkCQbz6jG6Q64tLV3J5+Miqnlxr9gXPCKJIzpo
	 Gg7Q0wO2BIe3taIGyolwqy1inyeopQA6ja/diy0jcUnbVFjjwTw+0f6i9qdBirVMsHukg
	 4r3nsrncP5cAc10LFGz4DA3OUIc1BoqUXonALbSsYbzWEbFCr1iGLCvRMRLdH7zG3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182266;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+Kl3IDGRUTpucVOrUKFiuzJEXvK06MyzJbIByCR6lV0=;
	b=D/ALkK74l13p2xcMmxn69nQpLENoeowi1iylrTPzs5XrDHJqQBlKWdd775kQtOZ72oMY
	 P6bNx/wr+wN4Sjj8edkam0hvfNUz3YqlktnKEsNv6A01NoEW+HO02hVAPdKY2lY4CGVFh
	 dtbamQWGiMIjgvHIcSJTrc9BnqIvK1UIXDW9n4/mUdFXIzUNLd7SSomhcsdaqNG2lMri+
	 KKhnsEu4l166nEtZO12ktZxblGhR6T+DbXEMbe5/ZLPG+lP2xFanG9vpmu/6KhmBDiZQ+
	 ba9ft7rBCOk737gnbzQicYIv05ZQqsqwWP/e7riVzo4xlNwD8LHyMaF8W3F3diJBSZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oWQax3II;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D73606A698;
	Sun, 13 Dec 2026 17:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D73606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oWQax3II
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+K
	l3IDGRUTpucVOrUKFiuzJEXvK06MyzJbIByCR6lV0=; b=oWQax3IIvdpivYkPwU
	r/GTQ+C3wB7yFq/p9Zrgc1M5wLu2xLgyJ3mamzqebVf5aTUrzdpAR8Aauyo79qpm
	/NisQYgnkKZfUwKBQSsaTFMGpM3GYQtCc0TaAek7t7PW5rT4PVI16huLjbkb3fHN
	dyP8lOLqRz8lx0ORLxa5/WsA8=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v2Ah0x5rNM_BNw--.5242S2;
	Mon, 14 Dec 2026 01:17:22 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
Date: Mon, 14 Dec 2026 01:17:20 +0800
Message-ID: <20261213171720.26318-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3v2Ah0x5rNM_BNw--.5242S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCryrGrykWr4fXw1UZw1DZFb_yoW5GrWUpr
	WxGF15JFW0q3WY9FnrJF1DJF4rKrZ8JFWDKF1DJ3yxAasxGFy2grn2ka10kFWYyFykJrWS
	qrW29393Jw1DuFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi4CJPUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gJfZGse0yIb0AAA3c

The byte and pixel RCGs use clk_byte2_ops and clk_pixel_ops, whose
set_rate always waits for the hardware update bit.  That update cannot
complete while the DSI PHY clock, the RCG parent, is off:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Mark the four RCGs with CLK_OPS_PARENT_ENABLE so the parent is enabled
around rate changes, following the sm8750 fix (commit 0acf9e65a47d).

Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
lock failure occurs, and the display keeps working.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index cae4643ad..882728ca7 100644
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

