Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141304;
	b=IeT55/qM8Rw++Lvc+zt3P9RbhKinNStAEK0Nxu5S7rWjvhZey5FonOC1t4dScyd6r9NY
	 HKO0bqQUq+CA0IdcKsNo8tm7WYPjJqvVY1liPazjDrbeBagYUpYIoFwQjjYZGj/tWhV+G
	 r7qX23B1scEMiI11Hbb6O2eabyaiEJ9JH0Zt/KNX/Emu3jACM6RkhmDIJuWnJ5XPbo4WV
	 shj082+I2xTCPdOc7P5H5+zCBoU/46U+XjRn29oFR7aBkCuGpV+O4t2YGG8OuV7sTnDNV
	 +r0BKbdeb9GX2gkgbJqptSSZnSN2d8mrngHuplcJhs3Ktt1WID1xAe3LEYOPRC95cGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
	b=Cv6BY387euaACjj3WUIl+vwmvigqbuO8ZHWS6HUQRwMr3aFd6COv6ZDHhi470Y/dbnXu
	 1Mq9UeSULUxU/UXQc77e+0TMTZ4M+CPocNp9cJW+9GvJf7pScMfrNPlCpN0WVIw9ZRlCn
	 C/+xE/TQL+zhoB9hNx5IKsSO5kg9BySYKLNg3qtT4FJLX9PzW1fJOLTj/qZcHJn4vuAEu
	 /pN440y3/I6w7ZuvSDiEW9olbyTcyv022ISSv5EvM1hch71xDXaDsByMRDsx5VY+alRNu
	 r2cVuKQSQc2EeIDdewTFMFzSt5Tk3PDeA4gEXrhEbPsUwSyRz4HtAuJMbOr+pSzvz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE173606A6B3
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 16:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE173606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=3EWwgHq1
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8629c7cc36eso6743897a34.3
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 08:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796141302; x=1796746102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=3EWwgHq1SxN+O0Vz0eggF7Wvfc7BmUKOX1VHY1c4PgT8VlBZ7bOtj1cwmfBuZ5r7lU
         vI6hhIX8VzGfEU2d48sAfvpiPwPIcw6uwg0NJ7StTjuoASeAiMU07LdTQE/Tbe3jTHiG
         VdKzWPxMKR7N/3e0PMdMgPaFi5YHS350ABh30d2Yy+tolfHjJxrkJV8aThG9XRnYD1OL
         cLJpV1FAjTrJDHSB3XO0UeUXR7uFv4scEAm6q/aTZ4uAOYd8Gs0HKJHWkOw4H0+A7qUn
         ZAHwk52/8+hs4V+vZ62tgyyNRUoVlGTsi891JgekBgEOk4jNWbrGJj2PfI/NRXR6QKlM
         8WEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141302; x=1796746102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQAruLgljT+1v3VsFEYDnlk59+zIHBYS6nlmDYwg4Rk=;
        b=2jJnAy0DOd8nYZenDeeTcE5mYriFgETjmcr8kMJU7SJikcJN5yzqTxPShz/Jg5DIfO
         sJpJXYIUYtP+okdJqTiaxSaoKNI90e5xEJxNnQZnjEsrRDABeDJlfJrxmSUEd0B4w1FK
         p73qEgjTPuuPG27rtxm+LSN7BEOWQgxthohCkcYp49pCMcSvy3WnWZVMZ52OxfnOo6PP
         Nn2/XgVoKuafZ6JguDlAWY8r6a/MGOIKKG6ULHzR6QciVCEdqfW9CMcp9ChRbRdYYJf5
         sGnB+ei/abEyjWoUd+XVkh4yd0nO8qjNyJv0oub08xhNqwuWzKKh/a/VlCkm9xzsKWkw
         +dGQ==
X-Forwarded-Encrypted: i=1; AL+hErHv8Osls6+MVwdjfqRptGqgBSkTq5E4uHZX2SjjoeDKWNmgnkH5mhAY/u00GI0r52Tjwfx41jbL7L0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VJci332pS4AmX5MWjUjusqph7IK4+Zhb+XMdUGLLzsRWI+gz+
	h/8+LP45QqbMboEwuZGY+iXjjNu07myLU8Li8JWw/86dBGcimriQIv+hktUMIHlUkRs=
X-Gm-Gg: AZFdTZcpLmjSRUnTjLitJqVi1KRBCBEmxfTzZAubkYUfgjKi/v1a2aYV6ge4C9rMMEY
	WD2gLxkhKoST25sc07tCvhqLlkseNWsnjSV1QscwodCC2QDcFtsN4+WMlDF1hLQcCPnGvUhD29X
	Iyk8SEoUOYMxyiukM87TMfsUiViGliNGdtVOG+5EBmjwXulzkkyx0vWWUK17n0TBmigh7wJU4pM
	UUcda1Z9oV98ejQyw3jPO2L0gWRKqHJ+nGI0tvkmOVxGEl4mDf25omzRrnIfgzYxVDrv+nMwDHZ
	B61J/djC+FnS7eikBHMgt07M0PZP1u3QLsvSvSuFMwc7cyLD5+bkGUR+jgkh8hdoXjCWoGiEiuS
	cxSiNPX/XlmItlzEvTnkLVuORDxvAUXx9YclwWpAW9Fg/FHQK3j0s2/uCVVCP2LRjfaEbvHr4m+
	fekMDYn9c5FEAG90H3moYa/b9he8ZVkA6Oc3tiX+nK04OWambE09Tnd5un0eEHlnNF4RnNILBfn
	/pJFIGzEbvOqPIsWj7f2tEtl3Xizx8mWC6RGapHoPyefazgXLY7/QaKNvSDhb2wuT1Kp1JJ87mr
	4C26J3vs2p9TWdgmuISL4NjOMkJBFM7z5q+VuA==
X-Received: by 2002:a05:6830:43a4:b0:862:9239:b5f4 with SMTP id 46e09a7af769-86315a0a4e1mr40582106a34.28.1796141301898;
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm27182439a34.20.2026.12.01.08.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:21 -0800 (PST)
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
Subject: [PATCH v4 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Tue,  1 Dec 2026 10:08:09 -0600
Message-ID: <20261201160810.2422466-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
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
v4: - The 25 MHz clock node is no longer defined as inside the PCI switch
      within the TC9564.  It's a board-level oscillator.
    - Added Lorenzo's Reviewed-by tag.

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

