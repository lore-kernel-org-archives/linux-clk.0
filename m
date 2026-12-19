Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720110;
	b=RhH+iw96Ym4NvS6ozFOhBG2qFxL7OxpTJ0TH+NHXW8qdKBu6c4PM51j+ti57eHnMN2SW
	 zUrk6A7U3vGu+iv4O2P+RTX00pDD1zIcXw6lk5Tuh2noB/odqwfVBWWuFhrf0It/zer8A
	 OpzfpZB3W7A9Wi7kRu46OMU6Dv08FI3xTBkKdk7JEfo8+/R/Wk2R5WonrZo7I2zXJd5OM
	 Gqavtn69fkKWgvAqMLs7iQYRSuNQo8OuroSmkR4itmzYwxdG0HK8XWOytxfZsprZepPma
	 aNwoIyApfmec7Jz440dW1hMsiKkkYZjrlNvfVy7yLCLk+Ti5i2llpEjjGk5b+ZwSS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
	b=qpdE0n2Byr7GIQY0sTFekQwwfEQX/EitmQJfNYOL3COftHP0ISeOpM3giM1BpGMkQG7b
	 DXikvsE/7DxkyYMcEi7g+whbpivIIbOBgYbw05TQhn567UaK7ES9Q4TEjSE/PMBS3VG6k
	 kmkIg4U0jphLrqV0EiqlQMJmhoSsVBd8Ys/qr1Gf9PoXf4ecVwQV64aV+PpbcC7P1MpEl
	 jYWfkW6ik4B3l4zYCvXLbiCKMgdQxKQFwzdEAqOerirjPuVwQpb+dFTfRUQhsp1hdOLEb
	 5rajJvSHvk9lSQLwOXXRFHxVzTRaV6JPY4q+KofLdWv+fg/+3X4tsSKFMpzLDwRAEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb74Sssn;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00ED3606A680
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00ED3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb74Sssn
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-582f369f7fcso1432435b6e.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720109; x=1798324909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
        b=Tb74SssnMIB37vAOKV9zVYmmqgs07mCzpA9LWcs4o4HGLy+m3Re6V3aZKcBj3LZok9
         esUUvC4Tj8V+65Yd47TWtlEdlDauNRm9uo9kd/8h9363M2IGaw/RzPvchGclkySDTPp/
         wd1056IOCiqGOFieTSbMCuXWJDqdkzvXuO64N5NErzAeCvR0WVD/B39Pkn6Q07NbJzSz
         Azsc/rxOIk0iHEpBjzaSmci3X2yRH96mjHMPtUSiaNRLUbJ+5oxPTMJVSqTdXazg+K+8
         OyKWmFIbzQD0CnNjpvE4PHOERZ4EIyjY4dGYLmcEzhzzgFg5fxJLR9E57QB5fz4GiH5u
         9Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720109; x=1798324909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
        b=t6dnZUyRrteCUzHJX3iXxppZb9JFj/iL07C5YrmzyNH7F+12L0WvxvkiEJ6IOLWUnU
         jvcLCXV5INh7qDKO/FAwGwQX7O8IBllW0trdb4o6ob6Z1nZuvnHn1JQmbpj7sstUUOOU
         RlCWL/L4Qv2vSANtzx7CpdzHVCLrsWbJkOjaJ9DMVom6mAJuLT171gVB4EVMXl/AzIKM
         Og8Hh/1ractrfPSueYEMqhDJYFUbFX+xd6uMwh7oAmrV3gJa9x6vapFhEtDRYSwdesKA
         +KzuA5mSyO5g9c1nj4MA12MtCYRuw4YGeAMi+ODvjj5sRk1LKR0y79qOlcAMeyeEQR3h
         tkvA==
X-Gm-Message-State: AB4q+uEefs3gBQEEQNs3elIOU7nr9yNcjTYgmyrHdfccBVUDzvSkjCoj
	+gYWjTSA2imeRygnDLh8jxdF2EiylCRiS7LC9vEu3k78hRDUEWfBoZTk
X-Gm-Gg: AZFdTZd8w2P5nkXVuo25yk8nJ6fwFJ2r9irjcCqvDB6WmXLFM2oe5S2wOzbrnWr/Zvu
	hRRLs1z3AncQN8wRm+XGcwgnYMj6YjylA/a4pNBfpg8kGmV5ugju178w3GWtlQxOEwOiFHkgHxk
	Q8yOAaO7ei4zyw/JQaWyNdu9gJ+hcaw69BdUQNuHdO+kHTbJ/NThGArlbPjALafCvM3xsu5R4x3
	954uE38MvCBODUCHAUJcwlyLYRDhcBmmbiEn3aQZjPexTkG6OGyPq4QnlQ2jcLYPgDekWkEL+Zj
	esM4xHez0Ln8w2n71rJcyC/UYBtzjIfDZwcMvSjW3OSbd4wBWi6MARNbQrLutjnqnsjEXQNdch/
	AjyWKhxW1Ap8DzCv/GBOMWLcIBdD+D6Lx5kfZLfKK2kEUQEtYta+TqND4D1xJliQwoE+ta610Il
	YSkcR3Y4iiv57iqXBAbWAhz1IvIBJET/ZiN7GlSwLKVLofvXqsNUy4uxR6m49UtcrmTq8tIOdSt
	YS0aGUkr+MEv75Gov9/XRyycf19WLl3tBgNpwHR7gRWmQLf7GXk8+VWJFAUmcMVz8EYlqQ1zlb2
	k5jmn/1v3pTFp54LlL0LWyRV+yfOKBbf/SuVqGrJBFhbr99s6LztHT8/t+96cFtzfojFXLHX6du
	qZeY2IzqsN3EVcIsAU4auoqOURTbP9i7xMsRZgBEOk9BlC/xSvskix443thSMLVOtPMIdnFUZNO
	jn5acEP1A01nsJHu3U2dLOGF+VZWY+QEUq603n6wXnAeTFa+eXxG+O7JQ1ePaUcV8LPl+RyZZCC
	dIO
X-Received: by 2002:a05:6808:680a:b0:53c:8f0e:ee3e with SMTP id 5614622812f47-58542a00ea8mr2536177b6e.36.1797720109016;
        Sat, 19 Dec 2026 14:41:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:33 -0700
Subject: [PATCH v5 02/25] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-2-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

