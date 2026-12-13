Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156270;
	b=TZXDsDHhwsFEVnmxnkmabVsIS3zJpGl++YtxjzKZMEbl9peiFzDI8t+1+CKB218zwUCK
	 oQ2ZgB7yRHaF1hKFb4LGW3x+MNcEchDpSEZEDdUf3emHZY38PC/jwwVGeQae5Hmk4Nj4i
	 YZXRGXv9d+H3W6qHsl9J7f43ulBR0sqARVtFVbEU1xRsJgr6MSugNWFNTJfx0uSeY6Jme
	 oibEPReLwud5TcbjYpNi8uuQ0llkaL+ezp8gKqGkxq09dvhIf75qc0uwmp3oK/r5YRzUR
	 VyNFCNuo96osgQBaCXu43Bno02XnRXPC+ZmnYh7NLFGDuCYwIsnCn5Q878uqxbu3DLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
	b=UnGSbjt/73YJK3UdVELkq7BTj53CptIuQKrlJDh4migKw2O6dTYw2BvG0P8Wv8Hb/7sY
	 Wj1yEwxa1aDR2dQCPJZ9c8xvHapHY/61d9ikwES1cpGLBKT6CZyz1pqFDcmMlSScJmqRG
	 8FpwHtaEYPe5UbZbhWOQy62Qh2YALI7e3Xj7j67gtS6F7/v7GZWYXAWsEbgj+BjemTTgw
	 2AZESgnXzQkxfYW+/OFkhR7XWF/R/n/Ap0rKhsummYI6IDxc2o5MTEpPsWTKKelwuZScw
	 DL0gS53hLha30t45dzeXhMPaaDstbvGVULNlwVu60KqqubzY5oDWEHmRLo9SJBxyMbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70219606A6B2
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70219606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3828525e9.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=ZmHUQjZNae4Mq5SV5E7JMBep9C2cpeQ4p2vKnifXCFm8eepZGjxHZ6l+3R9M83eAyE
         Aep6AVTYEIQ39YsWPdrLyVwN8zTs4J9j1i0XEmFiAmsYA1ysGs1ah7Z02j3jynnVqpSl
         VJp7F0b5cd0sa0OrDrvP/6nfOyPBzGYuEZw3ZYoTa9wueuqrsnaHMvfkwJwgZ6q+e3Ob
         qXHUgnwap5D/ioFvHGLhxZrOxKe8JGNkYhyw7UnwidarZgnnY2sE+lnt2Z9YIpDRdayK
         dOxp6TQ7/bLTK49vovLq7KrcCRN5xncMJftbmawFFceb53noyQYYoteSdtJxIgVIBfIq
         2dPA==
X-Forwarded-Encrypted: i=1; AL+hErHfQDqZzX32ZQL36dgQVS3CtkLFKZ7qejoNRuApPzqRcAKXGKqulVco3WtSGgxtgYZ9ZTIZZWAa3N4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0ERQkfhqt/p3yvBLHvohPaUmmGBd9ZqE4iA4l8RaLM+xxBdbu
	aUUl7l6gIYL7q8Fo1Cmv/427DCJYznzi4I6iahKbjjNtPBN+I7Pn9ouB
X-Gm-Gg: AZFdTZdGRirOg+5frMHVNM1wSFP6ESKqeKGXEGG6dcCgV4yQ9axF/KKI+S42OijEtBa
	N58LCl4cLX70k4nUtrpenvJfECYsgT9v6OAaRNGqiKeTPBrxJU2nDhj0sEEfFA5oC9TT4KPjlb9
	ZBr/ExgRAVFCfwIM524ckQb06DiNMVvKUq/RVSHfqAT8AyljMwGeiq77+Aqli8c7etq+ilAurv3
	tCwK86ttfYPWvo03NryJgKqrEBzmX1QJCobxCN0lMJJK20pylIMLvd6WFrjuhzGy+nSBf2tUxNL
	d2EGbVSW8HJtsHh0NPar8Lm7BfGL5dLSuXc+fLnOTBdhfMT0XXLDBBfhgcOgHl2Rk/1wPUp4rLL
	Qchjy8u5j4PvWAWrqFz4JVtEzXublPfDEdL1Kfmno6yz5feqkgZAnWa0AMPs7xkvGJi/kU61dAP
	WTqdG5vhcVojXPtNPMicS4PsrWl3YH9d0OSJX/B6PWfKoi1eisY/6SzuKRGMalShNsVBZFB5Nxy
	RjY0iBjBWuIHifXxXJ7AT4i7+wFHiV78TmXJFpDsQa9d52vIquhVcn2VkYXCfx91Dw0NzPhfm+J
	qWVVYyfMJ+dU78K9TcVeYYaaQdt2TQqWJE373kmOZWpdBZjP9JpRbFw8j4521TERzGSOpQuWp51
	rR7ug74Ab0/PfcIa99GoutFzU
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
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
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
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

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

