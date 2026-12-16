Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383556;
	b=kb/8EM+JlyVw8MNU8a3So1o3epQKfGahcBhtNKJ6ATrV/rZVZV0OgyWMGQhMf+mHSZhn
	 Kt05TwTapgPT93Znc8CaVobfwnnlfcwFOiVOsNRg7or6Y96erOEyAZqxgtWND5iHc8kcz
	 jpx/C0Agwd3KW0pl7CbjBWccv0r+woOn+ctyzkFEnVEbmW/nihglo4Q3RHAQ8ziakBY1v
	 /0Ngm8AFckTmaS/5DMp4NG0AxnVwXO+1t+FgOI87e4XXqQQ8AF99sB8mWew1G+btcgvl+
	 haGglm/jkcKS7cgKw2PekBiMQrm1tyGpqw1nvdB1J2hB3tuW28R1ClFUtk6syIkvIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
	b=ibRrT2OfDFU/tbIRXnm8p5bgmxKbUdKIY8wD77kvFkfrT6f2ud2K+oxKy/8EH69xwgj9
	 iV/meoXvI7dgIv0wfJi2Roiz9t2rOSaBZksBu5hGD3Cq+K/culWMrYpYjQ1tPeQel5TgV
	 c7iINoq/PHdRN2iYmW/XuNglvUy3GIP4XUn6P79D8L+AU3lpNYLTIRqaNTmtdLCVvPwGR
	 MWrjzRSr1LFdLlenO2mvcXjtgY94w8c0zBsOYchpcfcOFoTdjYB6NezC+gnwiiT3fZfzF
	 flCnw+Ql9QoyzmA9V8q2jhwuKVeSgYPxEUc1cJqR7IwSmTckEvnbB5ifnbNgvJHe4vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vsWhbl/f";
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6801C606A334
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6801C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsWhbl/f
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71e022635e7so532164eaf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383555; x=1797988355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=vsWhbl/fwDEjfbKcJBx0lEBCZ6/oXMyaRa2/S/XJW69GRujfeVysR04pnjkOAiZyuf
         KR/ztFgrFuk6uNvKRUFTRXsdCfcm5UgDbxSL8EfE6qRkwqSSBcsmu2F1E1wcicNviH8x
         kXqRP5IoeulTGGN+QAXxznD5CXCsQO0d7eCX7ANg2qyh9x9az2Mb/EyiGBYb8vegTLNl
         s9eV36FF2a/zn1XrdT9XfVAP6cGQiiiXXY1Xw8rgUGPNMBjy49Vk28ipWa/KjDlykTyK
         IEN6Sz2ZOhzom5Y1IA7d2qI0msFU4baoHT1eHi0v7zBCtY7C1dKoxBMCB4gdsG2wmqO5
         EPqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383555; x=1797988355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=jzd7lXByvb5FaB02AfMJ5Oh0qW3ZXMi1ETxP/ZdeDV8N4qP36oSL19YHStjbHK/DzD
         oAVg5YVGOi7c5ZuTst422KWGtV2c/7XzmxbVMv/vjfPXDmLuCm9ENDbmYarL/Is8Gc3p
         1zJe3p7NCRFNotKrV5ZpC4VS6tXfpFMsYXaynXFKsmhTaIEV1szEvBDDX2QoaaHF+ITx
         qaK7c5REw3eumtuaVyEzLVCsJ07WrCbaIpwli1dgGG2uM5rmNj85MB0E4CKK5cAeBV8T
         8EDEkfwoF+zTBjsZ3jwYWU+IfUNy+Gx3Oq8hYiRcXoZjvoZHvTeJWg5rOXE37IlBbpKZ
         1Itg==
X-Gm-Message-State: AB4q+uFlcTAq4Oy1xU0TYVq5GRMJy9fhvbi9u7mFjfu9UuHDkjfoPpDI
	N8O5oqQ/ef6P6u8xWx33lRDtQXQQt9uyIRcXjkgeCMTeE3me6XbeB0wB
X-Gm-Gg: AZFdTZeP+1nXTf5djBdvfD+YgL9SCDrP47kGubPS5yT37H0cluPpW4zYpGGQmpTYvqI
	gQQBVSdpfxAz9yn+VYnSJL7a75N03dCXBnLkm9Ty4GovEWfKdIreWORULMiDoqP6gT+G47XXalV
	9aTlI0nIKQq4KU7IDAnoJVp2vVwzS15qHY2AcOe02Kx4wRgu79GJ4o4vxcwCA/Qxad/I1gsi0Na
	XsbcCSbAte48YhfBi3qWJaxBpMfL4j0ZB+Rni+yrQKWg3YATLeXSYkkvKldlB5VsRfv5p//M03d
	GAyjrdjL0clLfru10ljn95yCMhCw4S5eMIZ3iEOdsNp56wmTwPztYrz3tHKWM1tE3izMPDRRZFy
	B0wgd1x3wX0NgfHkwKplXFfC+a6DSx5UFQoOnRBoxIU4S6i1BmB2UaLV+cLTmvoKEYIU3003tMo
	SCVt3olmYqhw7xHvKty7ndbiIQdN+xoND1cfVaFjhN8+EgLtlmNgUbKID+ik78RWROK8gJQt+Iv
	LJsIHu7Isf7rhEE6pGAiKdcMgWtOpHTEr0Tj9sEmrAtpDL+uNfRoj/faICd1Qm0GKNEQc/4y43H
	pyyZiqErHSPAZIl4clsDY6rSwGAdEntoRpt+6H/TzEQSOsQHylolGlpgA34HJsKWvTbgM7sEIX4
	GhP2IFuiOpdiSPEHQD8jkfZTgC3lpGUvBXT26cP2ZmSEiCihoYaJRrvTjEu+OUYkxVE6F4yoglf
	i/0MRNkhINXKWSszMulMJ7DWbx8RTDa0u8MPnQqVANNcp84hptjP7Ql9aD0EbhkALSdjcT7pHWQ
	ZKaaPmO9pZEkOajoxlpvMyl
X-Received: by 2002:a05:6820:1691:b0:71d:fb90:4b04 with SMTP id 006d021491bc7-71ff81a6b29mr499568eaf.90.1797383555373;
        Tue, 15 Dec 2026 17:12:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:16 -0700
Subject: [PATCH v4 05/20] clocksource/drivers/arm_global_timer: Restore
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-5-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

