Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678452;
	b=dLnLm5zWOLV5K6qgpghz9SD9e3/R2wSZ5CNZPiIGO8ssig07oTIbp82two8qMrfmJkFC
	 qVxCPgaSfpRfHanqrkkEP/ji8tiGbtN1vXnRYFllXOiMV4h5BHzRemf9iskOcAwWXL6aB
	 J23mvAZfyqy+R8t6h0fk0PwSSRVQplgqJ/8GxvrsXPdB4BkteKYA7vDhLxGH6JIf1eLgL
	 NhGdueBeMSVIYdg/FZTKPDeYd5lF7F0yfJUMjtoFRtIoK0Wz11n/u9edxfxltq1ymUY62
	 ZiyIEgv5LJGK44mbvjLfC3Kai9uMXnr4pHQx+HREwtLrv8/yplaMXb7mZ4XgBB9ksGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
	b=VmsB2E8mJ10jwqhfg0b3if5IwQIuhl/hSL6BmOijsJ9gJDxO+/8YUC9lE8diX2S2G/oW
	 gYNjBaPc4HNR9eevUAvC4jxD1utscM39CGbMmoD1UDw9JmBaiZc9hh2XD1IWVspraL6uS
	 hpWI3vcM+ZlW+Trg47oALtIr3z1JpeijO1+Pzo3E5rRy62JZ7qKiSk1rAoPtKChqPmtg9
	 HJQKX5fMRqsnbrXhKNxXBdd+y5rwVXmMTImWPMetqy4VTBRh1JQZ/zaS92gPRkgLCNU8N
	 OZOClSfMHDScGV5Bq1idSNTnfaoC1OFp0LXFCx+OrL51nL+2A1DUoIPEiECCBJKeFwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiJqPiZJ;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C874E606A693
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C874E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiJqPiZJ
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-592db0bd7ddso1920703b6e.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678451; x=1799283251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
        b=FiJqPiZJQd2DGvmqkYV02sL0YI3s6r0TJp5ildXs1S+/HEJ8bsh9LYp8YBwAl00vKm
         +1YCMGUX1v1i2L9wq81ReIiaYhA9rjkbYfGDw8BVjEFuisPbde2jUv/gtftftZILRihg
         lbL7lpz8UpqIUyKFxsyXIly9vMs8PYIEgMWCfF/lXmVFHzK5X27XB7zo0Az3VvxwJkDE
         5jqsdFuqvVEfeKPealyQxvHBjtvaYg7Pugf8U/6zT7o0IbCHZV4EAC8amdfE3pOX11hC
         HW+u+azM9tif3HOa3fY6hogfg39SigMhdnDdFuCzwTnBbMHP2E9t+ci8kyNYzmuC+Jjz
         MVZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678451; x=1799283251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
        b=0xlYr3Kq1Pjxp3ZidRtJIexvUrWcFjwEPiKGc//udvOWwjsYCPlJ1L3Wp2lBnf2P5g
         DkCwTUxXw03W2vjL5FXFkoSzkqm7xV9eSK866MTKCs+Tc3yAf60PwbZDMR0/tfuxY6SH
         iUVGEN9YDUmZ5HJQEeRjPi22cxPtYwPb7HX0ORo2ygSWL82RfUYl8ODZF+7wMlM0DiwV
         ateYg7lFqmL6NNaV2ccp1NZipQOvX7W7zSFEo9MI5V85VrNAtCYfIdYMoUZceVflRt43
         9U1sgK2x2xU/bU8ATsUcA2zrgnrXPT+4VuPNMoK9L1kIYCh2gm2nsLIKXCAYxeB8yFtF
         OnRA==
X-Gm-Message-State: AB4q+uHX1SCcQSbwTgyV+3UAH1iopGE3kWl7YuedsqDDRwCfx7IbaPss
	deGm4NB1A7D8yICgS3ixWvzAuyDn64ILHPoDz5UsjzVtxzacyI5D184F
X-Gm-Gg: AZFdTZegCXCjVGuaWHY6o/L5JLU3lZIHfhwuJLvyui81uvFPidZmk5j5SJPSk98H2UW
	d9+xvf3h1NrsOmlkNq8AoAHSr1ipiq3NHjRK39gXXN/+eWYijBghZpC9UDASmZNcCfQQjGos5Lv
	8SNuSR6tftBfiNBsyJM6IO93euKQGpTERCqRZc1WSADXUGyrOnIzH5MoB1Q3w0Am6jrcs/ejg+T
	AjzFEfc443MToklVHjvaVeaHEFbDDuVybkC2D/w4C1ui985164VTsptxBm2G1mA0RY/jO9O2Jfj
	oye2Z0iwQShYBrAlJYZ61Rm5hUVvot9lKJ6bQOZjY+7fjJKgB9fp1pgT/DNCwHBtpHx19J12rCn
	xfHhpX/AqkuGHVQSLOnv0Jo+GSxgFcHu7G68uk/2PX/ztMM5aT987picb5vJ19Jd5lNvs1srA9R
	shL+lIZlce/8lo3DsaZElqkH4ncKgw2s3hd8cgZDRKUgMUzd8kShxT2/s4a7I3h4hagYTqnLhYH
	lrImk9J31NdddqoGjvEEEP7ch73YPH3zwpV5t+yvsXt6Ed98tru1emkA1EMFLN6R4HHxDw1lRZ+
	7us2mjyondGO2B4blWDnIRDRwLqpqZBE1M8AlTu/4Pl3G17ZaffJmG+FzJUy6PMUr7sMqWDpSSb
	PXzeyB9rcq3WTZY87Q5h6tFAbnZp+5OTYQucCBoC5/qlEFx84DkmyTp6f0kcgmtq6vEzPdjSZrm
	qgarFdqA3xHbzoSTtAtaxvKe4tOPL5TJaHApy28b8ixM3Jjinzl9FJpXd8b8o7J8lyeZeHmZslp
	nl+
X-Received: by 2002:a05:6808:2389:b0:586:9258:74e5 with SMTP id 5614622812f47-5899d8b531amr22801724b6e.56.1798678450835;
        Wed, 30 Dec 2026 16:54:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:33 -0700
Subject: [PATCH v7 06/25] clocksource/drivers/cadence-ttc: Pair prescaler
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-6-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

For a standalone POST after hardware reparenting, scale the live
prescaler using the old and new rates reported by that notification.
Ignore a nested POST while an enclosing preparation is outstanding.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: linux-arm-kernel@lists.infradead.org
---
 drivers/clocksource/timer-cadence-ttc.c | 144 ++++++++++++++++----------------
 1 file changed, 70 insertions(+), 74 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..d8873b598ac4 100644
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
@@ -241,88 +271,54 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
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
+		ttccs->old_rate = ndata->old_rate;
+		ttccs->scale_clk_ctrl_reg_old = ctrl;
+		ttccs->prescaler_rate = max(ndata->old_rate, ndata->new_rate);
+		/* Increase the divisor before the clock speeds up. */
+		if (ttccs->prescaler_rate != ttccs->old_rate)
+			writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
 		break;
-	}
+
 	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
+		if (clk_notifier_complete(&ttccs->clk_guard, ndata)) {
+			if (ndata->new_rate == ttccs->prescaler_rate)
+				break;
 
-		/* scale down: adjust divider now - after frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		break;
+			/* Scale from the original prescaler, not PRE's temporary one. */
+			rate = ttccs->old_rate;
+			ctrl = ttccs->scale_clk_ctrl_reg_old;
+		} else {
+			if (clk_notifier_is_prepared(&ttccs->clk_guard, ndata))
+				return NOTIFY_DONE;
+			/* Hardware reparenting can also send POST without PRE. */
+			rate = ndata->old_rate;
+			ctrl = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		}
 
+		if (ndata->new_rate == rate) {
+			new_ctrl = ctrl;
+		} else if (ttc_calc_clk_ctrl(rate, ndata->new_rate, ctrl, &new_ctrl)) {
+			pr_warn_ratelimited("TTC: cannot compensate for %lu Hz\n", ndata->new_rate);
+			break;
+		}
+		writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		break;
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* restore original register value */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_old,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		fallthrough;
-	default:
-		return NOTIFY_DONE;
+		if (clk_notifier_complete(&ttccs->clk_guard, ndata) &&
+		    ttccs->prescaler_rate != ttccs->old_rate)
+			writel_relaxed(ttccs->scale_clk_ctrl_reg_old,
+				       ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		break;
 	}
 
 	return NOTIFY_DONE;
@@ -339,6 +335,7 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 		return -ENOMEM;
 
 	ttccs->ttc.clk = clk;
+	ttccs->ttc.base_addr = base;
 
 	err = clk_prepare_enable(ttccs->ttc.clk);
 	if (err) {
@@ -357,7 +354,6 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 	if (err)
 		pr_warn("Unable to register clock notifier.\n");
 
-	ttccs->ttc.base_addr = base;
 	ttccs->cs.name = "ttc_clocksource";
 	ttccs->cs.rating = 200;
 	ttccs->cs.read = __ttc_clocksource_read;

-- 
2.53.0

