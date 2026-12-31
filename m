Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678457;
	b=f40z8seKXrfoMOEYjKxrVMjq043XZpkIF865zzr8xcL/+UucO0B1uF+Ph8ioGdw3Zkg+
	 sz1b0GI8mJtYYvTtxhMKDVX6nGLkye/Gil1UqvtrpEjjHQ6harZvPOhRByvs/c/Xshrq1
	 VVkozaimQKewNQgG1D7NIcjxg1SX4G7Dxwh/S6VL756c+vcQE9y8SmXfd+oAmd2qpNjhG
	 Ahi10M7w248VTJkW70MS5r5Y5iLwdYHefc/PFlPWYmTRnOoIdD27U/z/X5PnqIsVvC4MA
	 /Z9g3WtXIcdyCNmOny+DxHM3OgUj+1GflrTB+r1CCI/9Hp8J3e8hYFAE4+0M9BKEEnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
	b=o/nHf2vwDbyUoyyAhVso4towyHfsuxWo854kvWQoY+RLvC+0ldaDdrRI9JuCd4WUfTuz
	 nFAiz//jrj4PADYuBZVPM6oBpXFD9hUsMAA8wI1xHtQ2Oxq1IaelvTlQcv4DIjxRAsqsz
	 k/OHuh6fiZOVuvdD0EBRxXaOFJ9j+nnF3lma1akojtoqCoaFTGfsuCYlLoJn6AuVrMrE3
	 Q26HSFekA9hK6OSDOBRgdoUmUYVyR5Gp0W3SghHNk6QkXU1+bS24IQ+6k1mhPaUjvs6rf
	 j/my2pzvUZE/AEfSoerv1/9rpz1L/WbOLYBDOyROrJJqGhvwUyxfpr1j93Hf+cUpvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhsNFBGT;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D162D60A2614
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D162D60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhsNFBGT
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-53dbe9b8d6eso5402884b6e.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678456; x=1799283256; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=QhsNFBGTOXM6l8U2ud8cTpZdhzx+jqgE8L1ZQeOx2vfeOA8BuE2IvTSb8un4bJQrNl
         irScMaYYXjgunN5jRfbJ9ch+JPIbWyjL0nQYKgzZJ90MJK6sZTfN3g1szL4cte0vA9Wt
         Uv1IfB7laf0iWIa/IK3vLYuwgw5pel40CQrqzMOVG1AqH/boIul9c+sMM6prbu1dTKOt
         4ecCuNPOkD4YpmYvY//SlRLlzuSidfBCrZspmkEeARXipHoVxSrKx33izWmWZIm74N6e
         ATCKcDnvto7xmOyFCmcnLpYwSJPpuUwkWrupfkZqnz3xDQS391Btz3/tVWTgmmawPbFl
         PaTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678456; x=1799283256;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=frlcbwfRwi+rZ0XiId6mXU2w58e3JuJDPf1n/FRMu4QTGx+cseO/0cB/CHI93Q49Y9
         RNbaoVWjUft8pJMLo1q5OLYXHF+Rhl6nYxsQxgygYYghpW++l2JpXNLkAJLSBT/2exp+
         zvBfSp6FelgY44Bqi4YnfADI7aa3T8mEg9va4gaffKUHX34HvfknkZajbuUlJzAtdw6h
         TsYBReAz9tpLKojXOxI26gYvarmuUGX4XHBFMeUcj6eFJJDSt0hAP+lLTJ10N9GYRQvg
         +l9HKMIguCyu/3iDY885+97e6dMxextu2Zj1catr4X0a6YaNzjmidNOzSnBWSIyTTGaU
         UrZQ==
X-Gm-Message-State: AB4q+uE4od9gobyZ9zsMLxbpuZP63eMFGMJ4ta9Kov83QY7d8uJxkaYI
	DvacA8OhsYznd3M0QShGt4ecGbpUYdBu2Z9FXamLryCs+xG0dLwn5qZO
X-Gm-Gg: AZFdTZdm4LsNAydmmvVjnJt2yVoWrBlY4+sMWfJ81pJq+bN08Bv7Hko5e3F+TMftw8b
	nIEeegtmjyyRv+c5Hb7IPmakMFA35XGoSjmfLFWlgnzz6J0dXvnFAZRkOcEdOpHE75Qe+4xXiMq
	ieP72cXecuJ0Wj0IRVpTe2mVDRs2Pa0Pod7Y+C/n4xmV+1xhjS5SEIgUV5pg8VnNfVudA5GVIwn
	11mIKAwrTb0rMw/kosIAEq2o4ly9mNBpnZ/KofDzQsmVvKnlRisQ2COJrcaHx1MOjwTH+5MQL9P
	ZjtBazugdATPB3MFREsmyYTTtesXzq9pEWLwTmSVQkKhGskNgrISTAILh7FxQgmaJhiD5CVZn2B
	cJQbfR7eC78Cr3x12RKP/D6nJO2BRyb+cmD36uS7A7Z2qob4zg1GaVDecnvxL+FehQGit1JrOPU
	1NrMNn8mcvcD7j94f7safjIsMaW/sXfdzz+jQmBXfhS6VXehZQKqfJOKfw5xojqMpC72oz0lVQp
	F43hgxBfwXRB4cSughW1rQzxO4EuqOA9PWZpW0unCpoVuu3owrpVr/byXJxURocprpZiVgpghNw
	sksjHXuOCC3/ofAQ7RqR5oP8geGugdx96xBZToHyo3oxoOjaA1p2yZZJB7hU9GHoOgCoKw5bm7K
	lizKB8Wc2qwFNhRX5gQuvlx+Lp3Ocb8bXg1PEIP22hgPcj29MTIyKDmQc9uvM7gfmYQ7K+dMMPi
	whEYs5fNGuhAQMhwejApujwf0fnXnAtUj1oUP7EcGiOXCoPrd1iV+iB7OMz8FPFD38U+6gnlHZq
	Is=
X-Received: by 2002:a05:6808:2203:b0:4b8:46e3:e223 with SMTP id 5614622812f47-589a2d2b1a0mr17993131b6e.15.1798678455816;
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:38 -0700
Subject: [PATCH v7 11/25] i2c: cadence: Reject input clocks beyond the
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-11-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

