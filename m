Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620731;
	b=HvZDBYSgSj6d/VHmKdEt+1XoIK0ka5GpjX7Bdaavp/3sBodOB0WVZThR5brMmAHeazPq
	 3ZFLyn/R4SthoclEq3HSUBwMce5FKOIbUDNSI9KMDt0WOl0Yibu9j0TBvIs0FSKLdeX8s
	 4O7LrsUaP/l9lIhSpoCg/5t6Ctr21PnGRcNjJLlqS9hBj8/BfJaMWLu0kqb9njbpUsZ0d
	 bIGn3N51QVPmQ+/wJquc2MZZ09aj1qsTDI53wkDLYuxyn/aTZPKvtQ+6TXlPi04XHkTJv
	 Sf5y3kmIl2UIfETc/CSpdTY/nzsv2w4ubpnRkva7NqG2ty4nMHCr0hyzwzxtzBPLzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
	b=QnEeeBEidNqpbxLGGj7FcTQGDbGTGGLSTf5JH42Faj/PghKeFkvA2yraaw1IoPTWJbgD
	 3CL0w3qZcJ9xvvmqLy5YxLPrs8m2iSEzSimHBXBHFwczFEq0Z48cTDen6ZEugyH0+spTK
	 KEoYAnu0J6PE289Im8bVk8CmVGY/kchui8fdkZQHx7OhcyfKGuofidG3VAd8b4f/LT0uG
	 VslOxo3GzW4ufn9atPeGtC/7lXrRHcWFHhosiuyo2yFbV45Qa+ZkNDoKxeR6DQKGB4N5e
	 /DnMdHxsSoHC72VMDv06wie9jLr+nrRIGcyODuHY+2/UhdrovnLqdRR3qzV+/ig09fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTELD1A7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBF5606A33F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBF5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTELD1A7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8248005e9.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620729; x=1798225529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=pTELD1A7RzyD5Qlhnr8Q/TnZDZmwMwzoYsUYRDbBczKdvLchwbNCIxmB4c6WZJ/9JA
         hI2H5mzly/TB1Qoe1D0nAc5uazKKdqgrnEzptULF4V2HJXvzewSz2UdELAsHx54Zxjah
         Sr0x5lxixMBNcg8kgbQG4Moa30F806TVVmCOMjb/3Y4HpLr9MQhDGrPEMmiTrx3wHF40
         4RV69CAe5DJMnLMHTxyY3p+owmX1Po7/YIMevEvrxTtijpVJBcgPlnJV+U7cWB+WA4ux
         AeXbkt8PmzkIHG1r43vciqmm5jhHO53JXvzAbFDP6r3m55WVUgwpHo4raQz7y2AY3G2O
         PI8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620729; x=1798225529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=tsZu9wiTMRDe5S2/Y6OTRm41ieOo1Erm45yVmeeBIRCsoVngP9bDpNUF77rxQ6uvyO
         onCHbKwCritKZxgGaEXYY2aAB1ldMH2XNdBkCxbiMsovdXgCJuBh44z4Dp2T77waySL7
         2eoJEwMXrx8nvQVhvn1UQ+ARidsEmW9ftvc9/99DfkSd23FdXlk1/YF//ERDANLmXL3K
         DiMSTN6HF+13Ez1Tw5nr+EZ/SG7eIrTHN308N85IWIRybHxlioRj6q/5p5+6E3fkvrIG
         dp7CuKhCtOOVRPBvIgIU8uH6s8+8UyevlPBPzQR0Oj+bP6VSkKwQz7joFB7ZP2xoCmr2
         ZyiA==
X-Forwarded-Encrypted: i=1; AL+hErEnp6VNY3zJFWNx8OfOX+MR5a+Lv/7iRyuvYMaThDTswZQrVA0E6UlxzC4AtwJzed06PV+qlC1d1Co=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0teXacMY0TSAvbN4kEiQeypzTarFIris+8YCA1bGWHRqZWTFI
	lF1wFWNHy9YkNW66AKGTw92J+H7GAHekxeGPLGAh4MTDLIQkrCqm4koUpr76OkLVQBE=
X-Gm-Gg: AZFdTZdj9MKVFrmzwhJSYNxWTryEaVjOT6xlGJirNmEltQ3avWc0sG0NOBORwKu+8hu
	5s6RaBghE/TFolDznAlxaOmufG+izPgku9WIEKxnBPRg7CoUUMNGix0rQvQgsTpP+l5HDNFr3+X
	CItAIJq5ECTkt9RULJs3VDenRlLhJaO+VFGiSw4HoRqwuQ4yONRws2S91YeHc/8jdGbpEgKofjX
	jgl1zlIwYtiWWADgb4WhV/z80sNJezUQ3l6fGDhGTB18pe6vcXRQ5fXBog7Mk6UjCZUjqln+JjC
	1IpajuJUwY8LguYLoc0Iy3oYqA84MOVHce9pdxTz01ybgek7BRsYRaq2PqiadT1QcOfniEo62tg
	1Kl/DeMGsGpMOhpWLfgMVNJvMokeu9jAZ80Dlglp/omtnVNByzDOKkPrg4L3VXZshlzYtvFFGWl
	wa41jDYVl+k9KM6x9t8qxPlfQDl6Rd0LM9OtCg1cEdN4FVb5eFbYAQMIgHF0gbo31TTX3sAPqRG
	RJQOfvF+ULV9jk4WMHetZS4i9etnNMctLLiQAnvKTNBgm09Rzd6pfsgf7EEQ7K7u1YwLs3tcIEZ
	MYm9LHq4lfiF07ERYUybUHGLmhdxB7cNkPfoEpEvoZ/dWUTKSFU9SEMS2kUCcLb1KsH7Tg==
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdaddfe684mr16931615e9.17.1797620728737;
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b7314sm14030015e9.7.2026.12.18.11.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:13 +0100
Subject: [PATCH 7/9] clk: rockchip: cpu: add determine_rate() to the cpu
 clock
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=WWSmcLDESHGyjm1rpQAuJqXiymdnRFO0zy7bPPGMyTI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza+eHXqrIrPzl03q3wCduoepq4vy1dljOWemFMVrc
 5wp1hPrKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQUZzD8r9u0+3igyqrPdu45
 C8N4L/imnNvUnfL08rqfs4quFL7I3cfIsGv/9CrO/pqFAre0jhyy6E9wuF4olnhp9bSnlTqH8qr
 4WAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The cpu clock has recalc_rate() and, with a rate table,
CLK_SET_RATE_PARENT, but no determine_rate(). The framework handles such
a clock as a pass-through clock and sends rate requests to the parent
without change. This is correct only if the clock runs at the rate of
its parent, and the framework cannot know this from recalc_rate().

The clock uses the core divider only while it runs from the alternate
parent, and the rate notifier sets it back to 1 after the PLL rate
change. Thus the rate to request from the PLL is the rate requested from
the clock. Use clk_hw_determine_rate_no_reparent().

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..1ae1a129ed6c 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,14 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * The core divider only slows the clock down while it runs from the alternate
+ * parent: a rate change leaves it at 1, so the rate to ask of the parent is
+ * the rate asked of this clock.
+ */
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = clk_hw_determine_rate_no_reparent,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0

