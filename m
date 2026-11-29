Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980833;
	b=maIWxXVoUT8sn6ZRPv+JEaI0BqscjSVWsOvJQf44L+ouC2CPtVSqq6+j16rZsZCcS0tL
	 GVL9m1mBvyM4MJ0X7Ujwe66UqtuMZRivdcvNJ3pvoB0qYO7eLUQpIclqpjrDgc38+GnQW
	 Ibmg5oT5X+XT0TV/zxp8uku4iRCocXJt1waa0eZkTnd5+aAzvmdkVGiWtnViYSHbUebmp
	 q3tJ4qObXOLa2g//xPbC+0WF/k76xpH5r8KA9GgTwD/8Jg+yBTQP19zm+AZJcuN13tQt3
	 Fjq2CetvGfmh9bTYZ3bad2ssiB73CMDuoiKnvos832Cl4hxbgR3oqWa0PSkHkdIHI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
	b=zVMtlVL/a/ekWxyrrL+EFKwdNcvDIun+9s2CcMq4pVdQgQRzpliMXARoljV1R6/Hehma
	 LAsq/8h/DwBahJ9fHRWGxjrIkVY1Y/aEYAnsmWHl+04pPGR2V7GlmSYI6wpfw9TfysDvL
	 mYXlcT2sLhPOHzy8WJVQniGdMePdN4MxByYXd7wXUgHOfrg4Roq2XX6yRgEU7+Bl6wrqR
	 z207tOA111+7BdPeRnxOnDC+TtnepUTB9Dt9LVzlYyHkmDHdfthtQQb7DeDpK+hK6FUeT
	 vQbziMTaUVmwOls4DjGuUayVX4NjHEYGf9teyffKCWsaTyk6/GHNMrvBWObk+WKMwxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exQJYT+h;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427CB606A329
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427CB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exQJYT+h
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso11555830e87.3
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 11:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980831; x=1796585631; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
        b=exQJYT+hWxC8nRvbfDTYBRGph/dVufCidmlYgMGTsCHjBE3AirbrYhrQv56YeW9fky
         y4IeWaBPEhhfjnnifMq6N+cYHwS70DJOLTDQFVzXxONXC0am3y8Q8plAEL1KdMPMCN67
         gVu6n55pnM/bJ4f7XpSlAu91oOQE8kUe4AujkYxt2a0leO/0ppsmOj82mSJTS3XahTAD
         bcgu2psuKYvQmRE7clNEbuyL63/OMCmPVfKpSiTJHMQEHZY8XTYUt7D9wG/V8j/HVg5h
         JgIRaRvYMr1jC80Bhr7inf8V+RrxHE0qCyIu9lIUzc7WS4kX60TGl4DSYxaRbDduQ5F1
         eoAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980831; x=1796585631;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
        b=VGjA5ATDX7eHSTF8kuoIzkfG06fj/QZKZNQ3X/nSvT3cmOQP7PJOFHYKNC0yVUqiVj
         eDTHuoV5+boPcjpzqvVsSPKpDjaYnglYPwQ/PPqRKTWxPxT8NTYxnwagawSZ1qsuUxxo
         knXCPOn8V0xid1oPRKuXsiXsXyyaRn7DckhaxGxWOHtGXB8wDH8Oyt4vJLw6N8rq232F
         QMIMSV4b2rrghXa68XbvZWEFJfqSHYiZOJbSyezvuzkuZVrm7rSbfTjzYHjDS3hqJtvb
         hdMxzcK6LdPRG+uaM4rSJNsTfPDm8/ElOfL/POoGIzezEvC73beuvbivg8lyH0jvbKrz
         EKTw==
X-Forwarded-Encrypted: i=1; AL+hErEGtT/PBpHTvWXY5xhc1oqSKbr7n/GbTcg36U5UNNc8cPzc72EmHXJXf2ntSzIdtvP4eCnDRk/JMrQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LIteggS7mOJpI/E2aGwP+0wiQV1wV+5sqSkw+l+A0DVuAD8/t
	homtaXZxuJxHrgPCbPaPmYQjdNfUN9/tukG92cULwdb6qrHsrg4J0kNy
X-Gm-Gg: AZFdTZe3Eq8HsrT6zbaZA5faJ44ztJR0ANvzwK7AZLA/YLQseikTwuMl2aNmKx4hSKd
	0AvRytyq6t7Q3BfZVk2iOOPuKTYueSsZP0jJXnIqUE/J+8iH7mAM0M4j0Zf07AZLHaooerRvqit
	w0PXBwA6TOU8yreQ7Co/UvmaR2AqpL02O8X+sDOCUlLNh+fs/nfrCwvMCeHxsNk/EATENZHYEu0
	Yxcjouzduda+7Wgs1AFpydXH5W5cmquhNi6zdVQBuJ3Hz1s1pzbVkU+VAKjijZm7iWzx9qaaUJY
	CIcHhLwsn7fUPjzL8iE2eZRaFab27rMnJHGtke1uhw1aELpCkbh3aDnCthUuxDx9m6PalGiZ+AO
	6YX/raxJDWmNvkVPZ0Jbdy54+fYh9O4Uc3mEtJIUtCMLkDQ/CbSoG6RRCmOu0fLkNVhrUMPapiF
	dUkXMBuyN7KeGB9RVZic+2luCAhfSCb4TWMgFoFpfTSPApZxjOkDUmWjSSFaUtQicnkBxpvAW+P
	J772JSsR/G1wu2jdTMMK2sWoLvqsvfQYarsgNMd8nUg4d9/SGNb0anCu5UWYxdGF6vP/DXF7DlY
	UQIPaJBaLVkJzNNQiybrg2Z/2kFKJA==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id 2adb3069b0e04-5c1bc7fe767mr9182024e87.11.1795980831259;
        Sun, 29 Nov 2026 11:33:51 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:33:50 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: samsung: exynos-arm64: Propagate CMU resume clock errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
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

When runtime PM resumes a suspended Exynos5433 audio CMU, enabling
fout_aud_pll can return -ETIMEDOUT if the PLL fails to lock. The
resume callback ignores the error and can restore registers without
the required clock. It then reports success to runtime PM, allowing
a later suspend to release a clock reference that resume never acquired.

Return the error from clk_prepare_enable() before enabling temporary
parent clocks or restoring registers. The clock framework rolls back
preparation if enable fails. On success, the callback keeps its clock
reference until suspend.

Verification included static
review of the clock and PM paths, ARM64 builds of the Exynos clock
objects with and without CONFIG_PM_SLEEP, and the kernel patch style
check. Runtime and hardware reproduction were not performed.

Fixes: 523d3de41f02 ("clk: samsung: exynos5433: Add support for runtime PM")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/samsung/clk-exynos-arm64.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos-arm64.c b/drivers/clk/samsung/clk-exynos-arm64.c
index eac59c8df6fa8..e7e88df15e53a 100644
--- a/drivers/clk/samsung/clk-exynos-arm64.c
+++ b/drivers/clk/samsung/clk-exynos-arm64.c
@@ -359,9 +359,11 @@ int exynos_arm64_cmu_suspend(struct device *dev)
 int exynos_arm64_cmu_resume(struct device *dev)
 {
 	struct exynos_arm64_cmu_data *data = dev_get_drvdata(dev);
-	int i;
+	int i, ret;
 
-	clk_prepare_enable(data->clk);
+	ret = clk_prepare_enable(data->clk);
+	if (ret)
+		return ret;
 
 	for (i = 0; i < data->nr_pclks; i++)
 		clk_prepare_enable(data->pclks[i]);
-- 
2.34.1
