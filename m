Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916918;
	b=I1QJ1aT8eO+Whgx2RoRSPkrmxnOeTyvH4HH9vdEHQNjtrLHuC/EikPEHF9REOph+75ww
	 AuPp7fzK+mcLkZdf6kPlMdkm/CUaE4ClYFQEhGrPl5HsJJOuKw26tSrVJylT5Kpl4WZhD
	 nAOhzvv8hPeiH2JD0fWh+MtyL3xQBUyhqpyjNXdi+SoHzs6CngvuJdyswq8nArgP25V6z
	 oGF2gC5aX7EieQiCCLZdvaqeTu7qy2FFQELc70WtQkEdsxREswSZpJt+RgXNqy6xW94Df
	 ckmR+u+Aud/YZijAC3JcUKqxzD1D70aX14CJkaHv/ISnau7Ib1OzOlvBeCPL4VRHf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
	b=3SYyqrtkhPsL4eTuGK5ujzWuxB63rMnbKW1ANVoxjImbJN/zu7igdjQJqKKiHMQsipx8
	 scDJcQvswZ7pmC64Q/A2dQBl4nUXCzdB8trS8NkBjHJ7PAmw+1AQCZHCZ/fi95Hx3hZ5k
	 nNUv1VWRUKRnCYgiN4fI77Z6oUlMleWr9xRI4JsDkwx0PYdtiqxNT1OGwJ4yXYPldQOq1
	 PlYk+LglGWw6+fg0rjcRjr6mZ1+crHEzYiAU13AT/adaFgOimAn+p81eoB27JSRvFnUH0
	 Ga4poiShSF6/fgigg8aY2L9VXutG6a68nuZoKVKp8yrXSk4nkRs/YlL7hQjsuYz9KSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAjrqVfh;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA4A606A32A
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA4A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAjrqVfh
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so10914591eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916917; x=1796521717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=cAjrqVfhIlTXUfoYaM842g7EB3Mzqd4zUaUwhk78eGspOVQ0qPlDaQPrm4Ra1qb9Y0
         Q7HUPnjtC1IbXfzSw7sB/0eYnzaktAf8QKDA+PNldN/DFsdzkVoYV1wMhrVgoxLVSahu
         7fSYOHrFWgMvQQZOyKGh8fZ0wKzaXopk1xZlMEtu4lU9X/QbEQatlxcxfhpKMyBTAlZV
         AgcvdedY19ZWG+RsdZlhZyfeZae+Vm3T1y4loYkjRuO7FVCDwpoK/RAYW9eFPluDRATk
         3ntd+dZ0rLkDFTxcnVNi+0ry4TK5T/UM2UtK8DsVDHiUf/sdGwF77juPcv6Pdwhbwpkw
         S7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916917; x=1796521717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=UWt8jg8q08Vu79hGdhoxkSv1QfOfK/uHdCJD4xzzV8zP0ghbhHDIvOVOm8ZIftDN0V
         juXG18HhtB09BiXF6vZgAYSaZhTADGvBS5PsvC5Y+dGk0U3i7HQbjcx4V2FrofON4GXM
         SqxWkHQW4WvTOyfq+7ZdOWSdPwHYW/JaPQnzaMuAAULzzN7c59y0trTWrlc2O+mOSliy
         43V5HK54sWtoFGxrZLSbF7pJWlV9iRem55s6wl9gYZQuq2CKwLOegio2ebD0IcO1M2/6
         lv9FVesfKkHHs3i68d1yUC34JyWw040oITDD1bH21tDEx/KUzMwIw1jnw+FxSRVcj37E
         a8RQ==
X-Forwarded-Encrypted: i=1; AL+hErHL9jiCqyKd3OinoZT/6zqzoz3lfvsJ4DYyeI1N9CWJlW9TRY606XjL+na2EM1vUeYmXMRu2G+zwX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z80L6nmTetQgQdAnEo2a18TdHujDjuK95IdfwyC5jGS/bxP2r/a
	tfmzWqk0HmHwve1ub5LJFpVPJ9CaNnXkU5ORPI//E/wC0ki1DjwG+pq2
X-Gm-Gg: AZFdTZeASiEsbsBYEYGf0EqMO23+DnKpwKA9t9AGWj6NtNFtXXoPAZqwD9gCVeId2++
	Y1AMProX16/ZGhMtRNdPslezAJgMBUX8MQc5gH4RKNWUOn3FVk/fjtycJ1+jRN4/qTcYC7IPzFR
	tFhfUs3f2otReLb8xUViYSG72n+fLGbxYLc9ubx3bQ3ThMRpWMaGaG8+Em5zz0TQzeqHazrvoj2
	4MZv6pW29lwtt79d3UIeZKTfe5/L1kNzYVrxIwune/qCCX/W+z+4CkxGJZnur+VCUKL4H059oGi
	wdFOLuRAeB0pEbb9HUThDh1wi/76aHx3VAEj8EBsHEAtLCQW0HOt09GLxq4Icn3bvAQYYWmVLde
	LDjk8AFo0TlJAED8nua++6oiSgUgM4I173LhC6NnQJPl1v9RtjPNf5DDz6ib0COFfO7k+hGMfCm
	JcJk96QXiqTzsuDgNbEJ2pGakhsLNQwbkpgiltEjI8bxwuXwrY+nXFgZBb/bwzT3tOtR6nSNtV2
	LrAybfS3/KsBKEh9MKkWM/ljbu4NB1CwjAF0TGv96eKR4UPYR0SMYKNMzAJg1PqyMUzV3EsqfI7
	DZE+Jq2zK2rXodOFkcbwKdLvW3PYaljmFJKLMH6nmg==
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id 5a478bee46e88-3856c0ce045mr40449982eec.1.1795916917428;
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 21/33] dt-bindings: clock: mt7622: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:33 +0900
Message-ID: <20261129014745.3375923-22-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK
- CLK_ETH_NR_CLK
- CLK_SGMII_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7622-clk.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/include/dt-bindings/clock/mt7622-clk.h b/include/dt-bindings/clock/mt7622-clk.h
index a173eb132892..4756cb752a09 100644
--- a/include/dt-bindings/clock/mt7622-clk.h
+++ b/include/dt-bindings/clock/mt7622-clk.h
@@ -118,7 +118,6 @@
 #define CLK_TOP_I2S3_MCK_DIV_PD		106
 #define CLK_TOP_A1SYS_HP_DIV_PD		107
 #define CLK_TOP_A2SYS_HP_DIV_PD		108
-#define CLK_TOP_NR_CLK			109
 
 /* INFRACFG */
 
@@ -129,7 +128,6 @@
 #define CLK_INFRA_APXGPT_PD		4
 #define CLK_INFRA_PMIC_PD		5
 #define CLK_INFRA_TRNG			6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -163,7 +161,6 @@
 #define CLK_PERI_NFIECC_PD		27
 #define CLK_PERI_FLASH_PD		28
 #define CLK_PERI_IRTX_PD		29
-#define CLK_PERI_NR_CLK			30
 
 /* APMIXEDSYS */
 
@@ -177,7 +174,6 @@
 #define CLK_APMIXED_TRGPLL		7
 #define CLK_APMIXED_SGMIPLL		8
 #define CLK_APMIXED_MAIN_CORE_EN	9
-#define CLK_APMIXED_NR_CLK		10
 
 /* AUDIOSYS */
 
@@ -238,7 +234,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 
@@ -259,7 +254,6 @@
 #define CLK_SATA_ASIC_EN		14
 #define CLK_SATA_RBC_EN			15
 #define CLK_SATA_PM_EN			16
-#define CLK_PCIE_NR_CLK			17
 
 /* ETHSYS */
 
@@ -268,7 +262,6 @@
 #define CLK_ETH_GP2_EN			2
 #define CLK_ETH_GP1_EN			3
 #define CLK_ETH_GP0_EN			4
-#define CLK_ETH_NR_CLK			5
 
 /* SGMIISYS */
 
@@ -276,7 +269,6 @@
 #define CLK_SGMII_RX250M_EN		1
 #define CLK_SGMII_CDR_REF		2
 #define CLK_SGMII_CDR_FB		3
-#define CLK_SGMII_NR_CLK		4
 
 #endif /* _DT_BINDINGS_CLK_MT7622_H */
 
-- 
2.56.0

