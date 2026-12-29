Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575832;
	b=J69eS1RVOtVKKVHqgT93aiuKx+yCgvCf8PNVzoQ7yB9ZbKhTAot/yFqE1wnYijf7OhV6
	 8b2pR+pGzszc+/oX22xVNJ6SNXp4ecEsw70iqJww1sKidlWd4rd9PcxYTzEq9gElKwOE7
	 O3zApjCND3C47LsuMg8gCGyYoI9YjgYAQfpuiiHs3wRZkGVs7Ic8EUu/r6r+i7TqRYosN
	 36R3gcbfjSHYy7wmgJss54wkqNv5UAcReAAF4BZzM9grKeUxDfqxiK5RBjMIN7lauEEPW
	 nSOvPqutawC+uRg7EtiBoq1PMEB+nS0skeg75LUkdpa+OHLMiTRRswm+R0NpziubhOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
	b=E0K45sgj0qvXXcv8/WVQo6LK0H9nCgoObRRCiSOWauqAmxHcTk8IvxEjvp8NCkfP6uzB
	 yaDRNc4qRE18EEYNFmeVT9EWeMaDgFJqilwuxgi/f+2iq6amJnC/yzJhGg7Y5+T2rNmoz
	 g1rMddnDRbJOBRk+rH9gE0MHXYJzgku3cY6FfaTqNQva8XO3kn2twvgHuQ1PqqgE09ttv
	 SVHFxpKQVtFKCiqEM8KESvHkG6UYvdzV/9X1a8+7mYBY3anahoolmlwIw9ezWN5jVZdJv
	 /HlY1r1r2RLwAdgCpm/sl1vicxdeHLW5/qL/Ubq26qz1qGPYbzkwt3kRfXR8znjbUVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F807606A69E
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 20:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F807606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56226c4b58aso32785811cf.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575831; x=1799180631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=oONr4uQqfYZVy4d7GR5gGfT78NmeLxDyKhkvEeNSHyzrdffmdMra/TFdH9r/G7hrNI
         hmby7HnVIwGSlLEKVp6AntTjn14IiK+Spf7TFWmJBQhKE9J+HDh7dR/TBIngIQ6NrIPJ
         vyhkcGFwwl5jzuc+p4NL/lDziolpTjJH+/jPnI/BB3HFDVmxiVa16bsBHM5i6E08LxFb
         Ox6SigKXMsWlv/mWKJHetssRWgvXQf4R0wR+zvbwj2q+ekm/HUvygaMZaid+7+1SMTI9
         +5WWDuaeF0O6v7XPBfOq/ulFXQcGFUTfJ5sJBgHveo5DvvpuzxD3UxNbuNVWFcSCAybB
         I6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575831; x=1799180631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=dcePHAleQhqnndrksALaW4mzhzpnCKY9uwO9gphuO1xy4s4jkHdITJfuV/MQc5+MlT
         HZlZVN8ePOSIjae6VGjcjPzaNvCpI+Fq1i5ACuGHP4k0D6UYhH9cWzFCwDmj7KB+/97k
         EkCtPDbXTEHBKnw6fKgkMZvUH0Rsbw1loq4SoBsdaHbEhsfeJdXigwqeX/N/eRbcM+Aw
         vIPDiR4V+PCKqu9RP4XuS/fDPh4M8qU5/FMsZgrXK0lr1jsAU9W8feSMeQQcMf8Wp+fz
         rSaQx8oWtqjlnMxAotFxWQvrseyA3paQCHvpwCEkX0+7KwW+/Pu2/mrADmDEg2oNbN5I
         jGCA==
X-Forwarded-Encrypted: i=1; AL+hErE6ZVy9OIfnKEgEMgBZz/oghOK1cRNfM7/X/lGvGPwfgrpxexPWEXHGUTj+AO4ST9amHfI/qZ2zMIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv7R9/dbpnaW1pF2Y700T+8HcGbXu99IJJ4GPboaYjbdqXev2S
	36rzVy/1v7ssOq3G3bag0O2l+fSpf+BPizkLNSVgs+84x9llU/LeJwRO
X-Gm-Gg: AZFdTZeyMNKEtmJ2i+R+3t+aXs4I0kzOmsYKNHLVrbxUzXoijF3JMWODoRQ5aDCTg8V
	1SNj8RS2uCX3Cadpo1Kpe1GXy7me+ljR6O6Me05fX+ws0c6+5eySY4N/HqZYwNe8jXzZuIeFbXN
	BD8dCJv58/UFeG1R5S9SdPfQx0bJnuCzfq5S+xZMMYninlUgPqLpimRizy6wGADOschaQ4Oido2
	4XhB63xpOT7Gxradi4yXxSV1Sybcj/E2WcqkXTOy6f2sYoMemEQOUe4MGVsRApoejgXxpHPqnp4
	PyoVAO4mjbQ3//q00ejOpsz49+OOVilPMqrtN+jO1shoW6j9yVpyrKWAinfgkgGLaXzjUf3Acou
	I2XSw0Y3HvcX7/1cuET5f1qE4orxcVhb/lp0Wy3lj90lLJuAGBnUzMft75BOJYybPgECyA6Cw3l
	9vFjrVzhtRRqEpvH8hFXK/UyrFt2EITFq5157VhEcjOC+J5CZDbrun4j6jK3fqgLojYhL0mN05Q
	dJkiDyPm0okPgpTe50v1XcScobzFF5ZG36PAjXy6ZfLaJMHKEcIrOO7w78snARvwE2q9i9fCZUm
	30iNbU2916uua2Jd9nJNEvdCDO14nh9NkMAW5dfvIyA2cVX3alw4jcn2aNiPcENVlCkoFGRzE2q
	IC6RyVmX9KayPhzVBVT8UIQHdI98acUCjff11LlUBI+hDKdrLuic1FzNBW/r+
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr417237281cf.23.1798575831041;
        Tue, 29 Dec 2026 12:23:51 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 10/12] watchdog: s3c2410_wdt: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:53 -0500
Message-ID: <20261229201955.731569-11-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

The watchdogs of Google Tensor G3 (GS301) and Google Tensor G4 (GS401) are
like the ones of gs101, but CLUSTER1_NONCPU_OUT is at 0x1520 instead of
0x1420 and CLUSTER1_NONCPU_INT_EN is at 0x1544 instead of 0x1444. Bit 4 in
the OUT register of each cluster enables the counter of that cluster.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/watchdog/s3c2410_wdt.c | 37 +++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index 7053963fb0ac..10221b469ec3 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -85,6 +85,10 @@
 #define GS_CLUSTER2_NONCPU_INT_EN		0x1644
 #define GS_RST_STAT_REG_OFFSET			0x3B44
 
+#define GS301_CLUSTER1_NONCPU_OUT		0x1520
+#define GS301_CLUSTER1_NONCPU_INT_EN		0x1544
+#define GS301_CLUSTER_CNT_EN_BIT			4
+
 #define EXYNOS990_CLUSTER2_NONCPU_OUT		0x1620
 #define EXYNOS990_CLUSTER2_NONCPU_INT_EN	0x1644
 #define EXYNOS990_CLUSTER2_WDTRESET_BIT		23
@@ -359,6 +363,32 @@ static const struct s3c2410_wdt_variant drv_data_gs101_cl1 = {
 		  QUIRK_HAS_DBGACK_BIT,
 };
 
+static const struct s3c2410_wdt_variant drv_data_gs301_cl0 = {
+	.mask_reset_reg = GS_CLUSTER0_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 0,
+	.cnt_en_reg = GS_CLUSTER0_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
+static const struct s3c2410_wdt_variant drv_data_gs301_cl1 = {
+	.mask_reset_reg = GS301_CLUSTER1_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 1,
+	.cnt_en_reg = GS301_CLUSTER1_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl0 = {
 	.mask_reset_reg = EXYNOSAUTOV920_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -388,6 +418,8 @@ static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl1 = {
 static const struct of_device_id s3c2410_wdt_match[] = {
 	{ .compatible = "google,gs101-wdt",
 	  .data = &drv_data_gs101_cl0 },
+	{ .compatible = "google,gs301-wdt",
+	  .data = &drv_data_gs301_cl0 },
 	{ .compatible = "samsung,s3c6410-wdt",
 	  .data = &drv_data_s3c6410 },
 	{ .compatible = "samsung,exynos5250-wdt",
@@ -720,10 +752,11 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 			   platform_get_device_id(pdev)->driver_data;
 	}
 
-	/* Choose Exynos850/ExynosAutov9 driver data w.r.t. cluster index */
+	/* Choose the driver data by the cluster index */
 	if (variant == &drv_data_exynos850_cl0 ||
 	    variant == &drv_data_exynosautov9_cl0 ||
 	    variant == &drv_data_gs101_cl0 ||
+	    variant == &drv_data_gs301_cl0 ||
 	    variant == &drv_data_exynosautov920_cl0 ||
 	    variant == &drv_data_exynos990_cl0) {
 		u32 index;
@@ -744,6 +777,8 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 				variant = &drv_data_exynosautov9_cl1;
 			else if (variant == &drv_data_gs101_cl0)
 				variant = &drv_data_gs101_cl1;
+			else if (variant == &drv_data_gs301_cl0)
+				variant = &drv_data_gs301_cl1;
 			else if (variant == &drv_data_exynosautov920_cl0)
 				variant = &drv_data_exynosautov920_cl1;
 			break;
-- 
2.98.0

