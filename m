Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274809;
	b=MTSAPmnwj2LzosTTcgeq5CovU36gOVpIwQQtKLHaD16lgmrZ6kx4+LjyOaTTm6HqM7g5
	 1WReRILzfkYeSsPff570SJVq4I/Rbrm5ZqnoSsU+bOhBj6dDgyS8aBXzNDdzpipxMIon3
	 JMUoVcKTI32TsELLd03eiT6tFPP4nC7NbtvPNK/KQGZFyDHODXJ9xL+RADof7fF1VGuGY
	 jz+iwy4DkHNY9NrO+3q2HbEVSUfNg98/KESIg0KuRLPYoGonmqlJfxTq4eB/oE7qGOpST
	 F+JA62c2SJBJyHJAUQW5EOEWV/r8HqxTSQN2r2r6yBVXZVaIpaQELuYb4e5D/o+1pww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
	b=H1WR3O/BoFf4m93OE43q6tH5U7EaRBtUPlNNLwc9ePUKFBNWhwxF4ZM2da7GueaSP7KF
	 IBiV53kgkaf4Q1yuM28AcdXn+0lDIJsPCAyXEyI8rdCs+Za2h/NBg3sOQwqjXPDU0foPN
	 TTE6UotkDoBImFq+3Bs8ti8GbaA2WlHWYHPgEgsr/8rqvncFdJGnoqVUbRKjbq/K+am5h
	 leMkyUXFsJpdJaGs+2HJYu5/w28NHne7ns431eEMHX93s3cYt15nuDRhMTcJI3oTUzy+l
	 k+xR7pNKZbOUsO6UChN54Q0ueDBFJA7vfK6ZUHtHzbYh5wrZzrhY9IyL3vJ6gK/wdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ogev/C1k";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C74606A32A
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 08:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C74606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogev/C1k
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3530752f8f.1
        for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274807; x=1798879607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=ogev/C1kQMraZCgON7fKg2El8VqYgwnHv6m23167thxMLy9ppJUTZ37QlqmScNOPXZ
         CE134+C0/ve/O+yGSE8SQ86Csc6NxNWQrevHO1OT6jsxC14DJPLLAzoIQWj6PprDg9/P
         kmHYBNWyL2zxLstlUmn78Dgro9w+OB81C6H+fKtsHR8d3EXm3pjJnn6fW/X2t7Fys1vv
         aUsQNnbNZ5QtDvkjz8corGfk33ZfS+8cYSs3cGuaJHBlpfqbFiuRybKcqEKKAFW21P3B
         OuvgSK/HWWZr27bmlMniwgbmsUKSTMlhYdBO82R4D9f5Ngi9Z/frQkxhYzy8ChBIJc8i
         SoSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274807; x=1798879607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=TYKW9meolBrrVGH+chnnGxJ8rin50BbkdbDx0q9YNwXkVs++8RHloqEgM1X2pTTuH2
         kEJMlDBn9/MPhGsZOXP2PEZ2aM/nIrYqI86lMbbqurAbA1X68tlfAScOAYsPxLUz3ofT
         jXd5QCcc8GiRZ/jp/u+bsjHb6S5YIRMjVTD6jzG3sbMUnWq/K1hjcF6gUGGO8hac53NL
         2Cr2fKsyrxTLTrh7PkdvofXFRNZUHH5Jww5aLcHJnUKVog56zjj/QYI19VfQE5Lme7dm
         yTHMKJqA00E08E1IemgTxkbqTLQQPju30EwlLgVGPqLmMCHcISCOgzWQe96YXYaK//OI
         mykQ==
X-Forwarded-Encrypted: i=1; AL+hErF3wa7VnTZXxe95LhRi5uNGxs83F0Azp8v3wSZuY7m51gWhALF29lbJ1FT0x0DrO/RwjyN9Ch7cINU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFQkrlxY6lyq7IwsH6NLvskSFURNneulI3fiqSIsTcfqDnsoFt
	/3SNIo1p4jLajAPYHDP/UXqL2zDmTkiPWdMMXj19t97uECF2D43XrD9R
X-Gm-Gg: AZFdTZedsgA1BlPoxZlErQbUT10XYGC0cuVPAgIr6YwFg7aIseOlRoz6NSPWJ8/OQ3h
	6VKFslQc9sKsm4N8g5Oj6qumdNPJd5Pm6PkkqZ3sQq3kcjZDMzsnp5S/nChbFvqZBOadTbwPu+g
	iqf1PBD9wydSac9jK95t8mRQwZh/cVYdrzVCXw8hWPVabIJpjEB3ZMrwEhnD/pBG7/1+1AjJvef
	etMSAx7jYTHPhRdttLErzW7dTs2zViaMyWFs4uC6HugifbKsAVfIt+uPTzB4xdx6+eTGRasnqHJ
	GMGEdsNgN8S0I5AVXDIAkbmsU5s25WDdkeC+b5WOpFiLlQjOkm+IVWb3Xd/K8Pz/7JXX8S+Z8lW
	FcaeZObXND3TiRzglYAjsAlZJcipQCj/l9+UHu8VoEAX4xdhFmBbJMIatDHuHb6bsRQTFiKZxx7
	1iddNGsocEyJJyw3ef01axg+2I6wjz3n6YMgU+7kpT8BqyBB1xxLxdkJKrCQf8vUJ/nH9KCVUf+
	2DpyggxkCDnrora/8vBzDKx2ep+FoO3F7lBOKJ+dhf8I+bhyl7QSpDlubihbqSqNb1kKgRf2NFB
	K/cjAdmdo85p9+UNElAMgjKecocXZ5PNGYD5oL7xrhAmEKKh8SKYUGAvft/IT8zirDe1g3Jo
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr24853879f8f.1.1798274807152;
        Sat, 26 Dec 2026 00:46:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:46 -0800 (PST)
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
Subject: [PATCH v3 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 26 Dec 2026 09:46:39 +0100
Message-ID: <20261226084639.784618-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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
0.85 V to 0.99 V for it, 0.95 V typical. The T113-S3 boards in mainline
use a fixed 0.88 V regulator. So each OPP asks for the typical 0.95 V,
but accepts the whole datasheet range.

Only the 1104 MHz OPP needs at least 0.9 V, the lowest voltage tested
at that frequency. The boards at 0.88 V stop at 1008 MHz.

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

