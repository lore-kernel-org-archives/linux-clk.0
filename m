Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097684;
	b=U6BjdhpkTHmWvn0He+xFVvNhodvtBP2Ah23pZHM7DdxMiUcKye6CDiJOGz2W/a5uBA21
	 DR2LuUxDv6jTIU50M4qrHWhBSubxPgzobUG3TMIxb6xvdBPfFVdYGLzFpHsGrpnGsO9wU
	 P/wrjz8Ali81k9uvGyhbh43VXbP5ZzjjzPn4SixD4lRTSVb+JUGBb3bJnWrylyEkAnFl0
	 Iqy0T4Fgm2SrGDZY3q8bH0MRWXWoaGFLCpEjdVNhJjjXeVZVlvOxhFDAG4r7Bhfocbhyb
	 /8bZ+YpNkw4w3/wS8ypJY7sPGRk8O9fhubzGVM/5+hfiuyHm1NYQnBBJq6/giuPLhYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
	b=KRulE6GvWcAvE2aLkky0VJC577fnlZvjEjD+JM2rRH6y3exEV4u7+fh3sdOwqCVtWKXN
	 v7oPUBKeTRAVjJk+NiABAfU8+qI84uZRK3Z+RkBer26AEXOtkXIYZeF2yJWd79TN/m7fS
	 EE6KVJlNbijo8/u4/it574mKMZVBgnOCwZPi/uMMMMzVgchZhJ4QQo2exx8i+CqHv1gBd
	 8jL3ujE8XwredcyvOngnatO5hQzf6outcwN6PytZhp4U+FpJNOlGISWVkk6X7jrA6lYZ+
	 rRwNUtnizZkOAbEa48MNZFZbMY241y+Ri6QpXrm9XqARjkwDb/ICRjDx+XeIQSJjkmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6A3606A320
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso5176670eec.1
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=DMY8xOhQY1AnztBtLBzU4t92Jit2qSnNBCMPsmRxB3qjiYuK6wKdtICIxu0GmAkTlu
         +YZmAbbTOtDWHTULe8wwF/TjZJ3tukzQSRc1YhuQACYPbWiDIzgloikK2IJmaZABhSvt
         ih2ppGzUg2FVBm8+mXOc7f6cBUXu/LGV8PTxjApoeJdOlXjfUr7Kt4p2F8utdE+KxIjF
         HqNX/q6HMx/Igh4AVRew+6FnpBvUK/oVpplzWtKwlE3OaFch/ezVS/ILXtcFI1Rw1q7f
         EP54BqhIv1id9DbB69My3eO4fShow2Wb79CQErajcZYzh97NDObhvQT89Fpg5H5YN+Bk
         NwAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=V311gzw6vV6mnOMIOxy6595zd2LWpkcQ42rQJshGz/P8yKGdOmI9I6R4Fwrw6iZbCt
         i9sT1NJBgEi92RnGYtNwB7aYNQGKQuauWUP7G+IQs88QHlH4lriU8AEgseBWDZktuVcg
         rvpCFoFeKEVfT3GGjhmRc+xlsjll+MOEOkaO/Rueo7NMJVGriUhNdjdXDKZaJGahcEwO
         llSi+CQXqrFWOAaPGsmevGzUPzRaC7nmZbL9xohVK0ov5h2k8zsdaIPbD8ycA2XDhPDp
         ODeuMvyU9Sgq7VQ8ZBZiI6MfHYaFNdEFIBLbC5Zx31Fiz62/81tNff7+GecndOSBwd0G
         eWpg==
X-Forwarded-Encrypted: i=1; AL+hErGosuEumoCb9YUKd8S5QJtU7ms/MRtew8fI/A6Mj4Hq6hwPso1qidZBUsQkLZwatkJF3zkK7Mx5QGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH7Zmb8VQuXSDxMOUU47JPOAAavSj8TYFoCHzZpMf1v8jAw78M
	yq3ex9+nMglLgfOCEFl9DomFr8Nj3wVCFcNyK2MFWEJcYAsHkA6c0fwX
X-Gm-Gg: AZFdTZe999eer/iOTMsLARcQcBwxEWgDma/BKL66j2ilvW6vAJKJFoKBixCGEIcsEJn
	tIFfskyiSxY+04HkkGP3nvEdSz7sovXqjvfDAItrKt/YyGp40DtNZ27YEPHVxRLcCTjNZFsmTUb
	ozVAG+Hx3ZqSjyqaQxzzZ/Hg6YvdfaLagBa1uL6Q6El62dhDy5J5cvl/QcgfX7+fTnX36T1+R/P
	k6SL6xQwCV472q0kD4fKt3vqs8G/9mmtlmBdtUgVVexhXiZ9I+G2LvJhxJMTvX9Oooka/CxVsEb
	iw93yPJrZd5bzBN6Hydo57rqyc3qJNnnKIuqMXyqJMKbAKyLUs8aTSf1bDwrUKB4vT3zlDu9FuM
	oVF+DA8dFg3HVFed7COR73tC6SbY/PujqEikR5+i390Tv7GfcDd9j22Vrtm63HOvlgGwa4YOHAt
	9tqcCVFxfV/QFI/9LZH9DHmFKUxlmF835yL4H8/vQflteD9+MQg1TsT4C7LYchL9QpDVW3uFbOU
	nQv0npdvSHR5oXdi+KqYVMmie7H18v/1Vs5T0Ad1O80LntPHdaVk/89JQoZeYXrLPledBIHsud5
	i3p5icNSQVCoEtLzi3+kXdePZkuMTJo70Dz9WeCXUoKn0DtqdLNuswNZLMCM75arGJZs5MyeTMI
	wox5HkWjn2HWVTT4t1/KnKCcHdTYg1+NF04rsywaaRblpiG4vbATvFDEelYcefrw35TxuMUYvaG
	YkSs9itxXs15M=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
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
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0

