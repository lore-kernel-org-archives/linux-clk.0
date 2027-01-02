Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898772;
	b=lXV/p5mkTOaDvJk7ukHu+vj6hfhv+1MC13lbRFNJxJjwdNhT8uQJPvW3TA9mzVqSkLdD
	 d341tp5MI+1ny7TJkCk5qBbhcxY8nkBwWmTD5zmTitmmkQeqOa7Pbq2BYiHI4L0PMFZ9g
	 IBaQSFuLbyEQBepBxM5dMAGhp+1RBZoKLo/7kH+R4eNpr3H9H6/okn9BTXsGsKhf94oz2
	 otfhs3yslakdZJq1iL3zJ12SXEXhi0jRcizGaxQBnYmKU/h8MFANnzajRSGTTam3CeFTh
	 IAiYkAJHh//DscjvOx84QQVSZGdUoGhtKFFsW+CaHM5Ey/ygx2AA7L2jSiL/mm5eDdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
	b=NZNxi4xGLgkpjR70STJB7zRo//qSKnHNUB6NpQqtdT8wxz5F+1AQzz3P7Z52Rn6MevWO
	 NFPgJgiIueKzS10RnNPBt44aI9hnhBedAjqDAQrRysJfAr92umnJflc7b2t2mwIooAOLC
	 myN/qNJGkWWFqEEjCuXLBwP4DvIczDRodi96fSzjl4c5u6ipDRkEXXtoV5ZoSvJHuIyAv
	 7kcn87iW8OUuk1+xAw2e+j13udUI5yUKb56IOacfdgCUlwlPD2Yo7iHEXSgGYnaF5iFN8
	 6qbGZKJNLDkfI/wxkHwPJPhIG9EqF6Uc6F1s6oCMs85zngGwb1z8GoAc/UozR5N4qAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZVpxzKE;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47313606A686
	for <linux-clk@vger.kernel.org>; Sat,  2 Jan 2027 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47313606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZVpxzKE
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7a7d28898so64277255ad.0
        for <linux-clk@vger.kernel.org>; Sat, 02 Jan 2027 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898771; x=1799503571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=sZVpxzKEVZPiIzfn3zCx/u7ZoPq+/+Ql7Ys1ePX3zNp0IJ2DbihRxqehauewFuSfGe
         qywAvC7iJ+5xPy0fn1xb8Ix3xTHlqlnEqfaXRUSxnBG4zJpzcZBuKjc/5NZOX08xvOR1
         SGiLyK2zP9jZ6LWQPYRd+8e2GTz/d4k5E1KHL65it8lVx5e8MnCIRJSZpWQACockkj+u
         WhKuYbw8i8DFlXZbnTYhaQu6f/ErE1ipOGfIydMITvXK/yJlxG8BwlsFU0N06c5HHBgW
         JiF3VJ2MoP7Tzgk8vl0GCQKwGlZXHmfDwIohFHBQ7kgUTnCSZBtZrMzQm3K6+dbf7iiM
         rlRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898771; x=1799503571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=BdmARIgmsZejI3E60lORi6Q7Z8iuFMcgwBZ0L23vzUWAll5laophC+gpwjaoh7CsTz
         FDeoPlpW+/mIDgma5LuvY76WttIJ0odks8N7hVVCPFHEjV51rIDSWHmADIjwWkVCzfk6
         Qq2PcAmgKfAZC6A2UoNMzOj6Xxbkthn4n480SMZubNBLhMJjYt7DFHksH34rVPfWK1Iw
         K0FJ9dgR3PJ2D33iY0EKFhoBqyThCHU4bKwk9i0s6dqjfGKBdxZiVEkLdIXVauTO7PTj
         OM1pde2h1MtrrdPufw6Al+u1dWToAgZpdGmwDCehmZN3ZWEXCKlRLODnVVH6J438Y2MV
         yXhg==
X-Forwarded-Encrypted: i=1; AL+hErExEMwCFnNmpfK/1fsSMyr5kVGetqiogdaMoAmnRam053M/kzQ7kj8vDGgLXoF8BADAEqzjnO3I9NA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3tBJCV5KimMNe2ny2kJBhBez28dsnBshHv/5WUOopEWJlgica
	/k4mEDY4FGhjm9okBikOfPbFvMJaXyZLFfOhxOx+pCC0s78AcnqcER8n
X-Gm-Gg: AZFdTZd+UVs5UN9w6uotn4Xjd6lbWt5I/YjBRppBVHQLVZawCRRTkFM+mbskrJncgTy
	SmwlcpB3bZA+o/uqXLc3G37ijaJBnQK9XQy4lzCT1Uc6gH6G1M+/6ONRB7BMJiPWGuHHpNzIZ8t
	J/7vhHLJEO6AO+B9b0eXxM9xWZyzzVlxSnETHJ4TL9J5ZSpy6aC6bt2RZNUO2vAF8s+Tcd1azEC
	whPIfHLtQsouHPPTxaWNx9qKoWgDkR2WuDtn/jclaEgcV3Usr1fKMhZk/r4H+HOJXyUu696e0wJ
	4dhJ0QIh8KjA95fCXCpGH5b705DU1DLMh+sjft4fs3uB97o759ky7kkLU9yycizEkXKp0NXypZI
	syrEgG8OruRj4KgijiVg0zplc5mhgXRnfKb9kyUfptnoRE+AFkadl01xtcBKTm05pXBToOX0x3p
	UdJWiorr6R3+Rko3eanhoUIEHpYLInlwET2q7Y548hwVLxOAqldXieigwHyQspdUtD9860SWbXu
	hsxB5mCaFTS0KVvZi7Ts+5nroHdJUF+mTmVUtOb2hZF02RVdBkJaZEKVA2mTUfIxK5s5kEKuP61
	JGWmJDpwE92/VTS1Hh+BFyHw/Ln0diHkPWbHqGiyYk9MVbJCgVJNo6JzsKnOps0rUsJTQNj8XlQ
	mmPW+vkZeQwBdSou3NV0akCIG7AhK+sN3WxGvQDq0twF0dq7a
X-Received: by 2002:a17:903:1a4e:b0:2ed:146c:cbbb with SMTP id d9443c01a7336-2f77210dd0bmr291478655ad.17.1798898770585;
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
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
Subject: [PATCH v2 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Sat,  2 Jan 2027 22:04:02 +0800
Message-ID: <20270102140417.1204477-8-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

