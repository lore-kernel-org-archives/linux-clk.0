Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097620;
	b=ptS/g1g/VsvIt8bWmj7A45JXWvERrK8Ny2ql5aGU1Hxt9TyKsl591km8Yv7qxfzXes3R
	 DdR5InD58A1h3eTVsm1olB95iM9Hwegd+SQtGkhSKeAmJTkxibdqKbsvGZKZ5TnBeQBS+
	 m+6ID7O7WQnYLRLbTRHPptOUFmUso5hYJSftWDkgaggnyHFJ9zJQepRcblSn/8LhxZAlI
	 F9CBnFVyMJvog93IwLVGq293ysazZnUiAPQLDeBdQduDsM1zgIQ8clU2QpHrDqGTZickQ
	 uLD7ultrqSvXlm23jG8LVTjaoSLdX4BMbTMJ5p/ieusaRpLTwz/y6Ua3EtInN2GQeOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
	b=Dq0f6JF2VOzqH2ytOW55lqfJyjoC+N0QBXdR+7bJ2QCPIDSoH/sFq3ejdCWmE54Jt1Ik
	 wvi6v3fLV2S3tSz7X0PDtrlrBxyf16dSGd1kccd5e4Ff24NSqtPVXr3+vFctkainIW1vm
	 Rviv00LCKBplXfW6VLnlJU2G7EZYgqBgR6+QsqBc3EigstDw8A7CUKrfL23tP7TopOkcx
	 BO/z5DJat4Lklark4cKqvwC7Hwb2CaF8VBSvXgsFLGcSq6rWuXDqW/inIRkMuJI+a//FT
	 DInRAzuQwPnsokL6MFvLaG+UB6XiqcRx9eY9Ao7E8EaKE8TmBswFL6IlJU17ZcY3jDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0OOk1+N;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D23A606A327
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 07:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D23A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0OOk1+N
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2894265eec.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 23:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097619; x=1798702419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
        b=S0OOk1+NUhqD9O0MCTO3VUzrF9e2jFVHO+79dTNAaTJ3Ki4P8HfRNb4h57knfeaFa/
         X1CvujQunxhj25bYm1oI8CMa2E05ykYlmBagfqA73wow68jgCim5Gwi0iljE3qiS6frg
         kHnwvmWpVbPHkCnMKRoCq7rpsr59uzXX7JkMTaN3aKM1Dh3LPlWmme4jGRaI9q2wuHhr
         PJxcl+OU4jqYyF0firsZYQHxM6ZTLhz3jZuHh35swo54ffs/BgrQROGbpWxXLBKnbK4B
         64obpdAEO4U3t+Mh6jLjH3JwfCKIToJkgih2F76JYjPB/gJRKp8ZtUTD2NDwLGQ57aF1
         z7tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097619; x=1798702419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
        b=Ygv9kNCRVqMT7/ft6D4pvhY6zVaGH+gvhUFBe1wg7lWkQVmY8rugdawlubTXdWXkKj
         xl3qr5aazzc27mhlQFyDhO0639UPaPkAFrnitnbykqUwogZ2qJlLbumcuR/KPWAbgAFL
         BAjInRHw8Dp+v74A//3pMDzthdSN2vgmbFYP8+fFzu7wN0lbQ+GJBh1i4bP1EdVBxnak
         e7mtbpAI8fvTn6kclULzbtoqsX2j2raQFqnnk4+35HhIbN4YS9hFbJ3MVVXPbaEEw8ri
         FIjJD3QC9RCDsSMH8yoXJqSufZYj9E4sn+8lnwBT9lxxhWKmK5bst8F8EqRxU70zSGSd
         u5EQ==
X-Forwarded-Encrypted: i=1; AL+hErF/Ip7tnowhXyXDYuO/r3Ovbyi8Wka9doBCESXHieQ+A3G0f7NdHN20bhjT9TMCAxFTQ/I9nVmqRWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUr9SkvSXdl52JiA8dd1jbq6z3SykFuLBgHiZnPtCfZ58euEqg
	JQixkigw9U1NcRwRqqWOXNYuIcorONRFktI6eQjjVjI5j+6R5SzjCkp0
X-Gm-Gg: AZFdTZdh/jpD/vw+6lyXNLkEcAh66UYRrCII/AJ2vZDQxDXPWfCM3HRdTz4ud6j6cxf
	IgP+cTIHhZRhw99ku+nTZTp+qDDUJO2xDQmZjNU53obj06q1R3R5PzXuq4NnsG8UY7i9FaCERw4
	OYbYMePaeX5EgrvMBuI0rvPzA/Rgc9/peBDvsrERG0NEIrKhP4KX3bdtbAcug8J7JKjv2GmdvzJ
	VrwZJQLy8I4v8JGff65JbpFZM9FDi2ZGGkJpLYmvPUe3TDkXiBpTLV7PvIpgbEJm2aFK9+XHfis
	ULf1PhTFCT9qABzJctRNV4qPDh+xAFOiTmfPBqPBdwB5ZzNThMtRiy0z23my0Z4rY4lT62R+Ir4
	teqvvq2g9Q9iDoHqVLsPqsrrVtdX4Nz3crUdIKTsE6dQuRlbzWpT4269+FUP5dmuM/FLca5D/Rm
	YHfhqM4+Q6hD/cjwJn3YBOHpIxkpFbVeYFxJax2RnDd1ltW7rc7wLDo4ce/W/KUFSdDln/WQTm+
	vETvPRNd/V+RecKEyUB+QT/f317gjVbgZXDA2JTg3fof7/hEKVOQ8m5CNfaCpwVoJraeqsQRs1Z
	CfcxnmF6EfZmfDh9uARYwwUqtQKviHqWEthrIb42T1Nke0BpRfOZqc4Gqu1AWqjhwuYadUDiZRd
	JC9cfbn1WgyJMasJa0VvjyLR/bBIor42d1SjuH400FP1vABafsXYvIhxrz33cvgFAGw==
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr11379192eec.20.1798097619184;
        Wed, 23 Dec 2026 23:33:39 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:38 -0800 (PST)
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
Subject: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Date: Thu, 24 Dec 2026 15:32:53 +0800
Message-ID: <20261224073316.285601-2-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.

Add its compatibles, and BCM47622 specific data.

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
2.53.0

