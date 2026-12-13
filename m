Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161116;
	b=qYYBPB/zEkrfF20jO1bvzwx/B/JIaHsT9fvOWcoPquY8QvesQC359PyIomRqEzhXJo/c
	 07sysjk5O27bjmYcGsZwxieW+YDq7xv+8mETb85XMXK9otpPbjzCbJGXmMSW5O7+rJI46
	 lsyCpLekFWx0bxsgFEeygkzT3KNHBkXoYnTQVkeDZeQQAQwHdKpoyyOmTD0aMOA4SUD0C
	 LJUelHhXmhB6+ilsNTMaDIvv4nCBkZ/XsVrdMuClqXpCADDU4QO8QonQjJ8UPhoy7dtNL
	 IeX5e0z1PK1oar9K/aSyJem3g3BLuyoev2FvoHz/t8R+5MD8OAayniMaGqObsXCs+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161116;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
	b=3tjQDeKzoLUVxyY1POG9CgfhawuQ+uAUno79de+sarb9xw4ryuMiGrdveyVugSpiF1EH
	 uDk0NEILtriAOeyVf9qUldJPvatkfQ+/PRlTBBvZrSJgy7Y1K+WQSi3P5KgcBeXHsr/Dm
	 tTr9sVItD2b7+WX5Pu2kuoLrSsv+TJNBFSBrxQL9yqFIBdnkOKMcr+W9qpbDfj/dTlqiE
	 wdYpOoPQnjswLgbNwyV6OucJQMUwM89Yscd9vlakcCsJNdq/XhM6bgLcigwSmovqbVlQN
	 uk1+O4BVizBWuqpWfxV0dfq+UJ1MNp+AGI3fm19WzSTfld8w+47dLzmIa3s7Mhm4OrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732F3606A6AC
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732F3606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so12385105e9.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161114; x=1797765914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
        b=11Iktiopf6ej4u4nS7zOY9whV7mjALassOxn7mzdZ621v50JE+HZ9sWK5w3fbS0nf6
         MmbKIk7YWpjAI6qfB+tlGSQNX8cv+mircYg/fOXHDTv/rTqz8c82l1asKVTJQo340UG2
         YLD9S3Jj+L9Y1tL0X664GrxQtdvwf15QWbnHeQ7kyOw4E0aqSVEl1FHv40xYY6PDNGCU
         lM2MQCMdq61tLXbV+nfavUaoi5HY/WaMjFIfSzDvZOd92VnxEjPLailYE5hgh/KHQUD/
         +o7e5UH25JkPhz/wj+ujSLnTBrIB0ppxxWPGRr55r4YgPK8ziSVsatoAfyjmu7eEAEsS
         DBww==
X-Forwarded-Encrypted: i=1; AL+hErHl+D10gNaoc83h+7LRwtS894W9YwriynXLl/kCGUt8iFhty8dgMcTs1isWSub0aaj58v0Cl51XcCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bIBL0pF9HoBpCjwL7RGBi+OoE54ghZaUp389gS55C22o/IaKW
	4iOhSOGhshCP0dFVnWL13oUggS/1z6d7qCn5dpiXAwH+S3f7bxN57Jov
X-Gm-Gg: AZFdTZdUOhXQd4SVefDI51nd7RvrBesYJG6krqsGZh2ZCRn+x79E9CezkJ4EwGRvah5
	Jsn9zQx37siVfIPZSelty9wgwuD8SV/ELROr1Cmj8GptBmM94oiRcGkq0b8PDzA3Vt7z8V5Zxnr
	axLBQQ4xiQxMTDw6uTPIjWzdWY2SUKA4qeibDZjuPW8rxCqPY/EgGhyd5IsBgAHAeWsfPvjchvl
	TNuNLJmzIfif/cjUUtIgoRAa+G5SjQc5hIwcwuefnDqS+ttONGwOLVPwqDBxgqQAFC9LzXNtL/e
	xuKk4cielGZE3OYlMtYiyGZWJSnzhVFBYBFJphZoYaze0WZ8HhNnq0fE0tgChJnZRvifUw4qzE+
	zAwAQ43wZECPG9WlkT2cLU8hCQc4isf7DeIvWg+Yv1Uf968kuDuz1YVjLmoSX6tCsMCERs/TyXZ
	7c8kbIzoUj2Um/WPE5lW3G0s3EgQ0ar8yOEeBAKGWp6BFS3e778ZD+VwrL7cTgWZO3PgUCCS5Hx
	SW3dQEh8jOiNW2OHskCDCxqAg+jYZHpnma8y0czR5JYx4zIS7ZQ/QyNxdwUQYWTbpsVTZvdCOww
	EmSW/iTEx3bBHB6kvEGVsesTOpk/GIHP4aWTwekZRqqocUrVtBfiOnCTq9Mjoo2VWvP50/YVLsy
	eJZW9Km+xxuxY4Y5QojVVHJoyGg==
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr54526445e9.16.1797161113804;
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 03/10] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 13 Dec 2026 11:25:02 +0000
Message-ID: <20261213112510.961141-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..7fa0e5e784f0
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

