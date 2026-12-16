Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383558;
	b=xFYRrtbxVEvkc56GflWRrh52wNYLnNBvjDrntj7bpmfvc2lYd69q71uj0/VRDEvVvFOf
	 Mj9myWPS39KoXqpK7ih2fN4pcy2kcj1XTdC4XiedHIiyektqeJHCPD6MNyUFEQPp+Mwpx
	 3CgZe+yxwUjFBtBIVj9JMQ6PfJObw91TSXk9ua0LQpQAYKcw1KME/1IuLknGrAF0jfFEB
	 BPFiGHWTdXTpBmWzpd2G9hJu89F8bCi5pfhYzIe3QsBuG+DqLdQWioPeJdJRDu9P7tWO4
	 sZ6D0uTO4RHdx2INMK+RMYpRu7Qn8WHaKqg7VoSTs/oMo8nLvVSklAx5FPdFKUfM4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
	b=S8cH5aWF5I2inzn5hG1b2NBsO0RNl01zj1mEXK1g5HgK8aXyGabZ6Tif7J58dYgx2Y4z
	 Y12jZnnIvSEuDHvacCeri/TdhKQ0gPaklzFQ6o7HkOI4XfWjl1iwOuE1p8V97nLhjlKoz
	 //1qs73S7B3vTSCScy1Zxtk8/7CHsw2Bd34zeTosUb2i5bSOuQq89xjTmlAnjogkqh7Zf
	 4MwQq5u7FJpRNzlof2aajwGBzxl40XJzZJFSP+f7gPLYLIJYi0StkQxa6dDc1vxb3Ubup
	 m0Y2AHnNaorfh0y/M1uEuHKmHkAZYAHayw6y5PBVgkqeVBvr+p5IcUkKM4lHn4ap9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKXc1bEC;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58694606A326
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58694606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKXc1bEC
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57ed36fe5eeso853460b6e.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383557; x=1797988357; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=qKXc1bECBX+BdkPAvJLLan1SdWrvm4asjFb3T4E9bfvKr11sskQceON7f2Mqls4oig
         djS1Wsvu5JFhjkQNuxuG1SmiQD6IzxfjHS1Oe8/MzODvg2prkLHRl+4Q73XojKzYxIE2
         iSxtgev2anSdxmgJNAEqmKU+A8KysRjaPPgu6Z+XgpFuz3cCnBlpVDwkLD+WINkIXRzA
         6+nRXboDoE99xnJu8OlsogMdGNa+0usa1sLeNc7jDqkNdF1tsTkykg9sLXY/3LrHKI7g
         s/ADcslG0xcHFzBzlLm4bJzTR6ecF42/XUM8xx76TAi/LkoxW1PP6kFPLfao8Oo06cnv
         eU5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383557; x=1797988357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=KtcgD3/4xPhqyBo4AlrdmtvJmx7hPIWcy8sCF4/nxxneOGFBW603yjHqmzeBjbeUJP
         d5aDQ+6VqqXUohdxKwl8Ut7MqRymUbUFdUYOD61JRTQrp5Ti5t5ArXZ6iY4bpQF6Ll9t
         v6AczHM9iIBOkgsP/hmxonrhXbqRHtSnWaxQrLbzCZRHjJRPGJRFbpPckvkAdl/KqMh+
         Ip/aXgu98fOVjnzgX2SPN/XJ+rWSvNrNRbAAxLBA3cC+OeT4qMTDO02nbA3uxbQBXD+7
         y4KWRT724KL5gtAQboiz216Tw0urwdQ7CzDTdMqdhGW300wXkiW1zW9+u9AX2qMfKlUL
         w35Q==
X-Gm-Message-State: AB4q+uFl9JCzCx1Fb91mpFeHp1jyoaZ9SyhOwP1G9nqAWJboaFT+VysP
	to+9S60hHgUsBdCo8Ic7zx6MyzH+3ieJ/oer749WVFH6ttOXw7VRb5pj
X-Gm-Gg: AZFdTZfgVdtUAvPikKGRwN7VTzbfYwvm2DtGQPyPYul80VE++BlJzD1zvIL712at9tT
	/mGAd32d6olvqIHn8cg+qVa+8pjAWhDySoAIWeaCAEt6Cwc5TmEfSl0Ym/zouSf7h4I+SKxREQf
	jQOMN1075Xkdr4I3SBB2ohYd45RqM4zo/ruKBtT1Y64S7dTdrE928bkFbKfgm5tyRs8whrcByKj
	pQDSA+YgOwqoxDwPvfpD7Ch1nbCx2I+fOGS81MvcMrW4ieQyt0s3HUhRtldnPWmmkKGwm7TDM8Y
	rzynFTc2M/UYtFhGDUwd789ikgCTF49P1IHWLtpG9t5Suxz8ZlK3Cxi1lEiW+3UEpyyracS2r4+
	5yTvfiM9IGgUoz1AOJgMALJMFfVE8f8T7rBV/tWY4knZRH2OGERX2OXQ0jjBCNCwA0DdKl7LlFc
	aeGwCsNCiFoK+aHiNdai+akVgvFcDcysxbms7v+MdaSI5+Br0aCht70iYNdkDUkKXMsOO8X3oZh
	uC2ZCzGidFeUDku/NqMrXjllxPvfuFsB72YkVcJ2auDD9dmelMNVfzSlIrmG//BsS+Ms4KRAIb+
	C98DVHMv+j966mVZn7P7THiAAzV/872bla7jyinlPDsWM2p3PdQsxVaDaP5S8ekRxq61E6MFp5T
	MiGKqy2iBkP3bc7hcFX0j4c382tzw+M1+7YE+qdM7pTiURfH5sN7wvbOXpgv66LP/yJB6B+30oO
	jBIW4qWHl20boo7oKRRgkIQv7Y7Ey7YnuI8BvuzHvL3POqT8AliLrY+/kubeOX9oEGTuZXGWx+9
	9MlGuY56pv41WMvdPc4lYIT
X-Received: by 2002:a05:6808:10d3:b0:4c4:a240:9c3a with SMTP id 5614622812f47-582422f1b7amr734165b6e.4.1797383557277;
        Tue, 15 Dec 2026 17:12:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:17 -0700
Subject: [PATCH v4 06/20] clocksource/drivers/cadence-ttc: Pair prescaler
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-6-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

