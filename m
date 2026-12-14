Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234791;
	b=1pPdaWpry36ygasXHo4qVKyCwyL09aE5433OqlrlHncCW8G88UiAuCaMppvUC4Cu7+ON
	 QEdQpxkDe6B0z1uTbSar7El+mONNoZ+Q3JZrZ/hQ9UyJbLaRdMp4snRzGW+yPUlS/4BAn
	 TFbo2U02UEj6xsNdW7ZHYQHUD83hWnH1Des/s9eHZc94fYHz8iZ/vyrScf4fj90SZD9Jy
	 mXKOBJ3GhJo3qXdbPJXHCdsVmbaKBHNHDqU40Nxnxd6+grkra9kbjjub1WaigNU4Gh+tz
	 iO0LR0qIfGFmz4hk4EotnbXSVo/G9NEH2/IwAgTsLJtz8fCxP/jJqMvrRz8Ud6O87nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
	b=ujfQ47wZVrKwkMz8dQomqwLiEr0TbpbD+PXPmxCXhmARYIjNFggX0VSqmd86CrZZLHl5
	 ab9Sh8g74WaWAa2SBodZdZGyZKfxA3kjyN8zvuxF3zJLWD1T5+GZBpBpfn125/Zn5J5Zm
	 m7rROfqje9eiWInQiifw023AluGvlvBgq81H26fjjxq5r3xh4vLqyhcUFDxUYuKY5e40z
	 QiyXSXLiOj9NeQuLz6U23YmBWN2mVUbd5aPv+6KSgf9hQGNGOscXtDFurm1SEg+LWXsVs
	 G8rLpY03gI/Pb+f9zxJDVZIFSfKfO7VkQCOzNHN/XiUzhPDiI7Uut95g/0KmvYguaHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LASQEzKv;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0E7606A329
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 07:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LASQEzKv
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so17938105e9.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 23:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234789; x=1797839589; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
        b=LASQEzKvZhAD0FPQrAkDjlAf3571FwDaX1dmVxskxLbIVXLBUMlNSpYmXdnqNXt+85
         CdWXW1BMrT337B7mnYNAEbMVG/qNUWvyE5R1XStfQb6KXP15vFrOy0ju6jYnYVI2vLLu
         aZcAY3sEBo+zm2jydawfDXL6kd3TV7cp3ZcsPtktcEZsvJN9sD4eBqjtnqQMhXdocPCq
         ELtNVIdZMbWYN9QhG8ZsGfJ5EK9JpT2dgtofovLB+WLOq6yC0A5I/xievtbfnMBwXcQv
         iMTvzFvCPncUoPQF73FSqgyvYngCgY+zocr4Y1Dh17pA1kSehikksMUOFfUjYMc75XGj
         KUdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234789; x=1797839589;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
        b=UbmPiDoVj7Nlpz8fhcFYTGaqLJh+byWfSYiyE3JaNlZhjfhmrxPdba32fxk2wGgqDe
         Oc47cWYMYwVIttv5R4OatgEOBfYBGFVtRR/dzxYb8HqI3Y7pW0bGFWkQwcbXc2pMeUGD
         9Ml8M4MKEzZBOyW+rsy0qTSzB62tAVAm1NCenHyMFL8QLq3djqT+vhFMrwYWmO+53NU4
         IcxLKsO5rHBhXQzDv0txJMXHXBFG4FUmNXk+CjMCsVXdADW+VdHdYMc2ySHZTDGeZEBb
         6sfAkga7ahod5taru/vkqid/fdRmDk/sCeDmM6sXfnIQ/h7Y2WlkJuyRxFTKpVFtAdVs
         IKUA==
X-Forwarded-Encrypted: i=1; AL+hErFeZJgQReilutMhLKzYCnNwskXZAAHMlSQHhdoszWAhQoa4V7nioZzyWt03mCNJbTECuJtmzVG2uPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A6JHTLhfofBtrDoBLUb1Uy0xl2nIu1UgNjHu59arNkFD3E78e
	5Y4+dPBNorpdvQfqm+vjIf3WKm2sbJJ4di22tOGdLuDjeVRY6svw5vEL
X-Gm-Gg: AZFdTZd5/avm+a9XPgTDds+uGvCLSB64hWk7sdASm2gO9ZAO861mRw4u0X1yZKok+Cu
	/IMC4dxvZQO+JuuL+MhwfJJPBeMSuRONFOzdA/jkQexTSXHBqJdf4XY0p5Id7ObCBzDix6GpK8o
	Kd0yHTUUS92lqrbHoWKYKTDfVlyTdmXgENPjE7OXaloc9ZIvwC10QP0lrpM6h/MCFSQifesv78+
	C9Cp/gk+zPomrEQWHE1Z9GIpJxpV7JegHwrV0KK7qXLf4wHmXbNtEaymqEKCQq4EYPFQmNAJQMx
	/iYj8j1uGPnqbIpTjY1Zb3n2IQkzP/YOpWXxpMQNoHXFLAXaTNTcJDz0KBJ7tgkvAUsJReb4VcL
	kstBFJLcexIhD7myO51kR2ugcwWFcuhTCFhNPUaiqC9pHmK/vXszCgAnfKJ7SPr+phDPomeJVQp
	13PVXP1lOwlhZKl/3DXLQs0XpvABNnC1BsgJxtNE7LbRU0Wt3fuNHJBEmmJVxwN5rNlttNGIujF
	+WW2ZjZJwg2RE9sRrRziTi9s1i/1BOeTYL2XyNL7Punodo7vDt7CjodPtFoOF0WXHkgMITjyyU6
	mzKmQb0OHs3UrdHQ14zalT1QOl05UhhiQ/ES4SVO3omrHFEsp+NMpw==
X-Received: by 2002:a05:600d:82f1:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc36876038mr96387825e9.5.1797234788980;
        Sun, 13 Dec 2026 23:53:08 -0800 (PST)
Received: from [127.0.1.1] ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm8405100f8f.12.2026.12.13.23.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:53:08 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 10:53:06 +0300
Subject: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDQAxFryJZG5gZrBavIi40xjatjDJRUcS7d
 7TL9/nvHaAchBXK5IDAq6iMPoJNE6B341+M0kUGZ1xunc2Qhi/ytvtRnw+DYSacrikzXVvEEzW
 2gChPgXvZ7nBV/1mX9sM0XzU4zx+bqH2AegAAAA==
X-Change-ID: 20261214-clk-exynos850-rtc-pclk-40db7202ca17
To: Sam Protsenko <semen.protsenko@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
gout_rtc_pclk after probe, and with the gate off that APB read never
completes: the Cortex-M in the APM stalls without a fault and the SoC is
warm-reset about one second later by the APM watchdog. The firmware is a
consumer the kernel cannot see.

Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
and the APM PMU ALIVE PCLK.

Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
 drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/clk-exynos850.c
index ebcdde93bd4..51784eb0e84 100644
--- a/drivers/clk/samsung/clk-exynos850.c
+++ b/drivers/clk/samsung/clk-exynos850.c
@@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks[] __initconst = {
 	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
 	     "mout_clkcmu_chub_bus",
 	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
+	/*
+	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
+	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3c
+	 * gates gout_rtc_pclk after probe; with it off that APB read never
+	 * completes and the Cortex-M in the APM stalls, resetting the SoC about
+	 * one second after any coprocessor power-up. Keep the gate on; the
+	 * firmware is a consumer the kernel cannot see.
+	 */
 	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
-	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
+	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
 	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
 	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
 	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-clk-exynos850-rtc-pclk-40db7202ca17

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

