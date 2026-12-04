Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394479;
	b=H5ABqigCHLnbcmvCrQh8UuSEBOIrTpBWUjTXGReT9/Mo+oQbHGuVZeWtwjM6ChVBTnsj
	 nBYmoYs4hdo/kDWERIG7kfVPYrlUofe/KeIBvUQk6YuW7agfgNGhKDesiB7BHz1OtU9rM
	 d9nHZSPStWljrujv+AaVtXXzXBSi1jN6rmH30LtZQhoIsHRnyww5fYLPCJwWb7M300HZ0
	 gsA6CxCalAxlO1joF5x22ldnXISQ6eeK4vFZjgPA25263ENhpaSL0pnWfC9mT7bTQCGC0
	 eyA94hEbtKxh//L8AibcinsDz+1Ad6SPPtXbGigW6Q9AElfzQ5ADYdi5tnbU3NyrhKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KVQ9fcpsCs0g1SzKP2wr2iIbb89AlsiWgFf/O30kXr8=;
	b=bW8M6v/DvEPA5l1104rsUzyYIdBXuNn4iGnSM5OBEcFAJjw5TmqbJFoNnQT+C5l969k/
	 8KBBuCSv81VQQIZ8lfDCN6OJFknQCpeg55UwVselKPfQaiirJn4XOKQ2rcf7cX02eSImD
	 cwZkQc8QGowMjb8X6GSY/kP6Zd2I/EoDhx36PnJkiKEr5WOHEjdl88292S/gsQwK11cFz
	 9LUBEB6AZ6PdrEhRbsKReQ5/RJPmC8yvL3gVcLu4GjFCTLxqJ5t682549fwfB4RVlxLnn
	 xC/tplE8iINkV7UjWgpIHpAWhhJQ/zf0Yr89jsYZ/sg1dcLNH3JFQXZPdLJrlJR3mDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq6VPD3o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD7D606A322;
	Fri,  4 Dec 2026 14:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq6VPD3o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FEA61F00897;
	Fri,  4 Dec 2026 14:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394479;
	bh=KVQ9fcpsCs0g1SzKP2wr2iIbb89AlsiWgFf/O30kXr8=;
	h=From:To:Cc:Subject:Date;
	b=Eq6VPD3oVjllxT1GrQE9ftaWngGny7Nh0LbSoARvrg8MPj+ROW0c+gS5gewhysjv9
	 XmOmDueBFMoaLZtFbWi847H9JQjP3yeo6Bhgq7gvWsMzL6OVeDvzhLmxc568nqYKMj
	 AZvJyztHiOEQ6oN0q37UA4ZSxcZhTgJtsRCpxyseuZ3kv3s2ZvOlsfYt8ay65/6DmV
	 b5/s3jMsxC31EXMP8+fR9Q5XfzzYh90WR17NMssLQis9zi5K9e7QLkrHjrkDb9/d1F
	 qtfNuyr24/4EsbJNW0HtzGuuN7IlvJ5/DoWDvXbVUAJ0+AC0zp3NWkDKPBlfU2Pfnx
	 3UOsBFBVy0RbQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	mfd@lists.linux.dev,
	Richard GENOUD <richard.genoud@posteo.net>
Subject: [PATCH v4 00/13] arm64: add Synaptics SL2610 SoCs and RDK boards
Date: Fri,  4 Dec 2026 22:07:13 +0800
Message-ID: <20261204140732.31223-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

Add initial support for the Synaptics SL261X SoCs and corresponding
RDK boards.

The SL261X SoCs include five pin-to-pin compatible SoCs: SL2611, SL2613,
SL2615, SL2617, and SL2619.

Only reset, pinctrl, clk/pll, uart, gpio, i2c, spi, i3c are included in
this series. The support for Ethernet, USB, SDHCI, CAN, DMAC, XSPI will
be submitted after this series is merged.

Since this series may be split once got acks from maintainers. So a
consolidated MAINTAINERS update will follow once the subsystem series
have merged, avoiding overlapping changes to the Synaptics entry.

Another note: the reset driver use "ENOTSUPP" instead of "EOPNOTSUPP"
to keep unified style with reset core driver.

Hi Linus Walleij, Conor,

I didn't split the series in this version, because the same syscon node
exports reset, pinctl and clk, so I want to collect some acks before
split.

And query one question: the reset IDs, clk IDs header files are
needed by both pinctrl/reset drivers and soc dtsi/dts, so I'm not sure
how to split the series, any suggestion is appreciated.

since v3:
 - use MODULE_LICENSE("GPL")
 - drop "depend on MFD_SL2610_SYSCON" from RESET_SL2610
 - drop "depend on MFD_SL2610_SYSCON" from SL2610_CLK too
 - send out again. I dunno what happened why only 10 patches are
   out

since v2:
 - fix a typo in "GPIO54" offset, 0x887c instead of 0x87c
 - adopt Philipp suggestions into reset-sl2610.c
 - put sl2610-syscon.c into mfd/ instead of soc/synapitcs/
 - dt coding style fixes
 - Drop bootargs
 - Split the binding file
 - move i2c timing properties to board dts

since v1:
 - rebase on latest rcN
 - drop some patches which have been merged
 - let the "gbl" node export pinctrl/reset/clk devices with
   MFD_CELL_NAME()
 - use <linux/platform_device.h> instead of <linux/mod_devicetable.h>
 - adopt some coding suggestions from Uwe
 - Use 0 and 1 to select normal and strong pull-up on 10-bit pads 
 - collect Acked-by tag

Jisheng Zhang (13):
  arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
  pinctrl: berlin: use u16 instead of u8 for the offset
  pinctrl: berlin: enable module build support
  pinctrl: berlin: add optional pinconf support
  dt-bindings: soc: synaptics: add SL2610 system controllers
  mfd: synaptics: add SL2610 system controller support
  reset: add Synaptics SL2610 reset controller support
  pinctrl: berlin: add Synaptics SL2610 pin controller support
  clk: berlin: add Synaptics clock controller helpers
  clk: berlin: add Synaptics SL2610 clocks and PLLs
  dt-bindings: arm: berlin: add Synaptics SL2610 SoCs and RDK boards
  arm64: dts: synaptics: add SL2610 family SoCs
  arm64: dts: synaptics: add SL2610 family RDK boards

 .../bindings/arm/marvell,berlin.yaml          |  20 +
 .../synaptics/syna,sl2610-avio-syscon.yaml    |  44 +
 .../soc/synaptics/syna,sl2610-cpu-syscon.yaml |  58 ++
 .../soc/synaptics/syna,sl2610-mcu-syscon.yaml |  97 +++
 .../soc/synaptics/syna,sl2610-soc-syscon.yaml | 104 +++
 arch/arm64/Kconfig.platforms                  |   4 +-
 arch/arm64/boot/dts/synaptics/Makefile        |   5 +
 arch/arm64/boot/dts/synaptics/sl2611-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2611.dtsi     | 466 +++++++++++
 arch/arm64/boot/dts/synaptics/sl2613-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2613.dtsi     |  12 +
 arch/arm64/boot/dts/synaptics/sl2615-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2615.dtsi     |  46 ++
 arch/arm64/boot/dts/synaptics/sl2617-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2617.dtsi     |  46 ++
 arch/arm64/boot/dts/synaptics/sl2619-rdk.dts  |  16 +
 arch/arm64/boot/dts/synaptics/sl2619.dtsi     |  44 +
 .../boot/dts/synaptics/sl261x-rdk-common.dtsi | 150 ++++
 drivers/clk/Kconfig                           |   1 +
 drivers/clk/berlin/Kconfig                    |  33 +
 drivers/clk/berlin/Makefile                   |   4 +
 drivers/clk/berlin/clk-sl2610.c               | 360 +++++++++
 drivers/clk/berlin/sl-clk.c                   | 279 +++++++
 drivers/clk/berlin/sl-clk.h                   |  31 +
 drivers/clk/berlin/sl-sysmgr-clk.c            | 241 ++++++
 drivers/clk/berlin/sl-sysmgr-clk.h            |  44 +
 drivers/clk/berlin/sl2610-pll.c               | 145 ++++
 drivers/clk/berlin/sl2610-pll.h               |  14 +
 drivers/mfd/Kconfig                           |  16 +
 drivers/mfd/Makefile                          |   1 +
 drivers/mfd/sl2610-syscon.c                   |  84 ++
 drivers/pinctrl/berlin/Kconfig                |  16 +
 drivers/pinctrl/berlin/Makefile               |   1 +
 drivers/pinctrl/berlin/berlin.c               | 255 +++++-
 drivers/pinctrl/berlin/berlin.h               |  17 +-
 drivers/pinctrl/berlin/pinctrl-sl2610.c       | 759 ++++++++++++++++++
 drivers/reset/Kconfig                         |  12 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-sl2610.c                  | 224 ++++++
 include/dt-bindings/clock/syna,sl2610.h       | 131 +++
 include/dt-bindings/reset/syna,sl2610-reset.h |  80 ++
 41 files changed, 3905 insertions(+), 20 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-avio-syscon.yaml
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-cpu-syscon.yaml
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-mcu-syscon.yaml
 create mode 100644 Documentation/devicetree/bindings/soc/synaptics/syna,sl2610-soc-syscon.yaml
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2611-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2611.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2613-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2613.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2615-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2615.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2617-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2617.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2619-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2619.dtsi
 create mode 100644 arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi
 create mode 100644 drivers/clk/berlin/Kconfig
 create mode 100644 drivers/clk/berlin/clk-sl2610.c
 create mode 100644 drivers/clk/berlin/sl-clk.c
 create mode 100644 drivers/clk/berlin/sl-clk.h
 create mode 100644 drivers/clk/berlin/sl-sysmgr-clk.c
 create mode 100644 drivers/clk/berlin/sl-sysmgr-clk.h
 create mode 100644 drivers/clk/berlin/sl2610-pll.c
 create mode 100644 drivers/clk/berlin/sl2610-pll.h
 create mode 100644 drivers/mfd/sl2610-syscon.c
 create mode 100644 drivers/pinctrl/berlin/pinctrl-sl2610.c
 create mode 100644 drivers/reset/reset-sl2610.c
 create mode 100644 include/dt-bindings/clock/syna,sl2610.h
 create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h

-- 
2.55.0

