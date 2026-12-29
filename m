Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575809;
	b=p5Fr8Jv7RsmL32dAY4Iohx3oRxwxGFcLKO7K5xVRgHhT6QPDX9DmpHV47Ryy3k4EOakF
	 HcQ9K1O5rM+iThCFhQRhHhU4KLV25OqPuoXZ+PKpLVTZefGOUP6Le91NV+Izf8wHLA3tR
	 GClJXSCbTMNmkGLzJylrE7aCyaHwsH3VNaFHUyRBK8bZH3WWLuuPtP/czUyObFtdNmi+d
	 nY663oBF3xgqVyaVTZVGvifKvDxhFwbN24Tt6TQQyF97OcYk9xE9mu94evv56poowB+Gr
	 ANfQz7dz2bdKC8mXCmm0d13W7Pkz2omMXSpirGz6N3ixUlwzj00adtOB/7L369TKufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
	b=yC1I2dt0onsmiFhYQCUExar4GGi7+XhWLFgMv9qbdKkP+io3x0E4ul5HBy7d9aPUvDK2
	 wnDMlBv0T4FYnrK5ZuHW2WNo1LTKlsxXDlFD1mTByESsfmkA50noeH/rSsZXRI557YosW
	 84yVW6O0HSucs1b6k9ZWa3PPnACMfoP6Nm4uU8L9ttwteyrny2yDXw12Q8CjpQImEXRDC
	 NkGIF/6GSDoBlnM6WDyAL0axXSN9rIkjW87b4gJ8hCfGqbQDquJL4eCxf7suKiL3sh5cY
	 SDjT08dl+m6CeOyVYpSvrRI+uRKoSDeqNWKc1uAklc9wNHfLi770ksPATsKfP2FwxTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSmoQRzZ;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63930606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 20:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63930606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSmoQRzZ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5624ef6e300so5955261cf.0
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575808; x=1799180608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=hSmoQRzZa+r/6hKZsVi9VIKpb6pVyFCeMEUn5gWL7BXSNfvU+HnO9KXR8lFkmy0ZvU
         jAAD3yuJ32+AhAMHZ1X8kuDXGbklft+ybWxKzqmVJUaJL8kKMndWCrnR3vF+il80ECPa
         yAVFPEjuo1nmPwBKssY8Ea/IlMGbkOTwo+Dr4SDBH4HfoovKDJdNKM7o2KOWBEIAhQvD
         L1RAtyqdfNyy/JC+lkloJ9TXGW+M5YpCATez9pS0lVbXU6pBdqu2yotIIlwVt4nhMEmp
         20DxYfEyN576SPigRihTquLaLQbyfuSXOSgCWSWYaYQsKoq2YkvDM2Wx9mAYb1/jcMz2
         9xrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575808; x=1799180608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=0OswFCufqyv31jBFbhD7++72atqQN3np2fa463OwokMmEZ/YVvTjJAiP67mhl0VG0p
         luMkyIxZh4mby6DMdXRpi4h+JHuMAu5JHSiRcibCQAf3KOTVibG7ojLsb2TyXBpTXLXq
         Xuu6NsRkQ+suyyT1ydYpx1nI6zKF41bWDcPaznOUqfK1x+v0NdPc2mq7sOMq/lVcGosF
         aySEYnzJB+Z1BwKhvgZC+hnvKQt8OthcSPIk6mxoDQmIsTbvJASrMRNSH9AsptW5ban0
         rcnfFbSxqrFN77fsvS0VTBCp8GvVrZhNQuVvfYWgmMvJvcgTtEjpwHTYfVtYlJH/vciT
         y6zw==
X-Forwarded-Encrypted: i=1; AL+hErFOHvadeeITFgVeSavHjjTSHdeAdiOgBttxAMEXyfi72UxDaUuSlpmwVzG7zWbwhcCE42Z01gPvpGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjowbTD9CSCNwvq8esTYWVYnIV6VhTmEfQpxU2HqQ0+PKvHzQK
	n1gVRjNPByCXyM5nbiJY80Jw6sZm5bRmsXwCH3bGisFUpxghgceF8gnR
X-Gm-Gg: AZFdTZflSAfMHmEB2MZDCW2TdvbiEXBqHtkIlJKGyjfI/FhGjyFOSvEaatfqwTqlp4r
	9BDOsHZtOgybHqVFrODWzyvvaz7On+Qo8aiNwu2RGU+Yr5pW7K58Q8qJlbuGhuObowJnmbXPFOq
	UfinmBD7QPL2GX+T6XkQuRTpOTS+GCXsY7nBOvvAUgLOQ88bJP4n2Ypz/s0GDY69s2eAx82rRy9
	rOdDlxz3xKD5XwNlkib2kIkkLyPUOk24Ss0CgHPVzWYUjP0Yqa4prvg4X5XzPfI/pGGdZpio4v3
	GRabYpro7pK/dxZLw7wQgtrzt92xjkPb10Cp9u+MaGSkbAhPMjRTD5VQhkOg174yLmk0Fp9gt75
	qAzBkGQpyHTjom/rPe+Mn+DXIEeaPuGA5yS1B9ofzWK12E8nfbNBEYBojYl1Dw/MR3Cg8SQgPya
	O3Xsw5wMu0Rs6g4msTlbKaZcFGrD+HycjWVwyCkhxnQ3fgOq/CfuoOn1kQgrj2ZLUaNce9ccmpq
	mO6J1v0lcMx/KiGUGYcnVr+E79cvdL2EhWfRLYVaN1SZZIqQ/XUK69OQBWLmNvY9gPUgcMvgvoG
	Np6dD40f+lKPkzQZZU40rGn4BT1PpO+M3pUGeMKCGwJdcHVnudotjHu7Nx25lHTz/cNJbZqR8Cr
	1w3HLkS4PncyWvgeg+ohUUNagPM6cwG/B1RM0irarEUqfc1eOhrQDaQu5KDIr
X-Received: by 2002:a05:622a:38d:b0:560:3c6c:ee4f with SMTP id d75a77b69052e-5608f458d62mr390974771cf.17.1798575808343;
        Tue, 29 Dec 2026 12:23:28 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:27 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/12] Initial Google Tensor G3 and G4 support and Pixel 9 boards
Date: Tue, 29 Dec 2026 15:19:43 -0500
Message-ID: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds the TOP, APM and MISC clocks, the PMU and the watchdogs of
Google Tensor G3 (GS301) and G4 (GS401), and the device tree for GS401 and
the five Pixel 9 boards. The GPIO banks and the keys also need the pin
controller series [1]. I will send its v2 next.

Patch 6 needs the clock fix [2], or CMU_TOP warns at boot. The clock driver
and the device tree both need the header in patch 2, so please share it in
an immutable branch if they go through separate trees.

The CPU map in patch 11 follows the three frequency groups. Can anyone
confirm the real cluster boundaries?

Testing: booted on a Pixel 9 Pro XL with v2 of [1], with [2] and with a few
patches for the serial port and storage. The reboot modes and both watchdogs
probe. I did not test the expiry of each watchdog.

Based on for-next of the Samsung SoC tree.

[1] https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/
[2] https://lore.kernel.org/all/20261229185652.1949184-1-luka.gejak@linux.dev/

Trijal Saha (12):
  dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
  dt-bindings: clock: Add Google gs301 and gs401 clock controllers
  dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
  dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
  dt-bindings: arm: google: Add the Pixel 9 family
  clk: samsung: gs301: Add CMU_TOP support
  clk: samsung: gs301: Add CMU_APM support
  clk: samsung: gs301: Add CMU_MISC support
  soc: samsung: exynos-pmu: Add support for gs301 and gs401
  watchdog: s3c2410_wdt: Add support for gs301 and gs401
  arm64: dts: exynos: google: Add initial gs401 SoC support
  arm64: dts: exynos: google: Add initial Pixel 9 family board support

 .../devicetree/bindings/arm/google.yaml       |   22 +-
 .../bindings/clock/google,gs301-clock.yaml    |  140 +
 .../bindings/soc/samsung/exynos-pmu.yaml      |   11 +
 .../soc/samsung/samsung,exynos-sysreg.yaml    |   11 +
 .../bindings/watchdog/samsung-wdt.yaml        |   12 +-
 MAINTAINERS                                   |    3 +
 arch/arm64/boot/dts/exynos/google/Makefile    |    7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |   50 +
 .../boot/dts/exynos/google/gs401-comet.dts    |   50 +
 .../boot/dts/exynos/google/gs401-komodo.dts   |   50 +
 .../boot/dts/exynos/google/gs401-pinctrl.dtsi |  230 ++
 .../boot/dts/exynos/google/gs401-pinctrl.h    |   18 +
 .../dts/exynos/google/gs401-pixel-common.dtsi |  126 +
 .../boot/dts/exynos/google/gs401-tegu.dts     |   30 +
 .../boot/dts/exynos/google/gs401-tokay.dts    |   40 +
 arch/arm64/boot/dts/exynos/google/gs401.dtsi  |  544 ++++
 drivers/clk/samsung/Makefile                  |    1 +
 drivers/clk/samsung/clk-exynos-arm64.h        |    2 +
 drivers/clk/samsung/clk-gs301.c               | 2794 +++++++++++++++++
 drivers/soc/samsung/exynos-pmu.c              |   15 +-
 drivers/soc/samsung/exynos-pmu.h              |    3 +
 drivers/soc/samsung/gs101-pmu.c               |    5 +
 drivers/watchdog/s3c2410_wdt.c                |   37 +-
 include/dt-bindings/clock/google,gs301.h      |  479 +++
 24 files changed, 4668 insertions(+), 12 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401.dtsi
 create mode 100644 drivers/clk/samsung/clk-gs301.c
 create mode 100644 include/dt-bindings/clock/google,gs301.h


base-commit: ed03062e554d48f505aa231c41989e1329510a98
-- 
2.98.0

