Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720120;
	b=ip8vhaAQGDoaVGgT1b9BVDZelaQsn/ovxDuxZdE1danQJHkHu/SyjAORXV0KIeKZuyjp
	 2FL3UQg76eAGC0SYaZZdeCTGckjjjdI8JJZlzDbyhu2I9nGh5Od5hZ9ybfDkuj1cNTBTJ
	 Om7g7z0Rmp2A8ZKzf/Qkhx9iniUb1oYUErRmOrkbb8E3b8ogj/KWel8B1HljxdtgZT0Iq
	 mTAddYA4KzvC/Y63HQmDV6YkOTaN+Xjq9PL2WFcwngiU6238thHvkqqkSxH90aJ/IooA8
	 iMXqiVfTMw4irnHW6iPLT+wn3mZoMLt+qIg2RPazuSGyrT4w05RDcxOIzr4TNngV6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
	b=fl4A/Xs8gG3kCz3R68dkzUNjyPy62IRFuHQl8P47NCzjxgn4FtqhlzY4DGdxK6SihP4N
	 lkT6STNWy1NmkbyVdYXCCTE/JXexa9+jqj9Y1fUQd6s4hJlUhqteUleatUd/Mfi9AAUQj
	 YGZ7LP9HrnN03RutCz3x4a4fyBTSh6avti9CmES8X7iUy250EUn13aj84kKvaNViKtw8S
	 MQ+marh/KE9ZLiZSnScuaZzAsVMK836xvAdK5567kgE82lIIRMrogtuvf/cRk9J8QYInG
	 kfrt2JIzU6ZKGGDuUscD69k23fP5boN7OAvwKrdBs89pwGPqZ513QuUEhD4hN1fv9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnR7FwxB;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64654606A6AA
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64654606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnR7FwxB
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-50e67eba848so1422818fac.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720119; x=1798324919; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=tnR7FwxBma98PXSMOhyWjQBnYjFEUix5iNvdKINnlT0VKj5/CpgFUZ5U4iUqRy+OQQ
         OPrIHbqtels8L6iv0sl4ggaUdFM7gh0FWrjAP9DrxBPlPDOVMkAes6AcGRysvH2HzOA9
         b0z7qUX9LS4pyvyUr39HhmHTSYmZk2rk3/BRkiJSiHSkOYtoGX8X8N8s3i7C2JBzS5r8
         P5XIh9EHQ2JpRribnzCBBquYKSBjWsEQbiP9ZWWUajKOmT4RIvst+Y3E+I4LzCP/neRE
         qb6KpuFm1SKEvdkW8qLnBiN4McU5DEE1smKUVfnSgHtJNfYtdkbYJDe4BICcc5l+Ztrp
         o5GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720119; x=1798324919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=QMm8qNMhQelqM3tZrHKwDNDI/qA6N0R+ZvTvFhqeebEU5bRaUUSC7iwU0bn1Vb/0Gk
         m/RFFLvkczPYTj+hHuccFBKGrTnPwl2Nwmau05zPLTWOstroWNBfgXAhtDWfxGdmA1RS
         fpDewB2KZ+bSTbwygfpRCg6ziFxAzVc9CxcXepcY8L2H35Cq6hjPzjPXJ2KC4Fx9jris
         uCzcY5Rg+d7wIfkKcveua0SjBX7a+OBWQwQDOpG6kkkiXkloalgDMFkdUYffSTBOhK2F
         AIxZ4J0tnmGpBkEmQRoL1n3xiTp/kqAa0cckgXwzZf51novi04ACx4kG/yv7XlG6YsaC
         GRDg==
X-Gm-Message-State: AB4q+uFxOiysXudkYVRTBk6hccdlynZihDiysHBvFAmNDyE0mSk7XCor
	ebzmhrFo3I9UVq8akdHKzXqeNRxRPQLBaVHXP86ZjqGezp6SH+8EFjUy
X-Gm-Gg: AZFdTZcW07gEwpKjQI5E/ZSKtc4yBndF9dERt8hW9/xSxqd5TAt6L2cVMADbJbtgDGE
	x5Sq1gZJ73DS6VF00tezjwM2cw7CahURDeFpyAyMGYRKEtpygrqrySzAnvy7+Aja2ycjK37LNfK
	ozaIxIaR1JfrmJvpLvrGoYTPIFOJPLZBFwRAwxlMQN/ifUNngCkkcqLXv0Q7kNFzL34GCgJ8xEd
	LD+228O4GNQxjLa4VGSEtiyA73uq5HuvceLmRceJXiToisCBfo9Plh0MpTFAdNIbcl3P6vodlYl
	DAQeuWyw0cMerAElEDu2SbTfwG9sgacehFT+pMbZtzjryPNY+WEe3GqTj7MrlWikkxBV/ERYpAz
	ajmybax7KvEFf0LXUTz2ZbCX8rPTO9nKKiUKsx6KFpUsOQ2WjpCmFERkymNDP/Fe0YLWcrsxAXF
	QvJ0MDTqtEl8mCYmzs1aGLDk/ScuyLVy7GdAY+hJyt2rNMQUjZFAiFQgZUBhLMty6ulUEjQ89BZ
	gUtIhUSyoWFVCX9inBx5k//C4GZ/Ymkw/m2sf7XI2l3q4wGep38i77BYUVOObQ1MMMew7vChpdT
	6EEI6YoiT0P1bEiugFQAIuL72AIemCrfh9/K4PfvjNrdaQS3NggvX/dBnpPGRVYKmYe59wy+NoL
	qwXpIMwMDAcbdleuXYtim4gZ7eNzCyT7MvetxjE0wJu7Q19n/Het+G7Rcf4viVg+ALA7ZkXS3d/
	TODH4kYD7ykZQR4uq9THveHiaP4pKS37byQmKRiS0ydEzCkGoN9TwaxkIOuQ2Z7EOfcSOo/UEwS
	SFK
X-Received: by 2002:a05:6870:3276:b0:47b:df9f:6c0 with SMTP id 586e51a60fabf-51219ed0778mr2280014fac.4.1797720119474;
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:42 -0700
Subject: [PATCH v5 11/25] i2c: cadence: Reject input clocks beyond the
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-11-7134c0b13e45@gmail.com>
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
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

