Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669858;
	b=B9HbyJ47aqRtSjfRtgb3hLFDe/3DR1dIXsATiK76lp9dNfFTKWeOnAC5yiB103Omw/dL
	 QyyexfxAAFW8uX/TS/ganIz/ToDPbbcpi4wj2FW1GalOzziQgPQfLKYTiHk1p3utVdOH1
	 Lg4pX4XAQJjhvA8yV3eA+jit/4LwGj9ytzsBciXaMBOXGv3s9rwB09mEIjZ76dfr1qE31
	 i5Imi61g311yIZGF2NEznfHfcwgsyvKLK0AzODxPbbEDrUUVP8dUFk3CTov1cJFhN29fL
	 SKl5UJzvKZpGsMImiDFhRRMzM61Z2mLfU4Xny41Q1DslbeSSByQdj2O5xB8Z1FCb+Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
	b=GiHHCe+RHqL8pb58Re+cppVBs39ehlbnEQby6E+7l8owE6fCCsuLhdVT7D9wRf8swCQF
	 jZQ2l6Nq7GCvCimsCZ1fBPI+osCTbmsm8BVC4mcZWxZJoRMLCt0klFuHEO6+Jix20r8v7
	 0x1LCOlVbNoUKCk8DecKc0Ntbs7qJ+p9/WJZz20NQeBlWaOaU6UZJ7nnvyIfbiEKviFzM
	 adIQlq/MnTX8ygpoGpV8I4SbttSkYzP4YMf8F7PnP89oDM8EA3DtznqfGGTduY4ELl67f
	 ViyccsqiXBZfeOEAzTw2I9EEZ5bf8DvyEioAq9f40mVFo/8queUNH0VA/XT81ZWexpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TDkwD4yG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA09606A6A3
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA09606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TDkwD4yG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso4647470f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669856; x=1799274656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=TDkwD4yGV3vCij/HmZDnaQ/v1xJFppewUJ0EifaTtCoOliuspmFekV5CdzGpeBYb76
         JSXnNRW9l1zB9DYc0C50CxmHG1Q3iY2yGtAbpFRcS4x/BJDRJY1HNopZAFOgqeBcsiE0
         CQ9je8+4vadjRl51mrmsPU1ly6CquPIPY0w4zsmvg5vAkQLMNTwA02E816jFa+jc6fu1
         dZod/Ed5lbrqtVm3FhEX3HHnsKr4g/HxfYPrFP4+3FpKeMQUs1cnh3OdnrIC6SLNvgYg
         A4C6CbcLRMOa8r92m0Q4XPA9R7/IbYSHh2W9vG0FyOO3UFg/6uQx6XcPfrgQ5pIjfcdW
         9fkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669856; x=1799274656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=FbuC3KtLjJ/Zi/HBZwowni43K6Aifpyg25Sw5+69NrqKp8TNOqjNMZttejwtjuwdIz
         VpIJRk+6UbS2r7RK2kvvrnPcFZlSl05d3ZCJyhkq8fe48eZlh94eo0cCvVnJb5yKxctK
         2GuT9W/uJ2MfkrzvzKr5UVNeKXVJSsCH4QUDAOKh5rNJ/LfAZdMs/GzGcjZ2VJ4AmSiM
         ZrH6BEtWGXoZz1EN3Gjbo1XdSOCm0qcBOG20QX1SQ7O30Ckwa1opmxJZzVCr205KbX95
         eptuJEsXZWDcMHEoCa5sdDRnGes9G11jInNZFi8u5stMiWbLBrTrn9mbqhTiAA5fMGCd
         136g==
X-Forwarded-Encrypted: i=1; AL+hErFPgARP3Gz0PsIL6MyKfy2oRb5X2ASS0yn7fjsSMX+76bwSVGD1hB/Qn1mPiTimaSCZfBNQ4294qIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrwUsZYvfrMHzO3KKqlQjtvTErgxMdKUfMjnG+/YY/srBNnUyY
	8EWALED/Gds1nTzpYIpEzsLnb+H86to500nyf38Wd0z05mAEpT2nLD7TTTQlmN6HRhI=
X-Gm-Gg: AZFdTZcKoW8bxqxhXwSaCdQiXCQ6lBu2eGfiHBvEQwFnXb3FO2muoBlRu4ntJXkpuCI
	hhNuh4aTee4V91iZF1aq36dtQ3buIZ42Z3NAWgwCX/K6tHHy/yEP6O/L0ilYZfjNVli2o4oRn5/
	H5KGYKfRDtdQ5T9tnorAdQGIA/UTdLerU2o4FdRdeASNAM8gMaoqR8gkqZlbOZKasO9dxbucz8z
	5cpD+DbXbmWJ8eaqXGCrE0/RkGUj8uufqGabw9gWGCVpu++KTM1zgHerDwsapPxQtXRNn0yGe2O
	sbMMFnXxrq1P2HuqTceuLpjXo0O4vrsddL67eQDAS6SZMFVxBu4fZuGJpIZjnHxRnk85SINso9S
	iJBmlCTjf+rTjFyl7RFXmaHTNOS2HrJSFnmU4JPtLFF/+OdThkiBJordtw/6bso18gM+NDyv294
	AGadGXNs4HD69UbgbutMloVCkJfQNg/rS4ftAlXT9aOg+kXRZFY8vUskVZuP1/Lt1e4UVSLWwiS
	XmUI+24szqmu5MugfaOsQbLHN8N6k49qkLSadNEjTAaxIOwtp6A+25waou7sYGo6SFC5taIl6Be
	eoZoho9dIVbEP6eS1N1v/Q3D6kGeKeA4NLctumJTonDp/FQBKLrWD+0p9QCfE6N053c3cKeGW7f
	5Ai75olK7CEMdntI=
X-Received: by 2002:a5d:5d09:0:b0:4f1:4ed1:2626 with SMTP id ffacd0b85a97d-4f14ed127b2mr32328429f8f.55.1798669856185;
        Wed, 30 Dec 2026 14:30:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm63163757f8f.31.2026.12.30.14.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:55 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:37 +0100
Subject: [PATCH v2 02/15] clk: report a rate of 0 when a clock cannot be
 resumed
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-2-bfa55375deb0@baylibre.com>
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
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1607; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=cWnp36sdgoBK+X0ImJMFPXbUX7CUrS8VXpnW3k/M6hg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ37WZdDl72jIOB+5XpZMma5y+E5zVcDtlkxTm3p
 TKf+YtfRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyoJHhr3hinf06r/nrVnMv
 5QpsV72r6tU3/UYd7wobnqsbXnV8EWRkOOS4buXNFTd8rBbGWbyZMvv0rm+HBE7dOP787+/ZMez
 XctkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

If clk_recalc() cannot resume the device of a clock, it returns the rate of
the parent. This is just a guess, likely to be wrong, and it silently
ignores the problem.

Return 0 instead, to report that the rate is unknown. recalc_rate() already
has to do so when a driver cannot figure out the rate, and the clk core
does the same for a clock whose parent is not known yet.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278496@kernel.org
Cc: <stable+noautosel@kernel.org> # unlikely error path, clk_get_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9ed58c088d02..6f6ef93a6339 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1979,12 +1979,18 @@ EXPORT_SYMBOL_GPL(clk_get_accuracy);
 static unsigned long clk_recalc(struct clk_core *core,
 				unsigned long parent_rate)
 {
-	unsigned long rate = parent_rate;
+	unsigned long rate;
+
+	if (!core->ops->recalc_rate)
+		return parent_rate;
+
+	/* The rate is unknown if the clock cannot be read */
+	if (clk_pm_runtime_get(core))
+		return 0;
+
+	rate = core->ops->recalc_rate(core->hw, parent_rate);
+	clk_pm_runtime_put(core);
 
-	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
-		rate = core->ops->recalc_rate(core->hw, parent_rate);
-		clk_pm_runtime_put(core);
-	}
 	return rate;
 }
 

-- 
2.53.0

