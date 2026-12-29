Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506099;
	b=zVv2NfuvKQWcFXIozt8PR8byQ2XuO5q+gzjRocByShWEUNLeX9n0nlvYW/f9/y6irWMz
	 3X6uIFPPoWcqVIxBj33vFXGnO5Tsr0H3lUQyBksmHnWpPCITvVhn28bAAUSaedKglAFsI
	 /7149FN+hD+Wpt+Xn5xWGaSHV13KrouHl++Cqh4Tz5gKUfJfjyquatrTZBuIU40qPewbn
	 xAdr7ksFuxA2Od8CpxKdsbace808782R0aDrJ+n6qV1PfnTdDLfPuOrURdAtBVU5IItC3
	 PH2rp5bzurTp8uaj27UY1UlKZ4g6KSHZ1I4bKRWMMDERvCSKm6FVlVccJXGOUmwqq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
	b=fm9SbNbEqwmPnrJ/ghwU6y/jNtvjwUU/rertx3BLbQIEaCktP2NPs42IL41MlQREtFlA
	 XHhNV1Ql3lnRIKVZTSkKwWxa+TBtnKjScWnmJazAcAbgBAcRmxDekgYP+O/O+KA44XGV+
	 FU/CT024Hh5gwXEaqAhu6RDz7LtqAMuOe5Ozk/8aM7pWwDcJoOcu69zdjDIto/XimSc93
	 7MYWVx0aKFBXTpHnI5GFL3uumXzAq1NGkgy52gWfe7C5GnkkQlwJQnwdnIE4fRQBeUxDd
	 W3hkgXYDLge70pib224zDeHwtopWvXIk35vGV+apMERs87Z/iAL2cwOXUXLsFr0gJbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He6DZzJP;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B561606A687
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B561606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He6DZzJP
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-732af8e9c59so3049668eaf.1
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506097; x=1799110897; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=He6DZzJP0jZNAlvOyE/X89oKCsXhYp3ELwi5/2PK42GpZRS4NvSO2RLHkyEfMFWOid
         MDffM3CPBM5XWDkjVwDZWYp0ssX+QqNr1fA2XYdzvjgCJUZ+vJCQHmrbHWoAZbwihpzv
         miuhpHqcJUr7EMvW6OmR1SWaYURmbqjNWUKoBx5mfbh+FlJIRrJHO3eYK+A1tOaR+hld
         Q5vdmaBmaz2vNLo0HzBDGykCyDIVQL/GiB+leEYOpy/wtOp5nGvHxRuFG84ER6J9R6aP
         GFNIbt+fuSrSr2SdYQNt4ebpvU8G3GJvKgTDJ7rf1j7H4xdIme58Pd4UajUVclIKIhI6
         1u5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506097; x=1799110897;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=N4IhresUfGb39txE6E75y8uXXoTnUjcWxVrAX2zCsDo/55fPa/cVgHLzUXxnfPwghX
         fxka8gJa8OzexwNC43qGsQ+J+OOMK2yY90pZyT+u360kiyEtbmwC5LNlXaja+mrdjwcy
         vK0ZU+O7iYGZxdpEWZs+ktGErUhHlaZ34AileeF+4YLanKXDhK7nbpp8mWvtTlv1/aRi
         6KmoROoq911tVGrTsFFhZmltF4fEWYIg0h0uidYHVFwxNvvJ1zwVorGKkF0kd0cbULNg
         75octne1MN/Nd6EOW52/N8Yzn+2ErcCDHoWd7tvsWtACz+lsogxmFlTDQ90d3X69VkZ8
         IdZQ==
X-Gm-Message-State: AB4q+uFvJiZ3JdgDE0dwn0OIr70vcm/uJiJdNIyRJGrOHtYgynS3VoV4
	yhR7QCSji15jSgXS5lh3/7kaJ+Diq4vdL1fh/zSIkDsV34RoAfbq9csF
X-Gm-Gg: AZFdTZfyRQ9W0uJ1GlC4VEy0STls0GIReTnGjV737znDQkcrF4j0Il8DBr/J5clRwu7
	l29lS0pc2hT/ngG4tlkpuReZEJ1jqnwakW22ykQEqAYIhNxBH4IoJ7EFzS5fBrL8rCawxVpgFWA
	c6zv+e/mPKvrB89tL9D++mui+SCq1lePWdrzAp4aFjKvC0kCbGH8I8BenMcEGbrTv9GCEvOyKna
	m6E+dFK/R6YlPHV5/k/QNZ1RKy7/GXo7ROmqZVtVF49U4rMZvqrbMcQ2fBvJm6TF/uL9OvGCopt
	BRTEvOjgBfgMeirXS1MEGylKws2rOQdqgC9G4EAjjgpGFi8peHbicRnHQHqFe1Y9PCQ3R9Sm+zk
	bF9gsjlZ9+a87voy7xe++yH6ZGTTuzuBeL9MjULoTurmsEjnofWx93x51lhPcZ8MjfWKvmzIUKM
	eGeJK9tvzK4LeibQ8vtBdfTVbWqJO9l+6ZSW5dO+gF8/4F2iN8YUJiZw5mvC6VpqhXucdAI4u0v
	w6PappSw/i4IVOrOEb/TdwfSaAemS56maBWcIeZeiuGTIO4+IR4z9b+Sl/A6e06BLacdIqk6oyK
	O0cP0TOVTpX5U1ROwXS16pIA4U11Y2ec66CwrORKVKBYlNcZZOWq6/VqbrEDot44kIeNpqxfIwK
	SRu5MIGj6YrbB+KEkzt1KSX8Gdfwe865gYWqrbQiJAyFzF7VisYp7VAuyLUlsNQH35CIsUfkgvG
	iToC1mMV6DRhR68mVHwpR8ac7KCkfg0S7eXrHfeLV4xvgDLmmC2pp22sDJ3KDF1VGD2Ly/UDzro
	Xd0UbvWETs1TgbF7DtrnOPzjQ==
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id 006d021491bc7-7403e633cd6mr12848169eaf.54.1798506097611;
        Mon, 28 Dec 2026 17:01:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:09 -0700
Subject: [PATCH v6 02/25] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-2-711ca1c55cfa@gmail.com>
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

