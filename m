Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566989;
	b=m5VBtrEI2BPlqEK4U6hyTJSfCr/udVp+6Zu6TOavWthgZ3C2oLsNAfJGsfw68NKM5RDQ
	 l6C0lI54tcHgV3l2idoVGnjINgQmAsu/WtWhhMJOoaSco377vq25q9bO6DPejnmAjbyY2
	 HX8wp6Y7q22NcyrrkyOOV0Cafb9t4Wl8eODmJ3uZ08vtNZYnzLmIu3Ec2+HHU6atHQixQ
	 wE5MKsTskEqfSvmBcomOdywJf6BD869Qp4iUjhvLmlup61fDJJ6Y1VsArZv++sOSBPPBW
	 ZTsw7yjaXM1Q6ChBObiomOfOkMkz9bBwKNRvnUFl1XpoFWfE4vg7c5DSR4NR28x7rRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
	b=ITviFM0vg2cQhnL9zYqK2vy+2wz31faHeE7bMSlqrHBcK/WqjdCUn7WxQ282KjAcfwG6
	 J6tNKFGPY9g0yyO4NfHjGdDs4DPqVYO1Ijv6Z0UORhzrTiZtrJywQvIyGkj5Fot27thMv
	 QAjRIPe8IzpKsiC0fhCgqZ1h+uStO9mJY2LLErNMAY0+UcKH4nXvH4/tLdwhVBTtFwrMF
	 wytuNbCO4X6FgAPQkx4kp4q9bAydXG+XxC3LP7sh3Lyt36UJMqF5A6jvUFoaBjqRK6/Kf
	 b/GESNu6kfj8mEt9ZZIrcL7Hj8ZWdrkSwxCkmmLhQsb3ds/8U9j0V+BGYhAN8YqEauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0d/ZyEsK";
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084F3606A332
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 04:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084F3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0d/ZyEsK
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57e4bd7fb1eso652443b6e.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 20:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566988; x=1798171788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
        b=0d/ZyEsKxw/FcwtiiVHnZosO0G1y8jP2tZMkA8fQnyoAUyNay8SdtNNyfjeP909BgT
         pj470WzIeCNzLz/J6wwZLiZYIxfLSUbr+1JPAIcW13nBE1RfYixh9MaQ1oy9eOrd+Q9f
         Yx8Oc37rdIbYnUWT3zeBVpm0dq1PavHJHWwvDh6t/gjBmMFE8qZDgpMMVAhZND3Ac7xq
         Mz4K/cyFkqd9b2WQ8z30OQ94dBdbVdufN0pK3+O9dQCPnHHnrcNwlO22b+IYTTSiEmxR
         KuT46toH2O5wpko8bn4OSh1PONxIvpWdrWdJEYD1V2Btaed25oiXE9XV7N4nENwvxiXh
         lX1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566988; x=1798171788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
        b=ZMqQR9FWd4/MkXi+SEFjiWKzfg1kmv9AeQ9F9ym9FMUSfs0uCzNlAGKOjBfgyjKIbB
         zHHSdAUN1PcnH3anaunvhte8CZW5krx0qsC+Or5/qavaze6TryYvE4L0cKISjKPBcwkx
         PqUBbLypHUvqoDnGAqo8ehajlcHcjxSn6XQ389WjqwY91EM7qF7pjCKg+tdN7wD7nnaf
         O2UbbCxfzJW+AiaVHrLBJVxQrd3tXJbB88kPAXBcFDRAtNls5EXLynf6tdmssWpXNz71
         LncHMQt1mVABo9xsh3EcgSjBHCbos//6Zkhr0jh5T4/qbZqaRGZkdzfKCxU/J2VNT96H
         sg3g==
X-Forwarded-Encrypted: i=1; AL+hErFQ2KRqMVubTZAP1ofStBuyoyc6paMnXWGqY28UooJnCe3YROVzElNUToXa/sncs705svwUIXgjrHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT9fEZQbUtaEr4+Dxs103SGyDflHHymSVwN0ZqbsM0lR5Rf488
	m9RV9BeKA936NHvQUfi06ZvwlUI9aqfrGqEHTZuyaaVTma+suV9YkSpo
X-Gm-Gg: AZFdTZds3zx2H1OoBXuHfU16DozalAU8cNGrNbes44Kx4Tw+mEdoc1BHxKoQeGjqAyf
	qO6LJBxw5Pi0QSJBnC4FfR/07gAEaSWFZH2SIhi9g28fZRkYd+oqqXQ6RUNGkTdMUprHrGDLtfl
	u1hyM5Vw5uX/NulCmkeRPeCU+v3S+yEfjSDizTnm7glDWT0BymVPzzZwNpmLkMmk6V444c/cS+d
	0jkHJuG/WKxkbh6IL0QBpf9JgZv5fBTixrLuZmnWWOrvEMKqOir7Cn/pZRTN30aQw+jYm6iNcmf
	beweicRQZd/b3nsU+NoKfMdFKYABZsKYsGprFHBlYlUhaJ3vNy+a+NY1hCQWUgz9CQH6GCgssT6
	uXqOS2087CtDB99RDKld4dbD09lEREdal1++IkuIYBBAiZXUcYzBuiQH4lF+5DG/bJE5wt/whh2
	bBDv32VqdMUprJqaaRq6JWBb6LQNCYx938dLRVLCYT5TzHqJ21I/K14RyBl/PoulG4QYU2D/A2M
	Bgkqh1UL9mxM9aO4k0Qa/BSKJn8YHenC/RJ9LZ0FoZVUEngsQr2gErReyb7WOEEpxDlfU93a3B7
	nKV6AzcFb18mfY6LxM9wS8ME5wqDELC0/3su+hI514TPDSpObWquvpAB7MoYGD4UnciKyZ6otg4
	Rob5UVWjLI2Fo27QgR6Q8qZ/ys/mMC0KCHHpW06b7d7WhJdtWm5ACnmPUR4qiHu2NaGgWdv3WFW
	KYsfuLb5pxFtSE
X-Received: by 2002:a05:6808:16a7:b0:581:d85:61e7 with SMTP id 5614622812f47-58272665fd9mr2969924b6e.60.1797566988040;
        Thu, 17 Dec 2026 20:09:48 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:47 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 1/7] clk: ti: omap2: Put the clocks used for the boot rate message
Date: Fri, 18 Dec 2026 04:09:19 +0000
Message-ID: <20261218040941.1617552-2-oss.patchbox@gmail.com>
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

omap2xxx_dt_clk_init() looks up sys_ck (twice), dpll_ck and mpu_ck with
clk_get_sys() only to print their rates, and never puts them. Each
lookup allocates a consumer handle, so every OMAP2 boot leaves four of
them behind, still listed as consumers in debugfs clk_summary.

Look each clock up once and put it after the rates are printed.

Fixes: be67c3bf382c ("CLK: TI: OMAP2: add clock init support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-2xxx.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/ti/clk-2xxx.c b/drivers/clk/ti/clk-2xxx.c
index 363c4fdbe01f..6a07a5082d91 100644
--- a/drivers/clk/ti/clk-2xxx.c
+++ b/drivers/clk/ti/clk-2xxx.c
@@ -216,6 +216,8 @@ enum {
 
 static int __init omap2xxx_dt_clk_init(int soc_type)
 {
+	struct clk *sys_ck, *dpll_ck, *mpu_ck;
+
 	ti_dt_clocks_register(omap2xxx_clks);
 
 	if (soc_type == OMAP2_SOC_OMAP2420)
@@ -230,11 +232,19 @@ static int __init omap2xxx_dt_clk_init(int soc_type)
 	omap2_clk_enable_init_clocks(enable_init_clks,
 				     ARRAY_SIZE(enable_init_clks));
 
+	sys_ck = clk_get_sys(NULL, "sys_ck");
+	dpll_ck = clk_get_sys(NULL, "dpll_ck");
+	mpu_ck = clk_get_sys(NULL, "mpu_ck");
+
 	pr_info("Clocking rate (Crystal/DPLL/MPU): %ld.%01ld/%ld/%ld MHz\n",
-		(clk_get_rate(clk_get_sys(NULL, "sys_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "sys_ck")) / 100000) % 10,
-		(clk_get_rate(clk_get_sys(NULL, "dpll_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "mpu_ck")) / 1000000));
+		(clk_get_rate(sys_ck) / 1000000),
+		(clk_get_rate(sys_ck) / 100000) % 10,
+		(clk_get_rate(dpll_ck) / 1000000),
+		(clk_get_rate(mpu_ck) / 1000000));
+
+	clk_put(mpu_ck);
+	clk_put(dpll_ck);
+	clk_put(sys_ck);
 
 	return 0;
 }
-- 
2.56.1

