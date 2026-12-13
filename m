Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156272;
	b=aVYkgFeMJPIR+Lyil0vD8loL9s0rh4FLQfsGD62j2nl5HXNhy/1yk4Tv1xaHk+5vFbNF
	 pJd4oX5xDF93CKlCgYYh5ay07B6F/dOFfOoKybXoySGM029i42CXTtOJwYiDPkB4FdlXq
	 S/QKTeK+tFUiQUTs36eCBr/wz4E/wT2C3cQg5Ufl3YbRjtHgUpdV1rt1yV8XExk3Eyi7Y
	 5Gv5zhpb5tziB9OjeazX7czYfVYLLD1ewSYZi3uPDmRhYXreh3sg51TbhKeQpUa7JuEmq
	 v3dP+7YqZJWnkLbaXMYSZ9XbiWHWp6jsCecLsufJqevxE3uhnwMhcdQjJww79FtzHhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156272;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
	b=GqSj5ysEb4kye+3EwpfK3JtZycayKpKu2tfEAZKVS/kYLEE4KnIL9nUrdv5/vhWZGW0b
	 Qzb7XK1lXLHKJ9Iza939sj+NtvZSwqZkr3WHaeadeyDV2+QuEAxLUgv2ZLahDTegyWQ8w
	 J/gt3fr3OcDcQTTCRJZZwDPpChpsbSSphBa8TjdhT17hwcMtP30+3A+BOy9nBMDYRFrC5
	 22XnMT35r7vs0R3U4JhJ6G7Hj6qzpXEEkMeCSgoso73ErbG89PWaGKqI3qPF/INcRjaYz
	 TTfuCeFT/ifigkW7NooUFQeeiu52xpsWrCctjdSbvJXr/VCiNg8SvqRynqiWn5NT99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9F1606A681
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9F1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so13595265e9.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=UC1OhtZGoqP4aSPIhqD0fWvn4Ivg2lLvS19EQRz5mcLk4SanHxRS/NCXUEDmq2dp82
         zRjLnB8UUBs7bhfWNkX3aa8I+KHfcrG4DaR2I6o3EacjeifXE97LSh2DevLMQa1zWHjs
         L4kLdaxuiCE43oaNHexy6GXRhyk+enz/fygCuA/UzR5Q7IxD0Eni2GRCSBA8npwnRZqw
         0yYZGWeYTKmBd/R0JKcbwB8lMt65c8tCxB/fgJLMYnEdwO62/s3zateHSgdgx4MfxbtV
         BIBb1Zm/8mMFEZSao2YlDnNwMINDdUyVvfr6lMLQPpHXmmQ9sKQyxbvzmYZ5onKg4zL+
         eaaA==
X-Forwarded-Encrypted: i=1; AL+hErEwksGZPxmrIEDavJ/yD+yYJx8EU4NaMHcKqf0X/N/qOa8C2jLZOtUIBK5h8E0XsWDTXBOMDkW80II=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UoR5FwE4fbCdY3nsrBsEZCFVYdE6rGeBA+T8p3cdmvOYiLGEu
	7RxSEofCDxaSE/QKHg7UN2Sgy7fgs3R8qazvVABBFEcX8zMtQywyswf2
X-Gm-Gg: AZFdTZcCgyGPsKjGTr/z2IgmrIH3bSsk7YERAnHJNMmrdZc+vJlp9U5QTV9IQn32QDg
	rO+QH1oXgAB3QQ4/RYRLtQ6mCrW5STgRQXp86JixmeazKT4ZceZPp+oHaa+1OhfMTIO2WnJmsHa
	rpM4cwkNp/QmI+Nvw2ZKvLcKrLr9TuwYO+16llyh3WHNIKctnI3RXqsZoJT6TQmHf9iklWSK15G
	28L9Pfq2k+mmrIXwAFxN+Bahc5O50CPUjpODSgBznDixY7DBqLK2s//KaamarOOYK96K7xl1DKa
	DpBd7SwCVeDzCc+s9mEN1aBodP0WnUkr/vWWPqNAYDE29kr0L6m0o0N934XpH9piQQs838aINsh
	ZI3eBq6SL18osJMOpb5M2lipXUdqMK+HCNoCiQ/mp7Nd4AdpVXidWFOR5dL0i4nRQFTKM0lBLLF
	zlw9vrKSZU7NZPh4Kh1sQ1kYGBKIlPbhTsS6CGQuwg+UKVZHZJjKZOFtvTp5xSkDSgyg8gw7HS7
	N26qGvXpnfn1AAXTzht2C/CIHRWo43wqIn/KG6I+pnQ2XuBTRjeQ81I4Li6OXITJzOKL7Ah2jFM
	EMVmtkjBS1LPCmKABj5A2wGxFNoZsx1ns+3kKP067fl4bEmEKY08dXnjVatRn0hOKH6a8tZzp7l
	8y4u0KDwncU7HT3g4SMHqY7oa
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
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
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1

