Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669875;
	b=KPi6mmm7YUNwYfXP0SC+pSpATff3TAjA95x78MWXCi0InAKO4yqmPcksgdoQiRvg9IjC
	 hVzNXtuTifdc/6LrI+62cz4lsce5rfdQGy8cVf3bJ5ieEZjQCf9evTmScQMz94gCtCybA
	 BNKL8HGBu3Q2XNSTTyhW6ubIgoNjvn56UmT0a52cHrH7KbX/n1exEsuYznHA+JD3zDIo6
	 iGxl8395OJ+tvxl0kt6okRJ9YqnSHa/NzY9pc5FPRJXpaaKZAC9QNoh8UmnQN/5pAofg/
	 Y1NRZridNSAzFG4LvqXx5nmLqDs/NtQO1MvgT2Qy6mGgE0W4QRu1Xj1qwMoFy5kZLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
	b=Z2FhWsyJEHlQAZHGSixU+eC6r0AykA2e2tWfXZ1tmBeGv8UU/8oydvLhQI7zKreX1lGx
	 FtoyeNPT7rTojQiUyNq5ONMcGXnCKPkr8GWgIbMupaGwQFyX3m/qb2GsuWl/0IfiY20iK
	 NfiRWC8xe/p7gRH0RdAG0+QH9ESZp+KVYeVmhPu2GiYbDIHZtGDZJIMNdcErkkSl5lIiB
	 uNIG0XzHKheRm2HOjfk6y7VtZLJEwvoqyX2VZIWz3ufk+oMijcAnWusyaixJPu+igrdgW
	 M5bQBOTOq3MMPg9rP5p6h50pwiTFy7ox+pxU8s5lSjPWzhuiDxqI2AzIH5rFA11JWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU+795Ai;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0452F60A3811
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0452F60A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU+795Ai
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4784798f8f.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669873; x=1799274673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=IU+795AiO4T8j3aK9hTT99B+8dOHvKUwXd6x+ep1R4L+zIzIdwDpAmqYyDpx/NqeIP
         kgJnRBgkmTqXE2XXl2z2L5ShL3AlL9ikNtC0pGXLQAEfMo8MJadI1PLW6t2tMfY4lmcX
         Uc3O7OsHymYoA8xxPgWHNRdlelZZa0YMrBfbKlkaNyT4Vo0/icgMl7CciT0LhLyd5mA0
         9UdtEMd556Ogn3frWz/uzu9bFxqYGHJ3vu8p6gD6abz8x1sRmMEj/T346OmHXFJaaPLM
         xxZRYJx/AJG1Z1BP45rMGZS+W1xSJmTWHRpeziKca/xWv+RQGW+HuPri+WBSIXNTvlWv
         LIRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669873; x=1799274673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=mCEnElUp1R/Ze4Y9lNuC5TylSOiY0FGk2tM544upzbkEND26CxVRVw119HU4n+0Edj
         8RZAnf05GDjEac9KmORAkv+QLTrX9mINhuLVq/HOxqNX5+HJc6cEUDsa5eSJ0RA7eRWx
         TMw89C/03m5g5pLUWjrQK6YWH7G6tWoSI7XrzqEdG5LEWRCLKpUatMopKkqUPeGhjOie
         JvfSD68sAL30YwaGZ3IWLIMX6/1rTYdfW3kzuy1qmrCivNipjiMmZTZJqdZKI3bAYcbj
         yvYJhPcYOH6JY9G5jI4iErgboFQfANs9TdO6/izDgM60LXukf6OE3LEnPaJNL1cX57vv
         IaBg==
X-Forwarded-Encrypted: i=1; AL+hErFnBjdFly2KrCUlAiMAccqi9h3Nh1KWHugv08NHypZ3ZNwCWIQjkJiNY8UpLTF6GGFEsh4pLDYlzmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7dX1jfzGiyDdLWA7rUJCjmJxKzOA4oFKrZi6Ns8hWp14poILx
	GNLjdBo4Z6yt4UibitTBcprzA2f9RRf1UJ8DWSvo23kvrNY0PIN4whWsv+EPBz1ty6M=
X-Gm-Gg: AZFdTZcKMwtmz8y4lPQBrWuQRZM/y3Wd6h2mfgjeylh6QkNa3B+/jBYW+zyz+Oltb8e
	s2tqBNhej//vAmCwYuQ/iT+0LEmwsWgxudn2f7nR/mp3xxoKEPvKka0ipkW5ZCvhQe2R+lxCvtz
	3P3li3+9cfj/GO9yLUFhR/bxisr/+a0Tm2Ydfb+8Q/mtXWqhnJiSCTi+CZc3UFj2MagTLsZuCh8
	Wzq28YS9z63puO42FXS6cLAJlzN6FFrYb+9KlEhiy1kY8ztNmTCs0zTLE1Oj1NNzePdMKsgGLo0
	Jq5xxoTtrBSfmoakm/HVQYqdpFIt4XgbzdRySsUNDnxzDyALbVpSh3+M9NPzy8wm/gwr3SGCrWS
	OypJSGIuECQcK6CHeOUgKrTKdu6TrG5Nk53cfF1Esn7wdKjgalL1Iw8KvM1jQ3aJNo3VNKxX3RG
	4lXCuBowRhTsjc0Cl3QOKEi9BXCPbZEBU3Xbon2Vha9Xz7tSl4zoF+cTEc/8YogYlAQtVdLZ1bn
	4jVBSl18frrAjVJKejGXWDWxWW9LSucBYyB7eIsahlpZdTzxXfoikO40bxcl8iDp+muGY+4Do9H
	Y0ssdJ+3MRj2QSoH4vuac/qPqNOUIP6x3cEG6Q0rdDMDNv+WjWcMr1y2HS2IGhgDp0anRA==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr454100885e9.29.1798669873540;
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm868592945e9.3.2026.12.30.14.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:46 +0100
Subject: [PATCH v2 11/15] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-11-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rGKmy1yr9O1rd6FbCbO7ABbNyoO93hwAj+cPcu/tuRU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVIVhguEvr9gU1CJjfNaof5+0bbTKfty1DbdyWBhv
 lX48bBuRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACai8Z6Rof0DK9fMlmn297Xe
 72968qtnl+JFl/CWK97Gb5csf1B96TYjw84HUtqLPqZItx7ZL/V3pphMwcZVHB7eKU9vSN1U636
 eyAkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The peripheral clocks are pass-through clocks, but they have a useless
recalc_rate() callback which only returns the parent rate. The framework
already does so without the callback. Drop it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0

