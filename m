Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156289;
	b=Rfs5FbvgT6ytyakOK+k8oYNhWLuEw+xdweJn4qxswOEBD+3ER0IqhiaPKuawP5Aa7dor
	 p837vvuFWTyDl0aHCj+HowEMulJWk8YXbY6NWOThHntvE5pBpdoGS+7GO7Iz5L6RuLs0p
	 S1I3BIDdTRgAxDhiYdVkVUbXsJrjOuNrJR61Z5dlDnjgYIHWNO/Wr3/ItSOyUNmxRWDfs
	 kSZIRfaUfBYM0i6gJOJeIuTcpKynVhzE4UT57kp25gQOlmYYlcdBO/kI7RU5t0idJ4zmk
	 GQefHmsA7IRsPqsAY4FqthgkDhItma6zlj1Ewqr9Q/SORA7JgKTz66NdIMg/p2QfrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156289;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
	b=yXse3BHBSgcciJFHvGhIMEAi7oeSIuu2P378zL77YsOMaJx30SmrlLWkYwtTOrOZydcs
	 GHcNUyybD13tsxUqfaw3zKcQtsFybFPzWLUIuZSKuU9Eeb99GZPEyPc+8Nxlj1UbS2fcI
	 Gy7jufUthAyhH18LKYxK9ADDtdmU84Ndb6HGxK9ou2exR8pxHyFbY0741uQbNvhMcokl7
	 sbslyE3cj9zXxh5kaxqJaoir9Tv/yIdWQ7MO4SR6M8ojecuqobLw3Mi3fMKbkNhGJ7dzI
	 Ugn3NTyegprkf/JMvtC45FrZDwGS2T9vHgMEwl0QT06ZWSkFFaqGPNIj86gxflq7qCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2E1606AD0F
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2E1606AD0F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so202355e9.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=kyDymR9xeMSA5CazqVIojyaYWQ3mTF5+rEWS3S2QvVyszpHyLolPVAP5ehHbTWEx5w
         ZqA7URNmPdRVeaK6USkU6MVwlrzaWrLRfzCXyNyP9+ly0xUDEm7i50VUOtjkxRsjMLrz
         8GrWM0ffk6OCRGB8aaxoomFDziiGs42XA5/UNfoW06HNYETJ6aijX6acCL8JwgORGy/7
         bvbcbL+PvXniavZzxRSrSMQ12QiEtO8gh7Sg1avK7E623aOzwvMVOfoxaZmFpkBDD2TC
         IZHY+AUacCfrFH8IPC2XnlvlbK0UyVuvBrrhz+mJfhDOyvLOdbb3xaS596QvuIk0eR/d
         YR8g==
X-Forwarded-Encrypted: i=1; AL+hErG94UsyaGsUJgCQVZrVJqNNaxqq4dc6VSTyC+kBGUn8KncEkWDs3mF00nz34tXLmEUSTIaa6JgcFmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tgivuvh6vlg4wbTD3kdZ/QNWPWHKRhr1EV9RBFQHRA7WGlrfP
	rGfymYIdS1fRM9tL8odJ1uE2HG0p/0hinuA0ZPUkf2MMsddx22KcuWH/
X-Gm-Gg: AZFdTZdmIhbTk1mQpVuh0+IDT96XPg90a0pmwCTkWSgB8If+LwzfSWta2j1WMVEB+DP
	n2QMOuDd9FSULdsp+mWlhwKfget9LIxixE09tRmaLzeYSTpTxN41iJsKN9LHe9t8lyOV1nA+O5Y
	2DfgPKD7RaAZZUvZx5R5gVhwxvt/kxTLgnpAD7oTF81A7lwkkxKZ8QTfG6xBKQMdZcrzMbiWyWA
	7jl/vpyvCSTDcu3o6W80DmgTkgAv06PwcsfHPuxUlLvkCzg1j1do4gPWxumXFcRmh1dyMwAuVU+
	YlsWO5FAhq5p9CbEXt+SRcrOkAEGCDLp53eVAX6+OYqpwz30wL1vn0XGVI5RxXopQXqP1be5CBD
	SJ5e7E02KR391hYPEBPu/kNVeTMBfOMErjortvfRjqmVOxqa0d/bUsBLnAs5+YoN684DUYUjILi
	al9v5v4mxr/fC7eyDv8qf6aQ5FLKqu4i2ecsKGA49r+8kwr8J6T7/hMsYyohuZXrQjjnW9fU2ga
	mWzJB5C7bazefoiCmRhFoZq1Lc61Ct+7aeCn1Tbw7r8xXYkuwjM7c841SGI6NtdGX+8lm8oreIb
	EhCjzet1ouRe5kan3wyT0vkTljFVS0x2JXf4GMeblzrJIUThm5XnXh31MkS5Ap3Wqhvu2cAHLbv
	a4nhJJ1v4ccD7SLDpjwr5L+rm
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

