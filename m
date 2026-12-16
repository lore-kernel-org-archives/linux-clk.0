Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383571;
	b=K+5VnmV3RL9Vnf4F2IfEODKk50uw6dUA5Dylj6IbirxHDCzudcOZVKzRyGJD+wK5j8/b
	 SluJMSYAH6Bv0oteMo3SnY0l/612TSZz6OQd7eah4zaIujBv77UOPFgdbZPMEqf/oy8bb
	 eCMLeykRz/Gp55BVNRvSJoxGJqBYIbNIVKHzBEZrJIqU5YPctQ6QmyIn4uTLFCNj+oSkp
	 ahXTKLJLXKUR3JDZvTgkRPhjXkp127Dh/Q9v3fnBajQiqEiYQt8G2KR/vyWcMX3stxzWn
	 Bg5oDCZ3GlqKwJvuSOq3PeyKnUMyxm6MRNGdlTCe+YWIX0PJNtRWt372Rw6dGuKoJdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=I8XawRsfztmIM9jwVy34VUK1ZYo63Y0ARL2sq4IKYwz6S1xzyhOa7tm9NXFyW2+ai34j
	 BraXFJGySkSj6EgDCyJOpAqJhqAYH+/1CVhpg49iOu5vW2YfwQP0DotCcy2h8FxBQldbb
	 jnPglXP2tQWlgtddwudTJRolDjDd8YzIlezkVOIMJ7rBnBg6WscxUX0n1fwxE4bs2o++C
	 LKa6YV9joYf3gic2JsxZnw0pxAIyI1ULLv1Pf7pVLkboarZIaj5KiKHteoVe4Q4NU3aEQ
	 dh7jfBwaoU2FmWZV8unXuEYUlHtTZ3WeOPbYiAdwS2FPjxWaRa9yEij2X8cKm+ImglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2IeMAH;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8470C606A684
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8470C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2IeMAH
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4d3796f9f13so829713fac.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383569; x=1797988369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=tH2IeMAH3fGRlUH/nb1DeJI0SR7WNAjvve3N6Mi2nHhiMGtaokLZZvLSPGEx97cEDE
         s9mYmSlJUCfgRGMSX2ZwDBT8H/x5eG+QKbJSaH99hp+RVdTJLRUn4HkSbkCi1c2YMRsJ
         OYx9KLXi/+oQ1jSuiORlyi6ILabbeRMQmStrlRYOK7N5m4MdgN29qcvtKto+fKJnXkvn
         BwDh8ja70JnfXPk3w/+P0RKAg0jlcKXlSYED44SA1J7XMFi2QZbIBzRmYBpRZ51hKvav
         YheafQF0dPlD6SfIPhOBRfyVLdNiJw/USJVjiYCmPdB4eMEdKmGUW0rLQFw3GSi8cbgB
         Cxvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383569; x=1797988369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=R/q513uSWoa8/e3LbZwWd22Ej1nKAQK+KX2ZZCmixlAagLUu8YhrNtsLUn++p7Pgpr
         u6NHnw8CdTdFkWhn+e8GK/GbbbcTOXEROwg/1dogsbQygWMSHsKuFfeB4iNB00XuBQVq
         FuVBoXOEnAESxpY0eIjLPtocKJeHc5DLS0uc3MqclC0ebln5XKMGU0kkpdcU4xPrQGmy
         CHAFaRRE2jM7ndkeoO4H2AEcSKym8VKrgfOquVPSxRNBQVBWIIlroaogDsotaJ0T5GSP
         /vtTQP9xn4CEh9ELCCA5qX+SYoViBCkkTagsRIDNcsc3ahzSB/FJgdKkXwKskR3bFQel
         zhpg==
X-Gm-Message-State: AB4q+uG2VKZZHd6UTe6a7Psg2H0tg0ogVPZKxIQArUEddAe9KBxkAGJI
	x3q+QLudZj+jDkjf0jRuXoqX2z6itBSwpk70flbVTzcYq2mqJdm3f1yE
X-Gm-Gg: AZFdTZeghr/9FQ6UGv9D6yX2D6dsRp61IqXHroz+mUU+967lCotvVPyQSd8lAAy0QAu
	C02ZeMZzGLDcO02bHRQMUKqPQbP6+8RubiilMI52gH+mAa9KBEb4ixvA1Fg/IqmvnVmoQl137Ue
	pr5H84OI/0uzXPTjB3Mzcs/JlSnhKGzn2m2ZhKUutk/Qkm0iRsuAf7lD+OldLQsiRZWZca/pslP
	+wHDcIWXMv4ti2d6KnotDQISeVknoYzXO6cUDgmPW9H3IjO+/yMOP8mlT3/9kMxEP7Y4jD7181Y
	EyKZYisAanRaEY1BGeizYYiX4Q8ZJduC7EcE+PbY2HP6bPh/j1eo4Y+AkYV2uZJ+4pcPbgsN39v
	E7Y5eCaN2X1JYdIgsnm3TCPRRey4duaShuls7Vw95lCGzJnj71dHDu+dkA+CvkhAsIoxDLrCSCc
	zqU28aMFin0Q+1lcjncA5+trF9EahJApjEf/lVhA0aAuPZHvNjwOBEMEUtX7v3Ao0iCQsMFI8YO
	paPU3Z6CyUlM2sbkXmRXHl+AOwb0wArlsKnAuF5gznKCnnpzHVwnWh/hSmStOfZoz4T7zfiSs4S
	+mF02n/NX6AFm7aUqtAQ6zlOcVIg9wrELfYJ21mCFggzWiyoZRbvPZcph+Vhsshz8ZD4x4bhcpD
	dUqAm7l6DV7ZGs8+W6M87ZhK/4cUBWGfkInayCeBLknG0lHr24/8CrBH/5vlUAvQt+iU2v276cu
	CsF4EUox36ymb9d0t5I5H6y5B7SCbuG+ybVTjCB+j5Ph3UBp757wNi/CA7Co+HcanS4/F4369Ln
	91P0fQrMNHaHn0uBu25dfeD
X-Received: by 2002:a05:6820:1693:b0:71a:17b:11e0 with SMTP id 006d021491bc7-71ff3e0fc1fmr544799eaf.42.1797383569348;
        Tue, 15 Dec 2026 17:12:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:23 -0700
Subject: [PATCH v4 12/20] memory: tegra: Restore Tegra20 EMC timings only
 after preparation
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-12-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier clock notifier vetoes a rate change, or if the EMC has
no timing for the proposed rate, the Tegra20 EMC can rewrite its shadow
registers and force a timing update even though it staged nothing.

ABORT starts at the head of the notifier chain. Reserve the guard
before programming the shadow registers and release it on a failed
lookup. Restore the old timings only for a matching preparation.

Keep waiting for the EMC handshake on POST. The timing helpers already
log failures, so let other notifiers finish even on a lookup error
during rollback or a handshake timeout.

Fixes: 96e5da7c8424 ("memory: tegra: Introduce Tegra20 EMC driver")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter De Schrijver <pdeschrijver@nvidia.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra20-emc.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/memory/tegra/tegra20-emc.c b/drivers/memory/tegra/tegra20-emc.c
index 5a6af74d5384..39e395150e43 100644
--- a/drivers/memory/tegra/tegra20-emc.c
+++ b/drivers/memory/tegra/tegra20-emc.c
@@ -188,6 +188,7 @@ struct tegra_emc {
 	struct tegra_mc *mc;
 	struct icc_provider provider;
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 	struct clk *clk;
 	void __iomem *regs;
 	unsigned int dram_bus_width;
@@ -312,26 +313,32 @@ static int tegra20_emc_clk_change_notify(struct notifier_block *nb,
 
 	switch (msg) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&emc->clk_guard, cnd))
+			return NOTIFY_BAD;
+
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
-		break;
+		if (err)
+			clk_notifier_complete(&emc->clk_guard, cnd);
+		return notifier_from_errno(err);
 
 	case ABORT_RATE_CHANGE:
-		err = emc_prepare_timing_change(emc, cnd->old_rate);
-		if (err)
-			break;
+		if (!clk_notifier_complete(&emc->clk_guard, cnd))
+			return NOTIFY_DONE;
 
-		err = emc_complete_timing_change(emc, true);
+		if (!emc_prepare_timing_change(emc, cnd->old_rate))
+			emc_complete_timing_change(emc, true);
 		break;
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, false);
+		clk_notifier_complete(&emc->clk_guard, cnd);
+		emc_complete_timing_change(emc, false);
 		break;
 
 	default:
 		return NOTIFY_DONE;
 	}
 
-	return notifier_from_errno(err);
+	return NOTIFY_OK;
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

