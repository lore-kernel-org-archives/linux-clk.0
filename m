Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620725;
	b=0h5TgrURmx4oz709PHJQwGMn+u9wOcWOcYqWDMcIU/bjEfUIk5W+PUfZFMYskgK82nEF
	 x8xQpBCAFRKEQq913M61J/PweKX0LfEKZEcKfJt4sLo7DhgqBXSdnL2v5mBu1ecuoU9gi
	 j28C9zOyEvl/ifgP7e8/tBWyLlpv2P3wfbBBJd2Yqlx2mdRRTtZyWGI9Lca1wDDjVTUdO
	 4L7julXji3CJBsEF74orC+yfHeAogvYWopyA/MouOVOJAW2WGpjj9i5Hb4gv8RdAaprKg
	 X6GmaTj0ZYn4ZAvMJqA8JaNvlxxDWyPvcxbzN4zG7PWhjQFcJnd/qk9tkCE8MAke4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jEjovN+9ZGC8+ikp79DObGNNO0FivASB+gbGa5We8BI=;
	b=pJvda8zZk2ZSbndOsVCfQoZfo1U4pkE+FWg5vCnbhNu82gr9aFOqq2fZAixrtfbIyvAP
	 Dh191C4tLZK0ecluo6yexAkXF+s8EzEtw/egVilzhzNPqcDOSTQgEvKcXOoD5RpF+wpeK
	 4xI9A8TzLsTWRzCrlUcWqpzVC2Rap6o1HGUEAtEPMBwcSb5LyVd5+Qsud4CAgV4mf4Tf4
	 eraMOQFQTAetmRPrt88l21VfJvgA8zt+8IVSwakLcDxA+B7F09AD0ohgHnjcSaQuk7n69
	 3A1zn4BsAe6IGva3xMB25oVqEjK68k4ySRF74joHuTfsZ0sQVsmMzi/BVep/LMhaK3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j9UTBUVf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C084606A685
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C084606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j9UTBUVf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so16491465e9.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620723; x=1798225523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEjovN+9ZGC8+ikp79DObGNNO0FivASB+gbGa5We8BI=;
        b=j9UTBUVfMEIGzzmomp6sY/FCDxll0ma3A4vpARBFlE81AoMYDn31yWhGDS2BkWPswt
         eTzVJEDpH8Eqt0LvCPZQg0CbgcHsaAqkXNpT3l1YrtNlxX0zH3Zr8eE5D8764wVhKIUw
         wFFfEB6qqEfM68v2Uc6XhSqzvm0dSFFCclR0QyOI85Pb55xjEjzCVlmyb0eWoEojPKvG
         aEYczI18MX4FjfhpjP2zP6sVHttuVgQ7hUuc4NSd9k7SNVZtbejVFR6N/op4GvNaACo7
         uq1XGFvuUnSeAbSA7Hl90yVBuqAmMBKHfgQIMKzV8YgfqA1VOjXvqhPd/uhqz5ZY0vfy
         7tRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620723; x=1798225523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEjovN+9ZGC8+ikp79DObGNNO0FivASB+gbGa5We8BI=;
        b=OATbff2cR+vWwSwD7tsqqEVSWZELR6zdyVj+jdHD6grk3VPWmazBi3a+hyRpz9Z6+H
         1BfxnCzJ/lDbWrGgEC1Y2BFvbQOBNjU1HmZRW78YbBNMrxNjT4F7LeeMLdMYG6vLlATS
         x5m8uUXX2I8hiuxBnmO29q0OTwuk/1rf0LRJk2MHklhypE0R7IMQk5OXEjCK4p+L5/wA
         esSQBSoG4H/lEC6rv2S9YbgYGNyTs4ASxtcs7+rmTJFxV8r3ekO9dCuUg/TePc9ZC2SZ
         CngM9l0Ibuc+Vr9Vz9dAx7mCkktudn/dTBIm2Mk0eNDwLe+qnC5wc8u+lNxMWdKLqx7y
         McGg==
X-Forwarded-Encrypted: i=1; AL+hErGj6Uh+lq4NAAWSuo/u+Xw9kZMfCz6kUJG+YH7FsXyJ04/IcX6FFPWEaH61wp2mVfg0vxv7EHqLPYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/WVpnTbwAhHJbJOe9WPnKucY7NuMjljCAWjrzSmAgAI7PXBE1
	n5YakFPcKuapfSMnfkUdjHCSMxnV4tcgILTV5iVFn7BVs7UAuKZdTvL8XYi8E/5egE8=
X-Gm-Gg: AZFdTZfenhY1mpvxpJAn404nE8jsVJjTgDJU9CjEKitANsSVr3nXw1CmtrsaI8eUohR
	nSRkX+y2bU+3YKNJc9D1zFk1yS1kSkGTIXeG3Vms1AaZQinJd5a4wSoVFgLngOFCir2SkMWmZ3V
	T6aZ99BAWQh6Dh9ZGYOphiEttLui0nBTK3Mw2HPn55EssciGbSTfWCc+P+qDAbtsMqOCyL+ttgP
	t1cCraBEQ40LLg0g+C7aQLbE3Q6aghbnOB/ISdP8yS+sKnqzNpymNz58YpLsufO39T5GoYnizlw
	CZE3czkm5HTzm9cwSbrL6D+aMzLfxrU43knPiR3Wxw0Lupubdl7gZUlAKDRf7aWTxV5Yc6c0meM
	J8Y/U+Zy9x7W2roDm+MBIjixmnKqwZeP/3gjPp2gYV1KCc44YsoScH1owwdfNGeGH6CzTBxot7r
	l8cVmmDmIdvRxF0/hV7qdWf55gD2pxwT2kSBw8H0x3f3BYMfatVgKKj+6GnsFoZvNY85UmByfyY
	lR8+p7t/syNAMOz3zTh1k16X6HgnWqmHHYgk5zLLKpZyMC94ngwIwUyW7tuCSPXpT43B/9K+mkJ
	k6Ljm620PWnDGYAQNVtknrm1/wDXUKlhej9k/3idxZswe9k7KQabuRC2Y7hBuVUA1aOp0A==
X-Received: by 2002:a05:600c:314a:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bd9e0bba58mr127166885e9.13.1797620723651;
        Fri, 18 Dec 2026 11:05:23 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b7314sm14025365e9.7.2026.12.18.11.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:23 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:09 +0100
Subject: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3508; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PcfF2F4Hf233PHPcyxcO6F1Y+pjM/kGProHFOqc00SA=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/e9LVY69v+bv3wMs5hk6HEy+XnV29tjFZOZJxeP
 tslb9W6jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEyEfRPDP/2zl72FDs20tpV6
 ttPcffbXQ9lBuU2Ljm8WfSF/Mi3iVDwjw6cpSZv7U1hOzvIQ55xy8unjheWbt7q5MTLsFwtQM09
 8xwEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_change_rate() has its own copy of the parent switch sequence of
__clk_set_parent(). This copy has no error handling. If the hardware
refuses the switch, the framework continues as if the clock has the new
parent.

Use __clk_set_parent() in clk_change_rate(). When the clock has
set_rate_and_parent(), __clk_set_parent() can now program the rate
together with the parent.

If the hardware refuses the switch, the clock tree now keeps the old
parent, as the hardware does. clk_change_rate() still does not report
the error.

Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index c8ab47762194..16ca51eae750 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2228,8 +2228,16 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 }
 
+/*
+ * Switch a clock to a new parent. If the hardware refuses, put the tree
+ * back on the old parent.
+ *
+ * If rate_change is true, the switch is part of a rate change and
+ * core->new_rate is valid. The clock then gets its new rate together with
+ * its new parent if it has set_rate_and_parent().
+ */
 static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
-			    u8 p_index)
+			    u8 p_index, bool rate_change)
 {
 	unsigned long flags;
 	int ret = 0;
@@ -2240,7 +2248,10 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent(core, parent);
 
 	/* change clock input source */
-	if (parent && core->ops->set_parent)
+	if (parent && rate_change && core->ops->set_rate_and_parent)
+		ret = core->ops->set_rate_and_parent(core->hw, core->new_rate,
+						     parent->rate, p_index);
+	else if (parent && core->ops->set_parent)
 		ret = core->ops->set_parent(core->hw, p_index);
 
 	trace_clk_set_parent_complete(core, parent);
@@ -2477,7 +2488,6 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
-	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
@@ -2499,20 +2509,10 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
-		trace_clk_set_parent(core, core->new_parent);
-
-		if (core->ops->set_rate_and_parent) {
+		__clk_set_parent(core, core->new_parent, core->new_parent_index,
+				 true);
+		if (core->ops->set_rate_and_parent)
 			skip_set_rate = true;
-			core->ops->set_rate_and_parent(core->hw, core->new_rate,
-					best_parent_rate,
-					core->new_parent_index);
-		} else if (core->ops->set_parent) {
-			core->ops->set_parent(core->hw, core->new_parent_index);
-		}
-
-		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
@@ -3031,7 +3031,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		goto runtime_put;
 
 	/* do the re-parent */
-	ret = __clk_set_parent(core, parent, p_index);
+	ret = __clk_set_parent(core, parent, p_index, false);
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {

-- 
2.53.0

