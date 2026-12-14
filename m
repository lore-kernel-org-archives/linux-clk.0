Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214663;
	b=kD0AI9Yt2FOoMhnCEgkD4KfvnXbO8bDn7nAt5YedtggHSX8hj/HtvKc/Ogx7iTRHTc1n
	 oULraQvIpQtVxZYqsfkBLnCNnkJdZ4HybtOQel3EkcmtxaFvK1csxBIzMkGiF7cJ/xksV
	 44JqHFfOf3GrwcaCg8dpFH6tvjo0Y6YXxFZU7E2CAnsOwIuRHxyGohM/dayIMFNa6YYM1
	 IxcvsHYR9IwjUT3nmXHaA2Atx8lq/JvjTNSEWJlpy6QBRBrKV+M4lBxgEWbx1dAaGcDco
	 zUfUlXNODtziwFyyQR3yaBl1O5C0PNF6YpagFeMazbTeLPRy2pPpiUjXID8IdvEiUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=Vtcm6so/Lse1fAs6liYKORNtIvrRcQ9Kj6kW1Nz+rbutIkPYpuea6RDaDsyDkgYiJyZe
	 nTxfEEcuucBYun3hNew3t65VxkEV0xLPQdwObuqnWWd79xJOnAY4GPmY5SiEgP/8h4TV9
	 zhmIfKAqJPl0BqFgi1RSjswyfGz0kWuF7NslKfWBEP1SVVz+DulDdC/FCoGwJh/ktCSNY
	 1VPyp/UAlQV76KX+MTyqBpBaeClcEmU41QCJvdgnlOdjdc0P6u14mYq39nCLdFJasKq/1
	 fb2GogG58gTp8B8Alzd4uv1rzKWIw2if0u3ZiDwvjt81sm9ArOSCNQFZrtzJ0RGoo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abtt0Mhx;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F76E60A2601
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F76E60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abtt0Mhx
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71c451c1efeso2128070eaf.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214662; x=1797819462; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=abtt0MhxuQbj0/hT5XN7Om7C8W4VzkadMiveuc9GSSGAjNjumbDt64nW+6xu9Ck61c
         YgmL7euZnk+m5r4dj76vY/Lg5Ettim1cFR1wK0YQoP1Zmt8gvAfUzxAWSAD0EBK1BUwZ
         SZxfvQZBhGjPaWiBs/mLaQ5s0ecJi1B0ab9tmgXRbpQfFMvp0xMdxGoPz+uciCP4T5t0
         9rSOTRGE4xCi5Jpu4FN5c3/R4sLftLrnDjx/WJ2+pCM/j+g79SZZTbdxLPH4xva+IlFx
         t1PR35koYA7aqlMk+qSAMl819sr7M0lPt/Lqk8EGJ27Z6sMW3QykSKxPzWKdq2MTxVXg
         x+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214662; x=1797819462;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=nHKqadO3nt2jOkNdFzlBHJ0SMYljhW1XSF8ukvBzMS34fAORDEPLMg8GFKkXsPzlYp
         Pq3V2pVOqIa9U3pDUMR+U4nztfIntVRhgy2tR/j1mgCzqIRGVMepFi071oUyt8LcGZ33
         zfKBj6rP0S7CpNjyGIZ5YxhN9rkhHxCn+cJeClshiRuh7EVorURx8bhgJyx15vckJGyK
         tNb9RyTGlDpzxoITcBC3oig71fgeaCJJcByua/uQ88jYXtiSHne9lFGjIAz76jSSJV3m
         Vfy28/QbJTpUizUJR/zocvPnDwvYY/Wh0CgP8RjqD7R/mTEmrG8EJY5Z7xCnFJi0wuLl
         7hsg==
X-Gm-Message-State: APuU4Z83UZlwr6xVYhU4DgFHY1pkt303JsHh8wn1Xa5YeK9kh1M0/Wyg
	1Fib4jaTWYI5QbsYjrXFrHIQMpWezSXdhfCU0PbTQ/glGWG1EuQ4HOAP
X-Gm-Gg: AZFdTZdVO51DmnMyWR2MUDvBxgRl38k2GP/wwMS1/yiOcKMXTuMCz6w7Mui6EqNoc4p
	hMXPDz5Fp9Boih8b/SgZBVN/9kwRCkbHBePFxuS8vRRChzglmE/mTDXyqATCpL1qkbtxLzv+cRY
	3e7xUxPlGcv11c+bIYPsJtxCBrlDJ5i8pQWHGLZd/1BAKTgOLYO8DpEslHPzvV+4FL7zByaYmxX
	hqwBHrn1CZ18js8hQCg0yHqh8KGr8FOuBbkkzzoIu1fdTrgaf071D4uHqACGIWBRbWVJqPV1d5H
	a6cCJPfw8qX7ID6nOb5Q2OeVRP5XqQRwgpVQ6UiQOfdjYe9LIhpiFCsTp4Uf//TkMVB5uQ4dy0S
	nQCjiKTqeEQNm4SS2oI6eNJP5Z9W1pJ0Qgr6Genjc13SB3Pf+gU/FCCGZ+gGwS4n+x1e85E6a3a
	pSkrAeS9QQyeMqC92CEEgMG/CSpu/pHjmx6P14AXxE+J+J8rbSMRwiaDo3CDExUC2MwusPzp2gY
	j9X2BspCCd2SCeXMlr7dat+Sef+Y2L0zMw5vbrBmyd10eD0J0C7EP1ZpDhEVFh+MVwu6cKBMsv7
	15qooyVENsRsSlRWc4In0kYFlPBkIr/vEnF4src4l8G7LvpIpNjCIoTxXbXPedBVHQ+LEFK+WlE
	dY1GQSOE4ANFrWhvU0h++oLKFfUDB/DV2LBqnbNR+Yk6z+ZeUw0nnaMy84j+qd/zEw9Mc8AzrSj
	SuGlCF2wc5tTdQ0SsVO8G3WJ3+0yTHyO7XKowoiccfiPJA6Jd0gtCG/RcY5QkTmNKr+YEyhrHAf
	oo=
X-Received: by 2002:a05:6820:61a:b0:71a:f99f:e9ca with SMTP id 006d021491bc7-71c623f619bmr5202111eaf.70.1797214662271;
        Sun, 13 Dec 2026 18:17:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:11 -0700
Subject: [PATCH v3 12/19] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-12-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter De Schrijver <pdeschrijver@nvidia.com>, linux-tegra@vger.kernel.org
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

