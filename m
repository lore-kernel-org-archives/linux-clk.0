Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898745;
	b=prsorcJvIyhPIdIkaGo0kIT3tlWYHMZajCFPkyC5fckc1RSELmOob2Lb9+OjYgQ6qGBO
	 Xbz0EKzytXc38+t2Q9b7nZ6/FPdeIuhybwSqpscnl+vEo9AsmjdKjSBJVE1Pbr3stQuHB
	 JRIAmvgNTnRzjFENFLwk42UKxbPkVdSiOXOIaCXe8g3j4lxWkS7Lk0ZBKySvE4jysE8Ui
	 4cX9/eb3N8M9ew12DoUmnU5VSN0saMpqwDpKpQ9GdbHvjg3IIbYm6MWQiZaoVMFUaagp7
	 HFgmT0hIDPqDRyRjfqcDJxsHQp1AGkVr8WlgaPJ1s1fJkqo3dhM5zk0P+dFz1vQWQqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
	b=Yjh07VgyQnrf+ylUEDXXnRoYmq2Z0NBhY/IrtdbHIfUMXS5unM4j9jxMNfotSoRd9fgE
	 y6s9mIigeMt1JRvjVlAIKJdzy+gMYAj2V+7SRBrF9gzhBVuJr+Ghr4L7t829/nKFCjqFt
	 b/FaACVxIXU2k1nVtcmy2UeI1pgP6SD69QkxtsZYtZ6enf/cs0JfCeqlXpo8IrBWzgo2X
	 F7tqfKse6TF0LkYbCo9N4iqT+5laWxJAaurV7BegTbQ29z5kw7sJz8gkiktSEnygBZwcq
	 f+Ls8lt2Xn75bIhpIDB4IBWtcNvNiO1u5EsEpkMqpao0L6j1cv9kx95Ucb5npIvmyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzYWrm1P;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CD6606A687
	for <linux-clk@vger.kernel.org>; Sat,  2 Jan 2027 14:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CD6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzYWrm1P
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f79ad9e321so62567735ad.1
        for <linux-clk@vger.kernel.org>; Sat, 02 Jan 2027 06:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898744; x=1799503544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=FzYWrm1PfuqRQ2CE9MtRDbRHYwo3wAokHrI1z1j1qPnhuCCETxSL6A455e+AxMq+jq
         jqu3P2/ixhCv8Cz8GQpXo6fVQMkDkJ9H+7jQJISy/Km21QtomEiQLfdWqtOkhr7OnH0o
         eYgA1jRuX1EfopIuC956tlQ+Eoy46s1I06ODDYJCUdIRCi8VF3fr5tNfIbo8Mq82UWxp
         HhNwSWRCGl+iSKR5YytxKB28J7lj3neQGB6RXMhXXdRvXAMyQIy8MeWiFlJfOWhWWad/
         EZlHbtrC96Wdb1N0H+65PsnGklgAte+z9huQmz/nkwlKfGU1SHivjdvuRtuCw+fhYMA8
         +WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898744; x=1799503544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=woNwR3/XIrUYOTO9sMShT1dhlZ7odo2LBhAv6Ne9hOrk8dV1Y+rM7iESvh7AnFaDOI
         KuGvmZ8TDb90BTtVXcMBxJVMnWNYBNpL92xWwlR5CKz/K3wLoGKeRK4RyM9x7kFxGggW
         eAMLjKa0FnTa+TczIQUvaPl81XWBNYB1OJNh1Y8s98tcf/ne7Mo5a8ecHfgBhic7iomS
         k6c43WGRCbHir1c0nDIryycm2+eRoLgLat4y/pKXUkNBzrbrB124uB0twEwE9dpNYXdb
         Sckn61BrZXMfwTCHfHH7n96vNY/mzns2W8NMahzBxtV3SUhz3BND12TVtzJAS2A7GUlH
         Qfsg==
X-Forwarded-Encrypted: i=1; AL+hErEK8cepWParyYitdK7cHLy0HimlIdi/D1Q+vcsZnPYWQz1aERMA2TcRxhI5vmuQB6qwd3defpyqRZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlhDSdKTVCp/hv7HxEKC1XzTaQ2Ld1e442T+jjzdhHvEJaj/Yl
	R1sxjIfj1dQykVoJ4yqTZlpTS67XNzOfkrzrzVni9EHhDb2BymHmsOVB
X-Gm-Gg: AZFdTZcWv6yJnoJagqONP1cz7JlNCyEocnnPgBWfna7LpBUp63E3ag0HqmMSh0V554i
	ZJSXnJL/4FDg9d1X3aL4VjOsreVhhaQtmHmUMd9gf1aM4GY7AjqSjI/6oqz8ctGkf1UKDu31cz4
	TkdCLJUOVIY/7A5HSNs0U/Gnpf7fh9+wP3aGsuFCoMySG0hXngAKBYRixZI6tLdHdNalqy4cyz7
	JBpE0v2o0jlS8KJSkdzM1e/lCjJxvd4xDK1T/nZmEaBfYokJwGPvI9S9G3T4QbBO6ngONZFxBu0
	wI4yFKTNrk3r6cxfj9IYUPFUpQSCXkaCV5M8pO7yv5Q4e/u/qQEPYpUQeEB3IWtX1z6V5yZ+7Ll
	OtGiZwLcrd4JlJc7J0+GviDxGbkI8xsfJmk8Q1dEzOquKKJ0P7oO8gKGN/BeH6Lra/OAxmCESCi
	JUA//HkKBj77yE7qMejedpI49FFBgZ+W1BYW2Haig4LdKjhbLp9ZrxVIPfFsUHeEXMErxBb9JBu
	Dr0pJHmpN6mIZkUxO508DeJ883cHN0WpmPOexrYkFqFq7ro/fo52YOHQLq/yFVyqn/HAEgKpOpH
	C4hp4APGg0ld3mQOe5ucCBOeQoZWoUTaQAyw/FB/kRFWmGVQlP0w0HEef3JLM8pt+Wufm1PZ1jl
	SJSZVg7sOY0xsHRwiDpp6dMzyHXgdA5vcoKAe7RHOY8KDWRF/
X-Received: by 2002:a17:902:fc86:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f77210e8f7mr278465355ad.14.1798898744403;
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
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
Subject: [PATCH v2 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:59 +0800
Message-ID: <20270102140417.1204477-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

