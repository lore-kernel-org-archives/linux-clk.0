Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328600;
	b=zrsnrTkZ0QiHoR7TQIRUr6zFc4InKXZ6WrT6kqwu7ocKE/CwghmoXlrvc33qvCHPMF7M
	 C7xDjEt0F6a5X8s5LXdF5ATh9Zq2egqlVhSqzSM/1aSLgOX+lQuVM6c6GyWLJTqdPtUG4
	 TLqDpDzdtYtPQhTPcsHm1f1LG4QvbX6ADzlDIF2KYyDToCOavDqg5eVgRyQ9GKF5Jk4FJ
	 pmCM08fQowV52gVaOgDaePv1absHLKg1B017f8g1dLAdNsT51DINc+cWS9jodZALDnAga
	 RopNen20CyHdwPpoc11dwc+ljB88afa1QJLRpI/iD3qfKT8p1/kFrwwBaHqG7aThD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
	b=DJGt1nx5/IViTHCZ7Yj5pW5MCqc0QZqOHA18T+pA0PrnarJhy+Ev9ZnhugN7fs6KN9N1
	 UWZL+uc9yuOeHX+kZiEQFGa4q8lCIA13jJdhfD4fNh14SaGPllrNKw92gW/SS/mw4FUz+
	 ZyFCmDlFubWUFxY//tJ3Xk6VtsAjDOAD1iHiQgpYtQLW9gfa7+73qyyGil2LRO6tdIQD9
	 ZTXI7+7PmtON9edkgGL3lYPGgUQPfGPUy7p5EiJw0e/oM0m+fX+SiUtbVwkc16kk0P/Js
	 QNAyUW+v6I97oMQ/1Jyp1USgaI86mvxfkpjbZSzLdzqCWBBU36qhjAZGwexiSWRnePA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DACB606A336
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DACB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d37b7b345cso133790fac.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328598; x=1796933398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=BagrEJhWN3Cu1x3kuN2gqf1egJN5xLXhumBEzsZ+ORFNWNqy8SRI/7uaS87W1G2yls
         IWiS2HGREUfGkHvGO2MDsdQhyi3aBgqwFuIKo6t6/UpwZULRvMaIN81BtlIbhZhIfHc8
         VunST4LjtSL8CnCQTG9DkN27QuOPvjv7l/xCfgfszN507X1fDu9HDDrEAT4qX/UZfaV+
         tCGON+CcmWBCGmzAcLKLTtfFREi7jWVa5TAnHo/UmjNQD0XoORmZDIZIo4WETuzsnXWy
         /WrqGW2Np30NkxRsqKRatta2LNpDb8HKfXVMKSontu5tI4NrII54frKDlisjadu80cNI
         MrKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328598; x=1796933398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=MVb/9w4NU3trjQd/b3QFeiRYzvMSINrwYFbW5PkaGjk6m7oK+rrKTROZnWSG6POFui
         JHdQjgbgM0BH6Z9YxphKIy0x3nUyVzGk6tYLsmAQ9YBIXyD7K4txyZKwmDnYS8TQ0Q0V
         8bTzkJADJ7EmoXjOcgSdsv4BlYwzEnhRgzU0NL0S9zu349FN6TxkZi3znUcznhdFZviR
         /E0kMuktRcvMaEXnzT3tK4YtESRlb55kUtxYFMLmqbeQYiFLqLTLeFUbxH+od6Ii8imi
         62KzAT+Gdlea0m6CX35T8eaj0p1OgeawYM8p9R3bsvyYfaX9VEXoEA81BEFhbB17ofMh
         0bkw==
X-Forwarded-Encrypted: i=1; AL+hErHOX36SEsd5miFaKm0+YPlH0L+EHLQqycaiVulWR6UrO6KVN8i8LoaR6MjYlFM9PQMxPCitTqpNpV0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9McXOi0WkrAcXl+NP4HjJf5oID82REWaXbqkubAqYP9tkGJlTp
	jwM0C/gTfX7qHv5SgPcbIJqqhwvF17WfASFXEa7Vgb6TN8KiynoB1q85BUoAtm+uTkg=
X-Gm-Gg: AZFdTZfB9gnfnKyObfdqUAMXl/KO6gzn5oI8YfUG0aPsGDCCuTL8olAp60JVx8YARyX
	0ADLKcGp5kqpOZzGQkC7B2MXIdSymxTsocVgh0zsric1uezl7SV2d0N3bQFaLrm6aAkS3++w/uw
	AmfzFqDjIb3tYO+6Je5FxDyhrBMQi2gCGG0fo762n1PdjPjYM1A2CugGa6VQPOXbbmK1It1bQzb
	GYB9A025HDiGeVaumeNOA7E5dLruwK2vIXhnWim2aNjoLwI8rYPFarFFZZ1ztsDlPeZsQ4pgRy9
	6hF2u45J3qZ53YYQfiQfyJo58vXb0O86WlC571mqylkNSMFglcBzr4x36PcpFq9d+GZY9KTrVav
	AiAj/sAAom/aBZAyuqlOiRMa61Cl3KrXp9U8QjyUOU+uaE2RHX1r6rk9a/CbLP2GCjlmutoGNcA
	s1U9rzhAsA2OW2c8QHJ7vfZqkA4+6/YsHJVj4u51BO+SLcuN+1g/2t4fmfSdI1IAPySE3CyUoPb
	obOtOyVyHm8f+6l8PqhANxEDHSXNvZlGdO7xfPyolmysEXIw0S5xh1nZFE+gkiVP0n2shUdr0Zs
	FeD9p65jmJsd7GpyuSH23m1ELQaVD4T3gjmb
X-Received: by 2002:a05:687c:41db:10b0:4cd:bcc8:97af with SMTP id 586e51a60fabf-4cdbcc8981emr17696269fac.7.1796328598624;
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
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
Subject: [PATCH v5 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Thu,  3 Dec 2026 14:09:47 -0600
Message-ID: <20261203200948.1595470-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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
index 682bcbc0b466b..87035745b6720 100644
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
@@ -969,6 +976,14 @@ pci-ep-bus@4 {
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

