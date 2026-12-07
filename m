Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668327;
	b=ldW9JFnd2A7jjfisrIRVXmWnwC7zL5d4o/pKsKWl/eYybTnwp2PP+R3fhqv9+S8wYqbF
	 fJAEEC7MGrgIV7xd8FkPBmR/w+GMCI3SaalYZBekSt5lR96JYyVG2KRO94Gip/nwYdiub
	 nlPsCY7JQpAFFLctdFlABWbrcwNSq1rFuRz9vqFGpQ9qLF6ErrocSmy4Wwyp/62WS4aKK
	 df1nYrYs9OcJ+u01MST6mOah7iSJE2h8pHgAmur3mb/kc1e97C4hdKejG0bco52adJtGR
	 wacLikN9H8HWKhHoSveqi1lstSyaJnfknTS4NDRX4ZrUIueqZVm1SbRCZLm40wT3BmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CG35Vak6pt9H/C/b/3HaI/NFdBlP18NSGO4x/AdRpNw=;
	b=ErGC8bDkAd+Oijwbb3tn7S0hvUElgmpnT16mH2UPf8ZGYaXs0y4mBIPXcUwAQ1/VYeEj
	 380tGhSEjblT8UkqO996E1UeAzPGw1HdEK33Daj/jPEGvvEliqCdZRW/pDMdNBo3m9pQx
	 WUHVlp6dR7eDU+1x2IEwxnsO0gyErtf1tukOFk5g6p9xYTJaKmgdVhtrMXNCivYJAMkpQ
	 yvMFy7Q+MizsbVi7p6sjcG4AETuM7xxfjb0DFwvB7E4sp7xyNsTOp62ImTd5danX26JO/
	 dm70zAvIWfZnjfc310k/EVyLQdeFVcKSiDQjVtQvvj+8yMWjoKKTYUXSSs6CBiJ1mfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRlFDPDy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE1E60A2622
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 18:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE1E60A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRlFDPDy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so2236039f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668326; x=1797273126; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CG35Vak6pt9H/C/b/3HaI/NFdBlP18NSGO4x/AdRpNw=;
        b=dRlFDPDy05BAStXGwfDRVLnZJwkJj+3lIF6tOhf5XGzBddiDJ8j2I2pi42HOlQmk3N
         0/vSEj9/xhtK5/H9cr7zixYSU0FliuDCPWODJAvQhSfk5nHFx5bOpJa6aGqXFBvRKHDz
         DN5oN3vfejbK+8w8dqCzThlMAr8fiSUK9beUVkkIS+/KWlngXfal4euK8wqYtAO7kq8J
         ClnhqL9kdM6NhxfTr8C+t/vbh6PFse5fFgZUD7/1QbMdfo6P4RiteEeAZ17bGGASc/Zo
         IQgP0gAk4LigpENm0aSOaervS3WBIc2Aw32mVkbHV17cOqAIh7rXT+JFkl2J1nTbZJoi
         FElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668326; x=1797273126;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CG35Vak6pt9H/C/b/3HaI/NFdBlP18NSGO4x/AdRpNw=;
        b=RgmpL1WJSUO7aXbb4p/IqBJgy/Iy+f2rBCnyVJjfnLwPADo9jtSDcbRQfEvWKS9ONw
         BKFDjmlRDHfynkVmpzTjxu9Fxc6uCrMUuRBJRFD/3eaFhFx9lCi6hTXShPI9WxSTbLC9
         Gy0p1/mevsrnU/Q2p1mbaAzCHLZa9pcGj/s1svpYBcZ74v+iqqZ2TnE/7aqHbkbRDzNW
         Zr+Us7naK9fh2nRBveYhfebfaiy8ODGJs4qcUS8WqTZRPVV4RGYNtDJ5nqUD+ozbL3rt
         eCvpBKEyzlyseLEPFw+M6fQI5vZGaZvf21SWI59ziFrLcOGR1CG2T9GJDD8Bv5ZpKZ4u
         H/lQ==
X-Forwarded-Encrypted: i=1; AL+hErHajuEkNY5BPzLJxbxNMepR8F+QW85CQ2XGIb+d6fIiymEwSlmEFRMlsBddDz5LBb9Zg04CMr96FqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpmLC9NuWP3TJqO19WmEJEK1RhWwvR40bksUxb04EadnSoMkZt
	1EYYyNGCLY7HhPTxnvZCzxAcuwBq8cLFSmj3iaq8LoaOVpzUSzYcGeBP
X-Gm-Gg: AZFdTZfleg5y0X5BR9QC2JMSuhZXNSQJcimPnHZS87yHc5Ckeu/0TNq4EZiiNVdZhVY
	nVFWvJzE4nJl8c98iAFJuqQJT3Fau7cIR5sW2FtEFbufbe1gMIU8/fiLnZZxyiwjCwMR0yLQMxN
	er+Y2+3U2pNcF0zODU6WEeG3g+H9RsGaZ8jE+tHG8RNzaxEkhbSMhdXDOqh1CrCUFWVSL58mkzk
	VJcx3CULBQBLuiyUF9INDUvOkBlnarqWqpsNIbqQ0MrknT87GaTpGOSp2S+IIxSLRHmsw5jSOjv
	1wXg9Q68/utZKeM7NGbtKj5NW4MULjaMSpFqNT7dHMapuLHgCfeesL1qXANkpFxKVDeMfFDWjWM
	kzZ0Cq8TeWzQu9ej+oUacmRZct7kjYcx1PZWGKGCuzDmc/gfeZNTrMrG4CtQoJxiIXu11rQZLMa
	QcTglQ2ab7yGjASyJ8psf7/fJwbeRqqSyKDyCBT4s8Mi2/nxsr1/c/mdTa27WtwhYhcJpaYC7ng
	6nOf658UYXCz6fhY3KzF5of1AWzSt9fUTX1l5IFs0bXN7bwfhCjrPuGdIemcC2HhTf/CfJmsy1D
	qw7sSBlkOb+p/bESfGY1ZB/ewSDN8c3UprSrAC3wKrBfSEvn/hWk0teFFfTNDqAtvOBzjZdfC0/
	Tona41Tk8Tw==
X-Received: by 2002:a05:6000:4905:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4d1e909a822mr22945057f8f.34.1796668325889;
        Mon, 07 Dec 2026 10:32:05 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:05 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:32:03 +0000
Subject: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=2205;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=TuMJZhEK9hZMc8wNcgGme8ovQE6ZQUJzqNEZqpnYIrs=;
 b=HkpMD6iI9mQAl90xfRu4he868hP/nzH/2ZhvdLPC9hLDjJFi6/tFvqi7ery2w348QpX6C14O6
 8wXNaUVwssxCQn4PKVF9jvW7v/Mrsedm3n7RCiN+uh2TN+XtQoi4Ir9
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial device tree for the RZ/T2N evaluation board.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/Makefile               |  2 ++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    | 42 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 12efd427aa96..844ac8e96022 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -261,6 +261,8 @@ dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 r9a07g054l2-smarc-cru-csi-ov5645-dtbs := r9a07g054l2-smarc.dtb r9a07g054l2-smarc-cru-csi-ov5645.dtbo
 dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtb
 
+dtb-$(CONFIG_ARCH_R9A07G076) += r9a07g076m48-rzt2n-evk.dtb
+
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc.dtb
 dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtbo
 r9a08g045s33-smarc-pmod1-type-3a-dtbs := r9a08g045s33-smarc.dtb r9a08g045s33-smarc-pmod1-type-3a.dtbo
diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
new file mode 100644
index 000000000000..f786be88926f
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N EVK board
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+
+#include "r9a07g076.dtsi"
+
+/ {
+	model = "Renesas RZ/T2N EVK Board based on r9a07g076m48";
+	compatible = "renesas,rzt2n-evk", "renesas,r9a07g076m48", "renesas,r9a07g076";
+
+	aliases {
+		serial0 = &sci1;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@c8000000 {
+		device_type = "memory";
+		/* First 128MiB is reserved for secure area. */
+		reg = <0x0 0xc8000000 0x0 0x38000000>;
+	};
+
+	memory@240000000 {
+		device_type = "memory";
+		reg = <0x2 0x40000000 0x0 0x40000000>;
+	};
+};
+
+&extal {
+	clock-frequency = <25000000>;
+};
+
+&sci1 {
+	status = "okay";
+};

-- 
2.43.0

