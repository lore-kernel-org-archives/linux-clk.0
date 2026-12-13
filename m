Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199724;
	b=MAnl6KawFQpjfvW5sS7ywoqNX5312KgywHxf5vkSgBT0PGteCf8dkSDlYD8kmUdH1K9r
	 2+b+ZuWB+B1j9wkTW319ZcYoVv0ohZfNuSEIkKOTv/g6ju2QpbujBm8eo/vPslb195Qfp
	 9YrjREXN4yabLalMxTsIo4Mp+Ni3uwACOyFnAJDLTaDBSm8MVsLDMHkEfWEHMbd3ljkVM
	 pXKuD/myok4x0ESJiB+GOZF1KSrLmtUcapr+5hGUQqF/YcdUbSiD/Kt5pAD+NW6yUNnUX
	 oaJ2lrezN9M2MWinCCAeyi0gwEF+1tORDoBTtmsb+S9TKkt83Sc5QaL2vB3SoAWXa9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199724;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/BIFKuk0qf74wOKAhpxIIigpWLmmCmtvRpc9BRNoa/I=;
	b=kVNdVtR1O6Ii1nKrTUYoGGsC7BL7X5fhIahKy40PHPSEazMElLECHKm7Apydp0bHs0i5
	 vvlRoUqcnBAzeciW7+YGhnfViSMfwhnVyhljOA0O9djAYyq5j0/3ZauNXbKPKDwezdB3r
	 DMEFifqjWR3ghfmutIERsZoH1AmxIv1Y2dBJdCIBAlTvtvV6NLXGUP9eMUim5ZG+KTgAN
	 t8xxDsFWMjXXC+WjuaWxBV7a4diAYVMFpGWuo+y2Yj2L4GFodvAkRbunAVCNmDEKYqOWo
	 SCP9lY+DOt/YL+V7YoPbC9g1sUUNn0vAp7FLaixOz9KdwjqClNLXDjKZLgT/EYbWDFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=blek+y+b;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C27E606A33C;
	Sun, 13 Dec 2026 22:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C27E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=blek+y+b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/B
	IFKuk0qf74wOKAhpxIIigpWLmmCmtvRpc9BRNoa/I=; b=blek+y+byCJuUY0ESn
	N2cJnB7XngC5cRyGnOF8uCDHWyGyqRu0JePrkiOji2NtWkE/Q8pp637EXaUmqsl/
	eAbXiLo1TX4x9sIsazOxUp3vNNMosetp3eKpotEqzXg445P676tfltRSd9h6ZwHe
	cnL4jrlZQouvxcZkO0Y8lh1qA=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAHhDpXFx9rd4gmLw--.48247S2;
	Mon, 14 Dec 2026 06:08:23 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v3] clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
Date: Mon, 14 Dec 2026 06:08:22 +0800
Message-ID: <20261213220822.14035-1-zy349931@163.com>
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
X-CM-TRANSID:PigvCgAHhDpXFx9rd4gmLw--.48247S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCryrGrykWr4fXw1UCFyUZFb_yoW5Xr18pr
	WxGFn8JFW0q3Wa9FnrJF1DGFWrGrZ8JFWUKFnrGw4fAasrWFy2grn2ka18CFWUKF4kJrWI
	grZFgFZ3Jw1DuFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRH5diUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hh+g2sfF1gvzQAA3W

The byte and pixel RCGs use clk_byte2_ops and clk_pixel_ops, whose
set_rate always waits for the hardware update bit.  That update cannot
complete while the DSI PHY clock, the RCG parent, is off:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Mark the four RCGs with CLK_OPS_PARENT_ENABLE so the parent is enabled
around rate changes, following the sm8750 fix (commit 0acf9e65a47d),
and with CLK_IGNORE_UNUSED so that clk_disable_unused() leaves them and
their PLLs alone when the display driver has not taken over yet.

Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
lock failure occurs, and the display keeps working.

Fixes: 90114ca11476 ("clk: qcom: add SM8550 DISPCC driver")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index 030fc7ef1..cc668097a 100644
--- a/drivers/clk/qcom/dispcc-sm8550.c
+++ b/drivers/clk/qcom/dispcc-sm8550.c
@@ -308,7 +308,8 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src = {
 		.name = "disp_cc_mdss_byte0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -323,7 +324,8 @@ static struct clk_rcg2 disp_cc_mdss_byte1_clk_src = {
 		.name = "disp_cc_mdss_byte1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -636,7 +638,8 @@ static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src = {
 		.name = "disp_cc_mdss_pclk0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_pixel_ops,
 	},
 };
@@ -651,7 +654,8 @@ static struct clk_rcg2 disp_cc_mdss_pclk1_clk_src = {
 		.name = "disp_cc_mdss_pclk1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_pixel_ops,
 	},
 };
-- 
2.56.1

