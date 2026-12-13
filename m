Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156285;
	b=uMJBUE6H4XQXUhY4b3RdPCfL4Ny0h23krEXJfTh+61FNUvkucX2A1a4rthNYqVpMLuJM
	 gMvXDpbGunTG1uZTM8OdfaDYkyRdwfqCah3FmKtiz1GGVmda7qA0IqzwOSmsOgtCZKY3L
	 hSAr8n0+f6T2cnbue5Z0zcFaV4L9ExhvGn76lksZaEhiPDunCEVD3nHU31TYZc0u0+f1c
	 K+8wNaEAIUNRAx/wEgbHDKWALhv0SYyQRf7yqewGep0voZnH4PnmpUhaAD0bSHkxYNlQr
	 jHXPH/3v20MVVFdtSimWKjzIJ7PX0usa+7/JHSFHpYG4IBYGYjxRln8oB11CkW0xnJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156285;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
	b=I4oSmVLpfPynxvsMwgG8PbaH0XYRdryymtqrxbXoaJRY8kFakTIaVuXWzg6F9HFvHets
	 BnSO7MJjs8r7ttcrx0Y9UZQdzLQECebAe4x+UCwBRavGc7dwcwM2jk6Ljh97lB2rCkTl4
	 SkO5sKtNK7r0fZi1Jyi1rhr/+26AzbZtEl0fW+YcQXgq0DuvMk5IhYegCHCpLZ8HHdZSU
	 zc3dQYT1LK6UXv7+oxu3h3Q3v/RaFOcdT9lkTplQEY24Rlq1WAx5OKc2MnEtCnHcGiCO9
	 RC7Ob/8pWJOGdbgw8sSzDfgj6Di/J/BLbbcH2+NJGsAj3xVVqAkMAKqkE1CKhxTLNRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FD160A263F
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FD160A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc36889656so6758935e9.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=LNRzZ5cQkkqgedfdADyjQNQ4MWPazLs8yPZr36pLps6aoCoapO5zEE7AL3wLn19w2a
         keW2FNOVBmGpl7X4Brn/LgxC+IFHBizQeoDjtdBuszz3ktZ4qtb/nK4KRz39ttJh5/Wt
         6EBhuRylprVihSXsyCL9PHcYz37fBb081tI01JmrZNnS0GoLjmKwVOzHRm2YBA9nzZ2k
         6fKEieFE3apXMv5PeUYzpmqF28WzDsr0uoWXiv3lTS5kMXPDnYnmYFZK2rWrHZIj63N2
         3G7pswomPGMbDSFb/pYsKnKScZdkd6IqCcZqYJmmajoNIuzxieICqdcTQn9avxBTsfja
         f4Xg==
X-Forwarded-Encrypted: i=1; AL+hErF7QUdLjnyyGa9IjBHUj/Bmc5fF52LJQOO+hAZ2LqAbStRgo4KAhSk+foe9lEMKMvidkDwelqBZliU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ruyvtihNaQwVryIJlJWOHTRwDj0ussFoTLlfKTRxtGxUDUU99
	wxHFN8GnNHD05xMutkkns8Y0nICh2McEBUmUjVgbFt74j+7yUnzZ5o6w
X-Gm-Gg: AZFdTZckDsL9Rtwj3dStEdhOvoj4NT2lQg8GZQBFYExdDPFzDIHhHQDNQlKodx2tsUA
	Cw4xgZCpt27E+vIvLY81i9+nY+BAE7+jfWQ5WjZltNr6JvuNuMJ64Ku3cOpfXzM6yKWGppw7o/V
	/JlxciKxQ5zfYsv2/jfwuIMjoHIiHBTz/S7OASA8NYRCil4VGALj3OYBA0X/GFWjkN07a0/NG8A
	vlktW/2BHON0dVYixMVSSB1iTggD97weo9CtRtb0tRzrwX2S9wQXuEIjneIR5n+8fxxbTOXy7cA
	NmfLXlmZ43ECQFaldCUmhgkM0bsH6eCp/PIybXi8lH+GydcoDwQWk8rIKEuAIas36V/GTQOxCID
	rWOos/jkfBmDcG9QaBHog9DWeUsUL+7MGfR9DMjyF8vBqa07gTmueC13itSPFSnp3m9SjujyRjj
	6mwzXwNUpcdFlI6dzh/ip+K8qpNwd7mdtlBGZosT8Ju+xEf2o+sTnofzWKUwBlTjw/1nF2/1Zjc
	N3eiJfK7obaA2s1Bu3r7wmkEbjI+3Z41WlAm3j+xsVwtAbFLZ4h2uY3G4H1As1jUOkxk+upsfs0
	dSajvzKBTjkFU3uiIVxL3kIDjHEa5H+nGUKNx0roLaQhaY8KdxO369EMhQW9UDpmuIX/dI7vBK/
	rV/N++PBv2bb+Ca95h9ziN5JL
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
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
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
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

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1

