Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506110;
	b=W8p04FKqa3x78YSl0xR5aQE8r7RcCIUK72YA/kzt2TFzbXqoXx+3ADRfvFJfdVp2K0jk
	 NKe6Di06eyKGNcdY5VWTL4NYqaL0Q1NjSToAOdoBmjmYKH2XhKkCM16nyOgbia6JtU5jJ
	 391msl/ZS2NW1w0V3RFOdncsoK4sfM7WgCYUQhRprhn1baB31TVAxV0u4H0wEn20tmF0H
	 5uz7NnavgMWIecFXHagzuMQm797bWbazN7sn2/W4TVdpvfNGY4ichTt/BEsKWhJyU/Mln
	 R4sG+L1yJ3n2INdlR7YDpvl/Q4xxLc4gVxH1fdMlNG47rn3e55dz4kaMfWSQxWjgfhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
	b=r/HI7f31aolXa5VgKyFiyelcrnKunjzL+ljR/V5LZ+22VAj1q3iJJdlULbBGDMsvvrfm
	 atYTZWN1vERAWOjx1TxHGWAGwwL2EXsQ3rVEMqnwjGXbvzJmJx1u2OoRerI1KW50DR81J
	 +duXQevRyW4R4fM9M+aKW/n2uhrLUwsNMwzXC/oeFwOtuVSiYbJ06RajcnlCFjs9gv8aj
	 nFaQ+MIbah1saybtHDQhH2BYHZ4sbmoNcK+Ds8IFSKGB8Y6yqPG8l+701jjmgN74ZEltt
	 VlnhGmbwTG4L1chQLOZEr/Avqmp8iR2mor4vjFy0nJD6imHN3GXBWytbJSUyF1V1pQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY8ToApL;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EA6606A6AB
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EA6606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EY8ToApL
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-73d0b393271so3263745eaf.1
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506109; x=1799110909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=EY8ToApLEY3hIc5Hl6b2tI5H11uxHYLgrTKcKCEJw3K52I9V3stbMhA5H2njLiac5D
         2KWGJdILZ04CqSsSHuU+3n9krEmDWMg0Q3mS8t59dzuM3TQ0mtV0rRNcS+NuaNd1zp0v
         FRCz13P1aAdDnpxXuYii7qCU9Q6fSIzmqUlt5NVU04+FTUwynQYTvwnh6+ouIBR2NoyZ
         lbw2GWrN0XC/WdQfz/2smQ/6U9d1Q1katQXyipRIqKjT7Astbf5VmCYfyKCNU53DoADh
         6VHdkSDm28h0YOVUBtDxIRVvM4Ex3nbwsTSnRN+Sj/c2ll+WnZppX/Iuq90Im2Oxulvk
         0gMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506109; x=1799110909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=IkO53lhDDYGls/obVnB1WYfzwk1oQ6bnFHZmGRkwrKPaOTri8kRMdgTHS+2nLhNILg
         OZ5yMhkq9/dLsl+tmRT0Su107grhPo2wc+m3F6q1OKGkVXFST48mAydsm5lcR5UifGyi
         NuHKXV8tTYpR4udVCrDZEgmNuCSlKR4UcEBsywxIGwEuiWXfC/KecV4VKu3H5SgrN9ji
         lG18J3Wcle4IFNkyuwRaf0hSEKD8B7RlDkg/X7+vZ+arTV4J6HqbI6qbAu0MgK0D3lUW
         Pxok9vGLmpZNtcc0y1otunGEURhVdw03swPwmDWz5+87JL5ZO/WBxQgz/rRaKYkJlN7p
         h72A==
X-Gm-Message-State: AB4q+uFapgGeU3NiJUGxuG5QNGU8Bo4aec4vbEevUERoSUgXThgroSUT
	nd6+x3CgS2ZOpHzbtBFr1BE0EDS1GNL4K7wssA13SfUyv2/70bUcdZWm
X-Gm-Gg: AZFdTZctJCcgrvzkk1oZJQQa5ZUVTWRWGVbpoclChFDmthPJLvxftbipREVJ3UDXU0r
	iBYYuVRbTy1INi56t0OMEBws75Ld06YkanUUo6ZxHufXwqMMSjTQNeW7eFtsDMRWy5IJ7cf0zjz
	wcT1k4a0AMSUtRPbHdrAYeEv4lFp3CtjlUzeuWcCGt1NNLVefEcl2MXj116S9je9otr3aVzoWgp
	jsyCqSxZJ/K6zykb3rTPHWpv/5vlVveuWL6bE5FJs42Hmcc2c5HTE3qrAa6WaUeLes5b/OjltEs
	nPtU5yfysoJp9Wuee6A+JZUT02uJ897bQzw+oTrqqKn4RFcDwrLOnV7nw9TLxHifbA2vtdz5zj9
	X/w1G9EltK1pp+jTH0kRbmW3fEYeEho+ejsp0JG1xcU620XHKKvlwJ0jobY0x/W9VjlJWOCrrJg
	IPdXSIYxywfkenR6J6XPROtRFu4VM/UXUrFvXNZtISZ/CRJBQ2yHbwwXJtAdww5Xv8qGZ9jxXD0
	xGO+ik3JA/3BObxYrrJlBDk9rmOGxTSFNGwU9DKg86b7w32CGR/DVdwSN5Y/Z5G49NjfQOXAtZ5
	FZoIPEQYD79bs0bGODyMhVyIzpob1AvNHCCgMoBSib7eWy1QzloKdLwrQYPTZDhqZ/zj9ZDm8ye
	7Ido4nrYZQyu4954+Dm1stMtO6MXYT7ztnUQnT+cAvaVe/9ftkKDX9est9z0lq20YUqGBt7YNWq
	cN3dmDvgBt9cYKuyGbG2I+AwhBTZuBJ8lVPkK+qkKx31IWwLHRLqioRPwOZBz1KjyoHEdssud9w
	6VdcyM9XCWW9R5yVLEuOaRR1Q==
X-Received: by 2002:a05:6820:2205:b0:71b:c1a8:c924 with SMTP id 006d021491bc7-73ac45c5c6emr17074855eaf.19.1798506108716;
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:19 -0700
Subject: [PATCH v6 12/25] i2c: cadence: Check atomic transfer support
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-12-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

