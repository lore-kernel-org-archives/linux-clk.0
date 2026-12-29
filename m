Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506109;
	b=g50cipVv+LLDT0y43YZN2WQMNQlQQzRDu751oNXdJ/+IgawgAv6H7BXEFHqPWPwcPrdF
	 fTGe/RcYsvGAbCyffge6KtNZl5DoNu4WrB4TVvHWI2EWNa8MIDmUZZErV5Qn0n73NGEvW
	 A8VHC39bJzOJN1TL/pgnhxwTDidqySgr7Ost9nsdr2KPDOif9wBBPSzjrUfvC/Ljrj5AV
	 O4Q+OPcUjpMXQoN9Uvn5XoKwnVEYnXehEtPfnqZ6rRyUTAb3A7d+Wwf5+Hk01e9murw32
	 XTKgE7C8SUjFLNqPA349hqahn8XDvUwHj1zmgpZ43z4qgzgYrysbwRktvWZ/3REY8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
	b=Zn1BYBN2SJi/0evf+5YEXpoAq5qC5drgKHb/aKoedy2sJgSs+udXbhJlogRMy09GkXlA
	 S+vvEkCBn7Yh1rFHGZ52FpXMjojophmOVGMWz9DkJqGdYc2jnhOGL8UiTtWEdsSLodbvS
	 W19SKh/MXca5uQ2x5rVf01N4jWTvjJq3+YePCLDZ0/m/epZfL0TT4txPaBQV89X2yArWd
	 tPd43Xl2PbLxy1ursXQPecyav4J/NKiEM60hPGDOuUi7JkJKJNJ6/cAu1IxXAxsdwFcrM
	 6lk2+EeO52O/gGzT3bYx1f/bavfETFr8mWmYePXH9ByySJ2/OgoKhogdi7QQW7PlqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk0DMI+m;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D333B60A2617
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D333B60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk0DMI+m
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7324cbf4783so3495340eaf.2
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506108; x=1799110908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=Xk0DMI+mrkhGGPKOQtTseYSWcna8ZqYkVmtceDewRlp5NRxYMrLOXFuvmzD7OnbvnZ
         GTYBuR7D4tOca692T3fNQr5ujkhsBmgGnXinnfLoWQ/hDpoVxAjf6j6SzCoaYL9ovOGv
         QdZAjLj79H2TNxwKbVC/QSgBK0PBbljBlTQxWhvYPev8wZqgyRWzmS3eTxaL7Uh1DjqR
         dcLVBuoz3MS2/WyPImeM+PI7QoozqlKCoMNN74K1bRI13eQwSBkC1mDDGsk1usYuCnb8
         r9wHgMYzQ1FM5tePD4k3eFq/d7OLRNjKFcrqDvdAQSm+u30twVsmQmV/0B2F8dLz5d4t
         O9zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506108; x=1799110908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=JEanRLWFkekvh973ycN+HKPXtxVRNTdJ7ACPMfXiLHCXj6yuAQeGGiWfA2PQTO8noo
         FbqfwZDLrKEaJ8mxcQOktAqtOZrzDOA00iFz/N9YPs+uROGC6njmkCEaC/Z8e19wsxvO
         f+BERXlkkcd4xZvkYbUwO8Ei3rzO4jQMssRKgVS6PWMCHJA8loTAoQRiQ5MlDiyOUlAp
         UQeTuKl3y+qHbEKjl04y9dFR3mFc0bQNKamfUGZzY1xIz0VkZ+qdFEvFA9OCgFZ4lEn6
         /sbYG1fXYwIzzR7RmkH5S6cjZDnNyHVms2iDmRTToM1hj6lQ1ur/MT+PhNcAnmHRMlxJ
         3hMA==
X-Gm-Message-State: AB4q+uFRxgqDNv1obdHN9NC87uudmMBzX9YfOWuRDX+dvLR9K3E2aQdX
	hcAvweF+aFFtEJj021ki5MhUvwhTNKHryey2pl80NTqNWkOPIgRVB64B
X-Gm-Gg: AZFdTZcvtLFO+ct4S2NlJxJDNCbpFWOHK+ZPjXT9ZOys1JZKIB8Yzek1CuBorkBp+ES
	JUMQlgbFRCFHjQL3DtY/mgCilsfRYb4lpo3KRCiFDkVumHXDjRkmpAu4FciEv4W/YwAQLTuoUAt
	cBdlEMMBu/QF2XEKhB6IbahTBNUfgJbXPz2leGzel6M/XrXmGpKnavNiz0qHUOseKYTO1QMnYpE
	iXZmfpKpjVLKdvHev45UY5MzwKlu5aHwVvpZimVuP5wllPcgu5LIstTsWgf8D3rEwmzOaK8woj6
	PmF/j/VHGq0JZUbftKllr/7pWVpvRTtFcHy77BOreFnGASsenvgAqUXlA0TPbXi0/joa6KF8kLc
	y09OePbJ+qnYiupZt/MEzrOU+PhMHEpdZguz+T2tmBGHdjYxup1dbGOPmNAwPaMjgz0im4w4Ska
	685LtqNVsUPeEt5t0GeYPHPRnRXQSDbA/CvoSGLefl8aYpbM+Of2XLsIbnXupEwUaOKMauit/St
	8WiN2XDQKHJ2AnjGzDI2emoW6qg0uvke8OevXZlerO2I9XIukZF0t5T4D80Yc3jkcGD3WX8q553
	/zuaB3f+RJsKqyAsx5mES+WNk3osltIhhzyklmdrKZvEPMNUJS5KVGkm7WL6smtogFN7rhSzqAb
	gnH20KpS2DzkCSN3hWao8Xsyl1+DU882zqbMylnDe//oYEvH5MNi74nqGeVlE06KwOZM8eeGXKv
	xHQtU90zG8p8BTMgHMfsP6GqlyuRT7TzvsZ3ZPNmcxWd/HSEZfalZH97b+DcMmiWvP2h5gZvMgJ
	5uL2Q==
X-Received: by 2002:a05:6820:c746:b0:734:6432:7828 with SMTP id 006d021491bc7-73ac400296fmr14736586eaf.31.1798506107898;
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:18 -0700
Subject: [PATCH v6 11/25] i2c: cadence: Reject input clocks beyond the
 maximum SCL divisor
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-11-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

With a 56.4 MHz input clock and a 10 kHz SCL target, the controller
can run the bus at 2.56 MHz. The largest divisor would require an
input clock of at most 56.32 MHz to keep SCL at or below 10 kHz.

The range check rounds the required divider product down to 256,
but the search rounds up and finds no valid pair. It then returns
success with both divider fields set to zero, selecting the fastest
bus speed.

Compare the input clock directly against the limits before searching
for dividers. Reject a zero target before dividing by it as well.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..336e25ad2fed 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1254,18 +1254,13 @@ static const struct i2c_algorithm cdns_i2c_algo = {
 static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 		unsigned int *a, unsigned int *b)
 {
-	unsigned long fscl = *f, best_fscl = *f, actual_fscl, temp;
+	unsigned long fscl = *f, best_fscl = *f, actual_fscl;
 	unsigned int div_a, div_b, calc_div_a = 0, calc_div_b = 0;
 	unsigned int last_error, current_error;
 
-	/* calculate (divisor_a+1) x (divisor_b+1) */
-	temp = input_clk / (22 * fscl);
-
-	/*
-	 * If the calculated value is negative or 0, the fscl input is out of
-	 * range. Return error.
-	 */
-	if (!temp || (temp > (CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)))
+	/* Check the input clock range before rounding the divisor. */
+	if (!fscl || input_clk < 22 * fscl ||
+	    input_clk > 22 * fscl * CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)
 		return -EINVAL;
 
 	last_error = -1;

-- 
2.53.0

