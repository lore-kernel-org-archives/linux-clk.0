Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678461;
	b=mk4KiNRqt5QrCSz9Fd4ey/g1hgbGiuxOpuyQb3aycT0jc7ZSCfB8QjPX8/vevj79jw5w
	 YXzlivQPaVDmdOhBE7nZRAO/MQKvEQ3Fuq937GpQXWuIn5VGP/xVIuXYyTIBiUjTzP2UM
	 zlG1W7Xh5E6YMYeiDf7lwRldme/JPvTSm1/HZRTpiOl2M50RxvR3XMrNW9dbz/XIO5t9A
	 kE1bBm0msiczGY5SVTbBlX2FLU5E2bLzHsXHOoJPaPsns3FjqtLvnGqAUDNFxrWy+2XYE
	 l5DMJ3AxLF43F2TqQ6qiOW8CZd0gJeGAUhqkdTdmA2jajb4Jgf/K24d7J4ZzRvuSbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
	b=47zwUt/9wMz8KXZ1tPn5cspGmnWwR/abILjpOH/D/NP22l4F54kpOzsFjQDhIIAXPpkK
	 tdWt72WKKysiCHlklW8zoe5RWD6Nv2DRJ+dV5DhBHkWyWydA7aCQHF7e1ILxEQGBx+kun
	 1tDj+XnjZgIjum6sQrLMY0qNv2vIkJmniU2kKEqeHLxgR8VcvBQsJGXozHIBJ0Z/8RxDr
	 Dud1wHwJFLI9rXC0Azl34h41BfyF91GB6mqaYK0+qZ5WTSSRlZXkksl3UM0JRdpv/RA0N
	 tccnjKbsh9rpSXUPypP5tSMKoQw1bTU8NTv1fhysgv6Hi8GVXVhG/PRxVPiXN/c+qMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZPPjkOa;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CBE606A6B4
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CBE606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZPPjkOa
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-585faccec3dso4480945b6e.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678460; x=1799283260; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=PZPPjkOa5tpilI2AxSz1Q1waNnKi9RUeisFDwi/SWs8L+eFS0o+WW9wD0ilJqlqbkI
         Kdycsk4Tyh0cd0bo+J6iZu8i0m+T2fzBPZp4RF7BN/0qfFubLosVpU0i4hgRWYPnabXW
         lNnyyhc98+jCbpwVOUwRLUfHNU39zLF1FBqvimbQe6wwoU6d8jjglyteru7M/9qrz5Nr
         OlSPTCiCwabJ8KRgjpLugxz6UpAWjSfAKTf+oNnWGVS/BQjr6qBvNJ8KKyMxmftXkgao
         bteN9qx/FwecabhHMSa9IK79e9ag3BtTeZu+xnsfQ+y50pjbXbVxysrrgh/m3aY8ekzL
         6fXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678460; x=1799283260;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=UAdL7nuyDFO74MjXxSDnMgJd4LONWEBopDRWS8ki3+kYaZ6v8ALzXkFir5LsZo7/jP
         WSr7Imc0p8YOaMxxd2gXLpJx0GzkUXHQQdFQZdwsqbL9i5LeYg2ISNVVfukjoL6rhnCV
         bbmqriCTXcDO1bdk5x6x+ivkmKTCBlxrm9ncuxyj4rMrv0Jdx39hNC0FYYS7pY9KzWbn
         Ml4DCpOmRqMGpdHi7I/j4Iwq2CY+a/zJKYYflSrnLtdBj3F/0J17w0Z8ez5VyhvS3Lne
         Xc0jmPP16RScUyVx9dKAaJ//xLV0bxxg6+gaij8+HcMSVLvY+s564MIGzrkdWk7dyz8n
         mUig==
X-Gm-Message-State: AB4q+uGIsKbsITzD27X+vhUUXJlPuI6sOB2JDAUcp7UiptcMVhrxvt9T
	kNcQajJ2/UwyULoKVBl8fMBJFAQwvHGLyhqRKZ2otC66G2/Xa/KQza9s
X-Gm-Gg: AZFdTZfUp4prai8+emUXTlem8BTtANyw2nFbGD7ABvyEE8gtd2urRTz7h/VQayYaxic
	2Jzpirh8QQ9g+LCFJFSai47onG/xNS7rYq+4m7ftJodcC+KCvr6NfTSv278T0C05jgmNYVxqIme
	eOjn65gR8dKYRn7mu5G3EC4geFJ3jkEShWNfvco/rf5jzb8qnl2aqhyLoTRF3M38CEcE/BIXY8d
	ZYH7YGS0X8SLUZGks8mSSc8be7yCA0Jm6iZpLCdVFVRawiWPw8WKrG1Bl1ZkHNga5USGV3go98M
	s4I+0QvUOBYJkgOefiMFHkcvifFXF8jk/IeHV5eAVuk95Ylq2+FIJ/leFkd3TuneDabsUXmZ9zF
	oh3k1NV4i+QFFK0rMnjvbeb6QnFLY+H4gALK/Wkykqte2Vs4lNP0RLRbFZSM1/9hnG7QO59WMT1
	eg1h8OzPIMO3Y7adu+cKomsdutWJRbHz7F1DJimyTCoyF02KnkJqUS/CV27C+BbWWF8s7fLK0KK
	T4dWRbhx73PUJTsrwGcWT12mkYx7p0/91bNyWAZQzAnbMD26Cp0LwkpuExkS8AYIRzrsxVRwoFe
	MWVppJqghb9SnYYIvN9MnEG0nwJ1XUw+72Iv+7yal4yytFh6tSca6ziDIoNn3yrhOBBEhi0NwrV
	DIWoLLOEhnAg8UzqEaqPqzg2nXLTfRporNxeGVZObO1McuEhf9ulYj19VwdZsYjjpvPghHVDkCD
	qn/8L3DwfojynYaFZrCFmVf/N5mYxjve0FtI4/NU3dznIm+yzah1dQKXoSLCsK/UKp3gIiFn4NR
	Fw=
X-Received: by 2002:a05:6809:22d3:20b0:58b:eb53:cb79 with SMTP id 5614622812f47-58beb53d310mr12461324b6e.66.1798678460277;
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:42 -0700
Subject: [PATCH v7 15/25] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-15-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

