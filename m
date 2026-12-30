Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669876;
	b=ITJOY4Xpk9GrH/0G+N0bxPfOWYWZgKhGZG9kLHMh+oBM3oz52u+EYNh23rfPLxAveLrI
	 ZaRtfJ9d/S0cK+ocyY8KK3Er68IyOy+/SkHPHbcsjVbU2+9vQaOsYXU7oBI4EBks1qd5J
	 wIRyqJZ7jK44o0g6QSaymNNIdwN5EWw2Ijl173nIBbDwAjrWedCYxMGPK0TzC3agTi0Hz
	 JPwEyTng9NnNGggDx1VpyPjyq+F9woeDHALMRNKKJmyERS9kL6aTJkbgMbeI4yYBnd539
	 jCEqgBjeYELoah5mqP83D8xLMQME3B/uR0Eu/P4/XQgMDBuqWWn1YW8TopURq+J1ByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
	b=D8yQ0w5h/u2KYqoEHcjYWW5cPrV/1M0wpfbqMPKJzpvZ2Dh29jhyN7tgdVfNGnUv8D+H
	 QVN4X1maNTr0yt0u3U77Q1EKMuj+5cjA7sNUNO7RSOThBlQP8vo/UaqLzqmgZ7Ij8IrqQ
	 PFyvBykcMh/6qmo8dER0wG5V49Uh/e1b5eC8lN7NFHkzuQkfzSJbXID+UePfn0LtHF0dx
	 HsYCGQvGSh1//TdAxY4PlgkWhQj9VOKOS8J2q0uye+j5VJq8UpGWFS3W2incf+zjQcV3z
	 c7QVo/PClKcJDCzFITsvYbDat9lh+OrEXaRS/1b9hB+Bkc8SMYHwoQx1DL8yUIg0I9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nsQILyA8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5569660A3818
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5569660A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nsQILyA8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2258973f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669875; x=1799274675; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=nsQILyA8FdKiDf8Vkdmdgkm6YvwkXU+fVpmdS8SKzs1dNYlcAsM8MBR6iBWVdpgIrp
         AUXEb87JfIvDM6jjBG8OR6XUar+UKBCwzrHB8C9WXbRn7mtqoDWyDfs7UNKdjk/s/Bb5
         4onQmhAngMVTVlh0glmlvq48tQt1F6wHuvXYFkPr5wA7I6YQyDj16mhbojlAhTUmpJb1
         7OcpcBLBRZdvy303znL5K0/zeWaeEX3mZobKDhjkxHciDIILOrUfc1Age1ZsrwFrdiRe
         3S9lEsSb73+amLoMZIQFianU6N3IOBOyyhF7qe8rRENz37tRJ3yc8+quW3ooWsX0dsMf
         3OaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669875; x=1799274675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=qjPicfT+rRDLklaVUFAr/Ub5Hg43xLom9uALWnNT+9J3/WQtyuwjr0kwzDiPyDK0fa
         AU2ALNqPBAVBLyaSpkbHOJLXEJ86t2iPZPEk4Aun1s4Qu+td/ua6YZL8oYsWZNaQyd5Q
         zZ8Yv92ImPzjHA822keoE4v0jxtrAxLt52wm/pWIPsVSUdRBIc8gNbLdlo2J34vES76y
         cnccEsJjQ5UmPzKQid2k6FaVVuWWh+0jZRq+mPunVDRByMJVnwaW9E1ZEas/3A3iQ41C
         sho3gTay0MF5K3Cz2ydCecMPpS8XlIUlNCT+f11ktofsaJ6X2f0/sLjXGIL5qKRviLjb
         YAGw==
X-Forwarded-Encrypted: i=1; AL+hErHmhHcMEozPuR7c8Vl9ynvHH7s9977eAbMSTpbs0qKW+mAyMHTXqaGVVakszccT+MK+UuTYs7F9vIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU2s6lxbD5WTso9ePVQycph4M1LUeRJZRrzqp4EaauPRf7NiGx
	lH7HdwVmtqFrQwUOUW+G7HCILhYkBU8O/HDScOl3gv811YroNoyUMMh7p5/OAG2rc9pPHdwZcx4
	YXrhNlgA=
X-Gm-Gg: AZFdTZeDAE+ESHoPFoG+PfN4g+cVZMUAjVwWulEZvFtVV3d3SI3QmP7xuSh1uckn5hV
	LWcGh30wDnKRACNCufK9IDWI2Ta0836uLCik4z/dGrj5ppu9yTEKVuxvPCZvg6zG34X05hMcLR0
	RAxocEM6rw6uoVxyEGrmnzIsHeEdfFhk8M0vGrrt87UFvWWo4ISlwHSeB3kSD6f7uGiGpFq/VQM
	Gz4PDIgds83LoSkjQ/UkDpA0R/EfkiVnDQ7z6kT4r9WglFvZWf613vVjQN2HKtOoY9sNgS0xvhw
	TP/WZ/lx0kr2SuAYSO0RG8R0Zt0jxvgyEynqQeCGYUjnjM4dsMefwzTrbe8Er82H4ZfBZ9KJg3J
	HWAgG5FnYNC+BmSAIdehU7JwWGFRle1/+VyoOpVEVl97N8igTsquAQxkWMRaWwQbECcQxo6xUe1
	etSqXamzT+zPNpFGydKYedId/v+D90Kn/VZ5jH21pJ5f634n2IAN4jYPGbxLB2YVHXlpYMLkjXC
	UpBOgKHqDscwD8Q+peEtU758KneYikst9Hs9E3zhDWTBscx8GtaHiBV08wjlZpWm0LKMKZiWdVN
	wV8rqEOlRTl7W1URvs1IiajCdhkUymfI8Ccrefa1mH/F0CWlGiXJpulefYrVFdWoXUf4TGk=
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr43612155f8f.27.1798669874721;
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm48862307f8f.28.2026.12.30.14.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:47 +0100
Subject: [PATCH v2 12/15] clk: rockchip: cpu: add determine_rate() to the
 cpu clock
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-12-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1820; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3jvfqL5tY1POdq3EG8RIwf0KVwB4QBBG6OfBCFN7DQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVL2Betv+yXOL71a2bZAwXIjz9x49r5/dhqqH2pU5
 Z58zN7UUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIloajD8D72m2rh/Z89kgZrT
 4bd33alYt66k6ofFhpURCw7/OP5CqIbhn1G5oLL4lP7wK0fdeXPTuO82fljlIrNtDVvcmkftc9u
 7uAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The cpu clock has a divider, but it is only used while the PLL changes
rate. After the change, the divider is set back to 1 and the clock runs at
the rate of the PLL. The framework cannot know this. Add determine_rate()
to request the same rate from the PLL.

If the PLL already runs at the requested rate, it does not change and the
divider is not set back to 1. The bootloader may have left another value.
In this case, return the rate that the clock really has.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..22513aa00a96 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,29 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * A rate change of the parent leaves the core divider at 1, so the rate to ask
+ * of the parent is the rate asked of this clock. Without one, nothing changes
+ * the divider: it still applies if the bootloader left one.
+ */
+static int rockchip_cpuclk_determine_rate(struct clk_hw *hw,
+					  struct clk_rate_request *req)
+{
+	int ret;
+
+	ret = clk_hw_determine_rate_no_reparent(hw, req);
+	if (ret)
+		return ret;
+
+	if (req->best_parent_rate == clk_hw_get_rate(clk_hw_get_parent(hw)))
+		req->rate = rockchip_cpuclk_recalc_rate(hw, req->best_parent_rate);
+
+	return 0;
+}
+
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = rockchip_cpuclk_determine_rate,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0

