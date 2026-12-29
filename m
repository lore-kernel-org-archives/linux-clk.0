Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506102;
	b=RojzCDbmdykHFn2P/MjkhY8qP3OHyjlm1Rl38z9iWU2ozuMlv+VQZrE2YXyweQRrqubS
	 XxBUkEc5AYTsT6rSjrmYnmfHB19TWDo0QlCIlnQULHnASJFh+n6VRrnCmST7wTcnRe4Pf
	 WLLoaCGb3tavqSCRGBXlR8DH/F+ycDQyzCMvb+hKogRTk2Ql4/fgvSrmsDWUU4VZXM4Yl
	 7WFsKBuzsosJvw/to3ORugUGyU9o1fNaUbTFOgj+pehvR2jBXFD6gZnhYATowFOPsx6Tk
	 C2SruwzNNYJ1Dc+3xO9b9tMfjlyr9NSLCG2voOt9dl4Hd2nEfbnViC9p7xHfagMzhPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
	b=MuXJsUCuNUDIWrzZSff+6IHN7UHrFlbhB6yfnteo7JUfYJphZvDgPfTdVqFI3lrvRUL0
	 Auy9+NHjoVr8w3JIxmfDiCumuRyWoF3akkTw9mAlWQLS5VZWwBNxb75JpUBnhTY0oWjkI
	 E3MFNPtEgQqC/to4/5QxFf5O0v/IHuzPW9U9FBVOVoZs4+kbW8cmAENG2DOcUzsCxegmY
	 K70j4VQJeV4RUx8rgZpSBtGsWXXEV2iqbb7EAiWsoap5aDcQVRovRDzE1X2L+1I31j1s0
	 zfdWUTlHs26g1N2Uuil7qQjHlBES5h369erhUzrzz6/RMZbIjE69LDgKLN82dtpwnIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDuZITKQ;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6F2606A6B4
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6F2606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDuZITKQ
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6df5e315bd1so6961586eaf.2
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506101; x=1799110901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=rDuZITKQLy+MEAZLqbZGX4sA96emt/s/HQ9YtQYHNDBA1ieloEefyZ8QtSBOQQtlQ7
         18lQL3ZFgcqItKoo5BNDuacEkYLctrlitO6+P1T6V94z5DJysZfkAA3B3LZj7FjX0AOX
         LVSPcMeIKnwAo9SLQW9HnVWqIhz2kBQtoW0Oe3O+6H/w2q5cIQi1T9MfAHPQACoZVTju
         62ixkwhC2E0UwjhWybdxuykTHoZAG/zhoizSRMCVF58MDxN/kCHkiVCgN3WURjYTeOG9
         /F34hsAIHfbR3UHL/427aBum2V72g/t8QmcMNbsw2AW5cagWoSAPoquqieD5fq6W8HxM
         nHnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506101; x=1799110901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=d9KEFxwD1HJNU2AJDzz4/sMzqF7E9PO6/jQTXdpO+KuPoVfctPOmgDgR2tE/J97fXz
         CPyPNKQOclj3gRLKpSGHUuQ0J9y5NMA1/1oK1DoU5r3nW9Tq0qdh6mrM6Sb2rb7ryZ46
         Gw07bh126TBebz4eom6whq/k1KeJUZM/SMGPitQV4EX148Is/6YU4Z56jN0sqKPSVKu4
         7IgXrzvvIlYfbc/xfk14Myc+Qox5TDzF6ROJTlUicnaKAyddmkVSGplhEpiav3Zl0mlM
         gfZuJswmFCflrQqn7nyZS1wQl6ubYzOrxivikqhhjU79hKpMiP229yAlAQPF6wmdjfV+
         yapg==
X-Gm-Message-State: AB4q+uE/s4UdjW9spt/UY95pNUTqTNvFnxj+CumuKtaetC5vf9fNJuQi
	OrktVmzBlUH0tqZBYYsS8ykeMLCb8ARIgWPXqg8G6ABPysGWRzULPdSX
X-Gm-Gg: AZFdTZcQ89eRpKKYDyms1xE08q89bSC8ouKa8ssU7/hthRGduR7OYBadB8OyukByDVs
	784nNjv49UG19tvKoHlP0JRM9RfaQnbTIy9LAOedslBQE9BO7XStYnkrlFmqhISABf2ZFECUpF/
	+F4dyJHk4WTrJE2d41FnR1Igh6Ut9GWEDNWegsmCh1IeiyH2LTQrwJ2IwPi+Gw4n61QPrguOGYU
	qPmldQfZFsUtgsLpccWZkTxII2K62F8YjZ+gOhhWwnDvlPUqkUvQXDmFNiFQAHnCTj/gMldtmR8
	gQ1e1sI4eu5+/KOTFFrraA5bNGIxk7xeQFFFZh1rfmnsgNpmwR1Bz9bZ5QnqRM0IBRMqddO7QQl
	vJ3RqIe7//PNS3nes6ekgtw7XLw1LRW+/T3R26sBIIJZ1nrIk3n9Gw+ZNih/z0gmhzXZSNy++/X
	DW7eBe60DlF9c9wmG3jaWl+c0NgNwjgfUuMbSxVC2+88jKQv+uIayajTHqlQQv0mJl7fTacpeYT
	0XKC/R74zeWS7tLrPqwfQPEASjaL77P28vUdrxhm/mJ2C4t7FsmNt+vrU5KIi2W9On4LsayNwZO
	aSxRPrXHrsUosEbN8Ye53LHx4Vfk4ZTcvN7LiCE7lPxgtPxRH6wtTtxYY1pB39VfoxbpfOy7pPY
	Hr8owbh9b3LlVG2L8pFL5w5kGg7/3tXsuIm+sUH7G0mvWx4VMw8oufhKih06Zd82X4b0RYdjfd0
	lgYfGLj6wlidiJaVLOo8GMUnkog4sO9liKWif08zJezIArDkdZJ1fOevgFpypgka1ondS9sKA0Y
	31B
X-Received: by 2002:a05:6820:55da:10b0:725:fffe:8cee with SMTP id 006d021491bc7-73ac863dc7dmr12543721eaf.76.1798506101117;
        Mon, 28 Dec 2026 17:01:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:12 -0700
Subject: [PATCH v6 05/25] clocksource/drivers/arm_global_timer: Restore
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-5-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

