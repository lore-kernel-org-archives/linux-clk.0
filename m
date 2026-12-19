Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700224;
	b=3CQTBnpQgXfcQyJGDello1LPdFoO2hRa5HbMUNYejhB5PAWzuNXZAgJkKlERF7gYIAHC
	 /tGFEhaz+ODat6CHX2vs7dws8YEfI7gVQKBC8Pw+s+kdNI0gXq6frIqE+2uqBK/E7pzoi
	 1H1suUQVlEriL5fx6QeofeEolEILsIrfioeQGJkq3UmykUkcibr/wUmfjAZSw1HLCPoBG
	 CEAOMG57ZGU7D4oFIvxUr6Ib4ewjajDEDf0zLrf8TZTv9cvhzQX42zCatcLw7xGshawOf
	 Z1zYXNh1Kbh1IcCaDp0G/iPFJNblw3uPjrPO5TqK5CmN8ZpNwobuUoyyylEq4QOZkNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
	b=kd5LCSrGZ/mjM06geQAWTU9gmTwwdJbdf7ZTMK4KGsVZjyByj+YDMXJEld1CL08CIwV+
	 D8OWmOFe2Qe9d23bGcmJSIZqeREDUBO6ddMkHEel5gO5OS1bxX/KUbtk6fKJBoUH6EODf
	 tJRATY4Ncka5muad1iBl9G93dC2Jbea3Q7qGPz+LF7Vx801qYV0o/GHqMSmCSGrrGfRfP
	 qj8M6fe+iG9gQKKL/4XY0dk8zAEJYESTMUe2p/KjjQnxEnLuSmtQgEYUQRWGA4Nn2aE3h
	 hWgW7/xdGL04KP+6aLz5+FR4UmYsnnwW0FOoh788KRfV7/jWfHbzR81fNyZ63/F32Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEHMkZ9U;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED71B606A682
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 17:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED71B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEHMkZ9U
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso506355f8f.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 09:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700221; x=1798305021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=mEHMkZ9UoUseg0xYetwu1Tj3Mkg1QsK9DPqrTjVbs9ZAiEapOd9ycM6nO1+9RcrltJ
         7LYW/hOMLfOWUqKy0xlyZ7Po3HVn5sqdDPSPrf1LkzNyJlU4HHbB48Qt3jIZ9FFwBG8e
         Mv0ARgMStGATazzA3COKimQ0sqWrnSQn9KM1FrXJ4t2L2AqZLjNRzy9yXTvQtoFmPPvk
         epgJvPkMUbK9V0dgGVN4GaS5cB83QNXouwP1D2qSvrKihh36T2eEl+IJ5tq9817/Mohe
         onHdEeJRmQAvOMl6owrf6cIWS+Gt8w2AF2Bj2VrzeRmqEB081bfe+wSwR1NcwZq+ttrr
         b+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700221; x=1798305021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=KLXHrbdml+GelyJgQI9++hRBw0boNkqfTBT7jQyICSEC3P26oKiDZG/ZYx3T0syYqA
         DXkyRAdDCxwEUv5++oXWRiq33C8QYy9t4j9ChQ/kVWS4IhwpfzrjL2SobpEZXxgSb3Pz
         3lCvZsX0xEA6iTzvz/zltRA5CJitPD7CSN8eJKbpSdN3y8ULsyPdp//OnZl9bYXjDMBG
         nMZH2VvZSqyddTlZD/2sYcj/YBkd8qhXySTiPqvvsELGBN5zJ+JEUWmYg4yM4Gxcgyp6
         UWmzIaRszVvdyE37faQtLIMuHBovVt17tOj7CPrxTFjhg/fMRmtQLNSRddVnBwl5HfwY
         WEHw==
X-Forwarded-Encrypted: i=1; AL+hErGlSWSJKa1xw2WN2h/8+1GTMmIvxYNcNAalYux5Wp3NRgQD3+D6YJBw+BhgcO44nCOBdFXsEvVEnZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB3YeIT7in5iy4BXigZuFCjJucBRW7PjAvQp2YjKiYWuXgTK21
	/9KhsFPeeiH4c6NWxyCDPy7gozC2oqrB9sAdFB1s5zw3jT5rG4jGl2Ap
X-Gm-Gg: AZFdTZemuIbvHeE5ANq+kZGFMMzRveSxXHoOCIrLLim/yN/NHmYxKK7lwHBxvBenNHt
	zt23EptLP7twUoOz/0FCa8FlGYEggtLOwX2KgLayXEEix0GdhWFI1F4/eeNTvvljS28eb5zRx2a
	fplWqPl/TBzf4HAWRcCVt9zA4iME9q7EB28J078wx21WLT0ED0IwTEk1CM1ZkEU2lBpiyLvTPSl
	R7tL/rrDGGZqR5d4aQ9SDZlV6iOsHGiCfNVHEZnXPU07Bf1DXK9qrZCHpxVl/jzgnBVNEaH3kEA
	1zwHtOhmbm7qkJaIjo1B8DvQdYb4OeAA/7PqHm8TBVm0xBbxp3V940jj388RVtYBDd2mAJWHQN+
	I2Jjbj5XDWTL2bjyAJFZZMpiBqwW7E2BYBaCaC2Loprsu0L6GGBvgLVbT2Be2frZmKYNskZe2Qb
	N5vjOZH466XE2MeK23+qs3MUr8SblxITRH3xZtyYYFzy/UgtqMOIIGmRSNPDXPULAUwYs/4pKjK
	CKUFzVgT/LCjGGywu91nwiEgoeRqViYRYjVxIvz9mBzF2jwOlvaYqxoXdS2jYscP9KWtXI1kTta
	5JhUqB0FxPM87HhlkaWf80miIB4Ca5KxxqNkMxax74o6MAio2et+La3cMCKG8+mx+rSKKN/P
X-Received: by 2002:a5d:59c2:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4eee4158328mr3762326f8f.31.1797700221322;
        Sat, 19 Dec 2026 09:10:21 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:20 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 19 Dec 2026 18:10:14 +0100
Message-ID: <20261219171015.1332043-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

The cpux clock of the T113 Cortex-A7 cores runs from PLL_CPUX, but
nothing moves it off the PLL while the PLL changes rate. Only the
RISC-V clock of the D1 has a mux notifier.

The T113 user manual (3.3.4.1, "Configuring the Frequency of
PLL_CPUX") gives these steps to change PLL_CPUX:
1. Switch the CPU clock to PLL_PERI(1X).
2. Change N and P.
3. Write the Lock Enable bit (29) to 0, then to 1.
4. Wait for the Lock bit (28).
5. Switch the CPU clock back to PLL_CPUX.

Add the same notifiers as the other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

No device tree has a CPU OPP table for the T113 yet, so cpufreq never
changes PLL_CPUX today. This is needed before one is added.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
index e83d4fd40240f..a69eaaba6c3b2 100644
--- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
+++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
@@ -1342,6 +1342,19 @@ static struct ccu_mux_nb sun20i_d1_riscv_nb = {
 	.bypass_index   = 4, /* index of pll-periph0 */
 };
 
+static struct ccu_mux_nb sun20i_d1_cpux_nb = {
+	.common		= &cpux_clk.common,
+	.cm		= &cpux_clk.mux,
+	.delay_us	= 1, /* manual doesn't really say */
+	.bypass_index	= 4, /* PLL_PERI(1X), as recommended by manual */
+};
+
+static struct ccu_pll_nb sun20i_d1_pll_cpux_nb = {
+	.common		= &pll_cpux_clk.common,
+	.enable		= BIT(29), /* LOCK_ENABLE */
+	.lock		= BIT(28),
+};
+
 static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 {
 	void __iomem *reg;
@@ -1389,7 +1402,15 @@ static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* Reparent CPU during PLL CPUX rate changes */
+	/*
+	 * Re-lock PLL CPUX after any rate changes. Must be registered before
+	 * the mux notifiers, so the CPUs go back to a locked PLL.
+	 */
+	ccu_pll_notifier_register(&sun20i_d1_pll_cpux_nb);
+
+	/* Reparent the CPUs during PLL CPUX rate changes */
+	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
+				  &sun20i_d1_cpux_nb);
 	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
 				  &sun20i_d1_riscv_nb);
 
-- 
2.53.0

