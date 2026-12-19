Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720135;
	b=COGDK3ZcSmt92UcSZw6iUD9oWW4bSFz+nhzupweJb8uXvUXlfUneOy16m158LTysVq1/
	 U0GlprH+VUxwRKok5VR/l/I4LCsphP6g4hgztHsutbIpSfo0AFWeohT9cK3U+vUD1iyAY
	 Fg3r0JNJD5tGDMrDlSiLZtcjzfh3CDG37H1nJ6bukBZPmPVvRRrOpCD7Psli3iwqxrI2g
	 5hHBDLFsjHeJ5Qm/lYs0t54vKyDdDgZOsJu3KcPTPEyN2ftPfw6KZlFRtZ7W5R82zc8HW
	 VBh0e8ij4mn9Vk7iyVPpWOED8Sap4PydH5eESreE8W/Qs+JmQ4Zq88tNG1CEiatFmzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
	b=M1GRUI99B8uWxnGcpcK1ahebUMwBJymFF1MZm7KE7easDWKvSpVMtsRNlRq4W5SzEiRm
	 lISKvKBr3dC3UmL7KFslNP9ii2479tw0lEIT1YJA16Thg0hNMGJ9+3yVqprAPc1xxFMoM
	 RUztDcMEyxcnvp7aStN900TfiZ/gU7kUP6UXlMaBBrhRgeIHpGVSsO1zg9qNce7WS9TwO
	 /n2OHfBBulgomcs+ZAADeiSiR85ei44vAPbnYXNfZbpjRpV7XUGbvqNwusUCfxejY2vDk
	 rGJXcXQGFlaclSAY1+bKs7tvaCnNUfKLR1thQaHA+1pYoHwAzOs2TRZUkzzC7Pd3cdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siNghp2O;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCA060A3802
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCA060A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siNghp2O
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-451a49abd8aso1902287fac.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720133; x=1798324933; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
        b=siNghp2OzlzpnNbA/+V44NpO5gfH7TNigkGtNMnpD9uAJuSSGDcMHLowVGufaUpHOr
         XIZcWtV61XfWSunDbrdbLa/IiL2+5SEqFhv8R8yxXTIT6W9LMexe5L69R5kQ/0/TEqqS
         xEYIlYc/9LjIthfsiiIdsHZDsKLiaFhqg+HPaybO9ORUrZP2kblq//T8/EUfoPGQHLui
         t2992dz/sbX+AMs0IuM7hPJQwQrm8Ts+XjTyU8hTnZqe8WVdWbogESOMmk4IRvjOlvcD
         aXnGMdL5BFDB0/D8LpWb5tI0MUmrLD5Z0uNFZNBaQcCh/XiYi5CWWl6YT/r+XR8VQMNz
         UyYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720133; x=1798324933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
        b=GCTf2VdeFxlxeAk8FvAptTyEN1EkN5JR1F21ZYMiE5dXL1+5xcSRTwCRGrBcX8l7jy
         RHr+NoUGn7vjybipDtMPrGAy9BRAgbNSacsORhbCiEzYGlRf5ntPKa67LHb0pm3e25r/
         aYs4jZ4rJ6/DRNdGcy9GIOsnr3BHBJBgCS2K+Ka/1DgQq+pRCe8jpDchQ/hLoVZ77CHr
         8UUQRlDM5tPBhYiwtz96T4UbqVZ2GBOWArJqJKVEIe52RYOs1F5vVUTG2vXlqPcHCNLp
         Dukim8iAQlVdft39RrgSr0ToqhqIvfT0ayvnZq0F1PVANfKypsa+qFzvyKwnayvrru/I
         9JCQ==
X-Gm-Message-State: AB4q+uH8URaDOObUbAWh/Y7uE2kmeQ1VszHtt2U7y7VAZvh/OYJPrpHw
	O+EDASy+cHIKxonUEWYYfD4f9DFy9chCS8h1qlmBUpiOmQPueo8zlJCp
X-Gm-Gg: AZFdTZeWu2ZSfBdxj+ytJ1uZEsM2MJs3uWDWn2IdEQYrlJz9r5W99LyF8Mpa8HTFm12
	/tV/MANKrwYzBFxfAaD1EIOgcBjl4t3aNHQXV447gUGXa+kphLC0JYMR2ishfbyCNk6kYwHWUHB
	MpfW4LiWSbkBFXI2LRLHqK9MLTn/97byn/sKJBI9PSW3Ue5SM20l69AQyE0DCU6XVv7Bp2HeZUp
	xquLTDhpgNGavuq262qjhdOGiqTL6NQPLBCqqKcCxBw+K+V73Q9V20a9EjyaWPi+BBhPpmdMyEN
	6s5lPOD87kHvp2mrI8SgXdnD0+NJxuLJxp5jvHt83c6uL9MQv/7XGWIFJPoOTxG9qc1/s9T3z0L
	pSu+i8d9knmNiczYhGJTNZZAk1ykZBiQW26/Rjx919EIpM7tGe+ibArThTt7EAAZWMcr1BHOp6E
	prja1kf4cwSycjanHLALjXtRPImmZKDJPy5QDO+pBc025PRO/bk3eiiU5P5Et6sy8NClmVIetIf
	h39YT5DNNbNw/qLPQaPksF6vgXaza3r7/uZNpEOl7otk+HJOPePoKZJ21MJ7/0iVdXirFBSsQ/V
	VrlOn4BD/NVLikF3oF54W85JcjZ2NasKfwg6HiSUR9hfU0YO8Cf0zlqPQCmeP8Ah4NNfi8yC6Lm
	xApuclMuIw2SedyhHbSr0M2zE/PBnoKYEg3LdDQUuugaRXkK3ikHhvhIKpvs0q6UuGg1tG6UCwz
	GhWf+D3GuQp2r2sB3X78msuiPdtU7ibKmgzixTdwL3SD+qdBSEHjiG7UvQX+/fjUKBr2gMwmW+K
	v0A
X-Received: by 2002:a05:6870:d150:b0:4a7:455a:b186 with SMTP id 586e51a60fabf-5121f6e662fmr2176822fac.26.1797720133311;
        Sat, 19 Dec 2026 14:42:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:53 -0700
Subject: [PATCH v5 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-22-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If a master transfer starts after PRE, POST or ABORT can update the
dividers during the transfer. For example, PRE can cache dividers
while the clock is gated. A transfer can then resume the controller
and set HOLD while ABORT is updating the same control register.

Check for a pending clock change under the same lock that PRE uses
to check for active transfers. Return -EAGAIN from both master paths
so the I2C core can retry. Release the reservation on a failed PRE or
after the matching POST or ABORT finishes updating the dividers.

This relies on the clock core completing preparations even when a
parent change is vetoed or the rate stays unchanged. A missed
completion would leave all later transfers returning -EAGAIN.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 1751b1ec4bdb..a44e0f8cf82d 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -184,6 +184,7 @@ enum cdns_i2c_slave_state {
  * @clk_guard:		Clock change that reserved the controller
  * @clk_lock:		Serializes divider updates with clock gating and restore
  * @clk_users:		Clock enables held by runtime PM and atomic transfers
+ * @clk_change_pending:	Clock change waiting for POST or ABORT
  * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
@@ -218,6 +219,7 @@ struct cdns_i2c {
 	struct clk_notifier_guard clk_guard;
 	raw_spinlock_t clk_lock;
 	unsigned int clk_users;
+	bool clk_change_pending;
 	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
@@ -317,7 +319,7 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id)
 {
 	guard(raw_spinlock_irqsave)(&id->clk_lock);
 
-	if (id->xfer_active)
+	if (id->clk_change_pending || id->xfer_active)
 		return -EAGAIN;
 
 	id->xfer_active = true;
@@ -1441,6 +1443,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			if (id->xfer_active ||
 			    !clk_notifier_prepare(&id->clk_guard, ndata))
 				return NOTIFY_STOP;
+			id->clk_change_pending = true;
 		}
 
 		if (input_clk > ndata->old_rate)
@@ -1448,6 +1451,8 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		else
 			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
 			clk_notifier_complete(&id->clk_guard, ndata);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
@@ -1457,14 +1462,21 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) ||
-		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
 			cdns_i2c_setclk(ndata->new_rate, id);
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
+		} else if (!clk_notifier_is_prepared(&id->clk_guard, ndata)) {
+			cdns_i2c_setclk(ndata->new_rate, id);
+		}
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) &&
-		    ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->old_rate, id);
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
+			if (ndata->new_rate > ndata->old_rate)
+				cdns_i2c_setclk(ndata->old_rate, id);
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
+		}
 		return NOTIFY_OK;
 	default:
 		return NOTIFY_DONE;

-- 
2.53.0

