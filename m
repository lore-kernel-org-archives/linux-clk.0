Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375646;
	b=oJiBaOJMj1sBFv1p3xD3goUXQvyx714tUQqrzjtMx0ATeSxe7rETmNFLSG+GNT77l+kB
	 0ISzA6FGqaTWiEXw7cqZewS0K2Rm4Wk4bmvqgglymgG69kFGpKuk23w2LZkX66DYQm8K/
	 oJWeAx5Pj7KrNBfK+XyOIl4QhW8waI/RR3AhlqU4L7Noxm36gc5VfOIsgn5fvM/Qdinp7
	 nhOLZ93+ALry/8IAGwgPrG7x1vMPNUuv1lATfM3nJBco0Ea1aWxjRCAsDUTpPWd6yur0E
	 UEvZjQNUd2oZgBvI8XDwtyOfd09cxYVc9N3X6b5QLxRA0MIvUnljxTXU/ZErTBLMpbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375646;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
	b=T31Et/pLuzlOKtaixx4Y5KbKMOK65tYaaqOA6y2TapHwBofWLM3oxDmJ6ww/dwox2b/2
	 EhAXjDgYBv+WyzThagC46456Olq/SIySrP/+UQoPPlIC2KTlTn8nRyI/ENQ0JQG4xagOU
	 EXThZvcCTA1t+HojhCIpKsxhzo7aSPTtNg4P+an3foFl3BeFTIAqltRmblNy5CajPRD5E
	 mD1pqoxNVBOAqKH32+AR1YZ2xb6QVJYe8DlzezeAu9Mm9kzg264GcJ9Rw1jlbDxbkCMcz
	 Bzus/Q0NARjILNRrY1TX77IjM1GnfZLtNajQecYXAm5FkFlkKt1mPBHFZ8yrCSNYucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E988D606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E988D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12602585e9.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375644; x=1797980444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
        b=Kn2V+9dBkN6IsFQ8K8Zx+oYhPoOstXhTrIY4OUP/EVI2a1al75SP2XtF7JSn/xZ6R1
         rg3hvj0fIfqoLZDa2VETLjaE3ylAu4Wc6e8WBK0MCjVYR6PQXQgiwmD/IYKF1zuS4p0J
         GG/dMr8AlLlkHe6BLf5kLGCjHAIZZ3OoNYb0gm5pa5hRndBLF4GEkRdMbjX3wirgumkT
         ywzafKAojH0p1688KUpxFDecCisK28giqYMR4M4sSROBV4TZYwJE3KmQRVSNYcQyYuj5
         neHEBL8tzAEEXdAGuouFd/g6VbrzU+8+/4vhcJyZUmI34h2//c/lsy+H1IM3d5lKq/zu
         /XHg==
X-Forwarded-Encrypted: i=1; AL+hErHGMHhRMJ8y2JIS2DUgwwdCFplfbwVBIm5YZ8UPg6XEkDpCDkJpS4H3yPwAwennAWlCiiNULMnn0xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEey1DznqVk571PalMmU3XZDUIfjM77wX3+J99QjQBcL5Q2PNt/
	SUgSkPB86ukafGu5rVbKAHlyJCNJe6eEa6iUHuJix4CSx/A+e3mOu+Lx
X-Gm-Gg: AZFdTZc73wlABSX8Dlz9Zo9uG8K6aCffmE2eVXLEhprRHuBeWIi6TiTjk9kTb85uXvR
	IXBWoXoQU4XiTyS/Z+07/22deRfMMwQ77yokOYz370kkaS1cnEO6OHMcUg7ycb8Xbd6PHWXjKPC
	ujFQgja2vjtQEsMsihGW10vtnWpDWDqXZYwSN8D7o+1z3Ync0+2svycZfK/blxv+Af8gvf5VWZK
	2nMZpO9ZxJaji0c+LCpdr4cDKK9wQHWyb7Vuqp+L+ZE//FSlJkWwCwgSDERNKdm+pIiEFasvtGW
	5NEwWHNsdLe/ztn9qMi22xpZhzhJ15rU+HMH0Btna1YvRbF6B5qz6WtsSyPixXdI1oJNCDEWqPT
	wu5LHmxMt8SFNlL3QetNn7JyntBH0K0mvFSXaw/qKi9GxaDCbWOTm4lX7gNSI5U2oKa2FOgjaQD
	PnrCOrhtg/eMyAfJChbnDEvaW6BRXWUKfHKGfJsAbqeAi7WFGUWRocakVxc6f0IXOCMtMkyTprc
	M+GS1HxCgP7a0hVHR9bog4VYrHFXD20PsOrohpcJVQYruuesY8wXVUkmY2rMnsLy4Mp0SwxHwF2
	/XnkWtEAUWNEO8b/Q4e5aQD43IVJv6KP32Y6Mj9iYGDqM0NkXndkSUX6Sgk3KbFFhR8QxHPkbSy
	nuNiEA7mO8iV0kv+ckmbM8nuQcg/HvJCZ23H2VFMZQDkMAQ==
X-Received: by 2002:a05:600d:3:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bd936b9fcbmr6082225e9.22.1797375644322;
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:32 +0000
Message-ID: <20261215230037.460215-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
separate analog PHY in front of it, so it has nothing to put in phys.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
index 40fbf8ac3271..5a06b8fa8c15 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
@@ -11,7 +11,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,axg-pcie-phy
+    enum:
+      - amlogic,axg-pcie-phy
+      - amlogic,t7-pcie-phy
 
   reg:
     maxItems: 1
@@ -31,11 +33,24 @@ properties:
 required:
   - compatible
   - reg
-  - phys
-  - phy-names
   - resets
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,axg-pcie-phy
+    then:
+      required:
+        - phys
+        - phy-names
+    else:
+      properties:
+        phys: false
+        phy-names: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

