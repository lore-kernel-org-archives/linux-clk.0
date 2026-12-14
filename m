Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214656;
	b=QA3yaG8aj75GIDs9osInMQglVpKI2avDWyFVA33uR8Dn/Z6alo1eypELHWLbw3DOq5sA
	 jhaBibIrwvXq+a4hPnjd8CfzJ7r/+OJKwIAYNovKUzkeTsHhU19ib94PtFyD4t6U9p8/6
	 F617hym9WwDRUt26syUMatMQs7l+kRwMiv6a1MpP2c4fqM6a/9ED3+kWjXTVys62Br+Ie
	 O/QLaDAEIgIX4trcBhPj2ffXK6Z0OiHvRQ7NY5VvBjcvZLIRu5EdhdbFSYd9oV7Bs9uld
	 Wyq26VUxl1oExrZQ9FhQQJe3nL4XJ8G3d4uHzhgVHypuN8A83HK5PeVgO5q369Obo8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
	b=VRKAR42lvV2/fLHY7tG5LNteJiLinBgTjoTdHg+nvdTVCAjJRyBkj4ib13GbqyFGWzuS
	 3Gd7sRkYtpsrs0+7Fm7RjNIgAylJyFokqbNB9JQmuQOrQYzyagzNa3/qJaOoDLu/Q7gki
	 zveRJY0QggDBYPY4ryO+9EJtiZzBHJ9mDt36m4ZFzjpDiZP8xYgKCyh+o0gtbWejIoPJN
	 Q50BrbbZs3AJnZ5kSPxKal8v9pabSVzhSNOwcqo42TEtV2UKijx99ilKoe05CIFTa9DhM
	 5WM4BSpPE3mfvQPaJoR0J038JDltaq/cr6qfvSemuE9HSydx7DNzaLe6vkrwhWNZQIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsDaMBM9;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CF8606A681
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CF8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsDaMBM9
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6b1afdf5196so1160606eaf.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214655; x=1797819455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=TsDaMBM9un5nI02LT3W9qhU4LvMH1vlqpoDwqH0p6cCo8pPCjHs624TJVApU1k9dj0
         DGWDH1vFGyuzjCxfEJY6RItpeD5oHQN6wpPOlxFzPS9+PY+FbmEcMUKnAX5uW9oAJ6Br
         /VD89ywwYDZVQsTDY8WXjgkATrf1MnGVjP80G0vAlAboZeZU6VetirTO9aeaPhlWxUgh
         fQIe8eJR49o03w8zfPMXgdQJ7tMUCwFZduqDDPzULsF0gQYGaSMR/5nO1nVhGFvpqT3Q
         4gd1olF8WtI4eHOS0ZmFmiVZHiO/rnrhk6nbs1lZo9yAskwohauURVSaO0xCkfSzjwLD
         miEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214655; x=1797819455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=yvpD4Myh9+j4LiCuCVj0yZd5oaEZka1AOrQr0Rv2bhVseXKniJasJHxYTyqjTWdwSz
         TydV6NeOMqoMBxD/Stu8pLXHMvGgdRcSDh/sfa+vkCbd7lYLUF93+vSJj4uLf/su28Pw
         lPJ2pJXMMvUH+YhitS5sfOGhGLjqMRFuENpGam5BWDtRqePZozk9GUANjwPD6g8UDFWV
         6HFNPBHX3rGGdc0MBkVivL1YAEGTUBqEI7FgtvJNoFfXioheAyT0l1LhW9/xito18xCT
         tBzKTl5Tw/4Cbd5TKEsh3BOb/qUrS5JcKy5PK3LY3kuanRYHs1zvjUr11Qo7d5y7wMqX
         FcTA==
X-Gm-Message-State: APuU4Z8xhychJhG0pKcHOV8ZmUtjkk+1wUJr6sEdeEkxKUJbswbGRplv
	TATz4t4zuwk7D3A2My5v/RMkLgBDGtb+qLEko5IvrmXSbIqGxNfzw7Yy
X-Gm-Gg: AZFdTZcJw2YUlSGCEi3He6ls63KEZ1Dry560MxK/jIckIJ0STbAxzu2bEhDSK51HY01
	1blsKOcFYrrh2NRvFeJkQt7/3KOcz/1AUShC9Tu+hu4wGua29xBmLixjlyhiPXe6EWXFe7l+r1i
	2QBN/BBCrgp7/y7wA/l4W9kTFJHqlX6SHXj1pyAcLzfXcYW9y7dYzNVkdvvRKIQ563Fuzm1DumI
	1u5+LIg9RpVOjD32mrGMXQahmDfl40g8NiSgQ/t2dc0ta4bC5IuNA2sc2L0lZcj/48xUl56cpdA
	ndSbwBacXIyFfG+aVZB0GPolrUuLPvERPfAN9vhW89XScwZ+NIqdM+8XKANCgmpW0M4WOHM8vSJ
	daa8OmdEqGGwZhS3WaymvKPP3HX7s4vtekALBUnyI0gMjNo2USNpXQ7TxfSy7G2kE4+lm/IMNwN
	wc3mIfXHj3zvCy9W1dJoanSJPz2TqPi3RP3afTdS35mRFcwoAHOUymsAQVPx/sIknx1PZySf/rC
	oCYR4WiDYJIp4zKrjsOu7qaueFuHakHEtH9U3CmPZNRQxg6D12opzpV3SAzwJ3oZ8M06UFGX0IM
	1/vE1WUIMoBQb4WRG24dus9RNVPTirdcqkCrkTDL/GLcMGJaUEij8oHu630c4pXPKsW9u8nPehl
	rQx/FLaCOXF9xOzuhQC/m7/hBU6rj0ok/tnmCs7CnBhDULuzBVZKj4jSkpzZMSCdJZo89OP+lFv
	FVG1PMYbEaqMlDZI19iTd8mTfTeQ+f9+Ha5bMgS3p2pRYzuTauKHX6D7IDdUHZrocslhnPKif0z
	5c=
X-Received: by 2002:a05:6820:2915:b0:71a:e7ec:1cdb with SMTP id 006d021491bc7-71c5fc04656mr5259729eaf.47.1797214655513;
        Sun, 13 Dec 2026 18:17:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:05 -0700
Subject: [PATCH v3 06/19] clocksource/drivers/cadence-ttc: Pair prescaler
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-6-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

A veto before the TTC has saved its prescaler can make ABORT overwrite
the live control register with an earlier value. A rejected nested
request can also overwrite the value needed by an outstanding change.

Validate the rate ratio and prescaler using local state. Reject zero
rates before calculating the ratio. Save the old and new settings only
once this notifier has reserved the change; restore on ABORT only if
that PRE wrote the prescaler.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 36 ++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..16ef62275787 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -82,6 +82,8 @@ struct ttc_timer {
 		container_of(x, struct ttc_timer, clk_rate_change_nb)
 
 struct ttc_timer_clocksource {
+	struct clk_notifier_guard clk_guard;
+	bool			prescaler_changed;
 	u32			scale_clk_ctrl_reg_old;
 	u32			scale_clk_ctrl_reg_new;
 	struct ttc_timer	ttc;
@@ -245,9 +247,12 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
-		u32 psv;
+		u32 ctrl_reg, psv;
 		unsigned long factor, rate_low, rate_high;
 
+		if (!ndata->old_rate || !ndata->new_rate)
+			return NOTIFY_BAD;
+
 		if (ndata->new_rate > ndata->old_rate) {
 			factor = DIV_ROUND_CLOSEST(ndata->new_rate,
 					ndata->old_rate);
@@ -268,17 +273,9 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 
 		factor = __ilog2_u32(factor);
 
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
+		ctrl_reg = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+
+		psv = (ctrl_reg & TTC_CLK_CNTRL_PSV_MASK) >> TTC_CLK_CNTRL_PSV_SHIFT;
 		if (ndata->new_rate < ndata->old_rate)
 			psv -= factor;
 		else
@@ -288,13 +285,16 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 		if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
 			return NOTIFY_BAD;
 
-		ttccs->scale_clk_ctrl_reg_new = ttccs->scale_clk_ctrl_reg_old &
-			~TTC_CLK_CNTRL_PSV_MASK;
-		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
+		if (!clk_notifier_prepare(&ttccs->clk_guard, ndata))
+			return NOTIFY_BAD;
 
+		ttccs->scale_clk_ctrl_reg_old = ctrl_reg;
+		ttccs->scale_clk_ctrl_reg_new = ctrl_reg & ~TTC_CLK_CNTRL_PSV_MASK;
+		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
+		ttccs->prescaler_changed = ndata->new_rate >= ndata->old_rate;
 
 		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!ttccs->prescaler_changed)
 			return NOTIFY_DONE;
 
 		/* scale up: adjust divider now - before frequency change */
@@ -304,7 +304,7 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	}
 	case POST_RATE_CHANGE:
 		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata) || ttccs->prescaler_changed)
 			return NOTIFY_OK;
 
 		/* scale down: adjust divider now - after frequency change */
@@ -314,7 +314,7 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 
 	case ABORT_RATE_CHANGE:
 		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata) || !ttccs->prescaler_changed)
 			return NOTIFY_OK;
 
 		/* restore original register value */

-- 
2.53.0

