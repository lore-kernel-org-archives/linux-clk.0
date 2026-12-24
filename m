Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097650;
	b=Rq1z6KjsCr8jymBlqMIlZZSG+KAtSbwSibyEvqAUFAFWVe56UDSBxQBnBO1vU6IXNdEU
	 xYsuWazJhSdh9FJHlSrEYb8HJTkWQBLr1sScfU9SM8sSO/hsozDh5FdaKt29EddDH8RjI
	 ZamrpWPKg3avoFfxvLtBQFA74YjmoZ9UnPf/2wY9QQJQH/loV5DW4mlXDhUxF64wYY+W9
	 Wtrbi2rnuC+F0MSilvehtdcY4or9ejQc5VCqqMkhsgkOcC4zcIi8SizRLrVzRyKoADxol
	 RjE7Nq+wmrXY3EhBicYJDrnShqcCsdzp0/sak7X7qNFEzKpPB/2SDcu0uaL0HgNa4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
	b=UybJsPnKkqsaQnWjlvptDkk2C7QsN4wXQNnBotFzKvDLHFTNQjQPuWPOmLWVrylKOaXF
	 MnaZZX+nzTkWmZFE1l66mdUbEowoiakVbkLCBvZvWJ/0zY0W3VY0jdFFskVBvCFfYl48C
	 25bJ7ejFVuW6FNN4gE6337U9ocUlLWj4djjxL764OR+B2aAHNLuyDvaAkvXVlBB0yIOxm
	 7MFCVt55TRMPauj+Rw/OTX1b4sxqQMFoEEFbLFWedZqev4dbO+ewoDMLMkT0WBgXsydgl
	 Lt6aSADmGo7S3P63AtBhZMGDwZUvTRhFldUllHd+flvqBQahdbjL67KDmmk6bQ6WY+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DB8606A32A
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DB8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso30733eec.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=Kf6VjN0eXa11n+P2WOLx400y0qlU1wbHvo/ZMkZe66jfqRXOJbqC5xBOfh//PVgu4s
         CO7WMUT+RZZfxG2zHFZ1weHVCDGFO10+ZjuBgJmHv9knW6bX9Hi/eN5gX+Oe4p46bFbb
         KcotzJ4tLpCFAtXuSZpV1lJflKGSIqsXwBpudo8moJFAy6Xa1TGlrEsy99uGcct1SRuL
         dVKjIlZ0Su3sbtHmanFCqPpklhIhAnpjhg24XY8oi0gd3Om5PLhomxZg4k0sEqtlwTO0
         yLDil6q1eMzF7FJg//j55TXMJYhPJDdskK222q9HbkGTGd9dH6pWm4eJTWQHx9Nci+2E
         tbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=Iis+KSxAlsN8dK1NqZfhZL1FwZq75SfBFcqDiOYJuFE11cSXaN1k7VtSofJsruoQ05
         UEtD5dOteZLI1WseezhLDjhDPIYZ5rMSDyAy0CPNQAhynkGZS5l6u/esqUxyf0USwmWt
         aKq0G4IKsa8+IXMl1MCVFZZ0SHwMpYrmWMdAij7ec9urDgu/Mx0NqQYnsiEprWoPQmGC
         jFpm64PFItfV7YcfbrsgSDwUPXqtMHBU6Jk3/qd9Lkxk9mnyCVqVzkbWcRyoXAaELqdj
         axMtzJPoLRxpqXR0IuoiXPfCXrA/city9iQ8PI0Y5AMQyQJu3XH0p7u+EKtCRQ68r1eu
         1rhg==
X-Forwarded-Encrypted: i=1; AL+hErHY//gft7W6XiHMKjKXemuhV8pJO1DlnE8LjGxuQxAjZZwMjmAL9Rk5lBi/40QuUxoBxz8Z3VOj1d4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk/P69oUBCfp92bL5wYDAJcinwAMyig+/t870YFyg7adFpRRG+
	6TTCAkdq6tUM4YD3OIYkeHHs8wuBdibmLYxq3JrGJHzLVC1VIVIIfTPY
X-Gm-Gg: AZFdTZcENmdt1/nL6T5UdPY/FKBLmQFaIr4kyyCqWmY7FSduYDcSntb3EsZaLOO4DCm
	9gWius2nPchHg7ISVV5eoHp/EgWqEzKxzyAz4amuLmqHySDk+fo7G5ttgEv/forza0FSlBzRYiV
	KkY7nklAPW6U8tKNTdTuVdJtcp2BvaWXDLi0thBhvDnKWT7w2ZDYoAK8TITqWkc7wixSIKjRgAs
	pmAQ5VxcANS3XWLP5Ed5K4O12LCrdHG+R2Oi+GP0bOGf6Km8x7zpc4B9gzikB0Hbw7NdhoRAQGa
	7ms85TEVlU8dGx+ghezeOVvGuJyXl4LISKvSqOL2PmtX70sZygIBxSXLoC+q86udc1LanFT4KrI
	DFrfBcRtqLUjdQm2mYfYYve+G0SpMjkNlKizrgXISv3T0kOr4PjzKegQ8/h753QP+wxzGSrOBOZ
	Cz6u9VXhPPttQLhUMPjLTVFaHfmzLOBTUf8uA86amG442pRfE2KA8Ec5DxBf4C91RxHmhBJhiY/
	c2h2qd2yHDiQav/47T8+012sscLx5cTThFFNvIsNZriVgIpAhhrdnus2j2jGcJvx5BjM5wggW+E
	NCgnlcWbPOdkTI87gTnP+TnjGeRBOSYSdinATEWaz1k+x3XIJZL1vEXaJgRkArmwOxu3ie6wYMs
	fartrVwN7C+1aqJPdDqxh+BgGT5vouWcZtESwU1EFF2vOHhtfxYddC/GMTlnMw+CuHQ==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0

