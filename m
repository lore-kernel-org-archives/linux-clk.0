Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506113;
	b=wNpV7s07s9oaZvyWhRP0jsq+4qOADD3R32Nd2wZ73gWIvHI0vUwEiWcNOrzIqVl+8Pxo
	 C5OHoCZE613d42yzdZ0UKP5MePIFcNRVSG272sVWtIQmzhJ51MceMca55xGrXt4XvU/BA
	 1Q0gIZU4i4maTBw7hqvyjFKUE0qwpRpiCke6wwvv+bfsuPmgB1d2iwnGALn/BY2BkqFKD
	 RNvT1xctWprNkjvQnEBPzJWIXbzGf+RuTFwMBWQJ/AVUkROYRw9eNVcPq9GGfUZAYVDZ7
	 V3qv4xLSpdHBBHjInmMF6Bd1F4inkaMUnc5Z51CKC1UTV0igp40RdzmcFHMEJLBC02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
	b=yeIUVLxUwZ5ecagtqdzjU43p2VGjz5cJZjcHdfWBp+MESd40RzPclmJFORI8tQ+ThLj4
	 h3yIZVpLwr4prVaI0ltzjBKukUxAQdLt9//suX21AeABu8iI+7FZHf5K+NiZVv1GH57/U
	 Kx2F2/Eh0Nup0JXXuddHVlid6sjS5/X4w/fAlyNILswk6/tV8S9O1O+eV5WqCZExbTr4P
	 npVy2gWInLvAYfUJuf6m/2Nozv5AyrEbu8Lgf+UgjlMeyIVtKKxl5/ofaU3HG5XHPtXIN
	 /lzKvRXQMsstPwy9gX81W1LNGIs++A80F0xjf1Cftwda/+ykkLqvloimfpfPTXxF0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLylAvTq;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0874960A2639
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0874960A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLylAvTq
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-732d3364b75so3238565eaf.3
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506111; x=1799110911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=FLylAvTqbly81NiQLrXb77F2g344hoJQW1fBuMazUm049oA6+7hiHQa33LZ+tAgWSB
         5MhWaOVTpk+tmbThgyTMICgDa3eWnJhtPfUYJpIZYjRuWx/dT1s2jbbN0e0Myq+Chrs7
         dNuvZdlDIqM01zX88GtqpXCTE8NMa6zuFmuEeisee2oo6XHF8avPHoKvz/kPsHFJk6LB
         jS0oKxu3eYEvZC3A/D3Xc56zYe/jvgitIyffufOgYv042NINhKdIyeSCvEmpRwUHwx5f
         D3SjuqHSMButOWUvzAygT/b7Lo9rqBMl0C0MIsd5bSSaq28l09x8dMr259NcrsUAsgRd
         ZypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506111; x=1799110911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=PAQtgG10D/kjjNXOes9kqdqAfaDc1c7wwXsLUhQZIXJY7vRY7e5c6jpLrcssHfSigT
         SVP+ijIJHIaozbZC8AnmudzTYTpkFxwJOKxImYVAZXJVOtwIn0VGoniguIzZxbrsqUX8
         CwsUXLtZF/4j7uwV7mWCc3qNRhNZps2swKbpdPl3qYYJENSM0mKon3PYOvUbahYOMA5m
         Cy3o0SDm6jV9GdVvbs04TbDVNoPgFYneYE1oO0by3W7nFBAMwnNGjxCdwy2HYoLcyAl9
         5RS31lbfWp5aNvXkiUmCotqw+ZMW4X2/6fM5W9zZgcVtwxCu4MNX/P6ks12Chciq6mve
         kO+w==
X-Gm-Message-State: AB4q+uFKQMb4npqyWmuWWPqnP7nAfwjfyqVLOOTYfPXhBndIG8uc5KyR
	3OeycSSPA+yqJ3XyUTIc6T5wQDGzBfzUM+8x/MaeZi46PTqfDF9a7gIT
X-Gm-Gg: AZFdTZdt2czrJQ26/SLRPnKqCLrRwjCG+7u2kFHFYztCC7Ae5ivhH7yxHdyYbozBTpy
	iYfHwJYNqD61nIqqPrfMisl9w2Fwd62KLx1M6VdSFvQDV+oipg6585XIvs2mImn3ODFF7ymuqUy
	yeQrS90WU2dqcTNmo4cpIhJq1AZrwYVv+nyLwYx/6y3IsZUqWTeKGpjQ7PDMCFikGjQRgM048H4
	Cen/F3mG64vd+l8XzO26xTsptJpVyx71a6K0+77aqM2tt7RIvEI+p0isgm+XKQmCJSG1uB6RVnl
	OcEwe+9jk9E9380SLTZCdDfSFyOpAetEeZXRB01W27uxwuO7kwyiTSL3T6oAKiE5QqfjuzZmskh
	buFX7MAfpC8k+o41HhEQ7OK4PuBD0UFJhX2ObHO0jInrkPHUmUk/XvJx84N9ePgrMd6/8kaxiBy
	ofhdmV5yPeu6AwEtNi+c13ZUXGSqvFemabvLAz2dBwYLg0YEO3XzTs/tWI2sfcZH9Qc7BetVr4H
	9fbkOaImS7Dsc7pdaeKtCUR11tsRet/CZgamoDEQL+2rsAjqOLx2z5muCl4M9Pp9JK4rBA4znBd
	GDLPiGaDcTarg+54rt0W6UkcD3R1yFLLoA+rkUC8rA9nCVPr2DHRO3ROqycGqMkgEZumLr3sk5H
	egEpZ6UUryV8ZZKFQhtHSC+L0F9IB6ezg62nRtC+hnKhFWBfYF1kuzIU1q/gZDxX3KxUZ21ij0c
	AKzcVZQG0a6yVhYTYoPJF3RU5IIeRM8GXXD8ywzsrlQHvYtewxdEoBVf3Imub2jaZ2GN0Kl7c99
	cMb
X-Received: by 2002:a05:6820:708c:10b0:71c:58fc:2aa9 with SMTP id 006d021491bc7-73ac75e3c6cmr11491851eaf.73.1798506111032;
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:21 -0700
Subject: [PATCH v6 14/25] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-14-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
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

