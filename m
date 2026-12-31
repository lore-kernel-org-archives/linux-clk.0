Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678451;
	b=Rq7vzeXVRh80tiRSS3oUtpN9u3vPdyaRFAvgAx3e3AFhPlWq0xxVtjNNGONNS47ncPjJ
	 7LdMDAMFSAASQ/k4X9uFLcxPlkqu3dLImjXQUh/0wegdSTkqKViSnM9VTo4BMG97bm/Qt
	 W2q3BBUm+pj2n3Kbq5g8q96804/NgUrF44ZBHZKBAhP+vOSVG7gp2csBrtO0mHZZbSXbB
	 7Tl9vd7iDiWHb5JrwVMFI90WYntyh34D6RJbnLQbJglJ7rLl2m+wJXhvw6+2SxlvFQui1
	 LxqgAKhVSDrHoi5j9zXKHr/v5d2jz5kqwI+bzNHK9Hquz2MrShFl3kzFeqLDeQl5Z0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
	b=ovkKTMfgaVx4YLAQqpB8XGIBWnHgzhH2rKsObltEbMnAyc5lGv/1gAsNNsxc2GQwc9Pu
	 aT7yvD4Qb0NQtZ/6rIMCw6EVjGP540FSykIvdjbjrl0L9uNeUB83bV6At/HDtaC3ARP8s
	 k+ehiOo/jSgtMYJMYasQKyB+b4leVSVnembmd3SI+JAEu5C0/bZTlpoZmluyWm4nOv5JZ
	 /22dTzDM9+XM19oTcE6D/wG409HpDYkxHWaOa5nTbgEeLgYf86m3Bu1VRVvUgBkE9k5lA
	 +iCz+DoBD0JW5j6bWSwgQeI47rTpwgEIePkCyU1jkhA84xih0UfyK/Fk6zF4GNIAE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBBWpBhJ;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2449606A683
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2449606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBBWpBhJ
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-58e8424db08so1493810b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678450; x=1799283250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=OBBWpBhJp4M6YAPlp0dpRjAsR8qfdLzj2c/zoDsLHgFoNyIePuOtN/+UAaWSJ0HPJz
         vnJHVZ34KPZzCyIpa4o48omc3I/eYLRBJqX974h0XZyl+tC0YrGPeVdyTOEYxg8HQ+Od
         PA6OJG8byhv3dFKi2TmU73TUVh7OyNr50LNibBmwCxBgfCD65wIyhATnkfssC4UI3T/g
         n5fNNVm+DK2EO54h97DoccklMGa8lwaMQEaf3Udnij4B666pcodne4jLBJYZOYyQ5AJQ
         ET9eDYGvC0PAjFO9RDsw2G1m5GRCaO73/+Ckq3ieZayFvd7saHlnbkpPtpP9ivaoT3/1
         a2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678450; x=1799283250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=HC8OQqAHBkngSSP+oaLjDxgAFKBLzzH5kd7v27ySw2ULYNYew4CNpmgEKc8vLkbnhQ
         bgSSPv3xpGhGuOKNSYxcNPaSQCCdp+16ujDzjhWJJUSCj/gUYltQaDgl8UnLcqHZE2JB
         62BV304uLj4WvD7BViiDJlO2kEapVYE/VIEJWCxws/cU7dx/Odco1UwfN11Jgz85aXYj
         gvHqQN9AME+nDukSE6f+IzxYdhnesSBFRlTbQRI2iXomn8t2VA/osVsy2WIqzB5FrXuD
         wS9/7wQPI6yEm8niSX9vbaKdBTt79K3O32CPQbmaetlfs6TNlnep/G3Ajag4eXcVtoC7
         idWA==
X-Gm-Message-State: AB4q+uGrjgar49z70eAPTXqwUm9cpmd9PW9IbZ0Ck7DTsz6cEwrQYXXE
	vHOlg6AqPtFM5mSZvLmgpiihTJr6I6w5cODE+GcdPMacsPrgnH1sRc3j
X-Gm-Gg: AZFdTZefThVuSuQYz97SMc+NZa3X4ycECi3p59C4gGQE9Pdxwm9vkP0deQREep1eagh
	SOFM14PqdliYBBcAKHbvLm0hVA6KNCIwYvixD3tzQXRIb5iH4n2grNb3KR7Fxc0RXuddUDmKPq0
	jfkrdSPaWSsNjqt8wzNl7mant8rrFyg3XGPTwdJy3MRDgot+YZ8jvp3i9CbP0sTdBeFvzIxEjet
	ZGpwCmnQtmlNwvCbwTuY1IRYw2kIBgpR6/HBOekpqNOELpKi54r7MMZ5yuwWSm2yPTCmKQD1uXR
	DOSXcabkyD5XbnYDlXI+pmo0vOUG+gK7xpRWx7HLvIAKVsXmgiFI4WEKTdyN5T+kcqnfF68w5Mp
	5riRuoABSuJi8op+hLZjnHTMIGkICoHfu40oblB+pepF4U7JbjMUmpXit8pH+i4oSoZCKCtpC4Y
	24hua60DPmRA930RTNcBRniTrF+OZzfCp4iGPHUpTVcCf3pmFG1cm7E7KOh1PLTI8GmEeSN6AKJ
	m9omaT8szJAJ+8l8BFh7mPV1X4u4CzBK8WS+iwLWu9TwjCCSkI7j1m04+EwweNuLntUOg1mjUtV
	Xr9pOSW97nuSl0nLz3RdFszpH07R2eY3PuV9Uq6i5/yExLFtM03wMCx+Nl8+fzvkOg4UaMjscQZ
	a84E7JwdjDjLm9t+QhGxvqdUP42eFjYOmjFpmkJK2qrhTdcoTkSx9c/hC2yoMiAowF8xPK1ZhTy
	kHt3U/aP51bRAcr9AYVBGUu8+3+VXIuDpch2GgzcJYjcwswuji6RvYEIucpsO9nSiBaHEbD4rCT
	OT2
X-Received: by 2002:a05:6808:23ca:b0:594:56d0:7b32 with SMTP id 5614622812f47-59456d08042mr9258311b6e.26.1798678449837;
        Wed, 30 Dec 2026 16:54:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:32 -0700
Subject: [PATCH v7 05/25] clocksource/drivers/arm_global_timer: Restore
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-5-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

Hardware reparenting can send POST without PRE. Calculate its prescaler
from the reported rate without using saved preparation state. Ignore
a nested POST while an enclosing change still owns the preparation.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
---
 drivers/clocksource/arm_global_timer.c | 93 +++++++++++++++++++---------------
 1 file changed, 53 insertions(+), 40 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..237660661116 100644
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
@@ -278,60 +280,71 @@ static int __init gt_clocksource_init(unsigned int psv)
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
+		psv = gt_calc_presc(ndata->new_rate);
+		if (psv < 0 || !clk_notifier_prepare(&gt_clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		psv--;
-
-		/* prescaler within legal range? */
-		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
-			return NOTIFY_BAD;
+		/* Increase the divisor before the clock speeds up. */
+		gt_old_rate = ndata->old_rate;
+		gt_prescaler_rate = max(gt_old_rate, ndata->new_rate);
+		if (gt_prescaler_rate != gt_old_rate) {
+			gt_psv_bck = gt_read_presc();
+			gt_write_presc(psv);
+		}
+		break;
 
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		gt_psv_bck = gt_read_presc();
-		gt_psv_new = psv;
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+	case POST_RATE_CHANGE:
+		if (clk_notifier_complete(&gt_clk_guard, ndata)) {
+			/* POST reports the actual rate, which can differ from PRE. */
+			if (ndata->new_rate == gt_prescaler_rate)
+				break;
+			if (ndata->new_rate == gt_old_rate) {
+				gt_write_presc(gt_psv_bck);
+				break;
+			}
+		} else if (clk_notifier_is_prepared(&gt_clk_guard, ndata)) {
+			/* A nested POST must not consume the enclosing preparation. */
 			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
+		}
+
+		/* Hardware reparenting can also send POST without PRE. */
+		rate = ndata->new_rate;
+		psv = gt_calc_presc(rate);
+		if (psv < 0) {
+			pr_warn_ratelimited("global-timer: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
 		gt_write_presc(psv);
 		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		gt_write_presc(gt_psv_new);
-		break;
-
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* restore original register value */
-		gt_write_presc(gt_psv_bck);
+		if (clk_notifier_complete(&gt_clk_guard, ndata) &&
+		    gt_prescaler_rate != gt_old_rate)
+			gt_write_presc(gt_psv_bck);
 		break;
-	default:
-		return NOTIFY_DONE;
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0

