Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506103;
	b=d/CZJR9P89yshQC+PaASft72lerPndJNNOSDzI53JKy0BL6xZNaWwJxUki1qTNr25jaE
	 kmmlVdf6cmPlLlOiEDkLhsyW2eI97aq/AEA5eTg3eSasO5T8cZ+4jcfJtAF11qEXzwgmq
	 Jn8klU5oeHG2ZkCYaO7AhUd4JhLTHS+OJdsE7AfMcTTZClPq3W2duSs6lxbB+7vquptb6
	 F8BY2lns8Kd5lNI1IhFw6DfJzw92wKPOw8v1OeEFoD/j6MfqujY9GQAdXOFQB0TLjkNi1
	 npIYurTfmgnLd1uJeOIVH/TLO0T4CDWXOsjuIh+uFR6ENLikf2eWADgWqj1aSgJxg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
	b=1fw2Nkj9/UBdZ5MV0XDrZQuxUK68RAzQBjX4JtGFa2loNp3F9CmH/6qkJWWcsbTSimpW
	 JtATDmSBNBt3w1H3AdPoFJ/Z3qGFNT7ewxkHttkrYPhQcy8zN5aNEiMx6TRFUfJuL1R8s
	 QaxRAYkY7tJB/OcxuHWZG3I1T2EI5z3ZvfxpbWfxXnZNxFmxnCV8k57RuekQWXELDRiHB
	 Ef73YoBH4aMVcA00dIUTLgT36Zvxv13VW5NWcsSA9kMv+aKn7bbMyGqX/K/G/BFZGnOnh
	 n+fvF0JTR75Yl8IvZKmyTaWloYj6ztPwszUGtklXLoEqVBcRvnBxgBXX0EDLjUC6CHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b85685NP;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1F4606A6A8
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1F4606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b85685NP
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-7321702c4f9so3211014eaf.1
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506102; x=1799110902; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
        b=b85685NPglORPoy5gPtsB/ekScJ+LgcUEPZMe+ysc5gYXnjdSw5I2HUguJbGjvfGF6
         +1ruGjjF1fwHCGdeXNj3yRff9gkUmuChcrO2EjHKiFcCxTycMr3rksf8ayaazn8TzIF/
         6NGjcNxqbyTzlGqGyr27zzpKeEn8grBOKcVHUarBssmPIPNrepeBbqUPLWl59MIOUvps
         FBlvFqlu8eLBgBcSqHGbBVeFRmuolgI7QAY95GWXOhKv8OVYoEU+d+vWv54PJ3pRwuJz
         xMhHCv16WXT/BhBWHmlPi7o3IJUznrqw77vfXRB0quj65187umxusaF+nJYN67v/AEIL
         wqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506102; x=1799110902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
        b=fAajlBj9gDSGrART4jiHKdFz4aNBhCNn/dXRzpdZWhYKyxIV3cH/PQHAGjW/23vnEV
         EdTUZqpivz1hk/eoHSU/tnFnK7h/VaLVv41vp/vTleOg4+AVUr4g3CjZlQxFbMo0hhft
         thJtwF8qpwDOvPnKFDWitj9VwetBOGfCeAaakkj/Go092q8UVV5mSSKz8c1NHO8XVwSX
         +cz/lNFlPUGfA3iou1qxWU5pDg3aATYKdcTGaAmBN2wOvaiy+DslA7vWyZmGvoDF9XyD
         n2AGA8sVPLVLRhVv8oPQIcGD7Kjp0CEihfpdy76Ml/EpwRoNv40fZpw8Mou4CSpvykd0
         KIAw==
X-Gm-Message-State: AB4q+uGNYzOqpJBbp1Cqg2Zr92hPBwwv+FWRqdJRH8aEH+UoZ/Is/++I
	eSYfHi8pljTh64ImROjZZ1I39LAjg4DJXTCrjEmqC3UygvP1XKyCTT01
X-Gm-Gg: AZFdTZeHQToWPwlbM9pt/Eipc3oFZzexiYFqXdGeJbKkx02hlJGgDKiyMermO2LzqtN
	b3/Hbi+JHJpnqzAM4YD+aw6cdmWdYzpOrs4SGCzuWBpHM7hF3ZPgjG0G5AHCHIo9xXLEKkdxbV4
	eD+RTlpaK9SVFYQ3zRtBZWtYDoPUnY1nN8DdxPb4DLdpHKcBKhocUiemsU9yLA+tWMgKEVpjK0Z
	PAfN5LqnhDR7IylXpj4VEQ3d4YUa+LXae/JzGZcU55B/UaEZM/vLIQnCd9nSrUhuNVtuyzyxEya
	rbf9llKQj7OdlqMsS5WwUunl4oFaXeLRbi5KKgo9Y4qEU4KBFInTsQmyy8Bknk5sgoGB+jApKkL
	dSvSxRVgK0VQekUDVRvchJTm8lexWzLpk9f6Dc+Qzsget8PdMayRxEEfa8Ku3UcKu04I5K6OfMM
	o3tZWJ+Rs4RFob3s5+a+Yo2yrUp7FUG3BotE87YsJu6CGRnETosIOoYwgs34IDmO6r/5DYqfikD
	DYT+WulcF+kcTSmq3luLk6pHOIxMelgmZZb7O03bI+5dGSFJD6lBdAcrub6s+D5XISP/8MLUQLA
	gBJSuPTFlN+ynLkJxXILZGG77wXPPnCLNUv/WMcCPzfrKvz82wJ/6zqd0YcWdShQnaLmwuZL6tz
	W5C1zb0gPWLX/lRqkUJbV4krEkIck5IKfo5fKibvF0QvmvJ8W7/hkwvrSHiw+HiV89ePH9e7TCG
	4es0CdhtjjGZZPNIaUHOVkuXJ3mIwG+D8axBjZwrXPKCCS7u68HeGmxSLPpPQHMx4xhdxiEASea
	T7C
X-Received: by 2002:a05:6820:2221:b0:71b:7deb:6545 with SMTP id 006d021491bc7-73ac319571amr12729701eaf.15.1798506102196;
        Mon, 28 Dec 2026 17:01:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:13 -0700
Subject: [PATCH v6 06/25] clocksource/drivers/cadence-ttc: Pair prescaler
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-6-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

