Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161114;
	b=WmqVpQAMdPX0zoHicQxdY7If8tjTIaGBLLZU/7YMDf6W8CYR9+Vg+Icz+m4Z0hWiUGYf
	 n+c32DbiRzsU4uZzKMTvoOhJvPEXtjnLPqRFR2qLNyClNVxRdGx5LdLSGdMPBLJsZ/nEh
	 lNyepGXrfoNDutfIXivEHTY9FnD1aFzh/Hkklv6Co8Lws4ui6PbcEkX6KfzKfZAi/H81s
	 v/Lj/dYAM7faQQFTvwGENha4BA85tECdkHcpUv58wLWMLMm44vc98qOIgsdNeiNOkM/M3
	 xs9sDLaT/Fw7JGGfkrDHzerTnY6286jtPIO09CNJFBAd+Jp9Ju8B4KCjpW4xQN86GiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161114;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
	b=3+J0kr22cTRboreTwLiSVnKJBWlZtRKxCwdfhPlB1jIe/8rikVWCBBzkAQpbwwFun0El
	 6SCa2gc2j+G0YO4qLBUEgUIQhrV+tuD08pC6NWG/MD66KAtIej06Gfjgz8KTBfb3Wl1gi
	 HqJUKgDkPHg38FW9q8jjgXG6a8ioAy/c0/A+4dVmZMz1T25RNSrfpJzkExRQqbe4NygjJ
	 OtiYuHlIuszfW9yDw/OtLd7+Hgh4Qg0q5r777/xeIXI7sY5yS3kSKgaJTR3dUQnUNl/T7
	 UqKD55LEorqTF8ro5Vk74bYORN+tJ3JCVtKJtNQZ/gdWrRb+nFZW1iktg22zEaLsEsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3059606A336
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3059606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1826813f8f.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161112; x=1797765912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=SPXRCjUvFBJj7TnHsgNwUsgNSl3124VpGyv7bQilOQVBFUkeJXFR1fjmfL89a9IlB0
         09q/r/GwUzwiPbHU1bB9ifN1WOlsthVoBM23suC+G7VCj1AxDbGwrMZ9Q3IVh3fh7Mza
         xj+FzIG/TzPunktkpMCPHDH1qdDRpBgL0ee89z8/TBDiyHK847BqdFCeOH2g/V9rnrpz
         OutDvBNgMM6M6O4MryVZAorTi/r/NDVP3pHaNDzUuHzOR/h64oW4jBphigyZqYZ/mPaI
         M748yoaRI9cDbFicRCxyalOOkpeQCH+1UbktYlOlS5ftkHlp/zMjxJZOqEq4y1yXtxq1
         ox/g==
X-Forwarded-Encrypted: i=1; AL+hErEQ2br1vUtk9sLPw/xIWRtvbhDZENZj8hIG4lGEgdTGTv43TR1cIr00KPanvUkdJ94UHjQNkcU3d2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtQSkHUHVNPDKKVhJr7WDPv0QTG9ZrhxkJB2/n2btA6N/rZdp3
	ovxc6/u/2eELbDS+3h9rAdbX8wRytdZWqLxOTKw2Cakrx19YVMhg36na
X-Gm-Gg: AZFdTZe9f6D5abPwGaAk4z6MQ5dAy4AG4nmxij4TrIWe19S1OWWGz2cBDW72Xrk6VGE
	H88UmgT7oZ1QHqPkfL5JWR2PHPLk1f0D9GhX2ePuV3HW4HRALfCag90+yCJnprWK/d1Atl6mlTy
	3/EsxTn0m8Pn5h1ofJt8bw8js1lsKuXWoRMeBxVSSrLh/T9sIpLjVD9gDj4yHtwak5CVPyrlsyf
	PcP+KBMrvqwcSiJBeQgKy2ZXer8idcx+XHncABj1ZTQIZNXtozVUFYZUkj0164T6wNLT8OrdPW0
	pKwTlFOU8ChNucXNlbKQZtm7SozTawzDD8EJNPH6/a8Wvh7S52ocU3KZsQ4QJxTx7YgYmI7jr15
	KOhr42zVk868htlLdNaNc3Nyl9zxNXknn/UxU+dTyyZ6w5//+4jlX+fjAo6cUubMyuaCccfU93I
	dyWyCQJ2d3dDxQP7kaX8/to8EHS6qrTDMd3Mq7wM5XJKisQAd/yd39ClvtvuGeKo9s4t7a8Kj9N
	W4HYhR/LV/BRz9R/3c0XCWGGrYQ/uafRxbWl/C+CVhjNIZyR2EyFFjzA1aGiroYsAWa9CasHIZo
	d3/lwNipZvUTc3oovQNE7s8/BYEeZEwHNFBg6RSRdMWA/JevgzTu+5ftNW+D5Ny939EAf7PzqaK
	DjXM0zCYJFmdNPbQbYR0EsHUW
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e5582402bcmr5342098f8f.17.1797161112129;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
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
Subject: [PATCH v3 01/10] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:00 +0000
Message-ID: <20261213112510.961141-2-tanure@linux.com>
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1

