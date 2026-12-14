Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214656;
	b=J9j3DAsJ2M9HBEsQE/4sKzNcu22Kh4+fbcQj310wucIdKh1GllIEe2iR+1S+3+yFeQsr
	 xuucJ1Lhs0Aa/20EYdNTkxQX1MXdrs2MPYnlIpGzRjoxHBWTlGCLRiLTbjEGwdNxVMDN7
	 6u89jis+szzU048hw6vxs9I/pHA5M8arIaCdbo2a7CswUTmnio1kgecpmTN06KPCbeEvs
	 3BF1/PE6XUAunMvgUDgLp10h+qxCW/Dvaf6GUmW1ghcMhn63oHHfQYeQGaI94Ix2nOPsW
	 lstIssIwD2OTBqeiFH8iNYMjDgoI4eYT6OM0ploZ8jJjVNYPRDIQEJZeGRHZS3ays/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
	b=2Z7eTyDx40KHKJnyCym1rtnbYnnaYwKRXw5SLa8JoUaypHcmt9eF1+jDkzzbwvdwKmPn
	 FhchItKpX9w+BJ1veHMhGtuBw3CHxJGike4lZQLBPt3DQyvBUEcXdpI7U/Xsnc6cOd6QF
	 oWXus2SVk18mla6Si0oa7BrKw8BZY1yWx6rm42pMo6tYwBBOc6hbUQXkGfTRFXVjKp1xL
	 PnbGhPxwjhiaYgcn/aCf1Td3pmCpGeax/0U5D/DFRmNOGxXviB3AI5OSif1HBvKmbmcCc
	 72oryq/qSwdrQC5RNlKPkr7nzDe7GPLR+bpchUUZ47xmplSb6lDCYttXt8xw9tbjPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C7/xHQw2";
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3817760A2620
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3817760A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7/xHQw2
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-475920b9ca2so931912fac.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214654; x=1797819454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=C7/xHQw2oC7L8CYBxpCVCuopjYM+5XUacodjlAiSIJVDElLlxNmxwnabFnhRxe6ro3
         pYMzHwriNfwpj60I/OxRs6u2Bq2lcNYhW9KmwAhcjXTR+tNBygGN/KjutkNKbUOQBqCO
         yuaV7ZjMSmQa/gHPN9xtO9DsbaS8SFQss1WzrBS1nsuDyGfIE0jhBkDn1yfTw4gRn+FY
         vTHVDfaxpRr3mZmQFtGerRfykwqGfDntC9bVsmnpWDc4Fky0Gt5Nef8g0So4XINxGScw
         ToXNX6ZlaFeg74Db41X4np5529EirujO6rpvR2TCY3esXV/TgA3w+ge9ZSZdhWmqgI4c
         ZbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214654; x=1797819454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=EFOy0wNnju1uhjyZb5q4WHCz96w2NIkRWJBPOkc1S1p4aQ3XIrf2leNtmTPIvOC9h8
         Tgpp8dfwzI5lsWyrhMav0UuT0ULmAO1jDyTnVqAvhylm2Q58UeqyitPfEiVe9LO9cdKB
         2P3CPBCq3IiqlfyBOrwsQOpvXrwNBAab0V8DWWK8bdJygjPotVdHN8GkqpWtZkIKWI1d
         m8qGQpLuu31Yviw7kk4n32X8HN/faicdP+jLAofFQ9UctwfO8b1gvdZVzoMctfcl5SpZ
         ipf1bFK2PFmlByH1JhSGpmKeXA/9XTErNjVlOkl4MFTGLoruWixtNTHvrsi1f+TMHKwS
         65+g==
X-Gm-Message-State: AB4q+uGOSIh0MyGqPr8nqIriZpSN2/cNdIRQ7m//gNiPc0y+xSfzSh1C
	xU2axMWVFSYzCPdH1+O6vmAi8kqB+VTeRROkL6ALV+Xx5zN4kq5pggSH
X-Gm-Gg: AZFdTZfEVhchmLUMy7herp1u+aWNem7A72u5JRgdAROxwOO9BvxGTKdRinMWG7O6rur
	h7hPp/L/B8nF70XhBALDERzEUqJPUQg8hHzS93MVrB7Fsp1yJAgCVqtoRVbzZF225NSeDUIavpc
	sIQxFp6DaDSTup+FhcyTEq/Y2RskFvtsiQo6ofc9n7pyUK28cLceOruqJplhldkEVf/WOPsFLq8
	E4ZVVNY46sIcDQPPF8ZJiiNqD8Vow3IIRidYMNnCvWN/g60OCAclWtMS2VujZZjrHhK+7APMVVU
	XNVYGIn6mxx4gP7wgTOVUi7z2HuwiFOB7cW6i2TmnbvJqo0rGJowPW1FoOKOhYzNmz+J6Xlaely
	diZlPbQCn55xM/9fuRZPCJEup777EkP7bcwPqeJ0f7FduI5MsPnz4pbaAm02pp+7B6i/oIQv7CQ
	TtNMtcY55+MU2V0xrWuKa89ZQl/lSTq9qosrNV1ifVgHFFLqgvLCNYocDa1jCFK9/kxPluAwnMt
	9Zv4zbzw9mqkpx3XQz2+JzKq16jIXAu1nI5woYB5kmvR1tEyJbwCdmtwYwutqdvc69+P2rhVjbn
	JOy5Yu9BiPLZbqZ/F/rz/83FOAOMeQod8NVnPZYsoUMu5RIkc5Nhaztx4JypMKTVUBLfgPMt+Y1
	oP8el7/cfdzC5RMEq7eGhhySapd8dutCvCGvE9xIO/1spkeIxME4O9D+J0hnHi+OOX+dwwtXN96
	NBdmpW/JMcZzd4kBbrHAR1b9AqlY/dSf6zMsVEdHdo1JASNy7wQ5uZ96ovzX5UBkanaLeSedc6I
	eM=
X-Received: by 2002:a05:6871:2b04:b0:49e:d4c:e6f0 with SMTP id 586e51a60fabf-4fe2c0ba955mr6117174fac.46.1797214654209;
        Sun, 13 Dec 2026 18:17:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:04 -0700
Subject: [PATCH v3 05/19] clocksource/drivers/arm_global_timer: Restore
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-5-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

Reserve the notifier state after validating the divider. Remember
whether PRE wrote it, and undo that write only for the same change.
Apply a deferred divider only on its matching POST.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..80ddd8856359 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -50,6 +50,8 @@
  */
 static void __iomem *gt_base;
 static struct notifier_block gt_clk_rate_change_nb;
+static struct clk_notifier_guard gt_clk_guard;
+static bool gt_prescaler_changed;
 static u32 gt_psv_new, gt_psv_bck;
 static unsigned long gt_target_rate;
 static int gt_ppi;
@@ -299,14 +301,18 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
 			return NOTIFY_BAD;
 
+		if (!clk_notifier_prepare(&gt_clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		/*
 		 * store timer clock ctrl register so we can restore it in case
 		 * of an abort.
 		 */
 		gt_psv_bck = gt_read_presc();
 		gt_psv_new = psv;
+		gt_prescaler_changed = ndata->new_rate >= ndata->old_rate;
 		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!gt_prescaler_changed)
 			return NOTIFY_DONE;
 
 		/* scale up: adjust divider now - before frequency change */
@@ -315,7 +321,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 	}
 	case POST_RATE_CHANGE:
 		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* scale down: adjust divider now - after frequency change */
@@ -324,7 +330,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 
 	case ABORT_RATE_CHANGE:
 		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || !gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* restore original register value */

-- 
2.53.0

