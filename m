Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189319;
	b=zGwBFubCC+G0/MUZiCCyCrHyiwE2D0HgAZg3kuD5MH0AEcTXaPesUtcwhSvTE7Yb/bQn
	 ZaaZwoN0pzD1AYXnJXXW/y5E5II3yL0hwu7Birkz1GzpeVHORS3qIyNcjaE4/ymUJeiPn
	 wKPPvwj1D/GMCJxXk2qSuP9IXqUE7gIgCgrEiALIn3H5LGZ3cjZ9RNN6uD7rcq67C/+Hw
	 d1X/jpZj4wBP1E74cTOoaCcx2hDlMPW0ujt2z3hUeuODnZZKSWI1tGrjpw87xtmdOZtom
	 HbE+deiiPEPbz6B4lPtCLZbcFHAVX82YJe4pp+6raPiKfFQXtuLOMHjXORRcwRUu2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189319;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eR/Q2CxTFBk+xdT1d91Z9MCIumk9Tiq7NyFityIsPEk=;
	b=2aAiCBh+ilCTsr201NLyWF03AuHySlLvSLL7v41MEuRFURsCm4iPQD8QoYOVJ5reZKBX
	 gQsR8xC1Ne0P0elLQm8nK2KiwCMzs9rc3qKhAhFpTWOcmLMErvhF7GdGogHfSuy7oL0rb
	 pIbhWKvZvFZ95gV0vJDJs5OeK/95l2fUgt1zXdq9CSQqN5HHMRZMFY91tRArI7YSqULFL
	 IURr38RkJZb17KQEPktxtc96Kzi9yntS+s4Z6mfe3+W+eCfg41fanAUP03A3qbFb/l0se
	 lr5Qd+muQxcNxydhbADvwHTKGwv02vAbQu8LjSqb41D1MkLLMbDPDLrOStsWUIkjJMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cKcGkORM;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4DC606A685;
	Sun, 13 Dec 2026 19:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4DC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cKcGkORM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=eR
	/Q2CxTFBk+xdT1d91Z9MCIumk9Tiq7NyFityIsPEk=; b=cKcGkORMn9dimiBj2q
	ilwrtluXFx3LWWbmTTBDJTm/Ez9ayvRRFH0L0r6BZn+ldnbrisMfBdt9d3IP3nQK
	KHacVqzYyrwEv/wotMZJMzXVs/4UZAZrvTTHWlBysRLu8EsSD1fEaa5gEco8dLRn
	2HZKV+k8jbF9FQlLfWXAlaDy4=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3dwK07h5rtD_6Og--.56906S2;
	Mon, 14 Dec 2026 03:15:01 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] clk: qcom: clk-rcg2: clear the force enable bit when not parking
Date: Mon, 14 Dec 2026 03:14:59 +0800
Message-ID: <20261213191459.29134-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3dwK07h5rtD_6Og--.56906S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWxur17uw1fXF1fKFWkCrg_yoW8trWkpF
	W2va45GF4vgr4a9F17KFyUKFyYgw4ktFZxGFZ7Wa4jvwn8CF17tF18KasYkas8Ww1kZFWY
	q3y5XFW8GFn8CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pELvtLUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hVLUGse7rX1SQAA32

clk_rcg2_shared_no_init_park() only caches the configuration register, so
an RCG that the bootloader left force enabled stays force enabled.  The
force enable bit is only meant to be set while the RCG is parked or while
its parent is being switched; while it is set, the RCG keeps running with
all of its branches off, and the clock framework can then turn off the
parent PLL, which wedges the GDSC that owns the RCG.

Clear the bit while caching the configuration, without parking the clock,
so the rate is still left unchanged at registration time.

Tested on the Xiaomi Pad 6S Pro (sm8550) with the msm driver built in:
both clocks that use these ops (gcc_usb30_prim_master_clk_src and
disp_cc_mdss_mdp_clk_src) are registered successfully and the display
works.  The bootloader does not leave the force enable bit set on this
board, so the change is defensive there.

Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")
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

