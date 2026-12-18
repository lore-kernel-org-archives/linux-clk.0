Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620732;
	b=5oqdv7yRPMYId9WP1RQ7iRoLa4+rd7vqMJ8PtA6clgycjistoMJCjKmPrsvkrKnLxk4l
	 pg+3ePIePAVdFXuZdp3J/r/yP8qBgVsCcLnRzkWvy34aRx5ryCquL+w8dILz25IpGh2lg
	 bUWFFSE2H1nuWpRn2QuCnaiz2a2vGNGXa4OjshMExIztnmHCK2fMrOhMfzz9qc1fh2lGe
	 SvS4wPPXiIs8gu3/A2t5aCc/ximc6P9LYfiptJuNVYdO3OGG5zvZxRpat28GNhUguglLK
	 /CduOX/gNmYHYfj4jY8/CIaBTibEgnm74St+0UVULjhvWD5ZIa+lI/flIaAXPd1S1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
	b=5dqflCy3XTeVc0AegVd81y/d5yzbexFyifPTAMcmwL9GyULUQavMLUJsJznPZivPPnZ2
	 2YJJttcDCNLr1+e/Y8FNYumR6lqYzeMV5OehF3KQWyVxzVzegENgudEwELjTXttONGB9V
	 aj2qtSeihIr0bOfK3SXIdSv3YPXZOKiq8y66IzUZgISEOdSP+cgvV3pBOh6TabYEdJmxh
	 79kPxRey7aJpd9VrHX2v4yoL5IlGw1BvHRq6c65jnHZTMpq1GqcFnBLLDqoip60X7lJDP
	 LkMwztl1w76TpQMa80wOCaMyUfJVyahAFDiSsxH+RcbKYyoJlF+YdD5ke9b+xQ6zHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dv8Y4ppe;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6CA606A332
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6CA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dv8Y4ppe
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so13843785e9.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620730; x=1798225530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=Dv8Y4ppexwWFbHi9qlKeTxTqOz4Hb/nycmKwWM4JOaz8C2QYhxLFT8i6vEuhkzklWp
         DWqQP4fx1YmKQcp85gJwVDbLDmXG1mJ02D1Yh3vmSViKzPknucphU4otKTOVjV5/Gxx0
         OiHIn9ESoi8hQBy3zq6ugH9HdmJXVAWwosxU2ZC/mUad/wJfhfaWvCluJuWhpOYbCnIq
         HX+sq0SX8cUxfVf7OgVL0h1D9JfPMQWO4YgRDjVB8oe8Sto25pvC3eQJprvMpzbGydOt
         oiJHViG83IFbQF0ZekHklNtl0ezGmzDzggVm9KBcM2Hx5Zqf1MuqNN9z4rJjVhJhhBGh
         8Lng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620730; x=1798225530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=iSNJRYm6X9hkVZ4sYFhq+ZXq9Axm9+pCk+DyvDIPFsi0CztfFVCIc/06cboerVs76H
         wgDPr7620VZP9YNR+l35egQ74WI29XgchE3u9Bsy9d13DQx6dCfAY022sC+iJOXD+8OT
         kxuD/TQFJ6AbjufT/fyedYqwLoFHFjiuA2H8wD04CXpydCYDDLMlLHRa5qT3kER9k0/l
         YAc+NtUgKIUruLNin05TuzhCvUCvOLvaBdWi2e6FDR/Ee8zwVnQrf+KDGVSYMGy67B4P
         OVWJDk5y0ZvFbEhgKFAMEVxHaVdcHxs/s8aWk5Uqc4kpfZP09YJTYZxastQwpDwPJJsF
         5Q3A==
X-Forwarded-Encrypted: i=1; AL+hErGU/KFNnTMu+0MCd00aJdV41tQJOSpvyLrS//Nxx04JJLa1H4FskHsxUczevaRSpSqL58V30wzQlqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa94blk1fQPfz+tTK4fJeJziBnZdR6Kecb3xKxv/5iBgEsI9rD
	/3sAWIoC+0+7thOkTzBaZhWItQqG9Cto7df06RCRJCJtfYHIY9uOx7u4Gym/ALPANBfN5Brtf+a
	5EXOJ
X-Gm-Gg: AZFdTZccAjsu2wMwO7sSokAhk1uykcQA5FQIj8zWmvgwJ62cEFuz7PiaC7eetn40UBe
	wl+h8KXXzdROhguhzVXf2OF1S6ibcuRV9vjt7+rb0itb/jo+9sTFSFIrUPx9g6E3jdgIncr8H/a
	7XQyugEkWIBxku3i0/DrtOo/p+6jjgwpMkF1wz6f09TMnycEqW5Fo1ktDQiasPDVeAYaxdjhOSv
	GucollbOgwmoOJwe4dk5M0uRlx9qysgdIfbodbmR4OwX8GydjKtOJNt3o6c324zXPdvGF4uwreD
	Mj3nrff/IWUSKKvNSGsa6u5ZNqrlM0sDRwt2/O7f55muEMTR+5GQqnDBVvk0LAJp9olZ8Yd0spL
	+lB7GoNrZ1c3fmqcZ9ihW1AC1+YFUbzCFIQC6WliHfvm1y1WEqlCmpkEIa0QTGiqnS30qEcL/Tc
	sbyedX1xTXL5+7H8UKXV0ZXgYnpAdHfXm90Nyx2vHVihTI11F7tP9zMhKQxMWg2tdNePKL8QzGE
	AFm5W6CAYG/FaVmuRGUlKPEqS+BUeeZv83C1VHOO1FuzYDgyY7parINg9ESfB+fZkOz4mtXV8Om
	low0Rif7bbuUEa1Ex0ymplBFgWypGpGV8uhja6OUUB0xnyUMpYEcFf/FYrLKD978Ht655sm2mFw
	XH65Ck5cZcZ2Qo6A=
X-Received: by 2002:a05:600c:8b27:b0:4bd:a3dd:189c with SMTP id 5b1f17b1804b1-4bda3dd1b21mr69419685e9.7.1797620729965;
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ae2b32sm63535735e9.4.2026.12.18.11.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:14 +0100
Subject: [PATCH 8/9] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2015; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JhB78+Q9XUcJvHvlny1WWVGvocWQW2Pkt8XZWmpEfFk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8SbNY8+7l1z8azr3/3PolTqe18t222hkmbSmn7O
 u8eg3VlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIfCAjQ1vGgRmtjAmy0/9m
 r33csnrWua0CVctXPrNheVaqOm/9Mh5GhsMqJyY+z3r/T8Pn8oZbV85pOnz77fLoafumr3rFqzf
 szGcAAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0

