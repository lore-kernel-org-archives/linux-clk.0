Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825931;
	b=KEKmm+wN/0hYH7Cd5oQWuNTxfxNXIex6c7KFuQPwvXqYU4bvvd0pZgexDV8G8eFD0bhV
	 Q91XcL7e24vk6cUaqbQ+NYxM0liTWCCzS382hQ45NEcF3J2H10we47ZdSG6PbC6Rj70fX
	 OsmHNvhEIvuEfgY/h7ValrRFaWcyEWA0ehF7d2cmT7O/GObBre0mlI6xrKSRbmpU6rJgw
	 +Ghb+H/jwt+/2VHHz1TIkkPAB54ceeAU+/m+GvhjgQoQabFSUmnPz3516pGtkd9qPNAc3
	 ZvNf/cdyuCzWM4kuO3Q95O+bHqj6AOBLZfMp6mo0ZkmLMKQ38nRlHgMs57PUXndBCCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
	b=4gfZ4njXNliNU9DmL8l/vKU739gcjrZjW1mGgaXxnPUabRNQr94Frqa3Lirxn41cACC2
	 ixII1W2MX3LiSjEi5EH5ycikG0r7ZImWhuvGuAM1yzW+TPrqqAlR5YAeDhdEnZA4tHvXO
	 w6pR0tffe18WbCEa9O5S3BUBgz9ADNIwckHmLrfCNUOGMv/zwERgpDuu2f6bi5lxSpTst
	 Ho25dVefPwhYjqeWvFLh0lwl0OAFZ1EJd7xy0Dm+mdK/UEA42sICNBZvNO9s2AMg4Pfck
	 7vRiEvohRgoFNzXqnpI7DAgsSttLMaSc7mBVP7ZI5jD8xkQawCA4VNY0HmqmLVsSjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="18TCW/L3";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9823D606A6A7
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 14:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9823D606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=18TCW/L3
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6d290b10a35so408540eaf.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825929; x=1797430729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=18TCW/L3ViUnJkqXz611Pn/oYitbXB1SkAd6WL2Q0p9vDDdjQw9mU9tzW6XBghIZ83
         1nvfo95qyT/iWA0QcnOviy+kpBBqHFsJtpRNwj0/F//H+ASZgjbadDfoFTr0ScMeNdnd
         q0tkmHLR0yxoGQZdJDz5k2x18zt8YzJ+0XhDbtPcHjXGgWJysLtmORJLRT3rMaT9VAYj
         1jOQ2ZhiGQmWYhm8vVfZwd5aE9nCtzigKNvtD4JIAbd+jDXpB2lR66tenfqI5m1S17pr
         jaBwai04iBUthgYGM09D70IbtYbGJPMEMgNfJd7lXytSyLsXAlr3xXGM+ndzqHMnzsEI
         C1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825929; x=1797430729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=gdFidtoPTDMhzarGQvWgLWovUL8Hl2+c/c5JCxTEO0FQpVwCQy7cS3o4Ar/B2e9n+g
         p2EU/5QcgUslZoE8JdzLakCh3Z+35P9U8DeChztIsl7FTSg4lNEOoWKMGjZitdJlceNP
         OxlQ+e4YmVY9hkNtp9yHRr5MhwP6hzZfIZxMV0A7AEuTgExWnZTjdCzeGoWiY8TYFzzO
         KXIBOESpd1hgx163fuX+HcEiYzNri62afk6moJRuCfbOF7+4aNTmvEfWSH3y+PcP8X0D
         pQ9i+0KmU7w66pNQzYzg80110NvkcjYrxrufIj0adTaafIebE7ye5Ct7c7nbrYILEuft
         UxUQ==
X-Forwarded-Encrypted: i=1; AL+hErHdxSizs4o+fwoUYC+vlj0SWsuZKAjefyA0xN1+yF4qcjofAPLgVcU6T9e36v1nBzOOAePWUZcLjms=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8SxDUCg3dwBcfNdY5BwgrzGTuGEyvFyR4x9ZqL3Ngi0nqgqzd
	5ad6/nduQMhPmuV5BIJQlst2FJcDwW+IaryOSoqGRAGob53jS0c1akGXwxhHOhABhU0=
X-Gm-Gg: AZFdTZf9dK5LXonFa5MoD3rDhV4GptfJqkjjoztXLbp3Ad99M35WYx//4OQs+ySfcJb
	CzNeC44HYBwcZxIfwZxHqJcBkFKVBtxdit2MMaM+aGAKb/p+HPutPmeGUJL2lQUFetmz1bAx2Rj
	JMWLDWF5vMu0hQZiCUJCmVmwI92pl1MD++sZ7WY8d7Vsu5xgZ0Q9ZqLEH5x5DQQ0MDrz14RbmIA
	4DAFq3MmjsXLJf7Pf/14Hl9bFvTgjinw5MPQXs4gIZELCoOOZhIS83rGnb+LcYC4KgaO+mQxj2B
	c6QJv04U3SXpt2Gn/vQ5uTN6qbz8BZqu0Yo7EP22fyGuk7H4xt7qWzUgpTqUzbzwfzflFPhZpBX
	EMXT0gwhnmR9Dsfwb7dGKWs31wC0WMK3DD15LToQQ41WvWSxQHGQ6JbxQPJU2hc8vNWKovMy3/Q
	bp5dFpDmtQT+GdZseDHSLFg7Y6VCj1q/6NdZLvPEAMfTaJhy3rFgFRZC5++RwPZs3CO6kHW4nAs
	O1ItKCCE8SZsI8QLIM9147zpuTwOJQczJTuQwFdE7ANkqeI6D/+IDoefuE1c7xqbyJxuGfmBl6e
	U3kXGGoVUVvI3I++7Zy+WFcDFwqUO0jbF5t2
X-Received: by 2002:a05:6820:1343:b0:70d:77b7:686b with SMTP id 006d021491bc7-71c299e59d2mr1982544eaf.40.1796825929585;
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2039032fac.12.2026.12.09.06.18.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 08:18:37 -0600
Message-ID: <20261209141839.1235590-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209141839.1235590-1-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d235461..dc62fc487645d 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -979,6 +986,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

