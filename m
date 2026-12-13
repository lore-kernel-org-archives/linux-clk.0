Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156268;
	b=26BfAqR2x19Fj2mYSYyvLACkQ6eAXBIiJ2llWh+dHv/djOrhvCwKRkp7x4EfCDVSUKAB
	 amGXafPfrAHlZiUZQnllPj7LHkit6h2sU9ZAHWZa7DXFUs6JcnnFBDExZwSkYJ9siRpqe
	 je9rtYk/RIIMty9g6JfwEzKhqxYnFCZd0Ybw+yqoIDpacO7BxHtkitrlLgaWUBHpkS7bF
	 pJJ9jF60ObJ3FViJ2P6RBFfTTw7AjJxI3vatu6qgP/pcf4fP1mA+OLdBmFglFypw64peO
	 UKmmXS6mzi0dSl6XlMDdp+UNnNQEFVFuqocbTWv/bKbNfB0omWe7EKGOk/HDqys/9tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156268;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YQi0UIemCNvk/52r71n7Ko3k1LthVAwF8hnSVRIMFkE=;
	b=UaklNB5n45ys1rw5i3MkV61i3Vc0qdzcDdWyOaGjlNs5MFjLhDNLih0tKnoum5S0q37m
	 G2oUbXt1I8/BfGdH5SkO2aJcqq5Ca+SzepvJqmtfDIF12dHyuMCRUMEYVgzGOIbG4HGWS
	 m6svk6xfL5g2TcinkuUVT68trtUE2Obsc8kF34sUsCGdPGnL3VACoM5cxdDm6bew/rMC3
	 jUTS4Au0ZSxtVkGbPKWQnt/9o+hfSYUIZAeAvHL+uMDHeI1tuj9ad3MP+KRn/qGPIDNZy
	 oOIjMtuIa94RlHqzQKZuTAF/6iFePsDYPV7KVFiZla7gjpm/SUCi5d4/4Osw2O9QjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74050606A32C
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74050606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso25132505e9.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156266; x=1797761066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQi0UIemCNvk/52r71n7Ko3k1LthVAwF8hnSVRIMFkE=;
        b=mu+ehtZOqevoxgeLLw8zSLorfUqrWAXzyt1FolFIcJZ56piP8egOgdST5YFLh6fF8b
         qqRuYmBhw8aS2YCZXo/JGgH6UCNShY22gD5fuJMSKu5rIFHUl0hxssIpWfOidkBW69HX
         T7zyH9Qou2ZD5oGzcmOOr0W8sripUPQrNnkPXlTsgSgsmNDk7w99fx2+1j8Eyv/RiJEY
         OE26XnSvNs7M9x62t/eYBL3RTVEMsM8jt+tKYUKskLImWPVeHFboP2c1tURQoFL6bfOG
         pMFwRS09gRBsVrfugBl838PeGpPEXGZti2mffthAlmNU9NhHb7ihNdrFiqh3XvamYstJ
         6nIQ==
X-Forwarded-Encrypted: i=1; AL+hErFD65FvBYfkQx7GZCLK2Q1AWc7tC0/rOnPlJYi18/yabPX9C6ax33s3m/0gcNWpCI4UEqUEyeGBnSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z85W12WQTLVvFlENFjBPL9pAjuVrVa82xCFjMSQW9djup1xuXiK
	M5LEJcS/VXi3X1MykSXsZA+UkuiRvcCzTd+8uDoJCnAFCzZFINeEPxSC
X-Gm-Gg: AZFdTZf/vlF3Mg7LQuDPAmmMmLWNNpwMN3nUOT8dRp4u+MtGU5xSWBM4ouComYQue4w
	utQjmFIlIRRIQLCvueCxXK/LJU3EEoot8FSl5+aZSPbNOwntWDgaDewP1jACGeBOxAvcSdXgSeD
	iTJXB4PBUEIzYYfHzGuDu29AQys/jCYQ4JY/mzL4fnsXUPKDPkq2I6v8vPOwaNnBQcC6taekp/u
	7bQFyntECvCZRNIjJpDoDefA7FnutHCE8B74+29gqecugsAKtfSdo2uOSoSq6HGIVCmlewRRSMJ
	FfvfRqFQywQe6zBCb2CwOL6wwJqnupb/2bUFLpx1H4ZRGwZEp75p9/wiAZbnj5IRaPzDXoLhMrj
	rLpfSP8c/nHI8qAQeF+bOpsJXsFdoc+QPBgPr5SfuGEWDloTrlkfVYp5umnG3LAU/Xd6fH3/IB7
	3EWe9+Ndthv+QCtfj1ekojhCHMZom1XQVTxwVDl1i6otjzfQH4LD7BPlAiHMdwy1lrpErTLjgIs
	qbi9IWVIN97YiRaVP21aId9mG26vl2bwbq6iiwc9ER/2m3tuta2By5s2Kk5P5GSv/FoULYK4HOj
	wIQm7PpDXDB3NUTrmMC6rQqiLm6aHjZ3EOas9vsKZn9I9T1ChD4O41yj1zfLvozkFZ+ZQbKKvPp
	R6VG36gXg2OIsob35GaT/xasZ+aWro1tHpmCAj5nlY7/7gb8=
X-Received: by 2002:a05:600c:8b77:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bc368a07c7mr55954005e9.27.1797156265711;
        Sun, 13 Dec 2026 02:04:25 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:24 -0800 (PST)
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
Subject: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Sun, 13 Dec 2026 10:03:59 +0000
Message-ID: <20261213100421.907799-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

This series adds display and GPU support for the Amlogic T7 (A311D2):
a primary plane, a cursor plane and HDMI output up to 165 MHz, and the
Mali-G52 GPU, tested on a Khadas VIM4. It is an RFC because two design
questions should be settled before the display binding becomes ABI.

Question 1: a new driver, or an extension of meson-drm?
The T7 VPU keeps the OSD register layout of the G12A, but the rest is
new: an HDMI transmitter that is not the Synopsys one, a new HDMI PLL
and PHY, encoder routing owned by the secure firmware, and a colour
matrix per OSD layer. Extending meson-drm would add a T7 branch to
almost every block, so this series adds a separate driver
(meson_t7_drv.c, meson_t7_hdmi.c). Would you rather see the T7 inside
meson-drm?

Question 2: one node, or a VPU node plus an HDMI TX bridge?
The VPU and the HDMI transmitter are described by one node and driven
by one driver that creates the connector. The transmitter has its own
register blocks (TOP and COR), so it could instead be a separate node,
a drm_bridge with DRM_BRIDGE_OP_HDMI, linked to the VPU by an OF graph
port and ending in an hdmi-connector node. Which do you prefer? The
answer changes the binding, so I would like it before a v1.

The 2025 S4 display series [1] stopped on direct access to registers
of other blocks. This series has none: clocks go through the clock
framework, the PHY is a PHY driver, the HDMI transmitter memories are
powered by their power domain, and the system controller is a syscon.

Patches by tree:
  1      firmware: meson_sm (encoder routing call)
  2-4    syscon binding, pmdomain (HDMI TX memory power)
  5-6    phy: T7 HDMI TX PHY
  7-12   clk: HDMI PLL fix, video and HDMI TX clocks
  13-15  drm: binding, driver, cursor plane
  16-19  arm64 DTS and defconfig for the display
  20-22  Mali GPU: binding and DTS
The GPU patches do not depend on the display patches. HDMI audio is
not part of this series; it needs the T7 audio series and will follow.

Tested on a Khadas VIM4 with this series on next-20261211, eMMC root,
Plasma desktop on Panfrost, 1920x1080 monitor. Two T7 problems outside
this series show up in testing; their fixes are not part of this series:
  - Without "clk: meson: t7: keep the always-on PWM clocks running"
    [2], about one boot in three hangs or corrupts memory, because the
    PWM outputs that set the supply voltages lose their clock.
  - Without "pmdomain: amlogic: t7: keep the eMMC and SDIO domains on",
    the system stops on the first eMMC access after a system resume.
    This fix will be sent separately.
The results below are with the PWM fix applied.
  - HDMI on a cold start: with the cable plugged in after boot, so that
    the bootloader never set up HDMI, the driver brings up the output.
  - The VPP output CRC of every frame, read from the VPU, while a DRM
    client does page flips with events, legacy cursor moves, cursor
    on/off and cursor buffer swaps: no torn or broken frame.
  - Cursor plane colour: the cursor plane output equals the primary
    plane picture under it bit for bit.
  - Broadcast RGB: FULL, LIMITED and AUTO program the right output
    matrix and AVI quantization range; AUTO gives limited range on the
    CTA 1080p50 mode and full range on the monitor's own 1080p60 mode.
  - A full read of the HDMI TX TOP and COR registers through regmap
    debugfs completes, with no bus stall.
  - GPU: six Plasma restarts, no Panfrost fault, devfreq 250-800 MHz.
  - Suspend with pm_test=platform: the display driver suspends and
    resumes without error; the picture after resume is not checked yet,
    because without the eMMC fix the system stops right after resume.

Out of scope: modes above 165 MHz (no SCDC scrambling yet), YUV and
deep colour, CEC, AFBC, video planes, and a DDC i2c adapter (the EDID
is read through the transmitter DDC engine).

[1] https://lore.kernel.org/all/20250110-drm-s4-v1-0-cbc2d5edaae8@amlogic.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (22):
  firmware: meson_sm: add the HDMI TX encoder routing command
  dt-bindings: mfd: syscon: add the Amlogic T7 system and power
    controllers
  dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power
    controller phandle
  pmdomain: amlogic: t7: power the HDMI transmitter memories with their
    domain
  dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
  phy: amlogic: add the T7 HDMI TX PHY driver
  dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL
    output divider
  clk: meson: pll: allow a delay between enable and reset release
  clk: meson: t7: fix the HDMI PLL
  dt-bindings: clock: amlogic,t7-peripherals-clkc: add the video and
    HDMI TX clocks
  clk: meson: vid-pll-div: add rate setting
  clk: meson: t7: add the video, VPU and HDMI TX clocks
  dt-bindings: display: amlogic: add the T7 VPU and HDMI TX
  drm/meson: add a driver for the T7 VPU and HDMI TX
  drm/meson: t7: add a cursor plane
  arm64: dts: amlogic: t7: describe the video clocks of the peripheral
    clock controller
  arm64: dts: amlogic: t7: add the VPU and HDMI TX
  arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
  arm64: defconfig: enable the Amlogic T7 display driver
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../clock/amlogic,t7-peripherals-clkc.yaml    |    2 +
 .../bindings/display/amlogic,t7-vpu-hdmi.yaml |  179 +++
 .../bindings/gpu/arm,mali-bifrost.yaml        |    4 +
 .../devicetree/bindings/mfd/syscon.yaml       |    2 +
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  |   39 +
 .../power/amlogic,meson-sec-pwrc.yaml         |   18 +
 MAINTAINERS                                   |    1 +
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   18 +
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  219 ++-
 arch/arm64/configs/defconfig                  |    2 +
 drivers/clk/meson/Kconfig                     |    1 +
 drivers/clk/meson/clk-pll.c                   |    3 +
 drivers/clk/meson/clk-pll.h                   |    1 +
 drivers/clk/meson/t7-peripherals.c            |  415 ++++++
 drivers/clk/meson/t7-pll.c                    |   52 +-
 drivers/clk/meson/vid-pll-div.c               |   66 +
 drivers/clk/meson/vid-pll-div.h               |    2 +
 drivers/firmware/meson/meson_sm.c             |    1 +
 drivers/gpu/drm/meson/Kconfig                 |   23 +
 drivers/gpu/drm/meson/Makefile                |    3 +
 drivers/gpu/drm/meson/meson_t7.h              |  334 +++++
 drivers/gpu/drm/meson/meson_t7_drv.c          | 1269 +++++++++++++++++
 drivers/gpu/drm/meson/meson_t7_hdmi.c         |  454 ++++++
 drivers/phy/amlogic/Kconfig                   |   14 +
 drivers/phy/amlogic/Makefile                  |    1 +
 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c    |  132 ++
 drivers/pmdomain/amlogic/Kconfig              |    1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c  |   72 +-
 .../clock/amlogic,t7-peripherals-clkc.h       |   61 +
 .../dt-bindings/clock/amlogic,t7-pll-clkc.h   |    1 +
 include/linux/firmware/meson/meson_sm.h       |    1 +
 31 files changed, 3374 insertions(+), 17 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
 create mode 100644 drivers/gpu/drm/meson/meson_t7.h
 create mode 100644 drivers/gpu/drm/meson/meson_t7_drv.c
 create mode 100644 drivers/gpu/drm/meson/meson_t7_hdmi.c
 create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

