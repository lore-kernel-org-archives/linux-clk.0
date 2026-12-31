Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678447;
	b=uvk+9Mm0iZ/0ckEIsst2Cy2i0xJnZOHysgrqEPblVJY1Rih41+wcjIhm/E5WcLmdZzfb
	 kgvTJnf36BwY/VRMqCx7AiEdrN6bTqN5MIOQkWK/41D6aIYOrlB10+bTLZr2bP5NmnZ87
	 66bGOGir2ybb8Xh7eckJnNKOqGBRvnFFX3zOxdCWG/zg/xMH0yQ+Ypxep6lp0bXAMI6sM
	 U8mdVHzaQH4xzDnmc0ML52fGSZbM4p3lfm2vKGn/C4Bo9n2h2PStKUdLEwHxbl37oHXlv
	 UHzOLMJTNtXUMxN+k8Ov0vZeaQirdyRQcvJ2NzSNSw5urI5xShAzHI+27MiTEpmnQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
	b=3lmE074e6pNkzO4dHy9PLXZnSRe6BL3GHvpnNTiAVMloml1/lHLR97KDv3met/hpfnt4
	 dN2Eo8NTjy2IK1RpZERYlpwgvDWkiRkD+Ky3N/6PUJNxYDLKJtV4yZyBm0H2PDYeLUbA+
	 77d0tvITjjbwIWzHd+MOe5S5H2aJAGCTP7KV3koMCxdQCJGP9t+ahxB5YOvTUMUAAlcJw
	 Vcd/33ILGcquQyncRYyUIJCSxbGgEmBwxV2VNy4izOm7kFsRkvF6Cqp2KkIX0gcx1T+Fr
	 5PD0K7Wh2iCWGERpoPnycoqPxXTVA8SmaRII0+v8+TFGx2XxR947O5SSbg83OxvdrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCP2nFss;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533F7606A69F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533F7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCP2nFss
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-59866350c72so587739b6e.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678446; x=1799283246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=BCP2nFssxxnIxMaX8M4/ERQN/ixDhqYXbDs7lv5yjK4ZxQOld6rNp4wWKDYmvVGZ+d
         A5+aE5KE21wJOEzX+dOXAz/+5tNRT/CllsVF7idgWKB3aOywWLbaNc9OdzoqdUhxOF+b
         X+8gGfNwUvx8p6e8dpbfkWT69yJBT68HVk3YxspeTssgTLh+X+Y8CTQ5ZT6mu7ZKTuXf
         0bGIuXn0WappFvm3E3eU0wYU+fuHyLlG8p1eTAeT7jAGr+l++QIusYESdQ9B8Q612IGR
         kpRCDlMcfA2gMddqmZNhCcbCsuRnvnbIxYLCbhl4efIbFsMl6oNXN2knwITdfM4jA+mp
         /ZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678446; x=1799283246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=OhXwld2hR2ORT+WIIO2f7h6CWkXESZ55Xbk3GPhjJZHFff2fy/YHG9f1exfqukWvrP
         MmwamRK5pexmoJmQ7jMEKoiZcxVpzB4VdEL/+K+U/TN5JfqBBsU2flB5Zy0jSIgQF/65
         L5NX0dKAyZLvq5QCjvxeH6QTYvZ7/g7acnPL/Qp5BbOP3zXPlztJZmsfe7d6bNvlFBsz
         2iBW41F87p63CAi2pJTImZVZy7tfzbAPK17ec1gs46Tq16FUYlWV7vFSTOt6nlBwtroH
         g37pI1TWPHS2zb+2+ZlYaSsmN7DPCHHfTJSqXt1fVDZYzE/aAoMkxJ7IhbrBNNg2Kmsh
         qzug==
X-Gm-Message-State: AB4q+uFocd88WJG/RipCYjy2rDfOfwTlASMh9ePWN5u9HQpyiFUDnlZP
	sZtD97TiGy0wajHUR5f5s28/BdUuTZh1GgCFikhYxrS8zUJwvImGSS5QhQdfcQ==
X-Gm-Gg: AZFdTZcuoUaILF4g+MhC0jh/CYS7BpQqRnDuLzHd87DF93xmhNulExWxSaQdHjVDpLU
	CUgQ46m4CAvg6AJJB7w1wdYSS/UJFaK/8ngbc6NcY0z2gwXqDZqa8di8GGfPLdq8Pj9QKNTnO9y
	6pap7c6TNjLHeyL1xfcokO9IPYcX/M44gXfAEfRkwRMOqLgsYt7joXchzAU0Ng28AEPW95sYdXh
	cThoZUhnAmFlVfwhUnAuyo/eMgmu0wpZx+IsINDBFoReJmSWuclUpNnXXk7TmKyRjyZEJur8Pch
	oeUCwyKvbCC7CFw7BswYI9j5aB1pt/RT1WamUbiH7BJVRiQ7SAPvka4R+JDYCzB8kl2qiWncf7w
	eNwrC8vQbelIzLZpP4u3Tr3gzFFVXAXzcjwR3DHonVZkeAH6Y2hZ9olOd5b0+p7DkykMANOL2eq
	5DS4rRN587SmRAgdOOv9Fw8c+eQOQbHjT3EYMYQEK8it1/AsEt4ehEorPijjZAGUcsXf/m5Zm5p
	oW+YN8XqbiaOEs3M7/4ZVmGSYy47OjtLwetVe4iBjI2nRR6zt3V8Bg+YPWEFaz7cLsnP5YME3JX
	oO73E9sMDs/S+DwWteAMIa8iel6DRABzy5P2Iysol5BxubtIkAKSbBJVXoo73d6kzAlU20wS72n
	IDzOzOyE+1zUwzR/OkSjIY30k+ohB5QSCMYa7m1aRQuLzVjiQ36sjLpGyuAy1kMqBEaGACNVkSL
	osEHbP76pgav0xq0kGaq+3BQma/CSJ3GEDMp6LuHwXtvRygSG94VL+E1nUhexG1BNWnMYg6/r84
	4U=
X-Received: by 2002:a05:6808:670d:b0:4d6:9133:cff6 with SMTP id 5614622812f47-589a396ddd9mr15588636b6e.29.1798678446260;
        Wed, 30 Dec 2026 16:54:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:29 -0700
Subject: [PATCH v7 02/25] memory: tegra: Leave the Tegra30 EMC state
 unchanged on clock abort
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-2-6d602ab83f8d@gmail.com>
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

If the EMC notifier rejects a clock rate with no matching timing, the
clock framework sends ABORT even though preparation returned before
touching the controller. The abort handler then marks a healthy EMC
unusable: every later timing change is rejected. The same can happen
if a peer vetoes before the EMC notifier is called.

Set bad_state only after both the EMC and MC timing checks succeed.
A missing MC timing makes emc_prepare_mc_clk_cfg() fail before it
changes any state. Leave the flag alone on ABORT so an untouched EMC
can retry, while a partially prepared one stays protected until a
successful completion.

A handshake or timing update timeout on POST cannot veto a change
that has already taken place. Returning a stop code can prevent the
remaining notifiers from completing. Keep the existing error reports
and bad_state protection, but only return errors from PRE.

Fixes: e34212c75a68 ("memory: tegra: Introduce Tegra30 EMC driver")
Fixes: 51bb73f93410 ("memory: tegra30-emc: Firm up suspend/resume sequence")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
---
 drivers/memory/tegra/tegra30-emc.c | 36 ++++++++----------------------------
 1 file changed, 8 insertions(+), 28 deletions(-)

diff --git a/drivers/memory/tegra/tegra30-emc.c b/drivers/memory/tegra/tegra30-emc.c
index cfedaf96d1d8..6a90b9b26cfd 100644
--- a/drivers/memory/tegra/tegra30-emc.c
+++ b/drivers/memory/tegra/tegra30-emc.c
@@ -524,14 +524,14 @@ static int emc_prepare_timing_change(struct tegra_emc *emc, unsigned long rate)
 	dev_dbg(emc->dev, "%s: using timing rate %lu for requested rate %lu\n",
 		__func__, timing->rate, rate);
 
-	emc->bad_state = true;
-
 	err = emc_prepare_mc_clk_cfg(emc, rate);
 	if (err) {
 		dev_err(emc->dev, "mc clock preparation failed: %d\n", err);
 		return err;
 	}
 
+	/* After timing validation, only a completed change makes it safe to retry. */
+	emc->bad_state = true;
 	emc->vref_cal_toggle = false;
 	emc->mc_override = mc_readl(emc->mc, MC_EMEM_ARB_OVERRIDE);
 	emc->emc_cfg = readl_relaxed(emc->regs + EMC_CFG);
@@ -772,8 +772,8 @@ static int emc_prepare_timing_change(struct tegra_emc *emc, unsigned long rate)
 	return 0;
 }
 
-static int emc_complete_timing_change(struct tegra_emc *emc,
-				      unsigned long rate)
+static void emc_complete_timing_change(struct tegra_emc *emc,
+				       unsigned long rate)
 {
 	struct emc_timing *timing = emc_find_timing(emc, rate);
 	unsigned int dram_num;
@@ -785,7 +785,7 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 						1, 100);
 	if (err) {
 		dev_err(emc->dev, "emc-car handshake timeout: %d\n", err);
-		return err;
+		return;
 	}
 
 	/* re-enable auto-refresh */
@@ -819,20 +819,6 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 
 	/* restore early ACK */
 	mc_writel(emc->mc, emc->mc_override, MC_EMEM_ARB_OVERRIDE);
-
-	return err;
-}
-
-static int emc_unprepare_timing_change(struct tegra_emc *emc,
-				       unsigned long rate)
-{
-	if (!emc->bad_state) {
-		/* shouldn't ever happen in practice */
-		dev_err(emc->dev, "timing configuration can't be reverted\n");
-		emc->bad_state = true;
-	}
-
-	return 0;
 }
 
 static int emc_clk_change_notify(struct notifier_block *nb,
@@ -851,21 +837,15 @@ static int emc_clk_change_notify(struct notifier_block *nb,
 		disable_irq(emc->irq);
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
 		enable_irq(emc->irq);
-		break;
-
-	case ABORT_RATE_CHANGE:
-		err = emc_unprepare_timing_change(emc, cnd->old_rate);
-		break;
+		return notifier_from_errno(err);
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, cnd->new_rate);
-		break;
+		emc_complete_timing_change(emc, cnd->new_rate);
+		return NOTIFY_OK;
 
 	default:
 		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(err);
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

