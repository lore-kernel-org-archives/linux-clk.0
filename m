Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683359;
	b=eja8IXxc3UI/MMkwNCS2rC4wD0UkFdfWQhTMjJ028GgzdvGNtpcm3LSdDjxjYswG0QEv
	 X1sMdCROBhgKy8a+aZi6ZTElg+WuADeNU4h1K558LWjQjpMAfLsF+YjCAQbwisE95ZMo/
	 8a4cpqJNEGHEzpT1S+RzIrl+nhz7Y9+dvmcUBz27eyAbFQi7nk9hB1i8rbF1m9Gz/IUb5
	 n16jE6THWjh2wW0HX6V7GNTQn/Wwoc91kM69XOuwCizVAqH07IDxH2I2M/1xz51HKsHO+
	 wpZGwb6lrAPliiFgqIRIKJKt8DlQl/MfBnksz6yuR7lmh6/imOVp142HY2j4DmiOvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
	b=rsqMwO+Sk20bLhNx2+d3HTjJVWAxet9reUeVypESvMWcjF8vtrj64rMILpsE//LcNw6/
	 IaTpb6LGKSPqFO084MsI8jovFfU0lo+6l8vsmnigv7tqglqN7R873JRyetIrJKuPYhqRW
	 Fe/CF6i8ZXCn1KMREoX2ylYdvZUXxazxifUzsQBqjLVOpqFTiWq4fcGWz33CftpAlNoM9
	 uh6Y047jL8znv7OO/ONkz85vUAca9s6yuG0rfSn6ybnpjd+hvSooRgBapleQveIacFLMg
	 J7c5iXBSV9L5QSULTiAfeHdI234oSc/3R38JVnaje/3YwmG9e7j/k1oqShpL2Lm73KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SOXsOI/L";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C684606A692
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 02:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C684606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOXsOI/L
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56074c14164so90030411cf.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 18:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683358; x=1799288158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=SOXsOI/Ly4TODDQ4YZRaBaAWd3qi7uYFn3uNimGtU0ZE8cfW/Hm9Lsty2tgsoX/7WR
         azKsUpqs2sRsNmCrjteaV8i601ccfKXrrXyxfJF8+sm7TtAZ8qn14Hc1wAIFsr7uVIg3
         RMZPgOCj9V8WtnYo/PRdvaKWb8ayUOPc2+5qvgnOsZGW5hDo3cCGggGbzzmFNxCPIpYJ
         Rc+iosxKqm4uLEIz/BIz/MlZq+eD3kuCMlgKJe6Q+jADaJjq/MaHrs97N8qDneV/KkYY
         Ja8wdHV5lz+0Se28pdPuczzojVZ99pPjEbgCXbvYndLzaUQgjaUlzZ9t3ceqKpgmbtkZ
         RNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683358; x=1799288158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=FCCiytLf3mACKtroIFWZOmWUjaxpzLZqhKl9orx2A++fmzMaBe+Cr5utyE7pj2Fm4X
         xFFQxF2pUKvLCkQ+6GeRmITQTFh9VYhzQFAR7L8Pl/QsDKcvn+wJtVdUwgO46p4/XR0w
         qWibjXrp4iEGBG7k326Aqhk9du8sQLoF4DB6QHMJYPTXF/CrUL9F2QF9j1e6DuA61eRk
         m+j6Gh0mnuHy7IP5f/ldPoSObxuSvqMGqyDiSsf6+xnMAfxJyN85sG7wfbgW9Rt+eMdJ
         WMTQ4kH7HeDCEn1cqnlRStBJFkrPpOrGdH4QqXflkGKCWaWyJXQ0Rp9PZ3nsO/aFupI0
         vCUA==
X-Forwarded-Encrypted: i=1; AL+hErGhJHGrTOu6wsq6FhgGy80BL7kbkr71w7Sr/PuuanCZIBtzvhqGcO2SKvrypUMOukv12uoY7eUSGm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRbYJhkKeYNuEn8Pw7U+5XccqHdOdJqrTF4FOLj0iugBPVjisM
	o0xFqKjL2eGRqzXlrEoom2zCBRyQPe0WVTEbjSU36clJGoc8moeVaPt0
X-Gm-Gg: AZFdTZdb7yH++dk6NQBEDWswMHoRrCzsJH2BlfwVpPJ+gfed1WIpQwBkkkUEwjJoOq9
	VExXcRi4o2l3wuhra1lk9o1ibqBIYeAXewTep/AGw5K8mdwnQfqROJkqXGqK9QMLmPCJ4z8zymg
	/74+FeC9OIn4OzBHqFJ9+JyqupmiVXrXkXz13rLZpgO8C9sWRZ/+9FywaHHTNlQnjhwOBuPbRkW
	IA8AhQkfvLBfsirnNx6UvGB1wrYDKIgwOmdxWC/4rrLDkwO80p8XCYAFm0uFS5nv+7jDN6Hq4ZF
	FqsAsvSnVpzPeVPj1M+kGPDSV0mUzt7TmNVE6OIa/l+JncmL9u3c3ZZVmrg7srpcCZwMh3vQGI7
	Vtub4yDEDydCu9t3QPua63oYbwMxcfChwEV3uPbSB2abxFnfuw5MZXcSlzLyEsiv8I3R7XF/Dpo
	1stnxaEg4rbUX1tzWMZXAg7f9lkEtwvvMzCg1zW/ZKYPsO8UraZMYfwdmou3VZUkpx6yKWXAMWl
	UWglYp9WRT2miGzLwK9IVK//cHa6nMS6iqEJZJzNYehHyWY9+g5n8R33TUE7jZuYOjN4jFQhCBn
	IOkvtVP01CjT5h1eqp2OuU+lPQEBBiGALpz04yF7OSTBezxHsCFmMSdazGeBRLJrUvLyeSQwBke
	avC40bRygK7LuIubKKx8hlV3lw7ff001fvJ4Wp34hguLKIJqm8fHDEryEsAJv
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr508545851cf.4.1798683358191;
        Wed, 30 Dec 2026 18:15:58 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:57 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: clock: Describe the Samsung S5910 clock buffer
Date: Wed, 30 Dec 2026 21:15:47 -0500
Message-ID: <20261231021553.365721-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

The S5910 buffers the reference clock of the Exynos modem, and draws
power from the battery even when the modem is off. Describe it, so that
the host can put it into low power mode at shutdown and take it out of
this mode before the modem starts.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/clock/samsung,s5910.yaml         | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml

diff --git a/Documentation/devicetree/bindings/clock/samsung,s5910.yaml b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
new file mode 100644
index 000000000000..48ecea5c54eb
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
@@ -0,0 +1,45 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/samsung,s5910.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S5910 clock buffer
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  The S5910 is an SPMI device that buffers the reference clock of a Samsung
+  Exynos modem. The host configures the buffer while the modem is in reset. It
+  puts the buffer of a modem 5300 or 5400 into a low power mode at shutdown, and
+  that of a modem 5400 has to leave this mode before the resets of the modem
+  are released.
+
+properties:
+  compatible:
+    const: samsung,s5910
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        clock-buffer@5 {
+            compatible = "samsung,s5910";
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.98.0

