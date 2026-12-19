Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720113;
	b=ASmsKu5YbEoSfdfnAd2T/uDccJhD+jUTFETo+VUa/ceix3jn8oVxhVy0ACXFvueV6kDn
	 pwztFCjJrKyK6qza88jKP6gijhIeB+VEcq1vTJR9aaHGFxbzdV+rG9IUkk51kAP3rdWbp
	 tsaMKzMIikSyxYBED6qhZvyJrn25eFGdc1fMaR3BXjgjSwejA2uah4PSG3Ev1T5dwNHQr
	 YBicBpWD/JlHeGD/mrrgIDuTR/42Xv7YVAvG/wz1NbOOxWDcwbbl/J1SIMf6/uiwgk9i1
	 rziAcym9wXuB50SSpyDnpXumqRwOEOPTnsJZ7IfqIsruNeqHPjhKYBMJwa6nVxuxKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4KwltrpDSc2lz2SaAQUgBFGn+E/a15BxXf2Fd77n9U0=;
	b=3oOK6Yo0D8mkDN4fozbv1IpFqCZNIxvM8JyKZbC/SSaCeTODNEmKKMFVM/RecfKYmXgL
	 ZTfrgIlwQOjjV1OYQbDA9f2P4uj/uwGy9ZNZZBcGJJgMxPibavoPoxZDf5nn/lFlBk78y
	 gxZTtSTbf3DzloR/DYmBUErSmqqgq/hPvB2qyFm+4vvuPSlm3ISIRFJhPkSvE4VfJi5CC
	 PQihL6FFlh4XiyGTUy/+P8sJilAAkJF8SyQhopPZ8X6LqWC+QbIYqaZtq1uqMxtcg9ybV
	 Mox75PuK648PlpFtCLVC7GLFcQPFt2eT0JhoQRtdmDV/XTYNkLiPbS8BwnaWdYVXI9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O2WYDH/2";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DEE606A697
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DEE606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2WYDH/2
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-702fd86d674so2809641eaf.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720112; x=1798324912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KwltrpDSc2lz2SaAQUgBFGn+E/a15BxXf2Fd77n9U0=;
        b=O2WYDH/2F4SZo6qda3GwKXUn2CUVkJ+zZcGAwPW7Z5CUP7AQm8sMXG4Q/OWw+BcH89
         fH2k0Yn/z1bu39XCMVB0Ch77UtKYemd9uyV+vPlW12xdhGdr+OL5+LEjz+XAEpAQRof0
         35t4DqQtx6enAjwJ90SSyYiZDoxGe5D9zP/W68vhYPA2Ne70ji8B9Y4y6r3mA7vvVXl2
         j87y0in1DBx8+TwjO1LZTEh2j6NXHM/3FAA284n8Zfp9n5t7I+f3SaUbeis2lG6WNcCE
         Rp57XLxmUpq7oUbuSPNHYfIQKHHrP+FHtOfnW7pezWZCq4jI03+ERLZEWLLfzmuJIL7K
         Kidg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720112; x=1798324912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KwltrpDSc2lz2SaAQUgBFGn+E/a15BxXf2Fd77n9U0=;
        b=tyBK6m2H9B2Dm4qirsgiHfd/fXLOuKxZEgHhic2yFntQJBNGwIEr4/g40JUDkSNjHr
         ajeq4g6P5zcJHl9yvWH/MIdjYXdWVAJ0A325OKZEG9qExM0stnZV70fgHLqBvqNf790g
         GXbAO6zAPsltAkIwIXTLztWf3EP9nrzbw9PbHEy+VAg1MXDgIXyQ2sBUqfge7caKJUVr
         xR45HIE3ipOsH40YQEdlbmTbIPWaMRGfbt25oJnjg2ls++YB5PJ4HzyPKn1t3ayb2dwz
         rlQRQQ6w0PdKSQ/uZW44XFt6BTdFncM16VZE6ZS7HlMAcOhZihUGaz/vLs52cnuXJL6Y
         9dHA==
X-Gm-Message-State: AB4q+uHBG1mbGoOX56XQiz4JmJhANl2wUKn/J9Ts9+twotE92wtWjcxM
	iE+u7SKXQPdCzAXim67DleqaMFL620HO0bAJQEhgVZSWVhowe2HZvBG8
X-Gm-Gg: AZFdTZcsujYHSi42JPLGNkAcheomvJt2PVB465KhKlCSDjCpMve52l2OO7WrxL6u2pU
	Lg0lYC84SiNy7vdA1BhY7blKJudnd4v1WE9qyQq44y000nDBRlJPmtAFsspmbSC4msKUDrDnoA1
	/w7hWyxWeS951jVwKMdK695SzYeIOO+3rIs+CcgpHlhDh/yNt5cD6i59C1KXRCYnkUBJsQaNLNV
	BLm8JvNMhEjai7G1VRM8Bn4JAso3ctmVhZGLNQvZ98eI2RqgQ+Lwbz1tC3KpDM5fuWS6E4EATcF
	5U7HxTk8cvDVLqoURvlDg2LZSoGFMBIYp6r1i0QZwflLG7hhZNn9Q8gowRqC5+JGk5U9FrvpR1A
	CJ8Aiw9/pxDqhayTok1T3UGRgtvDVtyY2IGVXxkpD2bt94YGW5Y9lYBYr3UNEY3whHdanEbFS+R
	pY56vZQF/8UkaSekVCprNyLmTb9PnjdVclpVvtTr0mt7kfiD5SJFj++3mXnib+SfpbeWy8E2ZfC
	cAQ7/ZJp1Vmg80xzFZ5lF597nz6M2pR8jV3OVwdBP2SadQOn8w66tKvuCsi3D2DZI1zpYK9qyTB
	1WoLmrNZ/GtRJtdEu1PP9K5rj3GLbNRYKo4GlqARsexvd7h7qOZhgTL47uhXvKjTky6vtFSQDoR
	ql/5WpSqse23QPpYxzuGAZtp37a09aFB6W/WqYAb6HlV4CdG3cSd6BEVeCQYN/WEoE/CPmDroag
	9G66LbQwuRBCyAJAS+94viKdJ89Lf3qPonIBRywCYsY/UIb9EpIOUXYgtp+yTsExB7Rb52YtOO6
	9+A
X-Received: by 2002:a05:6820:6ad0:b0:71a:fdba:b5c with SMTP id 006d021491bc7-72ec8953c97mr1749878eaf.53.1797720112310;
        Sat, 19 Dec 2026 14:41:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:36 -0700
Subject: [PATCH v5 05/25] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-5-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

When a proposed rate is rejected before the timer saves its divider,
ABORT can write a value left over from an earlier change. That changes
the frequency of the running clocksource although the clock stayed at
its old rate.

Reserve the notifier state after validating the divider. Write it
before a rate increase. On ABORT, undo the write only if this notifier
made it for the same change.

Another notifier can adjust an upstream divider in PRE, leaving the
timer input unchanged despite a faster parent. Remember the rate the
prescaler covers. If POST reports a different rate, restore the saved
prescaler for the original rate or calculate one for the actual rate.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 88 ++++++++++++++++++----------------
 1 file changed, 47 insertions(+), 41 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..0b36c43fbdda 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -50,7 +50,9 @@
  */
 static void __iomem *gt_base;
 static struct notifier_block gt_clk_rate_change_nb;
-static u32 gt_psv_new, gt_psv_bck;
+static struct clk_notifier_guard gt_clk_guard;
+static unsigned long gt_old_rate, gt_prescaler_rate;
+static u32 gt_psv_bck;
 static unsigned long gt_target_rate;
 static int gt_ppi;
 static struct clock_event_device __percpu *gt_evt;
@@ -278,60 +280,64 @@ static int __init gt_clocksource_init(unsigned int psv)
 	return clocksource_register_hz(&gt_clocksource, gt_target_rate);
 }
 
+static int gt_calc_presc(unsigned long rate)
+{
+	unsigned long div;
+
+	if (!gt_target_rate)
+		return -EINVAL;
+
+	div = DIV_ROUND_CLOSEST(rate, gt_target_rate);
+	if (!div || div - 1 > FIELD_MAX(GT_CONTROL_PRESCALER_MASK) ||
+	    abs_diff(gt_target_rate, rate / div) > MAX_F_ERR)
+		return -EINVAL;
+
+	return div - 1;
+}
+
 static int gt_clk_rate_change_cb(struct notifier_block *nb,
 				 unsigned long event, void *data)
 {
 	struct clk_notifier_data *ndata = data;
+	unsigned long rate;
+	int psv;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-	{
-		unsigned long psv;
-
-		psv = DIV_ROUND_CLOSEST(ndata->new_rate, gt_target_rate);
-		if (!psv ||
-		    abs(gt_target_rate - (ndata->new_rate / psv)) > MAX_F_ERR)
-			return NOTIFY_BAD;
-
-		psv--;
-
-		/* prescaler within legal range? */
-		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
+		psv = gt_calc_presc(ndata->new_rate);
+		if (psv < 0 || !clk_notifier_prepare(&gt_clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		gt_psv_bck = gt_read_presc();
-		gt_psv_new = psv;
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
-		gt_write_presc(psv);
-		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		gt_write_presc(gt_psv_new);
+		/* Increase the divisor before the clock speeds up. */
+		gt_old_rate = ndata->old_rate;
+		gt_prescaler_rate = max(gt_old_rate, ndata->new_rate);
+		if (gt_prescaler_rate != gt_old_rate) {
+			gt_psv_bck = gt_read_presc();
+			gt_write_presc(psv);
+		}
 		break;
 
+	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
+		if (!clk_notifier_complete(&gt_clk_guard, ndata))
+			return NOTIFY_DONE;
 
-		/* restore original register value */
-		gt_write_presc(gt_psv_bck);
+		/* POST reports the actual rate, which can differ from PRE. */
+		rate = event == POST_RATE_CHANGE ? ndata->new_rate : gt_old_rate;
+		if (rate == gt_prescaler_rate)
+			break;
+		if (rate == gt_old_rate) {
+			gt_write_presc(gt_psv_bck);
+			break;
+		}
+
+		psv = gt_calc_presc(rate);
+		if (psv < 0) {
+			pr_warn_ratelimited("global-timer: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
+		gt_write_presc(psv);
 		break;
-	default:
-		return NOTIFY_DONE;
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0

