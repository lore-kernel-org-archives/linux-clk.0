Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822413;
	b=zXhkv/bm4kouz1YM7S8GJ+rGor0MLR1mQZ+TLswWKfCPaSQPSoXS9ihTUmf/E6XJ7ktS
	 E7GN1z/FCVrYEmGrh2/06LxtALV5dJ7+fryYtBeB3rYJDQBtK4SX4ywyYBRj6JghHBzYP
	 USUKavUCeMIkBacW2nweLrLKVVuVcApmXu+Vqm/VTrUVItSEu7/pyGFRvTbsd3gzfQSeo
	 VUQMYn7jM/cP/MrSugLAtK57Mha5fPyWhl6cefB/XVf8hyyS/lnA4qqqPSmivZOa6f7jd
	 SMSU9s+5+voCF91bSmsZqlJz3pXnhEl7G9PHAPZGCQjbxiAr7GGgkLo05A91X60ooSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
	b=GoFVIuVXZbtIV6w2yyqXkr1qKIAZL7UbspBcsCIaIWcEGGJ209DidHoGqc2vyxQxMt4r
	 OkkBHAwU+ZSpz8dxC6dl7fm6Za8NXndtrPSUhkaJaK53zamJlCYXmhkDSNfw1POt2RTrl
	 /fh3XPj6DTZ2GZdn6koPHOKXobF8JjwYpk6c/KuuzA2bbziF265ouzkFSpe2ToK1k8svK
	 eG/+LVkf/+2GvIRKw+XiNYlSuKcQ0YqNsIieZW7yN/6DKXluu7Vi+l1uhRmuODkSilrWc
	 WlpfbJ6ps3nEtuSei8ycP9l1vq6G1sMmrMoGxVeeB+XEU6KOETr/r/e3mRFhpCznucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA43606A6AC
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 13:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA43606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-6ddef424972so748249eaf.3
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 05:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822412; x=1797427212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=NbgV8b0Q5OEsAgB3Sxj+BEpKR9lTqAkDohYtB4PngKK4MM78Mww4ENP14GeBbUCkff
         XowXJ61WDqO+nmF5K9inHo5Jvna2TWGF2L7bvSaLdo4iyWr9GyYm5LE9uzbsvr5ECCU2
         uWgdKTzsnjCmHQ/e0nIUrJ9JK2zy9AR9wrORm+UBzm+ADwwXHkWYe3FKQEW8s0Lx0K0N
         wDd0mHRQ2lmnsULxOSwH88QtcLU+B2YP/+h+cmCZouBVVxgsRsw0L7NTqNWizyZCagpv
         4I6o96c6Vrpy/f/aYz0CF/QMD1GzJm6/9dESof1xVWPx/DJxN5lYoOOJZVuuR4Pn+TdO
         N3Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822412; x=1797427212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=kT4mWUR8EyqmGwyVU+3yrqPHU6bUKJF8Fj6O02qC31QxNCQJsccN0Abz7jXKhTEDGs
         IgLXJyNDVhQkEPsg7JuA58G90OV4PZc1hMp7gyQol7CPImhuptGktpokXq3c64sJmaoA
         D3Gwm6g9FEDfAgyBjQMcno/aNta3enyPZnyc+nUAH1JzWHrhaEoxOQjWkQhpBCFvrZCS
         KvUHU/XwiwHg+pi9iEZNgZ7sq6IQb4iXOwJMzWF1K8yO0bYB06FiOtt1eNIiBR/F/WG7
         AiufFvm3GQTXN5M1OqGAIngzjp4JkJO+HFq9BFJ4c9Lxq3YI8Mge9fCUN8ujBdmj3PW6
         lVmA==
X-Forwarded-Encrypted: i=1; AL+hErF2K4hUqAxlQhQcyxdFYKZFsMHRMMX3bk+3gsyJv9XzvVV0s5dsiJ0pM1sUAdilVu9awOxkufyU9Ms=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vnTsxLb058p81Mc5CBVR11DZVYJFcZ0tFe59FtQFKA7CnKaOl
	EsHEfwDvBdQ3OnqtTMfX3l7R/YDkkw30wtK/URvAlKiiJHY+AsicLpBZzCg0IqJWF30=
X-Gm-Gg: AZFdTZeTRIvmOVm0tiGV7HnM0wilNWGOjJf1ZTzkCpraw7JKVC8l8ph2QDFACDmqwW0
	rNQBGUFlFbotQPnuKYwRrzn3lZvM0l8AHk7BL4Ycw3sM+XxtE+Ph3Cvfn1kgXKx8El/VVlR5BLE
	XIhLCj0KjOWVwEUHNrkSDHGFO54sDn7L1L4mvKiJlcDag96OTq+YIkpJrbOI7+hSjyJeRVxdbzr
	UO9nr1cnXOJNBSHdAeKXXw/1DCjkop9jcNuRlbHEZMzpdcd26dMbvIj95skAEPM0fQmL2bMBj6X
	2LgkRNkPQYVNnlBd/4r9ZcOevzMWWgzLXvUG/wQ2N2QCksTF7eB7XhlPCngrJXgiZL23A0+YcJR
	u8zp2KTQsdgKh1w+vQH9kexOK8NlToQQQ9nYh9xBxIdvPQhtKyYl6bdspIGYDDnGiK2Yt5L2uSq
	FCE68zRXUqbhnTzj+5Bpo68/1wU3zpaqXpk1ib3Sv9txRtYIDlqOGrZ+LO5oDKAP2hd+xzkVmsC
	Ww3aRYp9hr6cE3u1GYiilQ7i/34qgLG6yVtl5YWjmyoJ/Gp7Qm+lvNBrR/sLqnqN8IkbF30w5iE
	jnyLQUD1nQJTNdzi2HhQxNfxJmOzeQ2DQKFx
X-Received: by 2002:a05:6820:a70a:10b0:71b:87ac:6ec8 with SMTP id 006d021491bc7-71c2959368bmr1310031eaf.6.1796822411960;
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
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
Subject: [PATCH v6 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 07:20:01 -0600
Message-ID: <20261209132001.1163105-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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
v6: - No change, but Sashiko might warn again about an address mapping
      issue that is resolved by a series currently out for review.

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

