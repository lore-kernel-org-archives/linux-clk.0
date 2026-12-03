Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303471;
	b=T7oFVdZLBVZo4cXiO8scDrls+5DjBlZDfkDM+lRWNF3V3SDVfKRzXZWQNLKga2I017KZ
	 SP+dsLiQqIMm3O71ep2AQbE9+9rm753OtZqP6fv4zBzgUaLdtN+GyM3aZuZP+fzZ54fqU
	 O7hNf6ul8O1Mbl7w8jQ0A9mloF92j/dmS0w+DR/ldN1oXBsqFSRliRLCRGZH5MNklN3QZ
	 U+aJaMuliHdi9XsLwmAppoG4sNru8zumDGTzRmYchVA72MS0jyi4ETIcIBlt6x5L0Hdcw
	 oJxHSFXY09JuhmPyF9VceuGmxpASu0Ln/B7qX5oQYMkkOWTLPRrH9vDw5+Ad9QF093A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303471;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Kfcbaa38tCAeyG9RGOMuo/sZb4GPcH8cLCQcbbq4/KI=;
	b=WvNC9e+Y3mESFsuPLPymwHKkPYv/tB++MlezIkN66Ogs5lyv/DrSIDoC1rV0FrCgY49b
	 9JO3cGtFdOcaWDrcmNrkWd0rG7KyFxa2eWRu+5xeNznuYsIagKQTeUyr37u4zMA9CoQR6
	 klsKy7BDxIcaHTqXy+fr98slN6Q1yMoSA4QgZufo+xScyIHOsjsEncc/l9K+Sj9fv7boX
	 DSXC/CySAOtI2RoLv1KmbzVlyMYgoMZVNIVlxAhZ9d7crn65J7N/NV13eSwYpVOAWRVaH
	 OwrTjh2c+xFz8DHvq1Su/R58Ifz3PPOl5mtYhIcNv8cgDozcsuBLSR6ZF51JfzUu99g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=G0t90Emx;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC2B606A322
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 13:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC2B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=G0t90Emx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796303469;
	bh=kjbp+wxQat4PELYjzARWfCdZagdWllsJVc7+IBSyfqU=;
	h=From:To:Cc:Subject:Date:From;
	b=G0t90EmxfiJ+WNrQZqCsKuwscvj6+YbJQybNzP8ZymnP93sJ/q0GAQLU6ZO8kQyVT
	 TNgiebgeHDp4mj93LWQndJZfXz45Zx33NKkTtHlGBwKcEQhIc6rQCc5ugdgP1DPM9B
	 X+qk7VGvR0J6sx/a+sD8oJgBQjIW5OukTfiO4/+ssQ5JDGPmmDdSGaXaWBUXlrZoEE
	 +iPJk2u+mNG0QzPVyIhF6buLUalpuS0B+lLPda0GXxZqeYbVEC/8xuNA3owAl73wv0
	 FKaAooZ6g1mHpizU4+5oikApmDItdmi7JLCrH0Py6a7bRCRImYmhiMnI6Ns9X+oWrM
	 DNcWuS2Gany8g==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B3A7A17E0183;
	Thu, 03 Dec 2026 14:11:08 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com
Subject: [GIT PULL v2] MediaTek clock updates for v7.5
Date: Thu,  3 Dec 2026 14:11:02 +0100
Message-ID: <20261203131104.63483-1-angelogioacchino.delregno@collabora.com>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git mtk-clk-for-v7.5-v2

for you to fetch changes up to b342aeb8ca35dac427589006174d61667cfa8102:

  clk: mediatek: mt8173-mfgtop: do not use the clk API from power_on (2026-12-03 14:04:23 +0100)

----------------------------------------------------------------
MediaTek clock drivers updates [V2]

This adds support for new SoCs, performs some fixes and also
contains the continuation (from community people, to whom goes
a big kudos!) of a restructuring of all MediaTek clock drivers
that I started way too much time ago.

In particular:
- Reordering and grouping of dt-bindings for MT8186/88/92/95
  clock drivers
- Fixes for the PLL Frequency Hopper Control (FHCTL) masks in
  MT6795 Helio X10 and MT8173 SoCs
- Fixes for clock identifiers mismatch on MT6797, MT6779, MT8167,
  MT8173, MT8516 and MT8196
- Clock mux source fix for the MT7981 eMMC/SD clock
- Fixes for memory leak on clock module removal for various SoCs
- General sanitization

And also:
- Addition of support for PLL and CPU-Mux in MediaTek SoC common
  probe/remove clock drivers helpers
- Migration of MT2701/12, MT6735/79/95/97, MT7622/81/86/88,
  MT8135/67, MT8173/83/88 and MT8516 to the common "simple probe"
  mechanism, providing a big cleanup and code size reduction for
  all of those, as they don't have own probe functions anymore
  as they are now fully using just the probe helpers.
  Big kudos again to the community!
- Addition of MediaTek MT8189 system/main clocks

----------------------------------------------------------------
Akari Tsuyukusa (36):
      clk: mediatek: Fix MT6779 clock onecell IDs
      clk: mediatek: Fix MT6797 clock onecell IDs
      clk: mediatek: Reserve missing MT8167 clock ID
      clk: mediatek: Reserve missing MT8173 topckgen IDs
      clk: mediatek: Reserve missing MT8196 MDP clock IDs
      clk: mediatek: Reserve missing MT8516 top clock IDs
      clk: mediatek: mt2712: Fix memory leak on module removal
      clk: mediatek: mt6795: Fix memory leak on module removal
      clk: mediatek: mt7622: Fix memory leak on module removal
      clk: mediatek: mt8135: Fix memory leak on module removal
      clk: mediatek: mt8173: Fix memory leak on module removal
      clk: mediatek: mt8192: Fix memory leak on module removal
      clk: mediatek: mt6735: Add missing MODULE_DEVICE_TABLE()
      clk: mediatek: mt7988-apmixed: Add missing MODULE_DEVICE_TABLE()
      clk: mediatek: Fix index in composite clock unwind path
      clk: mediatek: Fix memory leak in mtk_clk_register_gate()
      clk: mediatek: return 0 instead of r in __mtk_clk_simple_probe()
      clk: mediatek: Add cpumux support to common probe/remove helpers
      clk: mediatek: Add PLL support to common probe/remove helpers
      clk: mediatek: Add child-device population to probe/remove helpers
      clk: mediatek: mt2701: Switch to common probe/remove helpers
      clk: mediatek: mt2712-apmixedsys: Switch to common probe/remove helpers
      clk: mediatek: mt6735-apmixedsys: Switch to common probe/remove helpers
      clk: mediatek: mt6779: Switch to common probe/remove helpers
      clk: mediatek: mt6795: Switch to common probe/remove helpers
      clk: mediatek: mt6797: Switch to common probe/remove helpers
      clk: mediatek: mt7622: Switch to common probe/remove helpers
      clk: mediatek: mt7981-apmixed: Switch to common probe/remove helpers
      clk: mediatek: mt7986-apmixed: Switch to common probe/remove helpers
      clk: mediatek: mt7988-apmixed: Switch to common probe/remove helpers
      clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers
      clk: mediatek: mt8167-apmixedsys: Switch to common probe/remove helpers
      clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers
      clk: mediatek: mt8183: Switch to common probe/remove helpers
      clk: mediatek: mt8188-apmixedsys: Switch to common probe/remove helpers
      clk: mediatek: mt8516-apmixedsys: Switch to common probe/remove helpers

Louis-Alexis Eyraud (27):
      dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8186
      dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8192
      dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8195
      dt-bindings: clock: mediatek: reorder MT8186 compatibles
      dt-bindings: clock: mediatek: regroup MT8188 dt-bindings into MT8186
      dt-bindings: clock: mediatek: regroup MT8192 dt-bindings into MT8186
      dt-bindings: clock: mediatek: regroup MT8195 dt-bindings into MT8186
      dt-bindings: clock: mediatek: Add MT8189 system/base clocks and resets
      clk: mediatek: Harmonize mtk_pll_fenc related symbol names
      clk: mediatek: pll: Add BAR reset register offsets
      clk: mediatek: pll: Factorise pll power on/off sequences
      clk: mediatek: pll: Add PLL stabilization delay definition
      clk: mediatek: pll: Add ops for PLLs using set/clr regs
      clk: mediatek: pllfh: Add configurable clock ops to mtk_pllfh_data
      clk: mediatek: pllfh: Add ops for PLLs using set/clr regs
      clk: mediatek: Move fhctl_parse_dt call into mtk_clk_register_pllfhs
      clk: mediatek: pllfh: clear state data in mtk_clk_cleanup_pllfhs
      clk: mediatek: Add MT8189 apmixedsys clock support
      clk: mediatek: Add MT8189 topckgen clock support
      clk: mediatek: Add MT8189 vlpckgen clock support
      clk: mediatek: Add MT8189 vlpcfg clock support
      clk: mediatek: Add MT8189 bus clock support
      clk: mediatek: Add MT8189 dbgao clock support
      clk: mediatek: Add MT8189 dvfsrc clock support
      clk: mediatek: Add MT8189 i2c clock support
      clk: mediatek: Add MT8189 scp clock support
      clk: mediatek: Add MT8189 ufs clock support

Ryan Brue (3):
      clk: mediatek: mt8173: fix the FHCTL DDS mask width
      clk: mediatek: mt6795: fix the FHCTL DDS mask width
      clk: mediatek: mt8173-mfgtop: do not use the clk API from power_on

Shiji Yang (1):
      clk: mediatek: mt7981: fix "emmc_400m_sel" clock mux sources

zoan37 (1):
      clk: mediatek: mt8189: Don't let the GPU reference mux retune MAINPLL

 Documentation/devicetree/bindings/clock/mediatek,mt8186-clock.yaml     |  129 +++++++++-
 Documentation/devicetree/bindings/clock/mediatek,mt8186-fhctl.yaml     |    1 +
 Documentation/devicetree/bindings/clock/mediatek,mt8186-sys-clock.yaml |   24 +-
 Documentation/devicetree/bindings/clock/mediatek,mt8188-clock.yaml     |   93 -------
 Documentation/devicetree/bindings/clock/mediatek,mt8188-sys-clock.yaml |   58 -----
 Documentation/devicetree/bindings/clock/mediatek,mt8192-clock.yaml     |  191 --------------
 Documentation/devicetree/bindings/clock/mediatek,mt8192-sys-clock.yaml |   68 -----
 Documentation/devicetree/bindings/clock/mediatek,mt8195-clock.yaml     |  238 ------------------
 Documentation/devicetree/bindings/clock/mediatek,mt8195-sys-clock.yaml |   76 ------
 drivers/clk/mediatek/Kconfig                                           |  101 +++++++-
 drivers/clk/mediatek/Makefile                                          |    8 +
 drivers/clk/mediatek/clk-gate.c                                        |    4 +-
 drivers/clk/mediatek/clk-mt2701-aud.c                                  |   35 +--
 drivers/clk/mediatek/clk-mt2701.c                                      |  233 ++++-------------
 drivers/clk/mediatek/clk-mt2712-apmixedsys.c                           |   48 +---
 drivers/clk/mediatek/clk-mt6735-apmixedsys.c                           |   51 +---
 drivers/clk/mediatek/clk-mt6735-imgsys.c                               |    1 +
 drivers/clk/mediatek/clk-mt6735-mfgcfg.c                               |    1 +
 drivers/clk/mediatek/clk-mt6779-aud.c                                  |    1 +
 drivers/clk/mediatek/clk-mt6779-cam.c                                  |    1 +
 drivers/clk/mediatek/clk-mt6779-img.c                                  |    1 +
 drivers/clk/mediatek/clk-mt6779-ipe.c                                  |    1 +
 drivers/clk/mediatek/clk-mt6779-mfg.c                                  |    1 +
 drivers/clk/mediatek/clk-mt6779-mm.c                                   |    2 +
 drivers/clk/mediatek/clk-mt6779-vdec.c                                 |    1 +
 drivers/clk/mediatek/clk-mt6779-venc.c                                 |    1 +
 drivers/clk/mediatek/clk-mt6779.c                                      |  125 ++--------
 drivers/clk/mediatek/clk-mt6795-apmixedsys.c                           |    7 +-
 drivers/clk/mediatek/clk-mt6795-infracfg.c                             |   70 +-----
 drivers/clk/mediatek/clk-mt6795-pericfg.c                              |   71 +-----
 drivers/clk/mediatek/clk-mt6797-img.c                                  |    1 +
 drivers/clk/mediatek/clk-mt6797-mm.c                                   |    1 +
 drivers/clk/mediatek/clk-mt6797-vdec.c                                 |    1 +
 drivers/clk/mediatek/clk-mt6797-venc.c                                 |    1 +
 drivers/clk/mediatek/clk-mt6797.c                                      |  140 ++---------
 drivers/clk/mediatek/clk-mt7622-apmixedsys.c                           |   60 +----
 drivers/clk/mediatek/clk-mt7622-aud.c                                  |   35 +--
 drivers/clk/mediatek/clk-mt7622-infracfg.c                             |   70 +-----
 drivers/clk/mediatek/clk-mt7981-apmixed.c                              |   37 +--
 drivers/clk/mediatek/clk-mt7981-topckgen.c                             |    2 +-
 drivers/clk/mediatek/clk-mt7986-apmixed.c                              |   37 +--
 drivers/clk/mediatek/clk-mt7988-apmixed.c                              |   40 +--
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c                           |   48 +---
 drivers/clk/mediatek/clk-mt8167-apmixedsys.c                           |   58 ++---
 drivers/clk/mediatek/clk-mt8167.c                                      |    1 +
 drivers/clk/mediatek/clk-mt8173-apmixedsys.c                           |    9 +-
 drivers/clk/mediatek/clk-mt8173-infracfg.c                             |   98 ++------
 drivers/clk/mediatek/clk-mt8173-mfgtop.c                               |   29 +--
 drivers/clk/mediatek/clk-mt8173-topckgen.c                             |    7 +
 drivers/clk/mediatek/clk-mt8183-apmixedsys.c                           |   51 +---
 drivers/clk/mediatek/clk-mt8183-audio.c                                |   26 +-
 drivers/clk/mediatek/clk-mt8186-apmixedsys.c                           |    4 +-
 drivers/clk/mediatek/clk-mt8188-apmixedsys.c                           |   60 +----
 drivers/clk/mediatek/clk-mt8189-apmixedsys.c                           |  202 +++++++++++++++
 drivers/clk/mediatek/clk-mt8189-bus.c                                  |  199 +++++++++++++++
 drivers/clk/mediatek/clk-mt8189-dbgao.c                                |   97 ++++++++
 drivers/clk/mediatek/clk-mt8189-dvfsrc.c                               |   57 +++++
 drivers/clk/mediatek/clk-mt8189-iic.c                                  |  121 +++++++++
 drivers/clk/mediatek/clk-mt8189-scp.c                                  |   76 ++++++
 drivers/clk/mediatek/clk-mt8189-topckgen.c                             | 1023 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mt8189-ufs.c                                  |  132 ++++++++++
 drivers/clk/mediatek/clk-mt8189-vlpcfg.c                               |  115 +++++++++
 drivers/clk/mediatek/clk-mt8189-vlpckgen.c                             |  279 +++++++++++++++++++++
 drivers/clk/mediatek/clk-mt8192-apmixedsys.c                           |    6 +-
 drivers/clk/mediatek/clk-mt8195-apmixedsys.c                           |    4 +-
 drivers/clk/mediatek/clk-mt8196-apmixedsys.c                           |    2 +-
 drivers/clk/mediatek/clk-mt8196-mdpsys.c                               |    2 +
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c                             |    2 +-
 drivers/clk/mediatek/clk-mt8516-apmixedsys.c                           |   42 +---
 drivers/clk/mediatek/clk-mt8516.c                                      |    2 +
 drivers/clk/mediatek/clk-mtk.c                                         |   57 ++++-
 drivers/clk/mediatek/clk-mtk.h                                         |    6 +
 drivers/clk/mediatek/clk-pll.c                                         |  131 ++++++++--
 drivers/clk/mediatek/clk-pll.h                                         |   13 +-
 drivers/clk/mediatek/clk-pllfh.c                                       |   33 ++-
 drivers/clk/mediatek/clk-pllfh.h                                       |    8 +-
 include/dt-bindings/clock/mediatek,mt8189-clk.h                        |  433 ++++++++++++++++++++++++++++++++
 include/dt-bindings/reset/mediatek,mt8189-resets.h                     |   17 ++
 78 files changed, 3521 insertions(+), 1996 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8188-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8188-sys-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8192-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8192-sys-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8195-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8195-sys-clock.yaml
 create mode 100644 drivers/clk/mediatek/clk-mt8189-apmixedsys.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-bus.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-dbgao.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-dvfsrc.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-iic.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-scp.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-topckgen.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-ufs.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-vlpcfg.c
 create mode 100644 drivers/clk/mediatek/clk-mt8189-vlpckgen.c
 create mode 100644 include/dt-bindings/clock/mediatek,mt8189-clk.h
 create mode 100644 include/dt-bindings/reset/mediatek,mt8189-resets.h


