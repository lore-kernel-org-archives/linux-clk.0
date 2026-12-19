Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700226;
	b=CeRdRVTzb7gjfug3a180VhwJo+oYqmEcJ7mUMb4BUjuw3sbVXsvhm1ql+WZm2mY7E315
	 xAZtpLNWYMUbnY6S6JK5+2ui1ktRGJZpW5CGfE2EaHnmRJwvjax0FnuOUEm7b/1xbd2kk
	 2vaxMU3AR6Kk3slAao3a9TjAsSKiLTZEUs3g0U0xYyC7jbCNGqXyxX5RZivk7/z5LGcRJ
	 gXgljRBU84uHuGTioV7kkN1WZNCJHQpkZ+5Bj79n45ZY3jMvJTbnkqZWvWu5HY8rtoNMr
	 P9A0APYqS6FU79s5pbwbkO2wo1ahFyoqc2/XlJRy1WZjT+eYMVgd8sCLBSLi3GEg4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
	b=Rtruz3cgYMhFMU85n5k922YdiT9c7u7FPNg12viEGX4xvz7RUcDzo3zux/HdUA4YalNO
	 3lDvZph69PQDmv6Al+0JN7qhhmx+QR5mQinqYMw2G6Fu3mRj8jDOT6q7opZx9tsTDzppc
	 HQctCBxvawmIa0YTirHRhv1Nmcs/KACcsopJ4Zrh5w+jUkBHreBjTpLODDv5IY9UT6sSB
	 M/4YRiNaahSNzyXfwXQ6XCBB2HGc4RgeKTCkzfik3d0/ts9YK7QRGdw2M3WlOU3vMKxL8
	 IKpzLAVJ5wuKHVs9WSbGwzKAgqNy0ear5RrBD3/Ewi2WvuyTIT0JEpsvUuuXVMH7OqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT2jnDur;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D866606A334
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 17:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D866606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT2jnDur
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1843931f8f.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 09:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700225; x=1798305025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=RT2jnDursPkrsxfBVKOPnr/jMypd4AyeLZTkLInbXpYbLR7NX0lYRxxnUhdEwYuAHe
         GoBvT75cnxO+SLu/cv6Mtpr5+lPrUToykaXBJC6iR9qauejeN6La8Ah6u6X76VCaFB0m
         aibH1dy3lejLSoDH20kHUZMCYHvNLhzIf3whNxQPop0kLhpG7q3gnWrRMbUnjlZpcWHj
         YhlEBmlgtK00y2CKEXIrq+GaYVz5DLnLkeQ9jlLCW/uFPVRPaWL+1dAzqSiWs9d/4zcp
         D4a39GdbDy9Vy4UnWprPbdYSGWrVOkrl+ri4REepA29F/rEE/LvV552HVDJj3ZFm0U0n
         FCKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700225; x=1798305025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=0AL+wum9ocsxddEOL6gYA91vmJ+eTaI28qUZsxsSh585n/z1nI9ErKIEav69a0dSZ+
         VGvF52HB4lRepBWRqqiX8hA9ntxhWJSbcDF5rKklU99xU8Li6Tpp/VTlr53i5snnH9GW
         Z32Q9omuMe93ewcFH+cqQW7ruxXrCzAbKLvXrUAClgZd+Ooyd2rHiTlJZK2TJ8pWI7CJ
         pyaZWEfCG30BTwK9Pl5GZKZlURw9kFSq0eUay2xm76O2I9QKkf8eRT9I3utJQtz7nSiY
         rwhH1uCmsmGMjIYdN2d0uf8bHcamh1uKAUixn9icjWqr6Xi/ZJWMgzd9Q6rdD1vPJime
         2vDw==
X-Forwarded-Encrypted: i=1; AL+hErGG3NzhESed3yA48h1OJ99Sh6WmpTTC0MpQkFoM8Em933VtG99J68N8RCyfPFKjYZSeuy7shggCmno=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsDxet08VQnNO4Qx4y2YYPmdcqrzT3etwWlPeIG/VwT+pgmY21
	S4TZMaupwO6nhOqhSv5xUcROxyktP4pqluUnJcMc+MNhaAGX3jAsSg0L
X-Gm-Gg: AZFdTZcFvZX7JBpStEOEGj17euAshMNPkAoFu+VvCOXNKLU0Osn0q25DTRQa6FdA/w5
	Ow4aY4oAVm2bqUZAE5KHPKj62Zs++FP569KB9SB07eMAE/IuOjmvkk59fHF+9MelCq10zjjWAcW
	NS3A2cLDlJ/CzMhxKActizU/xWm7r5Rh9z7CKjBuDNXI5fH1fDkcA9jN1wQ6qFLDVxluakE2Kql
	rzop7EVLTvjDqON7zzW1pU+Vm2cITLW6JXTjkUPlN0NqiJf1HhHxz4OgI843b1Cq//uR4ce4iPX
	GC7j55iVc9Qb6wntCbXL5viS4ckwUF7Mlvvay7Op6DVFQ9RHFMitzKkEN4plFAeTx6qga7eEUfV
	jceWVIikknOnybgl7tQEFsKEZC5Kz/gNHhj6YXtVJofZuL2lm+05XqH7z2D2QK7L5BrG7rFP7Rk
	haip2ReskRwJZanzEmx8f36cw6JTnzvc2ApcrTm3XOx8RYSY6kNt5cndaqPRRHMgv78TOWeHeNB
	GCBAAoJOCMpLLnmBiRRpH/YSu9fe4Y1xA0NLn9nAr3BHtQanVTNDhSG5jrWUKpAIPZ59XmhTMQI
	ULU5c5veE9Qk1cQKSFDnV2acL8y7ov0UdCnu9l7gY+OOIW+rfsvBqmrZw7Kwh3ZcGkQHlxcU
X-Received: by 2002:a05:6000:25c1:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4eee1ccc6femr3581875f8f.31.1797700224642;
        Sat, 19 Dec 2026 09:10:24 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 19 Dec 2026 18:10:15 +0100
Message-ID: <20261219171015.1332043-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

The T113-S3 dtsi has CPU cooling maps but no OPP table. So cpufreq
does not run, and the thermal zone has nothing to throttle.

Add an OPP table from 480 MHz to 1104 MHz.

The table stops at 1104 MHz:

- The datasheet gives no maximum CPU frequency.
- U-Boot already runs the CPU at 1008 MHz on all T113 boards.
- 1104 MHz is the highest frequency tested: 1 hour of load on
  both cores at a fixed 0.9 V, with no errors.
- 1200 MHz is not stable at 0.9 V: the same test gives data
  errors.

VDD-CORE also supplies the rest of the SoC. The datasheet gives
0.85 V to 0.99 V for it, 0.95 V typical. Boards in mainline use a
fixed 0.88 V or 0.9 V regulator. So each OPP asks for the typical
0.95 V, but accepts the whole datasheet range. Only the 1104 MHz OPP
needs at least 0.9 V, the lowest voltage tested at that frequency.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
index 3ca0897353bec..766c1b4557dd9 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
@@ -21,6 +21,7 @@ cpu0: cpu@0 {
 			reg = <0>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 
@@ -30,10 +31,46 @@ cpu1: cpu@1 {
 			reg = <1>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 	};
 
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-720000000 {
+			opp-hz = /bits/ 64 <720000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-912000000 {
+			opp-hz = /bits/ 64 <912000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1008000000 {
+			opp-hz = /bits/ 64 <1008000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1104000000 {
+			opp-hz = /bits/ 64 <1104000000>;
+			opp-microvolt = <950000 900000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+	};
+
 	gic: interrupt-controller@1c81000 {
 		compatible = "arm,gic-400";
 		reg = <0x03021000 0x1000>,
-- 
2.53.0

