Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720114;
	b=Z25ZcO48qPlLYbNr8Nz8BLHDmv+ZUyQvGWcgAy2Vx2wWBRFGPefk8Py/u0i8JzlaicAP
	 7tC+l+q5I/+E2lJXptMkDs3FNJIeeFUdZSeCEfRQYuzHYGMkrQcO5+NBpx9y8BIzqiNSr
	 Q+ThjtArVbYN+h2Ij6DWe3UOSqYadTKUC9mM86ufFuclsNmqltB5/YMrcxkLpPquKOFJs
	 7841kauGBdaeIdhe7q6gMur+TBNj1mEe2mpwluGaljK139GRBB+YzGSxfvX1F5l3nx8k6
	 GeTwLWhop6LAPKQ0qZBLGV7Tic7KLmqjQVgKNAoc8/zttp0piiqGW0HB7XcOJuMf19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
	b=XYbkV/nNZWvER1HCtI0kX6z+SjukRGG2RcK7/4ttu9h2gWnjmuAd4dTxLZo+d2Vxz3H6
	 n5LSkfa89axMs8k98y0j26+3rYkNLJs3WWf9ViYU/qopTzvPAHSv499YWDgxJxiQIrtTP
	 O5B0+QR5SQNSDxHzCiDy4z2i3tI5ktrPUe5n8YedOupeqBNZvOmNhS4NSJz35uw0c+OJh
	 up1Xjw2m/AvoNyR2UX9JIGMxQJhWZ3sSVYnMo4jbxGrDmn+s6OTbyTa6AatabHPuW6LKV
	 qrDLbj3uEaivThlr6YY9D+YPhLye4zFlYYKSpr7ewTi/NJZ7MLmvIFlCAvRZ3af2GLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCqZ0wmL;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69808606A69F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69808606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCqZ0wmL
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-514725ae55dso120563fac.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720113; x=1798324913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
        b=HCqZ0wmL0Ok11X/SFVyAj2fUXZ/viekmA6tF39/PLXRf1Uf2wXRzAvAppJEUo5Gkb3
         fUTXE+tlrv7Om1MUWLw/Hzz0uTkp1DUzmWoMaJejJV/LJzAResItE/s7zuW01QhnyrY+
         ruFAumSbBbyPOd8LjDl3Ec7/zlT1jdt0UQJn/Nnw3TDPaGmkWYZJy/kunBZvgQd+OIAr
         Mtqpfakb0c2gPgSRhm1zZTlb8uxGibn73yuwToN+3l4o7WOQGuGzTq/Kt5ooSAQ59eCh
         hNfQuI5N0cs9WUgEKG5dIWmuI4CdgCCUjp0hhIDaukYjeVU0/KvV4Sbl9UoBr5ddl1pr
         I7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720113; x=1798324913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
        b=oifrAGrwJewLtJzhtd6uyAw7SS+Krs9ZbQtsEPlBPXSeieagGx+MtoI0JbWuswCGeL
         HY5G0YLqU/K2fbZQZugMYm2/39t3x4xpcBsJZOOPUzVzM44IAiMuqPN5brxr+MEuW/N5
         DmwuBqbPvcwCB4E/bWgPEcisHq22mh/2UY1q3Ud7cEX/AuAwIDXnN4gUgqqzOUxjthx1
         u36wtroUN2uoVaONREhKjbce6MJkIxFUVn/8bDS2yFUGX2i6tV0ApTT0xFHaN5RgDrId
         yXbH1rxuUADgJR0jC2BYjGHSuGr1s1FmXF+oZmvx2jI5GyGzh9qo2mV8bYVSjO52bbob
         3WBg==
X-Gm-Message-State: AB4q+uHScipbbWCw0faVl0BoZzAvsIHfDHj7bvGIuUDArTPz4SEvo1RM
	BPaGIdsTmReGEcyu+uzMdGtSmj0NGeAUn0oVwL0xI9ERG2t+Lvz7KQ2P
X-Gm-Gg: AZFdTZdacw/bumQPLO4vX/y2SuKs0ghVGNlETLSyb5ASYd7EVGHpmwL5TafhtT1xMiT
	xxWMVAAeorUhriuFpCsYlebm90Zcco6B4gClb1UOPbF2poL59m3u1sU9i9E/9q4rg1sjR8Vgwgg
	BSQxe+44BLMxFzFMkdnfhHV1U4hxYuxcnhjgbW6Asvin7niA1Ju4G1flVGdebflON1TKwm6+3TJ
	lbv7bUp+n+8lTyIkvwu7w7lvq1epN05paBS9z4/SUGL/La9C4yFI5orMs5RRbXBAPq/qY9tUoYH
	hNHG9Q5nZYLdssC7qQ0RitRABb8X+V9ZKnkswyQK91BMNE8KVg8VE0jQg3/zS84OIxGpHsKL8LN
	DvNR06YNAJ+JqE08WBjsw2pRMg+qXnHmHNUuGjt097yUMSWwZPuH3J2yuLgCVK4EP4j+T8oaWHZ
	Et6OxszHkUMIeLX8pNxYPlHTo7snykBS9aVN6AdZqQkxBl8eV/Y9z93hDBZF5MIyY9KINPoMeFI
	NPmmioazblfxwCy5MdgMMd6f5Tq6XFNVnqwH7VgmrXMdh19g/MRG45nXdoQpKPQLoGXWK++7yi8
	zlzZq9rMiatSh0lPhrM8CR1X96YDytdlToW32HVE56jy6Omggpnj+jAsHeFuJojmHTC8E+4g2wo
	MXXr13eV21dqKSiUXMHOKhXQdB/RMKRjIB0mQrou3lo+a60bj8I6sA06p+l0t1iX0/JzklCeRe6
	hu2H55pMRmSEnROUuuynXWWLh+mzYC3Ou9hcnppnMqKq7k7LXXIr5BLcYBwAZE82lDLeqxhXhsU
	cq6
X-Received: by 2002:a05:6870:b3e4:b0:467:e082:b93c with SMTP id 586e51a60fabf-5110f91989cmr2698473fac.2.1797720113429;
        Sat, 19 Dec 2026 14:41:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:37 -0700
Subject: [PATCH v5 06/25] clocksource/drivers/cadence-ttc: Pair prescaler
 writes with their clock change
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-6-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

A veto before the TTC has saved its prescaler can make ABORT overwrite
the live control register with an earlier value. A rejected nested
request can also overwrite the value needed by an outstanding change.

Validate the rate ratio and prescaler using local state. Reject zero
rates before calculating the ratio. Save the original control register
and input rate once this notifier has reserved the change. Restore the
register on ABORT only if that PRE wrote the prescaler.

If another notifier compensates for a faster parent, the resulting
input rate can differ from the proposal. On a matching POST, use the
original rate and prescaler to scale to the actual input rate. Restore
the saved register directly if the input stayed at its old rate.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 135 ++++++++++++++------------------
 1 file changed, 60 insertions(+), 75 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..0e154ca1f998 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -82,8 +82,10 @@ struct ttc_timer {
 		container_of(x, struct ttc_timer, clk_rate_change_nb)
 
 struct ttc_timer_clocksource {
+	struct clk_notifier_guard clk_guard;
+	unsigned long		old_rate;
+	unsigned long		prescaler_rate;
 	u32			scale_clk_ctrl_reg_old;
-	u32			scale_clk_ctrl_reg_new;
 	struct ttc_timer	ttc;
 	struct clocksource	cs;
 };
@@ -234,6 +236,34 @@ static int ttc_resume(struct clock_event_device *evt)
 	return 0;
 }
 
+static int ttc_calc_clk_ctrl(unsigned long old_rate, unsigned long new_rate,
+			     u32 ctrl, u32 *new_ctrl)
+{
+	unsigned long low = min(old_rate, new_rate);
+	unsigned long high = max(old_rate, new_rate);
+	unsigned long factor;
+	u32 psv;
+
+	if (!low)
+		return -EINVAL;
+
+	factor = DIV_ROUND_CLOSEST(high, low);
+	if (!is_power_of_2(factor) || abs_diff(high, factor * low) > MAX_F_ERR)
+		return -EINVAL;
+
+	psv = (ctrl & TTC_CLK_CNTRL_PSV_MASK) >> TTC_CLK_CNTRL_PSV_SHIFT;
+	if (new_rate < old_rate)
+		psv -= ilog2(factor);
+	else
+		psv += ilog2(factor);
+
+	if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
+		return -EINVAL;
+
+	*new_ctrl = (ctrl & ~TTC_CLK_CNTRL_PSV_MASK) | (psv << TTC_CLK_CNTRL_PSV_SHIFT);
+	return 0;
+}
+
 static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 		unsigned long event, void *data)
 {
@@ -241,88 +271,43 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	struct ttc_timer *ttc = to_ttc_timer(nb);
 	struct ttc_timer_clocksource *ttccs = container_of(ttc,
 			struct ttc_timer_clocksource, ttc);
+	unsigned long rate;
+	u32 ctrl, new_ctrl;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-	{
-		u32 psv;
-		unsigned long factor, rate_low, rate_high;
-
-		if (ndata->new_rate > ndata->old_rate) {
-			factor = DIV_ROUND_CLOSEST(ndata->new_rate,
-					ndata->old_rate);
-			rate_low = ndata->old_rate;
-			rate_high = ndata->new_rate;
-		} else {
-			factor = DIV_ROUND_CLOSEST(ndata->old_rate,
-					ndata->new_rate);
-			rate_low = ndata->new_rate;
-			rate_high = ndata->old_rate;
-		}
-
-		if (!is_power_of_2(factor))
-				return NOTIFY_BAD;
-
-		if (abs(rate_high - (factor * rate_low)) > MAX_F_ERR)
-			return NOTIFY_BAD;
-
-		factor = __ilog2_u32(factor);
-
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		ttccs->scale_clk_ctrl_reg_old =
-			readl_relaxed(ttccs->ttc.base_addr +
-			TTC_CLK_CNTRL_OFFSET);
-
-		psv = (ttccs->scale_clk_ctrl_reg_old &
-				TTC_CLK_CNTRL_PSV_MASK) >>
-				TTC_CLK_CNTRL_PSV_SHIFT;
-		if (ndata->new_rate < ndata->old_rate)
-			psv -= factor;
-		else
-			psv += factor;
-
-		/* prescaler within legal range? */
-		if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
+		ctrl = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		if (ttc_calc_clk_ctrl(ndata->old_rate, ndata->new_rate, ctrl, &new_ctrl) ||
+		    !clk_notifier_prepare(&ttccs->clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		ttccs->scale_clk_ctrl_reg_new = ttccs->scale_clk_ctrl_reg_old &
-			~TTC_CLK_CNTRL_PSV_MASK;
-		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
-
-
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
+		ttccs->old_rate = ndata->old_rate;
+		ttccs->scale_clk_ctrl_reg_old = ctrl;
+		ttccs->prescaler_rate = max(ndata->old_rate, ndata->new_rate);
+		/* Increase the divisor before the clock speeds up. */
+		if (ttccs->prescaler_rate != ttccs->old_rate)
+			writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
 		break;
 
+	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata))
+			return NOTIFY_DONE;
 
-		/* restore original register value */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_old,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		fallthrough;
-	default:
-		return NOTIFY_DONE;
+		rate = event == POST_RATE_CHANGE ? ndata->new_rate : ttccs->old_rate;
+		if (rate == ttccs->prescaler_rate)
+			break;
+
+		/* Scale from the original prescaler, not the one installed by PRE. */
+		ctrl = ttccs->scale_clk_ctrl_reg_old;
+		if (rate == ttccs->old_rate) {
+			new_ctrl = ctrl;
+		} else if (ttc_calc_clk_ctrl(ttccs->old_rate, rate, ctrl, &new_ctrl)) {
+			pr_warn_ratelimited("TTC: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
+		writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		break;
 	}
 
 	return NOTIFY_DONE;
@@ -339,6 +324,7 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 		return -ENOMEM;
 
 	ttccs->ttc.clk = clk;
+	ttccs->ttc.base_addr = base;
 
 	err = clk_prepare_enable(ttccs->ttc.clk);
 	if (err) {
@@ -357,7 +343,6 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 	if (err)
 		pr_warn("Unable to register clock notifier.\n");
 
-	ttccs->ttc.base_addr = base;
 	ttccs->cs.name = "ttc_clocksource";
 	ttccs->cs.rating = 200;
 	ttccs->cs.read = __ttc_clocksource_read;

-- 
2.53.0

