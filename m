Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506113;
	b=YPPco+o1rpdb+CV2M7P19br3ZMPn8oWH1MeaJLf8k5AgZR+e/YtAtnmeI1EdfObbZ7zd
	 cxzhSYmMHIx7HTxEX6KZ1vo71BTuYyIiEQEc/BaoXe6LtgXLMp9AEFY2fJbGrlrQC3oxn
	 ZBEb/nDhmL+nW6K0AAh99Bpc8VCv6ykGbbNB7p/jw3sJUn7ih3Qzux3Noz/7KuTnplzh3
	 FvS+q1dZtJRWhQU6Y2js/QxWzHq503LXFBE1ld1X2hxuqQmlXL6g4W+sMtQBrj6s94LXi
	 /QlwS6nOu3GeYKYv2s5DG5LM+prBEEIGhrE/wDnY3zwUYBEx2fGXPYLl/3jxZJ1X6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
	b=b12BQiH/KYbsIXulkb+kcuwme1QKEHG1OTNcUddPQ2WwdWN33eSBn4T3RXyWI457PnT5
	 Xqc5QLpZiaKiGjYv6oSLiIMTk438FZccj2KrDXY+LJAn8M1c0+BphO7iNtFTPE4IQvldO
	 zc4xNZ1j7eNtdeM6yrWCx7GiMmEE3HDz+Ob/FgNUH1N5xhcyULRxT9/0XHg/FFjLQZbc9
	 hdrJZtk7cHqQgaaZU3uwxdMtLbPCYWGy02mJR8kwct/UH5PHiKyL71NgorfqSAL87EoVq
	 f2eOwQ6mleDfizRnqlp9iRICJKV9ZAHb6fV3NdUoPNgh71nhFazKCXynCadpT+XZz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1OJvJBt;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2216606A6A7
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2216606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1OJvJBt
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7309ee564feso4078415eaf.0
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506112; x=1799110912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=a1OJvJBtTNmhLImIU/i/ZDU3CQ39xQIJHd57K7maNlxViY5C6rsg4vO3MgJcMLGnBS
         rQ6BgU2BurnoQLXKV6ZKl2tEvtgr02BMq078C3H/PbjR1kZMHQJ9Wr1dRnEut10Snh5S
         +gP40Cd+uYn1971idFUoDDDbjDj3y5rRr0odVH/E0B20OS8GByGEFQfJ5Q7539yYvuCm
         j0N2tQZugNikGp2oTYBmXF9kkveuEryriSU8MfMx59QjhcefjDZDEyvyp+W5A04iR7hx
         j7ujcogbIQ8rEUk4yDjoy6lZMJMXHVggw4dpJKuFS2DVe/ClXOCoGVJnz4BUjun0ttZx
         kR2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506112; x=1799110912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=s5nrauVCi2IVfGgsbHKc3DMCDNJXVXtKsz+eOQM+7kkC2mresILRoFncSpRofB+yrV
         HBEThkR6K2mLmYy4FEr1M233c9cNnDsUXR4rB1lW6OFDLqX4byDED+Daayg+htYFs+Tw
         OHbzQiIJd6gRSm6pkYXwLa43S+EhU4HCb7SlpTYpgekVjiEAMVIhFP5dklDNIcgqKPID
         9I9z8ryZRSq2pB9YivOsA9tTJMymmzIruQXEvfWwwySxLEeQ1i6k8UjN8Uh7jMduZEl1
         Vmp+6CFt8uaHx/e11pZRyJE+rVrHeDvnRbCoxtvozgVPMH/6r7wjKTpVhhDlGeV/dyED
         k8pQ==
X-Gm-Message-State: AB4q+uHewsHuDUopbQADa9bhvLn/8uq0rO5afT7zaXtmNGKtwT1Mx3aH
	osdTaGgEVG1dQkBwzXNsIjMObO63aaSWYNyw+wUGfVAbOZqOMDsn9gcs
X-Gm-Gg: AZFdTZfyLchiEaE7Qf0wEbdarYpJwrCAznAaj09zyLk7HVmTezHCQCoGqhmr7eMxbkV
	vZmN00MxmW+YsmxZufoHMGyqkuGjNygz7+SMlntegCGjc0zdgvhfUHLeEkd814i59GPzDb/RwgQ
	w925rw1ebbGxBvRsS5MHWWygkfs2AzZ4Bepj5NnI1hYZJayy2czQyVNZ9wvIqdhpyuD/UEyfhdv
	l0+ht1jXNkyMjQl+GtfTZaz+T0vzyjIktKa7OYWHGy685N6FmTG+qWHQfNLOVpVnLFQfiWZJOBD
	sKb+ef8y55iYuIaieNHyMD0+kWePjG2QLChnGPj+Rq9csvR1jA6+1ur7/j19/SlhKMS410x7ZXI
	JxBm979VscI3mRzEYBqFtgcHmOvlIqA9OeLu980wRuCTMiMuKMlEReMkmCIFBq4iJma2OAvHhoG
	eJRK3XaVmJjAj2oS3eJFQmwnW+AL9d9P8m9whyUADm1gted+u7ozNcPKRGfW1HkWDTXVJHXFFTa
	xZXCuWGP6kVc8AnV4yaaok88KM9iqwRQX6pctxMDU4JmAssKRvrB+eRfbtq8ku19Ttd3SO5hVeM
	lYnAFl/e0XZp7suAlsoywfXAmAxcliNJLFRdpUs0fKoghHtfVkw7rJSYuRaFL1IlwclUaq+9Ozn
	Dct88ysP2B3+/7P7nM1kbHEd6FVGZyvT1g0esr3LVFkODdTRZi6tJhs2oAJ8RYkNrs7a3mA2H/V
	AsfaUY569rgQ8rho6Lv0B9b8yiz+FMQ5Hc2GC7wOTFyO0tetEG8fHFzj8pJBbACoQDnYozEauD6
	dpA9Ng9Qv7ZAvTZ8LaPB/rqNV4=
X-Received: by 2002:a05:6820:f012:b0:71e:6d0d:f9a3 with SMTP id 006d021491bc7-73ac319589dmr12554297eaf.12.1798506112117;
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:22 -0700
Subject: [PATCH v6 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-15-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-arm-kernel@lists.infradead.org, 
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.17-dev

When a clock rate increase is vetoed before the controller programs
its dividers, ABORT still enables the peripheral clock and rewrites
the tuning and divider registers. An earlier notifier may have vetoed
the change, or this driver may have rejected the proposed timings.

Reject a zero input rate before calculating timings. Reserve each
validated change and track the input rate covered by the dividers.
Only a matching ABORT can undo an increase programmed in PRE.

If another notifier compensates for a faster parent, POST can report
the original input rate. Recalculate the dividers if the result differs
from the rate covered by PRE. Keep an enclosing change's dividers in
place across nested notifications.

Fixes: 249051f49907 ("i2c: rk3x: handle dynamic clock rate changes correctly")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
---
 drivers/i2c/busses/i2c-rk3x.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..972378aa4ab1 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,8 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that reserved the divider settings
+ * @divider_rate: input rate covered by the dividers after PRE
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +204,8 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long divider_rate;
 	int irq;
 
 	/* Settings */
@@ -932,6 +936,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (!ndata->new_rate || clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -941,19 +948,28 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 						&calc) != 0)
 			return NOTIFY_STOP;
 
-		/* scale up */
+		if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
+		i2c->divider_rate = max(ndata->old_rate, ndata->new_rate);
 		if (ndata->new_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata)) {
+			if (ndata->new_rate == i2c->divider_rate)
+				return NOTIFY_OK;
+		} else if (clk_notifier_is_prepared(&i2c->clk_guard, ndata) ||
+			   ndata->new_rate >= ndata->old_rate) {
+			return NOTIFY_OK;
+		}
+		if (ndata->new_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata) &&
+		    ndata->old_rate && i2c->divider_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0

