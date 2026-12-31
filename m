Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678458;
	b=sLaRS9sTQymJlpbuRtkXMFRTQOUsKCZm4Dp9KkorzdMAydAiDDwc4QpK3pSEfm4Doa+T
	 JVlwOLR8e75FPwZWNFKpe35V2Yns8ziMiY8SXAENr+NLwEFN1j5E/klZybKaFgcty7YnJ
	 NyA92hWc02uRry3bM5OhOTWMZBt51fdbblyzMESsAEZYaSbZOLpd+xuhn8U6nKE6xc1Za
	 feHOy8LZC3LIF92Pu3y9HdLfAbHwiAsoBwL6603bW6oEmhtzS4dvZcTqLwNBa418/gU08
	 9pezDIWGcXiAAQLVVSW6pUga8a3qgBL4yZwjwxW61q/YYj2FXW2zHPpYxWDW+eMzqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
	b=fNvQRFZSIukCRPoBqoHBwCzLy/lBjjSmXW+hsGEvHRJUCD6BxoMfLbtd0g/moyv7Q4+u
	 5BuTVssEhultBGCO8wmA5P0PFqBcdQIX9PlSIc5friAOSirMf8w8GUJN2Pw8xvCQa+Hat
	 0I1qHqe8HDXzUB4tuEx9PEJk07iPer72QYLCY0++GfG6ry+Y+aSsZID54Zw0NWZ4YPbhX
	 XMSeMihP+uN0WUN+K9wGF7Y0Knx2Q9mUIjwh9JkwVicz9LWovcdik8GX8KFRSZD2B0DPu
	 OubnSLcyoZP+qkdztohxvQDIlnUE7zqQRHTjxXcicX4LfpdSEF/Ja966whQePyzh6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF9bDhSk;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE71606A69C
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE71606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF9bDhSk
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4b190cdc9feso4457522b6e.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678457; x=1799283257; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=iF9bDhSkkUyMweiXy4jz4+SjLl0gdHhLtQHeSy3iI00dHNi/m6BULM//S42bcz9Bny
         AoAVBLUqQSAkDQM0p13Edn+cDUq6GtevqZoxFKGMJreiVbt5pWZNl7Zr64m/wsRCYfoq
         sU7o31Y4eDP2gVLnAXGJe+frPUppjrhcGhF7I8/Fwwy5imLfWYM9qOQT3+LGt3XfRa8/
         P9C8yDgckx2D+L4VQfVl/F7YuTyvrqLUgptH9FlOVnMf+zUZUa9C5IqkL2/HunoXl7aa
         ozbKua1AkNvAMpAHCSZtDVqllUp+vIMkd2co/RHP2cqTf3BoZXCMt1U9VJOMgEoBfqBg
         1Hrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678457; x=1799283257;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=YZGPX8nhYsxDo/IPheyyfqbeZpm74c3Wg0CmcBK8K7i5/Jyc3Ugsh4mJeeS9hujKJT
         xhX19Sn22x5GvaM0MOQ27Hf2QrKzVJNmdyyo+6uAhapLO9PPLKjFfcP0lIJ+3EW3ihE3
         MmcI+CaksxN39PoNsqabTrzIQGEXf1R/pkK67xG+3IC3WuAswk88HlCwEnqgzkVWRCTq
         uTAK1mVOwwXmBtCz89yRUaDIm6yzWBetyLS7N9z/af07nk+KpyfdjlFLXfnLMI2jg/kl
         kjPmkDMxLupnmZ9ASqqLgpsrlJj4vXYgUQu5CPhwF/t0coYg12iAi+Wl47J1DFX/miU+
         2cwQ==
X-Gm-Message-State: AB4q+uFIsndcEgYhPjN0XD8CvL2a0K+7E3O2Yq5I1uMznjeQ7vRbLWSE
	nYjH5EkphxT8pmgZ56WEDIKGUW+c0vRk5GVfHk5MiYoJqNoOfQlk7VCN
X-Gm-Gg: AZFdTZePPgpcj2pyOUjPS55J5XifBUinSR/03XU27fxuG5UH5n/tftnb34YC2tdQM84
	ZgHdZ3GCJ5yXSKGLJdBZxILkqp+0V6gInjMAdRefGgWvOhoCThN8WwvXnTjahRMPsNB48pfqOQw
	1DQDzazqIyq4fYdFE0iDrJlkldcuo/MoMj8w18DBkz6XsRHjBzzeGqXajZibzRVc+dAyadR631L
	NK7twfZXoxcDgMqToAFJGZp4SfiRDHlNhPkDJDWNdw++lqo/PwAg5TU8f/319M4lj0vOqeTll5H
	42NC600tVPSaNYCBcqljv0Lvp6nd0Xcv51j1wjv9N8lKsn1PK/vMkW0PaGJW8LU6Uvjyey030G+
	zC5prcV3fKnMXiOO1fE3fuUJEdx54phV3QRm+45OdaD+TnMQQaGMsGkkAfQkThRuQQgck92Vgjy
	oE6W4BGI190dAeEC/carEErwKW+m0/MAPX2IEL9wDH8fZNupRCT6tdJFPH0oUKJUnsRZ3+kqqk9
	UgMVsY6IjmqkxCREQ0L6EGJyP3iiduhooTLOTdQAyor+Xgu2S/T/qVbSr9IC2rPAmE9CI2lEmOc
	zpJtYdoEwkjRyjomFi3CJkTC/QzAbh2cZSVEbMnq0vxOJyiVTAjsuTs1AVZsMIz8wwJ6UjrEtGz
	UpanEao0j/2Oft9L2IqH+TfEoLWzQzFMIctckTrmNiy31yEu/hTNh+39qBbwTM65kCBtKoOi2CE
	L2ARSuVoHTp9fV+1aDJKsva7Qb3szIIS0eWnLMWNA8pxip4ouA+PR4KmB4Pmni6DQQwKUghwT+N
	wE=
X-Received: by 2002:a05:6809:34f:20b0:58d:17c6:59c4 with SMTP id 5614622812f47-58d17c65cc5mr10703317b6e.12.1798678456829;
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:39 -0700
Subject: [PATCH v7 12/25] i2c: cadence: Check atomic transfer support
 before enabling the clock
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-12-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

On version 1.0 controllers, each rejected atomic transfer leaves an
extra enable on the controller clock. The atomic transfer path calls
cdns_i2c_runtime_resume() before checking the broken HOLD bit quirk
and returns without calling cdns_i2c_runtime_suspend().

Check the quirk before resuming the controller so the unsupported
path leaves the clock enable count unchanged.

Fixes: 7cfe1a45de8d ("i2c: cadence: Add atomic transfer support for controller version 1.4")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 336e25ad2fed..eb690aa16d17 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1146,16 +1146,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)

-- 
2.53.0

