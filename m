Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161119;
	b=1D4K6J4hB8AIoak2yZjVfADcfWYk0fNeSG4iiJM9yrVuvUWqjDjXKzCQH4NCpEU21Q2r
	 m/YxE79MzuStaBEXgwi/nbRa1YM/ZWqta7RvtClor18xhWzTmfVxyRkPuIuhes4x8Ppct
	 NwerILk1Vo/QL6C5or1xCNk27g4F8stUhCkOgf4dMlFgmBc3Rh9LpwLto4Sl8EJwioSrd
	 pTk3JAczJ0uhiKQYh7i3RdZxRhtPp3MPPurnpttB+/q/HfbeK/4nKp2menEF6MJK+PIcz
	 rcfNDoAmylDuXUE1JZvVOSZsUzkK/LN1EVgKVrNsNPS+46XqNAwi6rOQiUVS7oXhZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161119;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
	b=W9MByhEPCAs8qKtGlG7qwkQIPQmUh81x2shL9KO+UvFzwtKFGR2T3RlYfPrY0qq1CQa4
	 +kVgrzoFOokEvKfxRdTHhXjYoIi2JvtWI86JNGfVOuxkFa5xdlqImOdwa65mlT4C67riT
	 l/17Su/UAgdbMhl+JrYnYFMLA+MZG5g40+zZ9W5x70Eu4TPt9PiMIcT3CXfHdqA3OTVtd
	 EPBQcUnCCuYMDELctRnrk9M8AeZ2uEEigutGJ7w5SID2cwUaouK4w2uDLjKvFHaeGE8uU
	 rFM/YK38VeJ3IBQuZi5XTskzqpWQ610AiRGGZQef23QDpLKIgh6gtrac8hO7KDeMZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE67060A262B
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE67060A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1662567f8f.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161117; x=1797765917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=XbD/EXW0q9t9tu0vQc+MwQv3gt2AhXg9akUdrjYW9k41ykAOYN9DNSMRjKxKvh6Lsq
         UypndHnP+3DcFnxsm4S3sBnFc3fAtBNihdqj8Y1Q7hE6Jde8kvR+pPl+2vsuYMHUuWm/
         YJbhoje8bV19amBybeeWeS7IUQRXUicDzW+72UYInoovzsjuBTylscLL3ypR9u0t/IAx
         r5GFoLnMmdHTHadTb7XqRhC6uKbGG0R+1KX/aIZISjIjRWUd6eR5sPwsyn/CAyHMluZu
         nxNUqFZvwzcrt5U8HjPyan1tMwIKyIG0BHVZlvxPlFMtQKwS3sWZGD64aOnTOex0J6y/
         diGQ==
X-Forwarded-Encrypted: i=1; AL+hErH0lLJtckXKYwVKWpYlcJ/xUd1ltkckHiXsrhglQodS3ZZbpt/497X9kebVekJ0tmf0VrYQ5+kkj5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6gW5uSgQD9gp8QGftWpzjjf3WsHEQ/7StVpaya+VqaRogrnn8
	oP8Q/IJmlh3nS+1oQK3eLPr9y8WWu+UR2dRIjTONuubCFDaOCfmtyR00
X-Gm-Gg: AZFdTZdLhIAUlfdRjCJwkvXGeejunr6VPMTiqs4z+n8uv+9oDKKCBGhYbRmSjJy7ame
	hWWAkBs7DYrSkGx7/H7MH383GtCbLrIa3gAIGyAiIzKDZhAAlTQNTxYVklAUZ/pxmzjOFSVWhM1
	CP9unoTwnEsb2Ulv6TaBa+8DJB6f8ZObICIB++cmdB6WA95z12bJI67RIcDe6K7U5XB+/Wg5MQz
	JFdmtavGQLKrmesV6OmfNEx49NMzo2bkvOgzpzpwvNAuKHw9L+KkRh7ZGFdeOQMgFlyvvSXUpaw
	SwcrTxRy5Hm+GxVU6WDJh/YthM++GnEDt23MiK+vHb77whWQpEoQn083cjcWRvMopi7ZC6Kb92G
	ICaiRn+/AQRVfgR3TA8z7EQC3WM7Sp/1ajwOE8q5/2zkCyNu9G2dl5KfDNWbbxkmRCC9QbiaoRB
	czQMkLOsoJNHaLDEK/4vRQE4A88EMNaAdksT/haCS3TzGwFKx3ZjqCrCEfnVj0JJeITIHCm9qI3
	jds0alXlsgqGuLzDpTPgciu8hFmakK+2kn6DZ4pJFWsPaJpciApZ6UdCjw3CMeLTWcO31POgx2D
	zx02h2Wiou8e6OZuGQcIQmm7xLNEtafjM8VCdWSKxKt9JL4BMrl58pJmt4erbL2O/KnStikpR/Z
	7kXBgEDBiYyj5ZZIk19VxMZWY
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e4e6d753a7mr6179558f8f.45.1797161117117;
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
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
Subject: [PATCH v3 07/10] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:06 +0000
Message-ID: <20261213112510.961141-8-tanure@linux.com>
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

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1

