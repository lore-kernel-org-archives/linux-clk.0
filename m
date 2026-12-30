Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669877;
	b=QEWSgFY4hTgITQBvSlfp5aTGXyulZbgul84AFgFSMFFrZOYfxl9wYM6zLxNxeT4cjrR0
	 c+eAPV0Fn4w0x8DIcuzh2fNRSG3OfjaAWZ6dh/fVfNmM/5b89tjtJRygxCiDEUhJyXfVZ
	 Q8j9SZzMXKLnEHVkcbEQxs9YqKEfsWP2kMkNvByzC984zeJsFGQOtk4SH6qUxaZ6wlAb5
	 fiQAvcR6Zr8av9O75rXrl4prPdXChPZfem5QSTJT81tuJia/n2CNzzMZZ4IpsvQqsVeQJ
	 H1gIbn51x+B9yPCFJU0ysuz8JJA+JuNndTUIcDwo07wGavxLvcDI3b26u39PIpmL6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
	b=udlupA2axTHdYqTLn8BvA8KRulLmQ/4Td6WInJDvTpdHlEsWUzLjGJ4cZ5CXkxh3ZevI
	 TyWy/amUby+TyO8uVgcbD2gIxv8y/AEjjduLjkEXL1nuhYCTpsXOkN6XsKYFerFLOQwF/
	 Qv0zFzhYuO7IQO8TFC4EUb4E/Dj8Y5O6jAa63FO1l6OI7H4FvLGhG87OHWbl7tmg5w52s
	 rofDbLnMyloQEPvDsJIS92m/Sf7AgA69rEaOpg/EnZdHMxPP7GavDOXWhIW5WtwJ99NH3
	 2+tT0qyOWmlZJL8TZnEJUfLWJtZ/KCVIAW42x+vDcfdaQFyXwAm6yMOFN3jprghGY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VoQicJxa;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AC560A3829
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AC560A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VoQicJxa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so68910985e9.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669876; x=1799274676; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=VoQicJxaoCkYqxB7Pne7fYDBC2bhPfMx4daPjd2WkRKOCQB+3LAuMysawF/+jMxOAk
         cNEvv3ivZTi4/IpySXzX5kE4z50ebbqhG4/Z4ysNRZ6uV8VIXHU0+JP2Cc6Kaje6fun2
         6RHkfSzKfob3VQE3je6elVwe3DSemlwaXI52ywqK58cxgmY+xAhjPsvCLQMZS4NBLcDC
         WJIpOsCRJ/APB3OIsG+jihLHsJiYjwwYxNoufhLEVLpBo3LpABkBMZ1hV3a8xjjxPaUK
         SzPElWxdKnIDI+y2rono96yd2LwD9exsHJZrnG9HGKMe42T8ApiXObc1F4z0nCuo+oYF
         zFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669876; x=1799274676;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=IEFoWTOsWmNH1PWhbsjEwZ4QcB+GCRjoOHehHs+Tdy9uEoSh/rFevEa49cOpAZ2nB9
         KHuRkghwqOAELP8DlOqTsLz1kJ8kWCxamG1wBLTjSftd5IdkCezirzbaBWukeLEDgzTy
         wrVjm/XVXcaSs1gbCw9iVFBSU7E4m6RyEDV0xeSI7asdDfOAn331VUDQ53o3MS+xnXn8
         X95AMQYbNCp1r8YQGtxxBeQWrxQ4ZEol2v/rvGbkAWeGyI1UOXrzRvZERh5XGRyNUaFc
         /wcUmydzaPV2YLVrnHkyMBToaGA0T1qqVjIoHj5l/RoZMzxXpligSQnsp8W1+QwjJ9WJ
         B3kg==
X-Forwarded-Encrypted: i=1; AL+hErHYX6ktcECyqc0P5TfQOIUTxaoL50o8ZSxF2AW5MHUk+isNyiDEcA0M5OUGPMxYystx0nTS81R20v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmBDy8g7n7C5lLYJngsEy9+O1Ni9w2S1Z6lEYgC/ILX7gdDBa0
	45ZOnmn0I7PYKxtqEP6VnZLDAYwxIzNitBUuZmVjGW3y32CyxMrtqdOG2Q5oBTXHdUU=
X-Gm-Gg: AZFdTZdKWRNX2a4ytV0IBmh7sSbHt+rgLWrCMEPQTEyxbs3OLXbTUuZ2wuzhOlMSKPs
	78qAUI9fX2pQgxkj2NZgck5zyHOfnHPlkCNydZWaI5gZLt65izy7fUE1dj3qqhTBbRnUEq3P3rw
	gwkNp+7xZYKMCe2fqXO8vp3VzTJBLQGzmIGUTWUu9l3JOFw6+dcx3VxMZmMqOmO8IiZPcovvZXJ
	Mk6uyTWBUyymGKF1e3rgJE6V3B8GdReqfd+Se+S7tpqon0koSSEnHkyEpT6iGblljT1lfuh2q+u
	v3aZ6K5QSaaUvbTKIjxmY3LNDaSnA3oKB1KJyhfqgf/yVhM/zJBsWtr9VJ9V+C5jEAYBRQfO3fm
	ELUZ2UfUH8oPwlBo9MVU++8lWZ7NlIs4BLg5TDRDnGW3zXt2HIlJtJh5JviZ7ajA2I7X/b+lKXd
	zuh2OMeYESYMlw72SRlU3qQ/wvCWcT9ZbazbL+1LFhLbx4WcjadDwQIFiFnkeFsD5YEhBBFuDPL
	xCIoJGjzym3IrWVsVU0gY4vmCurAmEKUonJFw9j8s0IwfjtNZ4chPxHXNlVmUbMCdSY9RpAqDRi
	S3u+fRKpJ45Hzk6nHS+2seMYl5GN1qYeySniRMXZ4Qw5nPs43y7YGH9QRvUXdggWb6bqdfc=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr415994015e9.29.1798669875963;
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm516902865e9.0.2026.12.30.14.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:48 +0100
Subject: [PATCH v2 13/15] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-13-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2313; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=za/aexUIFQQ4nfaZYOjwLW+HKJyT40GLI/XjpTJkyyM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVJW/OY1784//Pnr2mqD7dfEzjP0vma6ffiuq7GGA
 R+vRKdmRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYix87wP9SmOrOtYf7BtvQ5
 LGtFDK77LGnJmHxhhYyC/L+vDq8M1jH8r1txf1Z258pnGQrTsz4ybF62dV6T836tt1nXnr/dayS
 5iBUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Fixes: a8080f247bcd ("clk: meson-gxbb: Add video clocks")
Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Fixes: 57b55c76aaf1 ("clk: meson: S4: add support for Amlogic S4 SoC peripheral clock controller")
Cc: <stable+noautosel@kernel.org> # not a problem in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0

