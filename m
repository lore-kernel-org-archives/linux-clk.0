Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720122;
	b=e2bNFb7K5DJigOZJwdvneQ7wSNngYO5TUG4NB0UwnPv3RVZmUjHGoRLmaTlcRp0GNnyL
	 HyPibVwRZU/XecoME5YgVJHocpS+S5j1lRqSeONjn8IHnnnOYjC+2Xs9dGjJ3UlsJDMy5
	 50K1DVSUQz01TwWzpr1ttM3TY9NZWhxj15XCf8djxzXcsepoQ9ReH5Kx2vkmUtvFRAhQ1
	 5A9mWUAyY2il97AkZ1xZLFaFzd0wYWBKVLixju1qUveMSo0SG8PDNkQIRvHwBJvOgk5eY
	 heDfgRzszDWM15sieoOB6HSCf8teovmAiwxscqH4Q1qonMBTbA0w26UrSq83IUzGZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
	b=ucEnosodJye21PdQzHXejHs2r3Pqzn7r9+9cGzrhtbOFE/C2oLw7upxsncDxaKyc3DRV
	 jn4wYApxc+ANPVUX6AAYcMd/0v7pf35N3pwKxHgkgBr77i2FojRMVZNSqcaokQlLf8tIC
	 +Q+0NQwEzt8Ng8R1npa7TKoLnpWGnX6mT6hBzUdusNWRqWU5eS7Gli8MS5m6Qz6fOg/b9
	 Xe37L3Hslw8hUhHjYeyiTjKXB7nCdZTEw+hBD8LwakEkgjy+dfuEcBlR+hZvpOKkadS9j
	 rEIGDXwxKXEKdeBiqKarNtYxsZQPCh/phrWFmQnkLTiwnGng/FStArkOjcu2bFvsOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7x4fny;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5CA606A6BF
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5CA606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7x4fny
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48ed188ee81so1877473fac.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720121; x=1798324921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
        b=Fp7x4fny3837ghNuMciKZajqdMXZ7bVa0HepqgX5N2uxwdgQ2oaRU+mgn+gZ5yBLs3
         WSVKSDHgwKOjradsgPnMA2Ecsdzl7No+AU0I2xlEORK7RpC7d7ZXfm0SsS8PWicMqro2
         LfTZ7Jj4bOsfhL4Rh5LCRyS66rUUvbKyinc7+2Bfn6xB7M7aEBOK5X+g/XyiKEvzx7so
         ZrP+zosRFHNBAYW8uqmRJqSkSsErcshcyaW1JrSUESWw35BHh13HDyHLx8wJUIOeL0el
         giCojKX80PspXSTTPfn7p0TusFm0adhZFGYSHykr/XuUvKC5L7eFVQ/dMArhzQTIh8IL
         GxOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720121; x=1798324921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLjsefPCdp8s06NIZE9N4fz/XStXC2nw6+D9NsTSMtg=;
        b=J89XX1rA7+zqRwhK/RvkyDijOOwJyHHan4lCb9sKEq5PEW6ZIj58X6C4yDrsWHZEug
         JSsz3xnrcDoWU2bETjLUuKnF1xYzcynqaz2qUmIJ/+DOevaMtUVxgmTAEvtgAlZuE18S
         VqyFhj5zfTc9upEGlDEn2ZWxc1R54xTWgUtMNR9iOtEV3mMLjY6Ll8Lm0iTHiKoGbX35
         c6+k45W9by1ZRERT6SibDz+h/OzqRr2vWYKEGFLMDmks+2H39AbNluCmuuObcduxmzMU
         Fn6l30jXIywCxq7Wzhu2N3733ntrgQQK/WByqXWpic5gZRSZk+k2OQp6oIR+irdcPjo/
         n1bw==
X-Gm-Message-State: AB4q+uETQ+sKDvhSbBtf/BmMgcNUnoHrb4WMvKFr3JtVe4KluaZe04C4
	wg+LAFubsnasPfMp3ao9yc9ysTKaSBwgPgs+D1JtwPWfkwKXNRNttFJK
X-Gm-Gg: AZFdTZf3nltI8+FO3Qj4epZQ7f3CYVZD/bn74kBwYJE7IF4ALttP5BsrSEHVxfKVyM9
	42awMxaCJ4xlpXcjV//zr+LixnHPgwsrwTHwzu5BuZ/St1v3uxoxSy/WZ/aakOqDT8R/hOuPznE
	89tS+xPTaj4lGe1i1fd5DqkAjaQAc9I/koywyyAnKUwBeO8CZyqZpPgyp9mUtX/Wx0XlBSSqNYr
	VqXy0+oYmlN5eDprZ3D4wc1scRnsTvfS0FK9shcTaEtP6veQ32PE9TP3BjjLbM/xRd3+z7mYQ19
	lAU1slPhlbqv6XvEQI58oqx1kKCVxZIBI5gynGrUE8h5Mt5bbULk4mww9siNSqI9HFJaaZmZSBT
	rIQ7IJE1R6VVntZMSuwpVoIKrNnPn+Nfg5DWN06bOuvaNVFOUZSqkagWYxX/g3bn8dzmD2I7Ris
	gXfS3zHaoF609nQCFyYBTVfRuTLpRfHcmYwuaO0WGCBeL7o0sn03ErNBfRzsLWvpPhUKLw5+wXU
	kym7Y1yG3inuG2JpoBOOpVPtnB2HGg1TwU5RipyQobaDCwNRk9vhzduNPkuq/2r4gIqn/DzRu5/
	RFKEDXUaY/JwXTahTOg6Q/bFBYTT/jIDp6t3cAwGIjRRuL97jecTZrdGjJYUUcxo8ELMqBf11l+
	90chVkE/zHGL30ArpQtmFpjc+haqD0lMn9APkZQKcMb6hozaWs61kf/+XRGR7ek82xe+1b7jJu5
	gmEF45kCSf5PjghLr6J+HNvt8KqRvhzNStf3hrwLKoxK7l7F/qxHxW9jDBOSYTG/jLYgWYAnNaU
	vXf
X-Received: by 2002:a05:6870:142d:b0:4c5:badd:8846 with SMTP id 586e51a60fabf-5121a2e0088mr2138986fac.20.1797720120755;
        Sat, 19 Dec 2026 14:42:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:43 -0700
Subject: [PATCH v5 12/25] i2c: cadence: Check atomic transfer support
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-12-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

