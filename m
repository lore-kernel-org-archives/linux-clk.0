Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214651;
	b=zcBZxgi08zNzGZkJqIZs4/ufFwQoLoS3CFBhiTFYHLgo6NmoUa1wiU4mwbIx395szPeG
	 TfZ3BC1ZzzvdkYuDQ/WHCmkol411zwuvRdNOi/CUXjL10W90JLYIkAtEVlvneeo9GlPFp
	 qbzLWR4tyjy10J0ggbhSdPGt7cBb/xtdJskUHXiQWxnjO89tuyf4ubTqYX4hOQf6ZFZoB
	 OqMy/CEBzy6pHzoOF/yd3vRwz39mt7IED1Vvi4QeUFuokqZYeT9QYIJISq3taCFVwQrHa
	 33MGt465PeCW1a/hko9b1iIU5SzEZhymaK7z5TKlVUxLY18VN891WMC2dKoS1FqeH5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
	b=bTjXoHAs2YQgZd7Sm7IjQ0MhHboTwZKhZljYJQWg8MlCUu/GNi4ujZ4q9B6Gi9Zmjw5C
	 Mzn+qRxJsGv41QHCpxoAl9OH4nblKqppT4ChdFvpkHK0mTv8vkhh21X8iaq/zYQtqyVS5
	 /KRHSQ91IHHi+AJiAm9asb0guOPdq1iXfj2IeQgxRd6YVADFqnGTaY3IICXKaMfNesE1p
	 j/BnTIOWxew8RvNhuXTZ1CHV20MAX3V6UHKJcjN/1MpxM+9PvGZH7Cj3I5KIiUTQfVyRA
	 50v1Zknmmu9KPx2E7mEfStNlWPmB6xqLRr+FhJsHw3Y3UGXwWUglsBch3sqt8KLklJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KurRRaVX;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168E2606A6A3
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168E2606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KurRRaVX
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso849450fac.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214650; x=1797819450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=KurRRaVXoKPvsuANX8IYisNKm64ZoLg4bBgNlv5uLz8CDjxICYwlRK4WvHykyOAFpE
         USueapwTi25su90VN4v14p7xouGC5wE5+r12+HHe38NySjydzr+9qhkPa5QgEezkTZaw
         x0N52nt5Up2qWxIYr/kNA0vRhfPquZo3tvGKOUiQWy6edlmSihLDspqEYbv3QbLp5ZyE
         XIRf6moN9OQBommwoVDjnzcSU/Y0PUzzqWrdXeYiQ/dfh6D5UPYy6M9IzdGem5yUDePz
         K90QNIvG8/R3AOlt/6k/PdWxra7kIAc96BwQ9Pp6XSm8MCt/VkAZ+Wfx5Mik2O/ZTcc5
         DnBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214650; x=1797819450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=Oh0IE+QtfcDRufdWhLSeTUo0Xekwf5WhMb2vFVMCrfhRd3nBQ+wkHJ+hKA1HAoHYIp
         aLsup9zXJDOSHfZCDSPVaFDM13PeRThCsWyU3GKpoMuQzNb820oQoEJGQ5wKN2rDXFb5
         E31QgBc0BBDcE51NPWy8lgPyeGK1CbseCh8iRR50lpbbz5qLLefBo95/q+wfzsgmIfvp
         EVNXMCTlE/WvsnZCsxpQRuGkLDFpq6PojGeThnR10jDNTkd2FpFVISVbjHEHFrQQEqG4
         2FFaEVHlfwNv7NtLfvli8p9/1Z9t1NyTvkMj8oyLXx5yT+LQe6LGyOu33q86VhMkiCjQ
         YQHA==
X-Gm-Message-State: APuU4Z/Xu70kLE5j2xl7vBUtEMO6lqwY/fBXWXjELrgM4OMcbl+E58cK
	+r79f3bLH/Q76Kij9nH+oEniSwqwFXNI/96tfxmRuQfG+Nw9Aph6dtq8
X-Gm-Gg: AZFdTZdzsHXdULsXZd8aQcsneHhb0rfOtrwktpQ1R7iPHGIGOBp0hShSlkpDXrywYvc
	MDSNm0ty85DOMW+obZPw3xECo4NErR+ySLQacOdG1s5vEXh0Grp21NFUhVqORrIjSs87uRCdqsc
	d2X8uLjo+EchhT1aGd8gGFj5Hoph1eOIPulayEilasS3uSuojhiB4Fy2kQhAEYvD0Icym8lInYe
	Lzk5sKxxcvP9mqRULs2Wyny4jXPb8UizTZt+pdrCqEplUeod/l/FYffxcIJzbmcB9iVXT96HlWi
	oFssngldoy65RxiT5UcaxbIauk+AwTSJ0uo6fUzz6OdJ+JgY8qFFj830ckSLqY2dyGX44WMWci8
	fNFGv2t3gPcitN4piG6dHuvCKcdqZQiBZiolvd58fVqUBTcHaZ+MZ4Gj+Z7j9lUIcvexpx3PN0E
	sgViQAY83dmX9WCx6+v9Ex654QeE6OGmkc5dXbJFuvpX2V0CS3pqPE6ZjvtA4jJvp15Br91VFo0
	Ssz2/MzTWjASVP563a960CZgABUK4HohdRAjOGPcc8tH+iiQOqIpwiFrq9dXQmRcCH5xS+lHSSi
	D6BsnKwok9iklZ3rft0lQ/NhL+TnIzDDuQ1IIxitequ5fjxckJTDcphN84p+cId924fmONamIog
	94iQbnpHSXAB4BrlMc/a+DNizeMiDvV39/RLWKF3uDkxhe8Jo7Fetq9mZEhzOaT5qmKMT1RG0wT
	AMyObvvcABEbqjbpWMTBak0KIyfd/e2QrZv1BKXA8GlH8S2UK4N9i4awQSQ86pOacJfvfivXGJL
	Qc=
X-Received: by 2002:a05:6870:3182:b0:4a8:3c42:2dca with SMTP id 586e51a60fabf-4fe247bd130mr5109603fac.8.1797214650028;
        Sun, 13 Dec 2026 18:17:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:01 -0700
Subject: [PATCH v3 02/19] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-2-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

