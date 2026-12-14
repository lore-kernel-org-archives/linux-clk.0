Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214665;
	b=jIocawI4uUBvvn7/D6LOn4F2g/tlXc3xPo/QxDn+kuqIcix1seQP1eWxa1k+lIb132W4
	 OlITBCx93OHnJ/NSiJbv02H3HuKZ2/6EMFG+oZviMh/wCGo0K5VpX49A+4ofM6dgDSvpc
	 BvEQWOfgd+QaQ5U/Ob5y/N+dwIq0m17eSFA6DiCVJU1qzYIVEbGJHhRwXv/cyMewq7Tz8
	 KPC4i32GUPZ0UCvr16Wtbk8Hru4dkiBmPuNbqfWSD/2D5N4ZzaV9zucq9wjKNQJ1YJtop
	 VYHSUwOEXbXZHXB8HNcdIKzyZPDNhmRrtiXtzboGVHdE8G29VcVpZe7DaigsbGzo5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
	b=KiB2fPdUSD2PLF5xF+HIKsOsaujAfgVnmTw2LUMMP2C3axtb2Z/HKTBWFpGNwD25lmiN
	 HuzubjJLLBza+ZYpz/RrFBsMmkbV67No1rnk/AB9qZTSzFvK6d3Mb+6u3o15x42xS3hmb
	 /ltdwEMg+MLsjPFhLfOaoluOQMFlsaOIIJO0foZsKaw/IWxWsBV+5bDEAPTT5N8YPTcm+
	 U/xP5HN5IURlp99DGzxg8PhNK0hL+J0feeNgyYGzuLy1qmWorUW1K0DslE+Pj8JiKgXy6
	 7e5DQdvv5D4XzWaoyDV2N9M9deRhF47UzLf3YLvDD9xwB1+dUAiVrOj2PzWbCzcpcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSwNO9TH;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DEE60A6F45
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DEE60A6F45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSwNO9TH
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b45386310so1615461eaf.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214664; x=1797819464; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=KSwNO9THr2HdBwXdyCPyR2JxsowyAGlA2OUx4jDBTE48aPbGhUbxDwXXzMvUvraxyz
         OtPP0ulKkCx6nbsLeyZJCRakU+P0dRJm9WFG1WDIYaUsREkBmXkOqDKvqqlhVOhRj67K
         jp2lD8URp9wdtGuRnkTiXlULKfY2N6PLkBMulHi7pvwBQZBxMEMSn2yUNO4U9sr7wNxH
         TPxC4wn+ue3WP/zdNStBRH9D3Ben4Ii632Ty2k2w1GnmAUVGrllH4cauYsreS5cKlf+c
         8DCQTfUrk8x6Y4UmT9NUNwPFTijJP4V75dYik2NNrFyn2opEH6frdtWOh5FaqKmocNbZ
         zUlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214664; x=1797819464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=mT1WWIzbrbp2fAWSM9SqNHQ6DQdiErKNSDEmuLi2NaWN70gbI5RJqXIkkXOWSBFivh
         mVBNaWt2rpYxku249YR8mbdp0/txtI8fZU7TMGSIUqbLhFaF1XUd3bvJUWR4HYqhv/xN
         tWBK+qyPfoyklMUhuA0YuR2r1gFlShUsVc6ovcvKOH/kHU7c7CnkMRuf3kxBAOqlqaTd
         3uhJAXtq4oV5WJxXUqGaNXyT0nmcLlGV0KWI4LjQKMfbyiFhTedNZEzvy3aC7UrXI8nB
         tdwHpaCALW2GVC9I+ePRHeRj/tmvudxA7lF8rGTBdvxLq4OpEz3GIT5i/9Y+L3Fu0qBH
         xF1w==
X-Gm-Message-State: APuU4Z9WOfq0Jbpj0HZ6aZNw04NaCy4bEVvKhm2Sd7IfLqq3TgIBN9Lj
	ltWiSymsGhjA+MkzsZiZ3F/2YL16xXOeHEwqtCGEBC/bt8pVZrSQ04OS
X-Gm-Gg: AZFdTZeZv5uhbSRkxhqUg6cTWPoXpfjoumRNNvJjaqVo/9Z1LGrs/WwKtEhNHwmbwxX
	0ReHBDWYSzjNhksKnEiP8ZrQtc7NdF+8uQKSgrPOeqzRxlMvSkZy+yw/HJk+piOx0XWv/iXzriJ
	5WNvfDw/RFLCB7Ekt1E63wnoRmMr5Dy1PwrS1NfqIZsY5L2CO47O1P93b2UZIBP3ujUf621dLTF
	yK/so1ACu5ET8aDSYTF6YcLKyx5D7W9syXSbrZ6lUi3x/uS+VbZ9UY2YuUql8yAjZlG9alXJRBP
	nSfcdPfVYvMBRVbpTRn/g3RgfuyS4dBFMuMcWWW1fwiYJxPllQ91KZTpoKnCta37RWP9F4mYHSq
	jsgW+wvtvIeURcOi4GpFbg+1UTkY1JD6Oq1JVqpBOenbTNRL1tiVe1G3OBE9u9VPDtX/pnShLG8
	PA1oNtdUoEXpV1yCWOea/WCLvuwBdXEtOyqLUmoNK0DfJhdY65+1iwMHw9YIGFj4DaeiqMCDCg6
	9kyNZcAhpM7RIds0enlK0hajOomoa1eJSqPdQFRWcjpF3NBN7omS+dnf8JrpF11ITgmQxhpgKJ4
	c+/JrzKHLj5KpyJn/RbdS7ljSRviMa58LLub1TOowUbfzflRqbtxUwHx/1JLh48AnITd1wwAVCz
	bdF1HQpknL/vDOdhPgbn8wWe6cQOpYz24AT4Bw1RXe6Ov6CXFDHioB4mnRjyLhgKjDOyijfXhJp
	O4W9PR4Ya+nhI41VqR8RyVtEqmQirq7lzT8E0uSBxARe7qpLbQ/CslF6nsY2aJpLD9qXJ+0RKS+
	A0=
X-Received: by 2002:a05:6820:2016:b0:71b:7deb:6531 with SMTP id 006d021491bc7-71c623939famr5296834eaf.22.1797214663706;
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:12 -0700
Subject: [PATCH v3 13/19] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-13-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

Record the change only after validating the timings and before
programming the new dividers. Restore the old settings only for its
matching ABORT. Keep an enclosing change's dividers in place across
nested notifications.

Fixes: 249051f49907 ("i2c: rk3x: handle dynamic clock rate changes correctly")
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-rk3x.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..7adeba691168 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,7 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that installed temporary dividers
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +203,7 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
 	int irq;
 
 	/* Settings */
@@ -932,6 +934,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -942,18 +947,24 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			return NOTIFY_STOP;
 
 		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (ndata->new_rate > ndata->old_rate) {
+			if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+				return NOTIFY_STOP;
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
+		}
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&i2c->clk_guard, ndata);
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_OK;
+
 		/* scale down */
 		if (ndata->new_rate < ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata))
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0

