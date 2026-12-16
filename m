Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383572;
	b=zxSCP8REQUc5FTU95M+CPHJMyksAYrUTv2zp/vLn7r58FVnKOepqRBHZwGhdhp88Ou5I
	 lBKuhu/hemKjiXD+cY0ilnqE8XQ6QmLjvygZQ9D6umXeR/n4RCEpb+0gPtjFVj4GfkcnK
	 ykCoOG2wt8BN5UA3dr7Vmcv0IfVN4ilB9DI9R3jXQkygTiJHrdLs4dgATzpPVpuGf9G1P
	 a1Ambckhs0afvJcI6G7EveNnHji7KQxp9PatcZyX6ekLIT5BZVxivqdWVQBhK9u2nSRvQ
	 eM4jxmHFWHHaV/y5TKOImoq1QX5OfCdvaq+csHTDrXzdU1SMCOvk6EVh4hyssiNplSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
	b=D2hCiznEBvtT/S5YRXp0ZErRx8QvrHmSCvgdMXLo2rTiet8/8IUAUQDxHjxae5a9GVqr
	 YCk/9K9JWEJBuOFKHf4OEmX+UOGsTQWq0m0MNcUMUuKyoboumPcZvXDvL02xMU35Ka6gu
	 ixO8n+UNvnCl87rbMNNxH4eyKgPSa6eKXF6rKMdc1qhZlVeTGu/Sy0pBN7EvQU9v1MDlv
	 5g94UY8WAdRPipqbx3KIdh8aJKIkCz/N9+SEIX+CoZRIYcfBW4wsxV75o35dylPcZZ5xu
	 Abk7RNNg65BkkkiE2DI6UuOb6KShqEvO7M0bl13HzeY7qd8f40TztMtdep23UpZ5dfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF0wgXEt;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2DE606A68D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2DE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF0wgXEt
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-53dda625f63so876461b6e.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383571; x=1797988371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=AF0wgXEtqpjLeRwkij31g9zuODHFzyYXmgDspxQXq1xpOsm6Fn67Pw/NnMx1VrRSmH
         QaFxzK8LEVpiR7arRS/QqyzJAyOiZsbibMyyop7xYr0DqiAhHHlHVpy7qGbxqKbgBUZs
         80drp+f5oQtF6F5FHwlo2UuJLoqTSeb8xip0sjAYumcqu9aMARd0gT6oQ2zb91df3oN6
         BeWvP4adfFcGAgP7BAOYz9l2C28P3MJfudhM/Gkmy3UXO9L0g50sbHPo+Mctv6NPFjeI
         ScB8Hr+19jy+b5WnWy2qqMk/51yfiV5/dTXRSWreSp+8YD9ubaPiuexqnTo16Jd2ociK
         IcEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383571; x=1797988371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=wh/xJCi/cco1n9YFYCxZsrUVuDMvPXLYXBluPcV77IdCnZiJ62r1n0G4yaxc3pmJGE
         x9Dws8G951IHr77AqMYst9oVDP+/st3CinFcbb2nkDWqsJ/7G15EeVafRo1TA6YPMXAd
         /tRk9xLZj8lMqYYP9Jb5oCPfFVBYQ2OQJnwVfMujalMZPF1f+PrCwt1EIhoXKS0AA9I/
         ok38SY46Rk76EonUBBV+y9D3IV+8ntaKrMMGGxXHXgMHCt9BJe+g2UHLwjUMjDmnExB0
         UD5LPhXEIbHINmE/JUHcIvARfVpmVCv41+BeznqezHLgUUrJY7vR8xYugdtsN7gL5zkz
         OkvQ==
X-Gm-Message-State: AB4q+uFQVC7no3nhCN3Zs/YM6aT5B8FoS2JPJQjR0paf5mDZuDSzyZMa
	mKFEbmB2IqXH8xDfK36Q0AmGWIEpcPcOk3nhnE4LD8nO/8awU0jkUyLt
X-Gm-Gg: AZFdTZe0H1soLCpiejBG1Tu/DJ2f+ncrNbmYlKCm7q+s2HJfTtapmWuISmBTib20d5/
	WTXdjyALfaNBLiDbJ6x9VE3Noa+Cu7HV1QmgnZLQE3iViCImXSYW0IWR3Yot8csbL6Agcb9PeC4
	OWZx9zow2JNvTGRRGeYUgOdiDA3noYwE3nt78Eg6dDHUyBgoYbYmiIzgsahnusYH0dwjrW+6+6M
	qHi7VrR1S3EhCwJqdG2yQV3ujRMNvm1VURQEyku3RnNdWpU4GsuWe+dvpk8s8+VU8AnyhdsaAgi
	J4rPao1+K//lv7j93wYjq46OJJ69NsipkN1xhnprq03X3dATcwq9p03tMkdI19ymatIHJ8tGCvm
	35LfpMk+DRAemkoqb5HZsjx33aNbiLy2Mqo491qTCEpm3cVW2NLGdnIEY+oXx2XoW/6nFKs8y18
	J5UBH7ECZmZwy++ENeK3NwiNX8RmoJlg03FHwG9GU3Ok9GUzN8CoSUZ+Md1lGcve6p2K/RjHD2k
	szt4TBRHEJjoxUT5EzLXXEonqU8rOyrIWgH0tzSmx9qCVcvg3KHkEzxTYCYez8+qNLJXDyBTTA3
	KzWmegv/7XSu6GXunVexRD6qM9cqc2+bSP+crMeOWKjPB9Q3d97M8/WikX9DRmGxDDH00t7YKlY
	2w1mqkJ5hz+iyfnSVuX1CLD6ZlCTuGFf8CBy64eaBDEywCEbgqVoNKLdJusKdf9lhXg/NE31rqb
	Z6vpqDzdG6/CYPNAkaB8pMO65OcuSf9jxrGF73l4swgvpb7lMdp2EkrzdQJYJl8TDe7Gj98Ji7W
	5AU
X-Received: by 2002:a05:6808:518a:b0:580:5039:81da with SMTP id 5614622812f47-5824260c053mr553249b6e.13.1797383570912;
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:24 -0700
Subject: [PATCH v4 13/20] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-13-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

