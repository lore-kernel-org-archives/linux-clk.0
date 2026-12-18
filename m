Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566995;
	b=Ou3Z+92j3M73YyokPKJluwcjjuNTUuq800ZdJXfLSC2e06apjzgsudT7cmdyhgM4zJET
	 25IqMybrgbTkj0VzDP0zCSOgjwbNj2InjZYIbuojUAmqNG//PlVIm2kotCkCVQ7plRTOO
	 luxPydz/hE9yXphlO0zxwIYkg2K6Io2gp6aGlRyLdS+9O4fedvxNbJoq6ig4UZQNJQZ64
	 3DFq7SvsiTreu5/J0XtRDVpHtaQyFcp2suKD0JwFv3vJ2iAOQ5qXqYmldY7+Gg9BUrX7w
	 1oCVt+Ml3Hs45CsgdlcjXwI9xShJyiv3TqA6P0kFxHww0HPy23LNrFt/5TE5asQ7U3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
	b=Ygb1siyv4ubxI8Gu1nnL7pDgm9LjH2ZkG5HXmVjr54Collnwkh2SnSQTsdgTNct/1cx3
	 99yXo61AeXCOz2MwA8LdyIEuGqnb0zcTnk7ms2zQXyiimiIKElr7tqV8m85mAe3qjqiJ3
	 HIYjgPody/99QahVAIn4Zjbb4LYEBPIR2oO3UosmQ2bAU813mZD7+ChUeyLaBr0acShYb
	 EVM1ewO48XNd7f3rXSjDnDlRbUjCN1M1sBQaLplNQ8Nh09PY42lgPLq32BSft1P57K8Hb
	 1zp5QOyKUKsiEMJ01SrrZLPYiK8HOi98h4HUr9DU/iupecjRw1A2bWwmgsznrsJnZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlXvQjQC;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE66606A339
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE66606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlXvQjQC
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86473d9d91eso700282a34.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566993; x=1798171793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
        b=UlXvQjQCHCw4wIRQrupi6ZEyM/YFIfVzzChY3stjVgtx+MNe7AHvgE2zbxuV1N4pzr
         xINraBbycn8Wq6ylFdW0nfLwTs3xIUXsZuHL09rPX3ci2MgqY93O3CvcrZKn/ri6OT9T
         aklAMM9pWSFD6J0pA2p6RqFNtZ1DuJLt7sud4/z5VEyjT+An4KDwNCd4XM23u+1sWdJG
         65QlPL8IQMu5tEdtoTxojrxOCrkgrdj8Rpn2fMEc9L7cjtrENDnGhtd8TQnwiJfWocZf
         kqmnG5QihRPDI8vdtMfj3Vase4vJdUZUn6oqcisbPETyZXkO1bMZdxWEJEoMY99bR8mw
         fcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566993; x=1798171793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
        b=vDD/oNM6uY5yFRN1jJH4ZIHZkU/XKRd5xLJPS1WLXREqKKDP0WiF+YZdKJpjDl68kr
         BXcf+2rgPc9yAlOauzDQap7lPeimImo/v4rjEbZnLnUhNKQsWHzm6NHeYXSdCDSJZTQj
         IrWUIZGNujRSCAHk0H02VIXxZnmLWDuMfEED8BBE4D1y1V9pWo5AO790U+BwJ70/+dib
         UpFTFJPgaL/j+1QEQYB8ERk2XsQhLwxsSoLKao0iudYFsouFoQkGv0jrl/ySkp9Ou/Ag
         5A8kwGHQu+BXXD9lHiUWEZmPPYS2xulNoHNG6VjC/nVkqrCJaPoPA7p1cAZ02axeBwzB
         tnrQ==
X-Forwarded-Encrypted: i=1; AL+hErHZgbfJaGke4R+RptHS8DPfjdWVSk26urP8WfMSpr4nYazc5xqG+/KsmuNuNq5dOzuOZsjWuWdEjuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj9cu87bUtj9zmQyzQzxtT3b+ETGuzD648w3jQ0TKwnelYR085
	iBYFGqFQhX+L86GyKgGqraMa7ZiNnIpEJZltLxlubquFVvo0EBmqK5PM
X-Gm-Gg: AZFdTZfzCwRkYyWfyglCXtiIfKPzqb3J7QGs4P98DpNZByJQlgXFu+lMmeHmAd/lQim
	vEWHd+1MDmaOIq6OeYb+RzLkz40ZBvQgcDEZ5+oUc3PhUkcGo+OlQNsPkgBfJEb+kmzPb/fVAl3
	dbHJISj1QkaXLCIWaGePr8KxbDWX3RkZjtyyaR+uDjHMOE976ZRKSFePubkS6ZIY4BBbeJsj12H
	bldCAx0HVb5MJN/jWdOxMsMIFsu+s62N0HIeTQr/o0ptWNv2H0v67AdjQSZb8yeIMXlii1G7KLv
	E4fsiDQw29UtcbzeqdcMbaZugPbZpqVmfo7XUMidpUXtzgd2UGGltTEeoft/LlrLiiIN9rogsKT
	qENqihLcmeuTBqFE4EVdAmOA0BJpdLHk/uZlboWjwckfV5dPSVXyXnG0T0H8vfg4TenqDb/kY/p
	vLDU2dTF9MTkb6wEw6aX//HNmFZ0cDdOwikIAaHFv6wwObj9FBni5fdD4GYTiEaQeMtD6wIMW1U
	1KC9hnpzArezex6WArRL7q239ZSQl6pqts6Axg5xvhLmdKxT7VkGbx5lAOVhmxfK1nP3en72Lcl
	pyo7fa4NWyJMseyzWiPR8H/ZTwqAbGcOM+BIov6F1kYvWiT50ZIZOy1K1SP/fVnWwhpMauvs2Hs
	5LJ5HNiJWIzpJ3OVdUArJT3uRKUWNKJpIW73/p3/JBJEJjCwObN9VzayxeJgFsDuWiDJ9tmsSrG
	yahUaXQ4g8WipW
X-Received: by 2002:a05:6808:5086:b0:4d6:90f3:74b2 with SMTP id 5614622812f47-5827223adaemr2759915b6e.50.1797566993310;
        Thu, 17 Dec 2026 20:09:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:52 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 3/7] clk: ti: omap3: Put the clocks used for the boot rate message
Date: Fri, 18 Dec 2026 04:09:21 +0000
Message-ID: <20261218040941.1617552-4-oss.patchbox@gmail.com>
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

omap3xxx_dt_clk_init() looks up osc_sys_ck (twice), core_ck and arm_fck
with clk_get_sys() only to print their rates, and never puts them. Each
lookup allocates a consumer handle, so every OMAP3 boot leaves four of
them behind, still listed as consumers in debugfs clk_summary.

Look each clock up once and put it after the rates are printed.

Fixes: aafd900cab87 ("CLK: TI: add omap3 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-3xxx.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/ti/clk-3xxx.c b/drivers/clk/ti/clk-3xxx.c
index ae943ea63c6c..4fddec153f53 100644
--- a/drivers/clk/ti/clk-3xxx.c
+++ b/drivers/clk/ti/clk-3xxx.c
@@ -299,6 +299,8 @@ void __init omap3_clk_lock_dpll5(void)
 
 static int __init omap3xxx_dt_clk_init(int soc_type)
 {
+	struct clk *osc_sys_ck, *core_ck, *arm_fck;
+
 	if (soc_type == OMAP3_SOC_AM35XX || soc_type == OMAP3_SOC_OMAP3630 ||
 	    soc_type == OMAP3_SOC_OMAP3430_ES1 ||
 	    soc_type == OMAP3_SOC_OMAP3430_ES2_PLUS)
@@ -325,11 +327,19 @@ static int __init omap3xxx_dt_clk_init(int soc_type)
 	omap2_clk_enable_init_clocks(enable_init_clks,
 				     ARRAY_SIZE(enable_init_clks));
 
+	osc_sys_ck = clk_get_sys(NULL, "osc_sys_ck");
+	core_ck = clk_get_sys(NULL, "core_ck");
+	arm_fck = clk_get_sys(NULL, "arm_fck");
+
 	pr_info("Clocking rate (Crystal/Core/MPU): %ld.%01ld/%ld/%ld MHz\n",
-		(clk_get_rate(clk_get_sys(NULL, "osc_sys_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "osc_sys_ck")) / 100000) % 10,
-		(clk_get_rate(clk_get_sys(NULL, "core_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "arm_fck")) / 1000000));
+		(clk_get_rate(osc_sys_ck) / 1000000),
+		(clk_get_rate(osc_sys_ck) / 100000) % 10,
+		(clk_get_rate(core_ck) / 1000000),
+		(clk_get_rate(arm_fck) / 1000000));
+
+	clk_put(arm_fck);
+	clk_put(core_ck);
+	clk_put(osc_sys_ck);
 
 	if (soc_type != OMAP3_SOC_OMAP3430_ES1)
 		omap3_clk_lock_dpll5();
-- 
2.56.1

