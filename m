Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156278;
	b=p+vT5HdmZNK78IjB8Rrt8tywkVUzRc/xrfurpysXojddU2nzGzpk0SiQD/1xlSyL9pQ+
	 BJ/xuACoL1HJkhjp3KhxlGjYZj7PliI28J3oqThT328O/pAqILTFB0Df7JcKcTkW4jwQo
	 x2Eau3GT6mZC5Ss10VN2Z6EHmiYuMx18xxxJoTeXaPxo45/n2FxK7bWJ3+Uy+z6h49hQZ
	 lYvMiJEgIheLGaCVeII1miYRuv1pAUMb++L99yUQQtLgVbaTEfe6rV0iGjvY2YJeC6C5p
	 xZgcbxM+t2qnhGalYIjQQTZbY7dY3Ejw7jJnm0QhkZlNo1QDS+51EhdPi+JRvo6YGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156278;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
	b=T67s3iRO49IdP3AoxiUE6Cr0nREnYAAHNTF0JQFd8FINLsRkY0E7kNFIVcKoK7d7V1l5
	 +u1UdXPVHvYZ1XTRKmDalk8YAaYDTosmUHkydWwjos9PEHHLi6ezxGzIc4jA4HF+fhNXR
	 Wt5cGBMSwlkGo28MuA0ye0n1rxzMxQoI5UQjPikrSnN3asQP+WDAqlyvx2jrjLQ4pOxak
	 UDxE3zm322reCAs5K+7E3xskS+BYN47PMoCM49OwyJEEMoZnFwvSXEwlCAe8MXYZXO13i
	 lARGFCXuBAS4ag00rtdYiNSMB1vS0uGgeJbbSZiZ9DQS19QGsuD3f3kxOKoljHxS9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0171860A5BE3
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0171860A5BE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so3330315e9.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156276; x=1797761076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
        b=NF0waioO7aVjToo0Rk0LFxnTNGBeGJyFqwS5SSbp0nPl6Py2iKPtEXgf4f36KOjZDH
         4FmJFPWQ22ZcJVyilO7NEZ4XNeA097kV1YDNmkLmyzucUmxtoPMlElj3ynUyGFn6JWtQ
         bV3MayoxNG8ilZuVSPdi+OEiq7vUQldEynwzTsNoE5fcFxoOTfwJJ9NWFgFnHFQhLMgA
         LZ5LIJhFJmQyI+yLIGVl4P/PTbSiA1g/xfz6cwJiIi8/KaUGYfoK3qK0pEeCYvXG7q8L
         ukMVVLPxu4aWKaQ9bjLl13bqlc7spGNNv7/kQNRaHxblCij6f8lOX3n+wx1G3gRPX7Ay
         vFaw==
X-Forwarded-Encrypted: i=1; AL+hErHxX2ZZc/lh5nEsPPnnw1n70XUpOonfmNIjUOGLasysLLF+5dY7YqwVYtoqmBnXbobnPjtNiDhBK68=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e+d7Rc+RHNGJLNpgA9JDpU1B7LyD0rBua9FPccHQRLumA4LdU
	QtG0d/awhmgMI4UpBTft8p7GlmeNCUmgPqWqa6wXQ3IxRce9GJ+gP39E
X-Gm-Gg: AZFdTZe+91UTMC4iXHz1nf8BGO6oR34qyDgngWPv3cwrYy1YQBfJwfsfwWHB7x2vIoh
	R8nHe0+JiLp7j4Zmjjx1yeJj72CpNngrZQFIMXpm0R7ewYY7s+OeP0o2A09eyeRhZcK2iXOOD9g
	oDekxFYpeYi1MU+RY0gTjjHe+1hyMEhhKgZ8a/uuuy374v2Hm+qrQpMwk98zz/c/gkKYrU6MB+g
	yxywRG/86uLQrbdZVG/5xPJCr/WavY4/OhMd5mKcRSJrJExqmbTn5PRBm7mNTj+RC0kRzk4IduB
	MDpRnSkWO8FhbDSZWAJblHlsUEqtSINhTh7kjl4Hra1EqvQqUurhhor4Hb5FdF9/xL10cLzi7qR
	0xB3eAtFnmONpcXMol/XKfzTfzDbTN1r5BqHsC6Lzq58XacVb7FKdHJvzjMlmRH6nhJ8232HyTj
	I4ctfOGm4SR/nasnsrTlhdHDcaekF+oFYJg8GsstkspXh1cmMRtl5ZiWbn+R+AV/yDLWpDPT83I
	Ax3JR5zgRRM3yRxriYfarNYwlsuBDwFgGUfJHY0GSABLg6UyoeG8J+i1lusv29d4kTkqNRHw7hc
	eILCJgsDoeusqA8+f5+BZEwTKw/ANMHaC14Dc2OKf1Ekfw2OYSjxp9WSsv77obGCRGpH864Fo8x
	XN3WcLWBkOVBnDA6ESGZbnIE0
X-Received: by 2002:a05:600c:540e:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc31c1a524mr85458505e9.2.1797156276360;
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 10/22] dt-bindings: clock: amlogic,t7-peripherals-clkc: add the video and HDMI TX clocks
Date: Sun, 13 Dec 2026 10:04:09 +0000
Message-ID: <20261213100421.907799-11-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The T7 peripheral clock controller holds the video clock tree, the VPU
and VAPB clocks and the HDMI transmitter clocks, but the binding has no
IDs for them, and no input for the HDMI PLL that feeds the video clock
tree. A display driver then has to write these clock registers behind
the clock driver that owns them.

Add the clock IDs and the optional HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../clock/amlogic,t7-peripherals-clkc.yaml    |  2 +
 .../clock/amlogic,t7-peripherals-clkc.h       | 61 +++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
index a4b214a941ea..71c0094f7d7a 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
@@ -44,6 +44,7 @@ properties:
       - description: external input rmii oscillator (optional)
       - description: input video pll0 (optional)
       - description: external pad input for rtc (optional)
+      - description: input HDMI pll (optional)
 
   clock-names:
     minItems: 15
@@ -66,6 +67,7 @@ properties:
       - const: ext_rmii
       - const: vid_pll0
       - const: ext_rtc
+      - const: hdmi_pll
 
 required:
   - compatible
diff --git a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
index 32c4b62037de..b88eabc5f35d 100644
--- a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
@@ -224,5 +224,66 @@
 #define CLKID_SYS_PWM_AO_CD		215
 #define CLKID_SYS_PWM_AO_EF		216
 #define CLKID_SYS_PWM_AO_GH		217
+#define CLKID_HDMI_VID_PLL_DIV		218
+#define CLKID_HDMI_VID_PLL_SEL		219
+#define CLKID_HDMI_VID_PLL		220
+#define CLKID_VID_PLL_SEL		221
+#define CLKID_VCLK_SEL			222
+#define CLKID_VCLK_DIV			223
+#define CLKID_VCLK			224
+#define CLKID_VCLK_DIV1			225
+#define CLKID_VCLK_DIV2_EN		226
+#define CLKID_VCLK_DIV4_EN		227
+#define CLKID_VCLK_DIV6_EN		228
+#define CLKID_VCLK_DIV12_EN		229
+#define CLKID_VCLK_DIV2			230
+#define CLKID_VCLK_DIV4			231
+#define CLKID_VCLK_DIV6			232
+#define CLKID_VCLK_DIV12		233
+#define CLKID_CTS_ENCP_SEL		234
+#define CLKID_CTS_ENCP			235
+#define CLKID_HDMI_TX_SEL		236
+#define CLKID_HDMI_TX			237
+#define CLKID_HDMI_TX_FE_SEL		238
+#define CLKID_HDMI_TX_FE		239
+#define CLKID_HDMITX_SYS_SEL		240
+#define CLKID_HDMITX_SYS_DIV		241
+#define CLKID_HDMITX_SYS		242
+#define CLKID_HDMITX_PRIF_SEL		243
+#define CLKID_HDMITX_PRIF_DIV		244
+#define CLKID_HDMITX_PRIF		245
+#define CLKID_HDMITX_200M_SEL		246
+#define CLKID_HDMITX_200M_DIV		247
+#define CLKID_HDMITX_200M		248
+#define CLKID_HDMITX_AUD_SEL		249
+#define CLKID_HDMITX_AUD_DIV		250
+#define CLKID_HDMITX_AUD		251
+#define CLKID_VPU_0_SEL			252
+#define CLKID_VPU_0_DIV			253
+#define CLKID_VPU_0			254
+#define CLKID_VPU_1_SEL			255
+#define CLKID_VPU_1_DIV			256
+#define CLKID_VPU_1			257
+#define CLKID_VPU			258
+#define CLKID_VAPB_0_SEL		259
+#define CLKID_VAPB_0_DIV		260
+#define CLKID_VAPB_0			261
+#define CLKID_VAPB_1_SEL		262
+#define CLKID_VAPB_1_DIV		263
+#define CLKID_VAPB_1			264
+#define CLKID_VAPB			265
+#define CLKID_CTS_ENCL_SEL		266
+#define CLKID_CTS_ENCL			267
+#define CLKID_HDMI_TX_PNX_SEL		268
+#define CLKID_HDMI_TX_PNX		269
+#define CLKID_HDMITX_PIXEL_SEL		270
+#define CLKID_HDMITX_PIXEL_DIV		271
+#define CLKID_HDMITX_PIXEL		272
+#define CLKID_HDMITX_FE_SEL		273
+#define CLKID_HDMITX_FE_DIV		274
+#define CLKID_HDMITX_FE			275
+#define CLKID_HDMITX_PNX_SEL		276
+#define CLKID_HDMITX_PNX_DIV		277
+#define CLKID_HDMITX_PNX		278
 
 #endif /* __T7_PERIPHERALS_CLKC_H */
-- 
2.56.1

