Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383550;
	b=f85mroflTkg6qG2TGPjYBRHKMdJeJDPIUYlijzwjD4gZhaz0WIlhjagaEiXi8U8FAxYS
	 K4gznUVNQLKTdEt/WFbECMZom6EcWiVLfaoUWVvTT4zW/xZWNJB/yWK69dS1bchEgjqTy
	 cwLtozWQ2lHC02RNptrs+r8I6rV7KCu/X9YEwf2GLYjfK+A+HkJg6oxWpgKGco4ZKvb8p
	 qV2eA7hoQ2x719sU/W16fCNaVbUX236vimEvYbmntZz0ZqctGWoQT7Ub7iiZF4l5OMKxx
	 xHUQ1g0+XXiqNILlSMiXuKGpZvV2KTv41fSU45ppfM+4+d/+890NPCcedMIsleTwSwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
	b=06AsCmbtgCVmkVoqjGoLIZXhCREtGxoQJ788jhlt30NhumUK20E2/y2k750PNPVCkISp
	 NVRP/gECwRjkb1nQozp2jkJ2Rt2T3XyLu/SgLCNqKrvm2y1OVg5TU3eJupyI/83IVh4yE
	 SgeyznYfpBL2rE90PZZTpuxleWpDIoJOmMIsX/3OBslA+XE0U424as48jx3j8mK9l7j7G
	 orH7Stl7B4jg7uEssd3e/2TCjF7dpl2KN+sJkENkQttPewqiLeD1hidaygscPaZnrdRp8
	 zgT+aQogV8OUk/f1SgMV0u+r5b8xoz0DSiD16snbqASiCqWzezvrwut1Gm49oeVkXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQKeq6Gk;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99389606A326
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99389606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQKeq6Gk
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57e49de1d8bso772833b6e.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383548; x=1797988348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=hQKeq6GkG4ckuxMYbE7qlUHeu5ZUJ6CdgBqS4xPZJoxgI8q0ZgjF+pMWfyVsYpHVoB
         tlXZNYi6yU0WPwT+albrTfasQzfjDl+LZBSvcxXgaE3Zr1I0loh+MF7qmIFaIG9FNh0J
         z85XdVfvqQ2tnRnw8eaRE/U+YZYvY5igcxGVltibop/ww1xKTVeNbQaJ988oWZH9+jTk
         HJ4G8pLGCvFNiOPqogjQlFmBZdONa14aZwubtZeqGut/0495nWGLLHklW4bcXrZMBYGN
         C/db7XH6p9Dmz42zpQPrwOH8PK1YJZv+7FJEnjJgnUXxWtqYBoGloPJPEWfY6mzfImF9
         ViCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383548; x=1797988348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=dU/6EjokE2MB5AeRkA4EQMNjIqEj+8cYcdwPAqX2t0w2BG+e29sbm/gik949zNsu+b
         v7xK/RDAeiB6g52qnxkExxhquQe9Gw9PZuALbuycmYj9TGAmDcfPTJUB8OyVlwGdi4Uv
         58Aut1Y5IasGcJE+flaBbnNYgzeRzF2vsH01nplR6Q4H4KcdcV+BZl3GsstkAsR7gbC6
         s0Idry12MJYpCPOYN1xuvMhLxAbEhosZPsJrdGKjh0Yh0Y8L/rG7Z0cJr4orWieE3/V9
         w9TnMJE36h4RTjxPSjXoYLKNkGfrr9+thWOpwtErYRcqRpl7ZSE6jX0yRbGuldKAEfUD
         +htw==
X-Gm-Message-State: AB4q+uHLPA0ppvaFsFVPhPevJuRs4sWFTBKKHKbMheNOkQdBBEkgyjWu
	IZNAGnNJo86rCEKJnc6fzbtDA1AL0I4daqXc2iYqoGmUHEmOsUrxcqm3
X-Gm-Gg: AZFdTZfBFQn/Osu0B7BOUz01vGEIxbogvVOMVeofRQbfp0r8We24RitymAIRBDf4wC0
	hHLaHlcIAgCmSj/Veuixd/nB+uNgJaFQCsV9odm0RBIna4YW5Nxso8hkJ0mhRbZkFVnDzj3Zcan
	sM2YnimIsiWnbMVuH6KoaoLsnDp/TPKOgdrgu122l98hfM+fkCCt7pB/vyIBuJwkkjVLtz5alIZ
	yZlKZwIV02RERGSUdGAuWvDJwbkbTG6PJK1SRLv2QHz3z086RorSYm2MW7t66t9MPkU9+S5h4RE
	uU0wXbFrztxu3Xxi2agBMackVv5zZ1trxkoNd3r8kfsJkLosHdeNFOE+QyVjzHp+OzxEtMn9tmG
	vK7LOYwjMveIpHE6ucUPjAic7CC6LfZ3hsxOBCpef50V/EU48POzSFwb6NTdpyNOjpkYvOg1w+S
	qu5SnR7JMOGbxW0Z2aMJVeJgkS+WPtvPyI2lVC84+Fip2RQZ5+cx9yYXUL73kJG9uNNrpOz+Oqb
	m/9cDftCblKZygitsrceUiVypFvnaIhAukaYkIoHkqcbSHf4x3N+OvEpNw2ZubJhiDlr782VteZ
	0o0vEe0n7N3EGP7SI732lfc8yRTzBQf+ApdMVx2c31Lu6Ly0bQtRrju2EvWWnx9R+w/+W0Tjz3p
	KNfLuL7Zt4h/mTRfa5rt7IHExqsze+ntxXwpoA7ZEzGjs8EmWWv7QG90rpsyF+9kVHzVZkUJXSD
	isPj+wASO5TfdR0V7IQU3OXSJqAuOStOD+oRPZM2syoEY63g0rbSlh8fltTxU6ni9ioSwXQ/w80
	0s=
X-Received: by 2002:a05:6808:1907:b0:57f:56ad:54c3 with SMTP id 5614622812f47-581f1e3c144mr1398616b6e.26.1797383548632;
        Tue, 15 Dec 2026 17:12:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:13 -0700
Subject: [PATCH v4 02/20] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-2-fbef37de800e@gmail.com>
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

Fixes: 51bb73f93410 ("memory: tegra30-emc: Firm up suspend/resume sequence")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra30-emc.c | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/drivers/memory/tegra/tegra30-emc.c b/drivers/memory/tegra/tegra30-emc.c
index cfedaf96d1d8..c8afe8bbe27f 100644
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
@@ -823,18 +823,6 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 	return err;
 }
 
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
-}
-
 static int emc_clk_change_notify(struct notifier_block *nb,
 				 unsigned long msg, void *data)
 {
@@ -853,10 +841,6 @@ static int emc_clk_change_notify(struct notifier_block *nb,
 		enable_irq(emc->irq);
 		break;
 
-	case ABORT_RATE_CHANGE:
-		err = emc_unprepare_timing_change(emc, cnd->old_rate);
-		break;
-
 	case POST_RATE_CHANGE:
 		err = emc_complete_timing_change(emc, cnd->new_rate);
 		break;

-- 
2.53.0

