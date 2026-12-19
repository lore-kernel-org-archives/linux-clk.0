Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720126;
	b=3ndSfLU0VOVgpMp5uE8j71tx0cBCFTwqNAnUKQhlxMyxva1UZyi0ySJhHviM3J+Cu71X
	 g4ebe70z9uNlGm0+4iuwWRi9OpnJZ/kgusvJCUERladLXyWB0Vvyppx0cNBttwxRbX/om
	 PRwYpl76Amc40F0Z9nVAFDbjy/zGWY1jKA5Z7y0/d6bjSRPchnU7eGhO+uyPAnTX0L6CS
	 pPtbO8gmS1jtfIKtj7jnJwE2MOT52Dce4EEycfr1/EikqRojoOcx4J0bogLzQfwzZfgI/
	 vrWxq/iuM9lpazLVASxqdzArDq5gl3HMdJsRe8NIcUC4siWPgvIMlgIyla80Y/3AP4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
	b=a9xLttRsDo6VybocA/sYvlMr8WZMhwwpZcWO8ILE5fngBu21HIcWEITh5wtCV9r4CdDh
	 ze3uc5MGiOsrtBzLDH5gwhM934SCNnbnKGs8tl7lYQdEEF0IvttiJ6aeqmzgyp4AB1gbN
	 PBAmCo2gH5FzIXQr1HA0RpmgMqN2yJXV352wNmWQA7OvP7ySq1VUkJO/EBy7R57d2dJzl
	 vOoawlkLRl8AVP3hiDHZIlMa2lQ/hY9Ivc1BEwFkRavSvFiQDzQrpp1hX9VRgV+425b88
	 htuVWi0EDzEgnRO9CLWy37oYqCAb7+uqKnaNFpMp9CropRCjNACO7Uaw6L/ELHK5Vow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7RjlbX7;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BB7606A6BB
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BB7606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7RjlbX7
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-486f013db83so1158243fac.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720125; x=1798324925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=z7RjlbX7B95XCIxXhbOBdL/9CBXbiunGl//6kVGtNGTQRpcwuRfcQTsDGh4w5uDiup
         74zdBHkeX2PbzilFNzn16uovbwG0lacopEtFcZiE8WFTmkVfGA/ZnNZ9NdmzbnobzOL0
         /H7Jqufzb+aRzYQaRBIuyvbzOoL7guPbzWPELgNG/yjP7C3MUDNfkudyeSx5cCi5SMfL
         +MzhyowZsiLJWhlTdbiAy8l7G1jQ+y2h0Rqgy3rKEMBAN/mUN+VJkxswGen0ELgKqruD
         mcM1ZYAoRzJjpGeyviuN/Myj51TcGxFnfZ3kFYVSfcYzbYtEtuovAl85lZZ4dX8dro3N
         oxYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720125; x=1798324925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=R0LOOXAz6eNT7BdMgyexMX8TrxyCRspqxsok8yiYYE12xg8fqN9gbkfRZZwaeZlqsX
         MiKG+aeBUcTGDiteeco8Z4gMBJ4y5QUfTZxIUKSxiacXPFYK5maC+f0UQ3JCMK3hGPh6
         ix6MGJtycp3/F8oS8iK9a4P6PJfzNUnooHThVQMSx/FLWmJvbPPEtxp5gpGMsaw6/QCK
         6Sp13LiA28Rgp5MRe7mniDB4nBwfdcy9L5aYXuFnagUQN33ilhDKycPKaqjVLygsiM4Q
         tV8WGAkK4xWS373Bx+CKF4a7FVX0hLSNFP60DMM5+AYrdv2kPhHOUv18hJfMl4hrDEAv
         nZZw==
X-Gm-Message-State: AB4q+uGpms4n7ivP8z/f/7uNe+A2T4tt2lvpTxhLh3MHpUdeYIVWW4A3
	5fEQ73ax8ObaHeKSRVZqy1pfUiebefvV3cgVk3cCujvoNelcJy/Ov2AE
X-Gm-Gg: AZFdTZeM3jqqeoV5nq19TleVisW5DiCiO823z/kxSFORKdGKwND7hTyICAR0quX4R0r
	WxDyDfkD8PeKKFSuy9IKxK5MQMjsyYqwahxS/HTfknpm9RjPv5ty08pn4OoOlCUMrqiZf7RfFoM
	2Cxo+/yON5o/fEoC6MMyOgIvwMwc8Ze91dhpPiUVejDjFCxjgvjsyesGN8KwmBGWxdFLXmxBKmE
	PVgYdLzfguzLgtOAzKc0gh4wQdxrEM1OaqMCSNqrV+Nc3YKHS873WwhV0heweV2E6DJZMeJD/8Y
	vz/EiAhCRQY+hv12FzFHCc00hi/aW9flyyU+WyOqvCoq4Wa5483PvGMxg+KvWsgxSHC8YugYRlz
	2ysGEapfDWIn14N0VucT8CaTgTpTmakuZpORX2p+pyUysO6rmUCxpMXo0Xo8YX1yd+jABllNqfR
	zmSi/SwlrHqbhb0vrKAtJN0AP0Z1QsNTaFR6Nta5s2Iqb2t+coy6UlvAmRm9MCWPpxeHDjOEOjU
	JJE4sP0vSo7JfeLHNiyPJUQKdcTstLXFzpox1unEd2Y/VOPrpXezwJoVyNusq6RapUOu5v3vca9
	DzMfF9sFKXdL10mS8wIL+iQ2UIhoINm0kEcgoib+hewh5uXHeB1WgW83Q5JUJA5VuRp4PAvASKF
	uHVWMvcXlYTV+4r6W1QYs2Pc38nCoN3hwv0KQueYuNpjREaH0Ns485gc7t9r2Ffqvgbn0CQXIDd
	1/U+UXJU9CErQOBrzPdbiVj+2kt1Dgkwa1xDD3jr/wmyVlsljRrGAmZm+XBHAIaQAXukKQGR4EM
	53/
X-Received: by 2002:a05:6871:c017:b0:4ad:5c5e:5e78 with SMTP id 586e51a60fabf-5126e437ef6mr1780659fac.36.1797720124694;
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:46 -0700
Subject: [PATCH v5 15/25] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-15-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

