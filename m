Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678460;
	b=QwoT32BaewkoBbJXUG1pDnMlu85auSDeMn+tFwQd8JMP6cDYnIp9nLF4kE7i37xg2gqy
	 NJSwn8uAv4Ou021gm+jdW16w5XhbqOJZAv0qnKjh9x0zDhO5zLB6X0kbjUTP9XEmDDF9t
	 Myh3CLh+6d/celw1DM09NFCkWpW8XDoziDFKkyXMrI6+UoGmqXjpGQGYT54Yf7ZmS0VoL
	 W9NSjqhxOh8TuP/LDH9pK8H5JQFP5g1nb9QUOrUWFklfAZhi/Sdh4Jiyepo/RhR8A3DdM
	 lhFBAMcY3ESeiuFLMTLv8JOKBngGzUtV+mxJLYbt9i7PT/nX38e8GzREdltS6KKhENw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
	b=1+QxryeZHBE7zcwMLkreH2X243C9Ge71OcXN5mZDPN1QYRY+jjOGe6M0Bh2ix+SVx4b/
	 w9TC3YEvPMsFNI01DV8eijl4i9PTVt89TkmWcgbvdHhoQRk0efRv/C2zBBdR77IjNp969
	 ZD38dz9SnzJLzOJxp/OFd6bJ7N687Rr714Fn+jZ3ATkpYpNAA05NYSh8rbDyVR57wTxOx
	 1eR292ZQ82kgXg8IJ3rFqyy0ghFJJoxb5nwOGfuRCyZ5qap0xgOj1IMRYOoNqNhc5QzRF
	 nTIPo+INXz22hXldhE57sOOGobp6ERuOY7IRDVCOrTLBbG3OXhW7wOWjo4Bk4DBzJrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZvie4ta;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A73B60A2606
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A73B60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZvie4ta
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-586d85fe10dso4576825b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678459; x=1799283259; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=wZvie4taUOw8taviH/0+vm8UXV/jK/0If4e42eEJBdAVXQdibZ6rFP8svqdQHHWWbh
         CAilXpBkOQL3srFG+Ebr7NUk6kDfHBrAceNR3PHg7kbEEaTsFrlN0YQlkM9W1sK+LMyx
         3NBKjRT/5QFgz5U5T67Y/i4Pyby+U2ggwp7cE+WZ2ubJOq342cxWHrptt7YTFDjvFlPg
         X7DbLZmEPrT+0NUxvqIFUQKzQrKUiCVlNAkLNDJFO+VW7xMHqJ97XQ5vz6dlPlS4gMfG
         DLOxT8eEjAIRoHtc8dYJOW2gf08ljizxhgl85DPwrOWHX70ydKZ1pLEXjrtWgMkZ7aGP
         qdQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678459; x=1799283259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=1Jn4qRnFPtrZ865ORvO4z+dtwbmvn0Ljman6o4AGF+SX5OXuGx7jm3KhwsGi/gss9Z
         COKjcBMHDULb46Kz7nf5UiuCRJoF4RM6TSptavISfLcA1xGnd4TgVV8xE1EuPJvEsGDS
         rgDydSga9ipHltk0fZke4DKV0TlazY9ha+3AMBwKhfRDydfxyvrInJyWUWILyaXNrPgd
         2SHZs2t35oGqZUZTibId//8eXbbsnYmgtQCVVAokfk0e93nYpH+lAl6IgBLgWgZmQ93a
         myEtzOaDdodw6Pf5NBNd+ma2gG/kP+oRkR31j44nGUl5zCX4D6lArnxBq2jwTfCJAu7V
         Ulcw==
X-Gm-Message-State: AB4q+uHr//8zFDRUERKfGNl16b3KqAYVxyIaGPiiEOT1GmjMXP5ZcsSt
	oi4K74fd92VJrzQmc/HUvEO3qocN+V+wac1+FCCGfZyH2jcza+GEGGfq
X-Gm-Gg: AZFdTZecEfKcjAqKfxZ+YrQqVGSn2auRJySw7Xxu5pVNG+eCgx6Jissb1LctEH3QMmu
	dmFTock/NCGNhne0g/posvkF6iGRsdVcCsUrzJzqXHlRrYbVts0VWMBdUZv7DLogqrT+U9MRze1
	7g+bHKQNc8Le1903+0VwyzFHXgLKIALS3btYbpri2U/qqZTmrHk5Zrr5x4EaAfCHtFrZ78n3fLp
	O54dD/jwDC0Ln90mWRNKbq0FSxLy5uhx5kIKDrCW+eBojTxcVeaZwdA+4tvmDhw0YjD48TjbXZU
	7A0FBI6yHcC17kQZ6feRZvj12g/kSzCNfb41csfx3/C9LuqSzFOykUUq5VmSEvrebHPIXs4YHFA
	czXU96j3mBQ0+Dc2CMwW2cKMNNSTR/oZWnH1WTyZ4S5qg7opV4w5dqfnr0x+OrlvNeNj1vMtnTJ
	aPQQmBbKBMXS89RgCRM2hjHj8VHrp6HXAZ6XEgcH+gQt3w4edTDAMigmel3JDjJTjnzBryy8AFN
	0qgqlgbPRBcnRkjioRs1jBMjPbhSsTwgDStYPfSzOsH3dv8gglLmhOeVNuk1BQAOqqgPRCniEU2
	fyZnB9AkP5ZKEeCHIGGBoYCZsmVwJuFknaqVMB3gtNaXzbfAYB/SabswmL6SmNjG10nMm2efqdz
	xVVEODeWqtExvURZPewgpfag2/yTcXefzh3w4LbGDA5IyM4LRB+3ivBjLRN8/ZQC+/iGRm/TY6U
	oIiIjbhay7PgFj/wxh+NXHooSxsk+v3ssQsMSKK6jjd8zkkz5j/2cybJZIKVoLrt5LoCLhuMpnd
	v8=
X-Received: by 2002:a05:6808:c122:b0:580:3236:674c with SMTP id 5614622812f47-589a2d380f0mr22211080b6e.25.1798678459409;
        Wed, 30 Dec 2026 16:54:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:41 -0700
Subject: [PATCH v7 14/25] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-14-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

