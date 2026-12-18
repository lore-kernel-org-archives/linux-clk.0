Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567004;
	b=SlcL3COkemNZO48z8oC4jwFrtN7Xlt+pPmykWyI0lYckLSbtnPq4nJ6tHAD2Lrn0LctW
	 8EycVfXKyCgKEamD4rZO/9T/6TKaT3HgwejeZGJAMRvmvrET9f5qoR+ww2GKw4qOlf3XU
	 zwmlhIUgCK/I84X8BTXq4vcrOma9vrShJK5n53neGEwCEepiwBNHGUXux8toOd8asgdNl
	 3lSFcnYkAFReWKuy00XvxnmPGOy9yhyxV2DzuspazgDfKJN8DSrYMoYi4yBTcBZPEfYTX
	 9PfP+D3AJZlTZBeS9Jd6Ff8q0Fcr1bDkslBDK2NvtHcwd3gdNnIZ5dJLpzJhyKlcVLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
	b=zApth//HUwzWVSdkl7eSO9eAgKuteH1i3Oe++YBeYrelr47eQlQHbRRui/hOSBOuFs8i
	 2DVEmGG0Qwp5R4ink2WKBbOOIskGP3cx8BURbsX3810rypD+3ohwA5SL2IVZmGT7jxNas
	 +rQ4e13sLPevn1/YRzxcyZwVpopnW3auA7R3u0oPQGXKSqJsa0svgsnv4ahv7BvtEKnBy
	 447FXOdUQxiRHpaXqfutHlrGoDs+PO1wjPOO17d5LDexLiVlFl9tbax14P2K97DkbmzcW
	 sXeXXC/rAf18t6Sk0azu8QDTceHtQmtMcY28lhxcz6BbJy/EDSIET/MhkgnCPZd1CrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+wEfelU;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE66B606A686
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE66B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+wEfelU
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866146dc791so143304a34.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567003; x=1798171803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
        b=e+wEfelUo4LdwLPOHs7yFLGwoJTO/7f8zaphVaNbZkLXRm7KInOA2OBT+jFky4fJuy
         0uFty/mvV8+uyeXnI/gjcBcz9Gq2miOgJPd5Y/bJch5v3NEwEDBeQe+LqTc2IcFoXXJt
         YuHznghBpnTqxJHpCJVEr11UuPdNeWkI1+wEbbVOfmpxQ15yZkfMWEOH2HSHdc/g3CNu
         TwV71IUhAVghWZu+/4v7pS28euOLRytHpxvKLFLA0ViDUQw8/dnfn3vtGbpwSrbUV2Xk
         LztQoFemZyJVY7KbdW5yb4uhjRDe/IAF3O90/VBgf1UN70SBVODUohepzcORQWkZdTsw
         +paw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567003; x=1798171803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
        b=QHn/Z2iyj8r6HcL0+izNISIFceFUmEZCEw+3JY9kY14dyCQt8N7wBLWLveeeyLJZhB
         wJ0qKJxG867dzIFM/J6MfMfwoRRnNCMmv2hTqXYCeFz592oVbuF9x+7p6935dALee37s
         xXD/DpkhyjJKv3i/T/bLC/CGAXE0idGrVo1QiWd8wcgs2nMSyF6UM16t3QqAS4lggb2Y
         88gTr7arvHa+vGbiAUHCQAJZVT8CiPHlxtZdJcz9m+1d8bIn83R3yqCTUqOtN901MCI7
         8yro+4VxAiw2J/ODzal1BTUS9ltJ1h9GfObwq9JI4SaI8976Bd8rzvQeak5vP8WkIjp2
         KTnA==
X-Forwarded-Encrypted: i=1; AL+hErHiE6Tm0jA1FU1o7LNNZ869GKszF6/rEDA8PoFg2S6YR1E56+CkqofGN2ZK3acq0rhrHQ/o0YLgVBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkym884oL6ZFMgyIWSvQTwWoUvYMfHooxjrtUws8z2exrgCaqQ
	BW17PiQ5xw+S2c7Ob31zso1fFXKsXO0lW0BZj7uIhpaSBMrDe8jo5M6f
X-Gm-Gg: AZFdTZeA06dXWfz2ElzbhUKbUKCGp7cXxcT0CwkbZfYexIkuLVGe3T78kns8gCDM3wj
	zhOVmXu9W4aa3VTIFetA0J68lAIPUDN/yIKPRsuHudn9sipa1dPpAFr9ihKp0vEuFEHxc4UGJTy
	5k+vCnZ4XlOA64leLmuIULrfik2BtdADKovaD1EvoRb6PzISQEGPUFRspVczdZ+ITjnDpCRPARy
	AMO5GlCWlnOs4SYxXAqOXyE/Keuq6JQbBpN6FnG3d937OdWahj5Cz3bW7DvfE6r43WV6fk030e+
	+hm4ESEkhY7NZs2mYxCFIItUaDduWTz5NNcITgUzoXyPUrLOZVLX5DO78Tr+5j/0BtPvQmqUUkp
	V+mgTOJMDs43nrVYXLSAzw3bZt4FJM8bYn7XvQFJlr5NRtlY9Ynrf9Ze2FSHipHVTqP88WttarB
	/hjot5f3Lce2LAmWfsMpWa9ytBzPFFVZ/pUSfu6mwG+OAQ6/lsHAFZR6VUmXdECEj3ep7JWd05O
	0ecExZr5ZeLSf2pbXOZ/MghrHf+M1S2GCCY4Zh1HfO94fjiquyB2fe5fQAOzY0CYq2udJnRTn6J
	+jOi5Qj6J0iLEkGxCJTkw3gwMVoYYFRk/n6g5xhU9LKldePkoRaMPx5PALedzAaQZFP3vGnwNmu
	6j7rTs2tAxBuf9bSXAhhYBUYWV0rDd/GZmBgecRec4NYxf+xpOHUqQi9abi1lSk8BZSW4WF80GZ
	SJzLcj5WHoPBze
X-Received: by 2002:a05:6808:150e:b0:580:4b20:2642 with SMTP id 5614622812f47-582539807fbmr3503177b6e.46.1797567002934;
        Thu, 17 Dec 2026 20:10:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:10:02 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 7/7] clk: ti: omap5: Put the clocks used for the DPLL setup
Date: Fri, 18 Dec 2026 04:09:25 +0000
Message-ID: <20261218040941.1617552-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

omap5xxx_dt_clk_init() looks up seven clocks with clk_get_sys() to set
up the ABE and USB DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP5 boot leaves seven of them behind.

Put each clock once it has been used. Three of them are only used if
the step before worked, so a failed lookup is not caught there; skip
the put for an error pointer, which clk_put() would warn about.

Fixes: 52b14728dd89 ("CLK: TI: add omap5 clock init file")
Fixes: 62125a46cd71 ("CLK: TI: omap5: Initialize USB_DPLL at boot")
Fixes: 81c7e03acbcb ("CLK: TI: clk-54xx: Set the rate for dpll_abe_m2x2_ck")
Fixes: 66cc7af38149 ("clk: ti: omap5: Fix reboot DPLL lock failure when using ABE TIMERs")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Changes in v2:
- Skip the put for the three clocks that may hold an error pointer.
- Link to v1: https://lore.kernel.org/all/20261215165546.3025356-1-oss.patchbox@gmail.com/

 drivers/clk/ti/clk-54xx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/ti/clk-54xx.c b/drivers/clk/ti/clk-54xx.c
index 74dfd5823f83..6f4b0d4a1282 100644
--- a/drivers/clk/ti/clk-54xx.c
+++ b/drivers/clk/ti/clk-54xx.c
@@ -622,6 +622,7 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_clk_mux");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(abe_dpll_ref);
 
 	/*
 	 * This must also be set to sys_32k_ck to match or
@@ -631,26 +632,35 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_byp = clk_get_sys(NULL, "abe_dpll_bypass_clk_mux");
 	if (!rc)
 		rc = clk_set_parent(abe_dpll_byp, sys_32k_ck);
+	if (!IS_ERR(abe_dpll_byp))
+		clk_put(abe_dpll_byp);
+	clk_put(sys_32k_ck);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_m2x2_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ * 2);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE m2x2 DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to configure USB DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_m2_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ/2);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to set USB_DPLL M2 OUT\n", __func__);
 
-- 
2.56.1

