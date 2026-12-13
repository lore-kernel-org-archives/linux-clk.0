Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194050;
	b=IUQLW2snRe8WSshPrG3emneGXmRw6rnNb6xwK2IjEynzqesxEtWiNN+lmGjH2N/pHJqw
	 sAFzYUaxQDPSFvHQ0sucHbDNbDrSCpySkCYci8nN71TGacbBUTuLcyhVjp5M7ItMLie1M
	 nborpUGHyIV5/1IemrxA7IjuMGkeiE+5Eii9QEvHuhXFDUF0eDO7a+1o/ghsRVopE1XS4
	 fa++FnOXVMPXBIxvym/5Q9LLuAQo67k2UbfKMOGHcdXrSwDG63dRCvvBO87Q6AZsVPcMJ
	 wjxApChcGSdiybbTHpS9jvvalyQ/VPb9ShpwlpeDtXU4zXxS/EA5LPkONJ+gAvxLj/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194050;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mxWZDpKykrbDylFj9ZioehwYqycl/Kg3AmQZwbqWzzg=;
	b=XObUhnh/4H2vP8iONeovR2miFkh/g8PSq8O4N/FPoTu17NgEzkYlxpH3AF+2s1N0xwgv
	 HJjszBjWHk3g8RjCrX/pecUQa2bAzQfnZisx4GQDdMM0/8qV8eYNCV7xmZk77sD8/A7Iw
	 83QyJ+tuMLC5zM49jOp7POG46neBKwIa1fVwYro4YFW5w5AKWUnAgnjqMlaDA26R/vm1A
	 MY6NZMSXgp8Az5nviB2m1+Y8yLoWq+2+9t2qyf934S8SYAQwN+nhFwwQl60jGiPuOA/Bn
	 FgoGRDNaWO379eiDZpSrTjzagrso8q8ZhxloYAYXbooJF3agvprPO1dhSwzfsuXAqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HW510MFD;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB23606A32C;
	Sun, 13 Dec 2026 20:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB23606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HW510MFD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mx
	WZDpKykrbDylFj9ZioehwYqycl/Kg3AmQZwbqWzzg=; b=HW510MFDK7GFSLkAE8
	FRj+TKUoI6dJtKfdBR4oMxNdHGRh4vsXdx/nNxFWayAm9wQ99NQLz0RMwoReJ4ci
	PBlXhEQD6usr9nDbG3W+YepFb4ztv0EfyrEO46BJEC+RlM/LTD91xKrEAhymvu9x
	gK63KGNpTzTHLVPzxC2EVXqjc=
Received: from localhost (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgC3vygrAR9rl5DWKw--.15451S2;
	Mon, 14 Dec 2026 04:33:48 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] clk: qcom: clk-rcg2: clear the force enable bit when not parking
Date: Mon, 14 Dec 2026 04:33:47 +0800
Message-ID: <20261213203347.26546-1-zy349931@163.com>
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
X-CM-TRANSID:PSgvCgC3vygrAR9rl5DWKw--.15451S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWxur17uw1fXF1fKFWkCrg_yoW8Kr1xpF
	Wava45KF1v9r4a9F17KFyUKFyYgw4ktFWDJFZ7Wa40vwn8CF17tFy8Ka4FkF98Wwn7ZFWY
	q3y5XFW8Grs8CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi1xR3UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gzt8msfASzneQAA3+

clk_rcg2_shared_no_init_park() only caches the configuration register, so
an RCG that the bootloader left force enabled stays force enabled.  The
force enable bit is only meant to be set while the RCG is parked or while
its parent is being switched; while it is set, the RCG keeps running with
all of its branches off, and the clock framework can then turn off the
parent PLL, which wedges the GDSC that owns the RCG.

Clear the bit while caching the configuration, without parking the clock,
so the rate is still left unchanged at registration time.

Tested on the Xiaomi Pad 6S Pro (sm8550) with the msm driver built in:
the clocks that use these ops, including gcc_usb30_prim_master_clk_src
and disp_cc_mdss_mdp_clk_src (which uses them after the dispcc MDP RCG
change), are registered successfully and the display works.  The
bootloader does not leave the force enable bit set on this board, so the
change is defensive there.

Fixes: 7b6dfa1bbe7f ("clk: qcom: gcc-sm8550: Don't park the USB RCG at registration time")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/clk-rcg2.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/clk-rcg2.c b/drivers/clk/qcom/clk-rcg2.c
index c44c51d86..bdeeea09e 100644
--- a/drivers/clk/qcom/clk-rcg2.c
+++ b/drivers/clk/qcom/clk-rcg2.c
@@ -1563,13 +1563,25 @@ EXPORT_SYMBOL_GPL(clk_rcg2_shared_ops);
 static int clk_rcg2_shared_no_init_park(struct clk_hw *hw)
 {
 	struct clk_rcg2 *rcg = to_clk_rcg2(hw);
+	int ret;
 
 	/*
 	 * Read the config register so that the parent is properly mapped at
 	 * registration time.
 	 */
-	return regmap_read(rcg->clkr.regmap, rcg->cmd_rcgr + CFG_REG,
-			   &rcg->parked_cfg);
+	ret = regmap_read(rcg->clkr.regmap, rcg->cmd_rcgr + CFG_REG,
+			  &rcg->parked_cfg);
+	if (ret)
+		return ret;
+
+	/*
+	 * The force enable bit is only meant to be set while the RCG is
+	 * parked or its parent is being switched, so drop whatever the
+	 * bootloader left behind.  A force enabled RCG keeps running with
+	 * all its branches off, and the clock framework can then turn off
+	 * the parent PLL and wedge the GDSC that owns the RCG.
+	 */
+	return clk_rcg2_clear_force_enable(hw);
 }
 
 const struct clk_ops clk_rcg2_shared_floor_ops = {
-- 
2.56.1

