Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981063;
	b=GhKEr+TbP84/gvAtAMYL2rt6AJ+9sAh0F8MvzjNJkP6ubwa4IW2zVaalelUuNsOMyusq
	 zKKlVJ5tl7ULl8Y1VFHnaBdTdE7zGC/IKVV9LJpLVjdNj/sE94ZBDhJ7OeHWCvf+7Hbxm
	 jOctIh8wAvddSmCB8ov/bV/MSSWq/27KLxytwcJ2cOryL47u+behFwKpc5BDV7Fvnefze
	 UsTVkvGTboj+/307vhZVrJdb74FBRWxctOLZiHA4KI5a0uvy3TtC27V2Ow3rlj5gYi1Jx
	 23xviD1fpy7m9cy+iYuRLsgjl+E2Ie8LhNmSeKSAVKovCmhWdHIU+HZAkG8VoT5oFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
	b=3XfNnUahwQoHw6Cn9xwbYMXJJUcQ9jdrUK8rgILkCxyaZTXPKQA9QK1nmEuYeWlDgt/5
	 o2gcFBC4Xrq8B4jsbTkz1uiB2FiQFSTcDLBpNp97HnH7xM2RbZEYeV83uWtDJcwoHdRpH
	 gqiL1OK4TmZ+PEZ8I0NcaFOqIi49HWehzXNMFCu6fFJUXL2YMdy+bydBUhoalf9kTrNH6
	 qwd8t7bJC66ov/zsSa29p+Teq53eAdEIiMtQOVkVNEqQmQuQyQCcsxeADR/TakagvXDuv
	 uGkZwCMJTkHqk7ZWieawbsnmeDeiWvEZ0re1cWMvEf+49nARjBvA+I8zql+5zuYSn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPibSZnk;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE1F606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE1F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPibSZnk
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso6309211e87.0
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 11:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981061; x=1796585861; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
        b=YPibSZnkmffW/fxcPSWGC45C/AAPJ5rp4Bn4Hp2bwaeOYfjBopwUCnM1xUGFcz9Z//
         b+vM+N0qfjMmmef/I23IKE8IkKsLHiC/QVBJalLio4Vjjk2MYoibtK1nCj4+E7+2WXqr
         VRrSv83jpWw7i4JLjcL0W0a8yChVGvEQD2cd682XuDHDhiK5J04mS5yNLaulCjfKkQ7z
         brPQXNu17pfOINJHI+Haudk6Nwa/rqO+qysXeuVFx3CKPcb8w8DPKEuLSi5jYQL+avcE
         o5yDQId1/TMckbDli+FV/Dr/2I0RDwhGkbCgujmX4oAIxQrDl6VMww+11pHF8IQHYcUd
         q4Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981061; x=1796585861;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
        b=TT+sO/WbM3A63Hz2r9dveStQfrNF4hkNFSxLqL/x28XKASMpAbvBgaemJUNroFvDr7
         HQyP/bPdVPsluz2knTDH/OjLmNcpy+mhW3eu5LC1WKgsiyebYbE5g2r/vrnaJ8YvYjkR
         Vgoj4rBqufVS2HLT/bkQuHnmf2joZIipPTEpJmPytkw7jEOh39BUGzvojZ0nALTJQa53
         v2Sut1kev7hFZnleTC+dtvm3U0G4fmVCUjhagK7YVEsUjIIs9YZEHXJWG/BdvLE1G81h
         uuOGUE7BTpS21X4CtbHs6h4YDiBhj5DeAvRMKdxZ2uuMYDwoLSBCFfZxQ0xMgtgq6HtZ
         uX9w==
X-Forwarded-Encrypted: i=1; AL+hErGwL8xpLdq03ZUXhUUC7BKHDqDn3zMUj3kmpFRDzWMG4L7kQzpxKkVWBmbbpgCO5p4Pw9MBuyxypoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8pMwvMvO/KfHgiMEPR7zsHpo3r/+lkt48s2sT0qSLT0Q75DYw
	kkUz0qDp9SVCdJH3TInbQMUV0IL9ECVaZCpBK0m8YjrwvsOLDs+zk86IgW9boB8F
X-Gm-Gg: AZFdTZf6HIJcZ3lroAVylLxMsf/GswI2tgC4JSMUUZef78lPRbAKw2gPSe+yvfM84xF
	yvGx/fV6w2TLAR2CM2127bGiT5k2OpOWzJTaIuT5kNoqR6uQPlauYaIGl4A4ohV9RPIem/vs7ll
	XMHYvnfCtle0XLGBmvL995I4D5HnewNMP7K1dLaE1SRB77QuZROKQOm0J85DavAy4UDgYBKSkPZ
	v8BAd2Y97bbUbfU/3Gum764Ho/H42xXhrpF+zOPmvoczIb6xc4HzAwm/AzebSpqC8Iws77KO7uZ
	PLXvD1UZN8h5UCBqshpBFz09hZFFjntg9uHYzG3P8LHfVN4dIPAoeEgOCnX7U1/KMgOsXj6pAIt
	Qe3wgjUeFvU77B26VnwwMDoOJI7m7uPfPFPFB7DOaqqbQL9HNhlbm34UeuHDpGfOa2Ge/sxLWmZ
	UR82lFS7neUNf+I9+UW0A/Sb6S6vlq9Co0IXBt7uYlbclx20N7IoxnOygcWktreT5iXdggkXVQX
	d2gEvbfWrobt5lC1BrSq7GF4fLPBg/8mUVRPzBEy7vyxw5ppvXyWu6dEix59vK7cNposMSjVwvX
	gCP3s0/6YcGeYbG9Ad5PJn3tsCq+kmk=
X-Received: by 2002:a05:6512:3a8b:b0:5ba:4408:77fc with SMTP id 2adb3069b0e04-5c1bc89cc28mr8843084e87.64.1795981061150;
        Sun, 29 Nov 2026 11:37:41 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:37:39 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: 
 [PATCH] clk: imx5: Check the IIM clock before reading the i.MX53 revision
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

During i.MX53 device-tree boot, mx53_clocks_init() reads the silicon
revision from the IIM after calling clk_prepare_enable(). The IIM gate
registration can return an error pointer that clk_prepare() dereferences.
If a valid clock fails to prepare or enable, the callback still reads
the IIM without acquiring its clock and then attempts an unmatched
disable and unprepare.

Use the existing registration diagnostic and skip the revision read
when the IIM gate failed to register. Log prepare or enable failures,
and read the revision and release the clock only after a successful
acquisition. Continue USB and UART clock setup in all cases.

Verified the control flow by source
inspection, cross-built clk-imx5.o with ARM imx_v6_v7_defconfig, and ran
git diff --check and checkpatch. No runtime or hardware reproduction
was performed.

Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx5.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
index 9c5f489b3975d..d3fc9fcd8ec2f 100644
--- a/drivers/clk/imx/clk-imx5.c
+++ b/drivers/clk/imx/clk-imx5.c
@@ -472,7 +472,9 @@ static void __init mx53_clocks_init(struct device_node *np)
 {
 	void __iomem *ccm_base;
 	void __iomem *pll_base;
+	struct clk *iim_clk;
 	unsigned long r;
+	int ret;
 
 	pll_base = ioremap(MX53_DPLL1_BASE, SZ_16K);
 	WARN_ON(!pll_base);
@@ -602,9 +604,16 @@ static void __init mx53_clocks_init(struct device_node *np)
 	/* make sure step clock is running from 24MHz */
 	clk_set_parent(clk[IMX5_CLK_STEP_SEL], clk[IMX5_CLK_LP_APM]);
 
-	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
-	imx_print_silicon_rev("i.MX53", mx53_revision());
-	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
+	iim_clk = clk[IMX5_CLK_IIM_GATE];
+	if (!IS_ERR(iim_clk)) {
+		ret = clk_prepare_enable(iim_clk);
+		if (ret) {
+			pr_err("i.MX53: failed to enable IIM clock: %d\n", ret);
+		} else {
+			imx_print_silicon_rev("i.MX53", mx53_revision());
+			clk_disable_unprepare(iim_clk);
+		}
+	}
 
 	r = clk_round_rate(clk[IMX5_CLK_USBOH3_PER_GATE], 54000000);
 	clk_set_rate(clk[IMX5_CLK_USBOH3_PER_GATE], r);
-- 
2.34.1
