Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898721;
	b=QIjF60KNle7qkR8GwZFmSLhmNpevkAgqb0j7oqpZlsJnLMXV67uwMYRxB6hfptnGjRTj
	 HYRphDLT5dPmwD5QEyi/95bd1nEKQIFJp29h0wvuagRavJ51KDFx+1QENV6Id0258pHSX
	 aSqGFfYEgAg2C0/f+tg6m6TwWi+9DOGZhV2OaliCywOmxFuG45OX+IvoT+BbKewOIbl+Q
	 Mlzh8KegEAUqQnVKIE3QtSsj3h0KyIJZ7ViEAW+QdCsTvMKEAXDzVwdo4Xu/YMOE4v6sf
	 1ZCItXUnJIOl5czZxS0mQ/qG8TxVTlwz0+GaTsGA4xf4XgDWThrNzBssvRnD/KzXsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
	b=MhM5ZDA70kYPGmFOWNz/Bc9Fwd0fIfsEJvB/4bdaCj72csdQ1ML00PykfQwsS1dg8D3C
	 rFUnOe3M6QLYey/0J+4x83z9/H92ttveR1PtHgVC6t3cCn8q7xfJ8ZOzpqjeUmnVqCldS
	 QrhppaDKYl8Zi0/x7vDzkKUM/5ylCZO44svNmIJK0rOx3poxWG2zjZ6dPMA4STUMBfZr3
	 UACHHT+4SKt1o1WupLF5uduiQYg8vyNupZBgoeS7faMICwzhvv/xR1SIW5US8Kdic+EEi
	 CIyccKcS5oXPwzxAeYtcJTJBU7sZVbqkTrkFZDn840FCcYF5KjZDnORmCgfIQBl6Rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vac9r8yt;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BAF606A685
	for <linux-clk@vger.kernel.org>; Sat,  2 Jan 2027 14:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BAF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vac9r8yt
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71743cfafso53738045ad.1
        for <linux-clk@vger.kernel.org>; Sat, 02 Jan 2027 06:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898720; x=1799503520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=vac9r8ytBIjerwC7/l1NxACNePv0pU7T8Og2tJxhRt/rPInonVgt7ufxz6Zq99E35G
         c0g8o+OqmrdYwCsEwQiu9gOe3D+zUXc6OqdaG3q2oZUv4xD8xHSEeu+QYmryvWMxn9Mq
         lWDu192EWMoQolFBT/gpfkZoTiCiUfvHdIPdRICB+xWMS0MNB/vgG3abg/lO4GFNtV98
         ByJMHC4tAn5pDuz7lGG7QHtG5zt9onfG2GCJok70BnhTS88ttCiwNbnc3tO6/w0dBkQ9
         AVuYYxdMyQoORRla6bsTs//u/krWujMAo6s2tK2HbdYmbd301/SqzfUoJkgFzUh9meQi
         a/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898720; x=1799503520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=p/qgpWUniqO28gwW2qCz+DCFio7t/oKDhOd/fNhkGOZEN0KyF+65FTUrxkGxt9fJT7
         VEoeAuARn93P+YW0fLslx7dhoYCuFwZNxNV5j1Kr8xLUgty7eJyis0duyUdhbW/TRCuu
         hzS8BiNfua7uJ98g5kspwY+anc4DyrYWhL6h6VanV7N987PvUkScWi6yRdquKx8dPENt
         enB+I/eWdHRSEhr2U9LdBFbWxPLk+4VoCCPTHrzWLmvLJ9psgs8KG1mXFIXPop9GEBmP
         YVYXhL8VDHoQvbSkJO+EkeegK6ialpV7GvTF2Ri6gSgU6ankt+A72WCvuzELMXUbiPrL
         RGaA==
X-Forwarded-Encrypted: i=1; AL+hErFyFEniZs3J7QRNR/7KWvCJbZQ7ApOpr/87AU/rerMvW/m2JY+hs0OgbvBhumuRthKjSKDlZj7Q+oE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOMIEY6ZN0SuNHpV3joJz+Tiw7qFjRrqXiytAGfTuKf8+9CKje
	hycgQ9+IYxAqCieERDn1Ohh4xr2qOlokL5wEILtkGmAoRvosGKwaAqLr
X-Gm-Gg: AZFdTZerwVy+XznY/JKQTSwMnt8W1dEPh7Gi8biJ86vv5lE/bsAv62NJunQbdih9IKm
	ARR7BwzNpstRL6bSkmTnNU24HrOMhL0sZ2cpBNt7ojJZKaNG8AxObZcKyE32GZHpySXbosFE0Zd
	8bjvG9Oo0qhbeamLDmxozZmtEc8GByDPziGtenPsjqYmCimPmPoxW3zhqJlsxr5Ek7fKR829tj3
	F/hewOjkTlZYERQf7ovtw+Liq8Cxdg0CsXm/aYhA/hRHWGlISp1R7UEB2BbGagz9xCFMiNEgBSL
	2bhzf9BWYAQtVUcElUY9KFZh7iTUZAvLANZGEBhi2Sl2Hzr3EFYKE3QCbPEfkissz193UkmsRX2
	nPN9slJhiWnpHBZMT9ATLGsxPA54gYB+dKqHjmegPhorXoVYFvitqkfzfR58wXsTej0McC+8ckT
	WXq/si0LypyzuqvE6RBkze5X7E3uRETI/wdEvanaF+pbsKtOnPvsTWBUjaiNAbv8RoxXITPwnlK
	P8pZGSOZd5xutOfHINmIlbWV2Mx6Xj8FDPXGFadgvM6ySpyQ+Nsa97KrA12RnFnxLZFbHEJl9QQ
	ehsEkcyMPgKjEZCWYi+oEkPQS/EJh52MILZxsbYy95UhGFeeb7eZF1Dm7V7yAocPOZuVy/aCVjD
	0hpSRIKKpXugv4Ep6qSMkGma/aqtRy2UkyNBeQYyxm8W7wcUNzQ==
X-Received: by 2002:a17:902:e84b:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f7722c9b9dmr288973445ad.34.1798898719467;
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH v2 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Date: Sat,  2 Jan 2027 22:03:56 +0800
Message-ID: <20270102140417.1204477-2-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.

Add its compatibles, and BCM47622 specific data.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++++++++++-----
 MAINTAINERS                                   |  3 ++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 +++++
 5 files changed, 53 insertions(+), 9 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h

diff --git a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
index eb01797f8262..fbeea0a01e17 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/mfd/brcm,bcm6846-pmc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Broadcom BCM6846 Power Management Controller
+title: Broadcom BCM6846 and BCM47622 Power Management Controller
 
 maintainers:
   - Linus Walleij <linusw@kernel.org>
@@ -18,7 +18,9 @@ description:
 properties:
   compatible:
     items:
-      - const: brcm,bcm6846-pmc
+      - enum:
+          - brcm,bcm47622-pmc
+          - brcm,bcm6846-pmc
       - const: simple-mfd
 
   ranges:
@@ -46,7 +48,9 @@ patternProperties:
 
     properties:
       compatible:
-        const: brcm,bcm6846-pmb
+        enum:
+          - brcm,bcm47622-pmb
+          - brcm,bcm6846-pmb
 
       reg:
         maxItems: 1
@@ -74,13 +78,18 @@ patternProperties:
           resources required for system operation. CPU and PLL blocks use different
           register layouts and are outside the scope of this provider.
 
+          BCM47622 domain IDs are in dt-bindings/power/brcm,bcm47622-pmb.h:
+            BCM47622_PD_CRYPTO: SPU crypto engine (bus 0, device 1, one zone)
+
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-power
+            enum:
+              - brcm,bcm47622-pmb-power
+              - brcm,bcm6846-pmb-power
 
           '#power-domain-cells':
             const: 1
-            description: Power domain ID from dt-bindings/power/brcm,bcm6846-pmb.h
+            description: Power domain ID from dt-bindings/power/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -97,10 +106,14 @@ patternProperties:
           are defined in dt-bindings/clock/brcm,bcm6846-pmb.h.
           The PLLs and crystal output use a 50 MHz reference clock.
           Zone clocks require their associated blocks to be powered.
+          On BCM47622, only the PVTMON acquisition clock is provided, with
+          its index defined in dt-bindings/clock/brcm,bcm47622-pmb.h.
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-clock
+            enum:
+              - brcm,bcm47622-pmb-clock
+              - brcm,bcm6846-pmb-clock
 
           clocks:
             maxItems: 1
@@ -130,11 +143,13 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-reset
+            enum:
+              - brcm,bcm47622-pmb-reset
+              - brcm,bcm6846-pmb-reset
 
           '#reset-cells':
             const: 1
-            description: Reset group ID from dt-bindings/reset/brcm,bcm6846-pmb.h
+            description: Reset group ID from dt-bindings/reset/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -155,7 +170,9 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-pvtmon
+            enum:
+              - brcm,bcm47622-pmb-pvtmon
+              - brcm,bcm6846-pmb-pvtmon
 
           clocks:
             maxItems: 1
diff --git a/MAINTAINERS b/MAINTAINERS
index acaf7ac989b7..5c61a65f0645 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5465,8 +5465,11 @@ F:	drivers/hwmon/bcm_pmb_pvtmon.c
 F:	drivers/mfd/bcmbca_pmc3_pmb.c
 F:	drivers/pmdomain/bcm/bcmbca-pmb.c
 F:	drivers/reset/reset-bcmbca-pmb.c
+F:	include/dt-bindings/clock/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/clock/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/power/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/power/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/reset/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/reset/brcm,bcm6846-pmb.h
 F:	include/linux/mfd/bcmbca-pmb.h
 
diff --git a/include/dt-bindings/clock/brcm,bcm47622-pmb.h b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..53eece780500
--- /dev/null
+++ b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+
+/* PVTMON acquisition clock */
+#define BCM47622_CLK_PVTMON	0
+
+#endif
diff --git a/include/dt-bindings/power/brcm,bcm47622-pmb.h b/include/dt-bindings/power/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..62ca88f27b37
--- /dev/null
+++ b/include/dt-bindings/power/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+
+/* SPU crypto accelerator (bus 0, device 1, one zone) */
+#define BCM47622_PD_CRYPTO	0
+
+#endif
diff --git a/include/dt-bindings/reset/brcm,bcm47622-pmb.h b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..4d53f16b564c
--- /dev/null
+++ b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+
+/* Process, voltage and temperature monitor analog acquisition reset. */
+#define BCM47622_RESET_PVTMON	0
+
+#endif
-- 
2.98.0

