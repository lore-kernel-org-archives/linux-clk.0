Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506342;
	b=VdwKdKsE3gXS1xFzeAJM4yiqQH51mkX8vPQn+c6F2bqZ/JbrQrTGhUv7egUH5iNw93x3
	 GNYD67XT8Vfo0aOpES4LpTLX3JD01YlZkihj7FzsgEA2WVNmpSq/jhK/X7XIkSWY6PTAe
	 KyCggnssgw3RFX8mQgsRNFnKKk5oGqMCgDMvYg3KgoXdpH/yDSorO1GmU//A3MjzAAlZk
	 FMlzKTbXD8Q5CRBm5FJVYgVjQuJGODMdwRt+PLCTakP91nJRdHEkTZl3nX7fou0SxkAj7
	 1oGU22tQUbs7b9Y7nCVDsthlCN8bL/PPNuBAuw+Qq1m0st1tZZT0BQwJ2mD2b0Pe20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506342;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=O+dLnPaUsGMwrKLZGTn2YyMFXGWx01esHBzMCX+mREs=;
	b=lvGnjHId2fBPb/wHGNi0oA34MjFc06oofGj3uzE0GWjy0Q7QYQazPKFCuy7nEj2MuaNd
	 8i+5RDCDFOfSXLGNGaSxerTDf0mJ+dT4j2OH9kdU9CA6Dxxh0Exy+0VnKFuvzFojMnTVI
	 3iaMzW7VThoID2Ht58puyu1eGXeyMIty3fPAdDaX+Pb8b/SrtOPQdtQDdeqdzO7jXErsP
	 P1GrnCzh18lS2VBFww5vtC0lZ1O8X7RrYChznjb6CLaK+Ew/OudRcMPF0l4+v5DHa9fBa
	 OljFDWFhTi37jeRLvzhetja5HddiC4jIq8LmuNcqrkG/MULlj5H2zmL8LGkvSh3vHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipZpmlzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B9F606A31D;
	Thu, 17 Dec 2026 11:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipZpmlzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53F61F00936;
	Thu, 17 Dec 2026 11:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506341;
	bh=O+dLnPaUsGMwrKLZGTn2YyMFXGWx01esHBzMCX+mREs=;
	h=Date:From:To:Cc:Subject;
	b=ipZpmlzhTGJEKWmxxQLS0tVIWkxzNVLukJ+i77RCQ4Mlu1u+MUUMDBZVKWeqbRfv7
	 gGfU2vSvKWFJYW3TdRIJE/iaZxwuspgcHE3XjdaVw18Z9y7ItCcl7D/S7kz6ic5ujP
	 XNhzhuqhFN7rTWPDIghL3e3oEOllA0rQOI9f31oNDiwHB5fqYFiw5N5vt1PWw+He4y
	 4/gmmnq9wpxlvoTJl/FZw5tJbNccGlt1ig1dUeusgFHzZ2UA+Nz/9ABHVj+urO6iSU
	 ZOfIl6E2qp4qjtBlr89Jluxq28Vr9EnLpIcYqs1AE+eRGiLks+/oakj/botlZRv0ZW
	 5XTnR7HMkOsrw==
Date: Thu, 17 Dec 2026 06:18:59 -0500
From: Brian Masney <masneyb@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] clk changes for the v7.5 merge window
Message-ID: <ayPFFdcwOgrNBjrV@x1g10>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="YxonuIa2fW9YvEjt"
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (2026-10-09)

--YxonuIa2fW9YvEjt
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Here's the clk pull for the v7.5 merge window. Most of these patches
have been in linux-next for a few weeks with no reported issues.
Details are in the signed tag. Please pull.

Also, just a heads-up that Jerome Brunet and I will alternate sending
the clk pull each cycle, so he'll be sending it next time.

Thanks,
Brian


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git tags/clk-fo=
r-linux-v7.5-rc1

for you to fetch changes up to b16947c0b2ff451ae8071dba0707be23cb2427c7:

  Merge branch 'clk-qcom' into clk-next (2026-12-14 13:27:56 -0500)

----------------------------------------------------------------
The diffstat is once again dominated by Qualcomm and MediaTek, but if
you look at the shortlog it's mostly fixes this time around. Almost
half of the commits carry a Fixes tag and a good chunk of those are
tagged for stable.

A lot of those fixes are from people pointing LLM-assisted tools at
the clk drivers, and the bugs they're finding are real. There's a
series that sets the count before filling arrays annotated with
__counted_by. With older versions of clang (20 and 21), kzalloc_flex()
doesn't set the counter for us, so UBSAN trapped during probe. These
fixes let us keep building the kernel with those compilers. Samsung PLL
rate tables were missing their zero sentinel, so we were reading past
the end of them. Several built-in drivers could be manually unbound and
leave a dangling clk provider behind, and some MediaTek drivers leaked
memory on module removal. None of this is exciting on its own. The
volume is what stands out, and I expect it to keep coming for a while.

In the core framework, of_dev_clk_get_from_provider() lets a consumer
pass its device, so clk_summary in debugfs shows who is using a clk
instead of "deviceless". That also let us finally drop the unused dev
pointer in struct clk. The divider code got fixed for rates above
4.29 GHz, where the divisor was silently truncated to 32 bits, and
there are new KUnit tests so it stays fixed. We also fixed an error
path in clk registration that could double free the parent map when an
allocation failed.

On the driver side it's the usual mix: new SoC support, plus drivers
moving to devm helpers, common probe/remove code, or the generic
spread spectrum support that landed last cycle (TI DPLL is the first
outside user). The MediaTek PLL code got a fair bit of restructuring
to support MT8189, and the Nuvoton MA35D1 driver had its mux parenting
reworked. Both are limited to those SoCs.

Core:
 - of_dev_clk_get_from_provider() so clk_summary shows the consumer
 - Remove unused struct clk::dev
 - devm_clk_hw_register_{divider_table,fixed_rate}_parent_hw()
 - Divider fixes for rates above 4.29 GHz (with KUnit tests)
 - Fix parent map double free on clk registration failure
 - Skip devres cleanup action for absent optional clks

New Drivers:
- Airoha AN7583 and AN7589
- Allwinner A733 main CCU and PRCM (R-CCU)
- Ambarella CV75 RCT
- Amlogic S4 audio
- Amlogic S7 (S905Y5, S805X3) PLL and peripherals
- MediaTek MT8189 system/main
- Qualcomm Glymur AV1 encoder
- Qualcomm Glymur LPASS and LPASS Audio resets
- Qualcomm Halliday GCC and RPMh
- Qualcomm IPQ5210 networking subsystem
- Qualcomm Molokai (SM8845) GPU
- Qualcomm Nord DisplayPort receiver
- Qualcomm SM7250 Global Clock Controller and graphics
- Qualcomm SM8350 camera
- Qualcomm Seca North-East and North-West GCCs, TCSR, and RPMh
- Rockchip RK3572
- StarFive JHB100 System-0 and System-1 CRGs
- T-HEAD TH1520 MISC subsystem

Removed Drivers:
 - HiSilicon hi3559a and hi3516cv300 (no upstream platform support)
----------------------------------------------------------------
Abel Vesa (5):
      clk: qcom: gcc-sm6375: Use common clock controller probe data
      clk: qcom: gcc-eliza: Use retention for PCIe power domains
      clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be=
 read

Adrian Ng Ho Yin (3):
      clk: socfpga: agilex: register the SP timer clocks early
      clk: socfpga: agilex5: register the SP timer clocks early
      clk: socfpga: stratix10: register the SP timer clocks early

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
      clk: mediatek: mt2712-apmixedsys: Switch to common probe/remove helpe=
rs
      clk: mediatek: mt6735-apmixedsys: Switch to common probe/remove helpe=
rs
      clk: mediatek: mt6779: Switch to common probe/remove helpers
      clk: mediatek: mt6795: Switch to common probe/remove helpers
      clk: mediatek: mt6797: Switch to common probe/remove helpers
      clk: mediatek: mt7622: Switch to common probe/remove helpers
      clk: mediatek: mt7981-apmixed: Switch to common probe/remove helpers
      clk: mediatek: mt7986-apmixed: Switch to common probe/remove helpers
      clk: mediatek: mt7988-apmixed: Switch to common probe/remove helpers
      clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpe=
rs
      clk: mediatek: mt8167-apmixedsys: Switch to common probe/remove helpe=
rs
      clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers
      clk: mediatek: mt8183: Switch to common probe/remove helpers
      clk: mediatek: mt8188-apmixedsys: Switch to common probe/remove helpe=
rs
      clk: mediatek: mt8516-apmixedsys: Switch to common probe/remove helpe=
rs

Akash Kumar (2):
      clk: qcom: gcc-sa8775p: Use retention for USB power domains
      clk: qcom: gcc-shikra: Use retention for USB power domains

Andrei-Alexandru Bleortu (2):
      clk: qcom: gcc-ipq5018: drop CLK_SET_RATE_PARENT from ubi0_axi_clk_src
      clk: qcom: gcc-ipq5018: drop CLK_SET_RATE_PARENT from UBI0 NoC branch=
es

Andrew Davis (1):
      clk: keystone: sci-clk: Remove firmware based clock ID detection

Andrew Goodbody (1):
      clk: ti: fapll: Fix clock speed calculation

Antonio Borneo (1):
      clk: stm32mp1: don't disable the ck_trace clock when unused

Arun Iyengar (4):
      clk: sunxi-ng: h616: Fix the EMAC 25 MHz clock parent and divider
      clk: sunxi-ng: h616: Let the S/PDIF clock set the audio PLL rate
      clk: sunxi-ng: h616: Gate the PLLs with their output enable bit
      clk: sunxi-ng: h616: Register GPU PLL notifier before mux notifier

Baek Kyu, Kim (1):
      clk: devres: Skip cleanup action for absent optional clocks

Bartosz Golaszewski (6):
      dt-bindings: clock: qcom: document the Seca Global Clock Controller
      clk: qcom: add the Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca TCSR Clock Controller
      clk: qcom: add the TCSR Clock Controller for Seca
      dt-bindings: clock: qcom,rpmhcc: document the RPMh clock controller o=
n Seca
      clk: qcom: rpmh: add RPMh clocks for Seca

Ben Cressey (11):
      clk: anlogic: Assign .num before accessing .hws
      clk: lmk04832: Assign .num before accessing .hws
      clk: mmp: audio: Assign .num before accessing .hws
      clk: sifive: prci: Assign .num before accessing .hws
      clk: visconti: Assign .num before accessing .hws
      clk: clocking-wizard: Assign .num before accessing .hws
      clk: clps711x: Assign .num before accessing .hws
      clk: starfive: jh7100: Assign .num_reg before accessing .reg
      clk: bm1880: Size .hws by the highest clock id
      clk: bm1880: Assign .num before accessing .hws
      clk: zynqmp: Assign .num before accessing .hws

Biju Das (1):
      clk: renesas: rzg2l: Use str_enable_disable() helper

Bin Kong (1):
      clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register offsets

Bjorn Andersson (2):
      Merge branch '20261027-nords_dprx-v3-3-5d98b2c6c263@oss.qualcomm.com'=
 into clk-for-7.5
      Merge branch '20261104-glymur-av1ecc-v2-2-7c25a73fe811@oss.qualcomm.c=
om' into clk-for-7.5

Brian Masney (19):
      clk: samsung: exynos3250: convert to subsys_platform_driver_probe()
      Merge remote-tracking branch 'soc/newsoc/ambarella' into clk-ambarella
      Merge tag 'spacemit-clk-for-7.5-1' into clk-spacemit
      Merge tag 'mtk-clk-for-v7.5-v2' into clk-mediatek
      Merge tag 'renesas-clk-for-v7.5-tag1' into clk-renesas
      Merge tag 'renesas-clk-for-v7.5-tag2' into clk-renesas
      Merge remote-tracking branch 'tegra/for-7.5/clk' into clk-tegra
      Merge tag 'samsung-clk-7.5' into clk-samsung
      Merge tag 'thead-clk-for-v7.5' into clk-thead
      Merge tag 'v7.5-rockchip-clk1' into clk-rockchip
      Merge tag 'sunxi-clk-for-7.5' into clk-sunxi
      Merge tag 'clk-imx-7.5' into clk-imx
      Merge tag 'qcom-clk-for-7.5' into clk-qcom
      Merge branches 'clk-ambarella', 'clk-amlogic', 'clk-broadcom', 'clk-e=
swin' and 'clk-imx' into clk-next
      Merge branches 'clk-mediatek', 'clk-nuvoton', 'clk-renesas', 'clk-roc=
kchip' and 'clk-samsung' into clk-next
      Merge branches 'clk-scmi', 'clk-sophgo', 'clk-spacemit', 'clk-starfiv=
e' and 'clk-stm32' into clk-next
      Merge branches 'clk-sunxi', 'clk-tegra', 'clk-tenstorrent', 'clk-texa=
s' and 'clk-thead' into clk-next
      Merge branch 'clk-pile' into clk-next
      Merge branch 'clk-qcom' into clk-next

Carlo Caione (17):
      MAINTAINERS: cover all the headers in ARM/Amlogic Meson SoC CLOCK FRA=
MEWORK
      clk: meson: gxbb: fix ENCP clock selection
      clk: meson: g12a: fix ENCP clock selection
      clk: meson: s4: fix ENCP clock selection
      clk: meson: gxbb: add the missing HDMI divider /4 alias
      clk: meson: g12a: add the missing HDMI divider /4 alias
      clk: meson: regmap: use the current divisor for read-only clocks
      clk: meson: pll: Support PLLs without a pre-divider
      clk: meson: pll: Support active-low resets
      dt-bindings: clock: Add Amlogic S7 PLL clock controller
      clk: amlogic: Add S7 PLL clock controller driver
      dt-bindings: clock: Add Amlogic S7 peripherals clock controller
      clk: amlogic: Add S7 peripherals clock controller driver
      clk: divider: Fix the divisor for rates above 4.29 GHz
      clk: divider: Fix round-closest for rates above the parent rate
      clk: divider: Don't truncate divisors to int
      clk: divider: test: Add tests for rates above 4.29 GHz

Changhuang Liang (8):
      clk: starfive: jh7110-sys: Fix memory leak in reset controller regist=
er
      clk: starfive: jh71x0: Move reset controller registration to jh71x0 c=
ommon code
      clk: starfive: jh71x0: Add generic CRG probe helper
      clk: starfive: Add JHB100 System-0 clock generator driver
      reset: starfive: jh71x0: Support discontiguous reset IDs
      reset: starfive: Add StarFive JHB100 System-0 reset driver
      clk: starfive: Add JHB100 System-1 clock generator driver
      reset: starfive: jhb100: Add System-1 reset controller support

Chen-Yu Tsai (1):
      Merge branch 'sunxi/shared-dt-ids-for-7.5' into sunxi/clk-for-7.5

Christian Marangi (8):
      dt-bindings: clock: airoha: Document support for AN7583 clock
      clk: en7523: use devm variant for clk_hw_register and fixed clock
      clk: en7523: don't call PCI clk OPs for early unprepare
      clk: en7523: protect concurrent access to reset and PCI register
      clk: en7523: convert to full clk_hw implementation for en7581
      clk: en7523: add support for .set_rate for en7581
      clk: en7523: generalize register clocks function
      clk: en7523: add support for Airoha AN7583 clock

Christian Stefan K=C3=B6v=C3=A9r-Draxl (1):
      clk: meson: s4: keep the PWM clocks off vid_pll

Cody Kang (1):
      clk: spacemit: k3: parent eDP/DP pixel clock to the PHY PLL

Daniel Golle (1):
      clk: mxl: Look up the CGU regmap by device node

Dario Binacchi (5):
      dt-bindings: clock: ti: dpll: deprecate the ti,ssc-* properties
      clk: ti: dpll: use the generic spread spectrum configuration
      clk: ti: dpll: apply the spread spectrum configuration right away
      clk: scmi: fix SSC spread conversion
      clk: scmi: reject SSC configuration out of the OEM field range

Demeter Barna (2):
      dt-bindings: clock: qcom,sc8280xp-lpasscc: Add SM8350 LPASS audio CSR
      clk: qcom: lpassaudiocc-sc7280: Add SM8350 audio CSR resets

Diogo Ivo (1):
      clk: renesas: r9a08g046: Add I3C clocks and resets

Dmitry Baryshkov (9):
      clk: qcom: gcc-msm8998: leave the GPU BIMC source and SNOC DVM clocks=
 on
      clk: qcom: gcc-msm8998: leave the MMSS QM clocks on
      clk: qcom: gpucc-msm8998: set the droop detector bit in the right reg=
ister
      clk: qcom: clk-rcg2: forward the gfx3d rate request to the parent
      clk: qcom: cpu-8996: move off the ACD leg while the PLL speeds up
      clk: qcom: mmcc-msm8996: keep mmss_mmagic_maxi_clk always enabled
      clk: qcom: cbf-msm8996: program the MSM8996 Pro post-divider
      dt-bindings: clock: qcom,msm8996-apcc: add the MSM8996 Pro compatible
      clk: qcom: cpu-8996: program the MSM8996 Pro droop code register

Dustin Lundquist (1):
      clk: rockchip: pass the mux mask, not its width, for table muxes

Elaine Zhang (4):
      dt-bindings: clock: rockchip: Add RK3572 CRU
      clk: rockchip: Add 24-bit fractional divider support
      clk: rockchip: Add composite clock macro with mux table
      clk: rockchip: Add RK3572 clock and reset support

Fabricio Akio (5):
      clk: qcom: gcc-sdm660: Keep the USB GDSC in retention
      clk: qcom: mmcc-sdm660: set num_parents on mdss_axi_clk
      clk: qcom: mmcc-sdm660: enable the parents of the pixel clock sources
      clk: qcom: mmcc-sdm660: Do not keep the video core clock always on
      clk: qcom: gcc-sdm660: Use floor ops for the QUP SPI clocks

Florian Fainelli (1):
      clk: ingenic: Poll JZ4780 CPU1 power status atomically

Florin Pavelescu (1):
      clk: imx: pll14xx: Fix potential integer overflow

Gabriel Fernandez (14):
      clk: stm32mp13: define the number of clocks in the driver
      dt-bindings: clock: stm32mp13: add SPI1 to SPI5 bus clocks
      clk: stm32mp13: add the SPI1 to SPI5 bus clocks
      clk: stm32mp1: add i2s_ckin as a clock source of PLL4
      clk: stm32mp1: don't disable a PLL while its P/Q/R outputs are enabled
      clk: stm32mp25: define the number of clocks in the driver
      dt-bindings: stm32: add kernel clocks for ETR and STM
      clk: stm32mp25: update register with reference manual
      clk: stm32mp25: add clock for D3 peripherals allocation for Cortex-CM0
      dt-bindings: stm32: add usb2phy1stp clock on stm32mp25
      clk: stm32mp25: add ck_ker_usb2phy1_stp clock
      dt-bindings: stm32: use reference manual names for ETR and STM bus cl=
ocks
      clk: stm32: add support for a parent table in the muxes
      clk: stm32mp13: remove LSE from the RNG1 clock sources

Geert Uytterhoeven (9):
      Merge tag 'v7.4-rc2' into renesas-clk-for-v7.5
      clk: renesas: r8a78000: Merge debug prints in r8a78000_clk_get()
      clk: renesas: r8a78000: Replace sentinel by explicit ID map size
      clk: renesas: r8a78000: Shrink IDs to 16 bits
      clk: renesas: r8a78000: Add clk_hw to clk_map
      clk: renesas: r8a78000: Add SCMI remapping support
      clk: Remove unused clk.dev
      clk: Add of_dev_clk_get_from_provider()
      clk: renesas: Convert to of_dev_clk_get_from_provider()

George Moussalem (1):
      clk: qcom: gcc-ipq5018: assert SYS, RX and TX with the UNIPHY soft re=
set

Guangshuo Li (6):
      clk: visconti: Fix potential use-after-free of provider data
      clk: Add devm_clk_hw_register_divider_table_parent_hw()
      clk: aspeed: Manage AST2700 gate and divider clocks
      clk: milbeaut: Disable manual unbind of the M10V clock driver
      clk: bcm2835: aux: Disable manual unbind
      clk: bcm2835: Disable manual unbind of the CPRMAN driver

Gwenael Treuveur (1):
      dt-bindings: stm32: add clocks for Cortex-CM0 on stm32mp25

H. Nikolaus Schaller (1):
      clk: ingenic: jz4780: fix the CGU gate bit for JZ4780_CLK_SMB2

Han Gao (3):
      clk: eswin: Fix the EIC7700 PLL post-divider
      clk: eswin: Use REFDIV and the post-dividers in the EIC7700 PLL rate
      clk: eswin: Keep the TCU AXI clock enabled

Heiko Stuebner (1):
      Merge branch 'v7.5-shared/clkids' into v7.5-clk/next

Herman verschooten (1):
      clk: sunxi-ng: sun6i-a31: Fix LCD CH0 and IEP clock mux widths

Icenowy Zheng (2):
      dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
      clk: thead: th1520-ap: add support for MISC subsys clocks

Ilya Titov (1):
      clk: sunxi-ng: h616: register CPU PLL notifier before mux notifier

Imran Shaik (1):
      clk: qcom: gcc-qcs615: Add additional frequencies for GP clocks

Ishu Brar (2):
      dt-bindings: clock: qcom: Add SM7250 graphics clock controller
      clk: qcom: Add SM7250 graphics clock controller driver

Jagadeesh Kona (4):
      dt-bindings: clock: qcom: Add AV1E clock controller on Glymur SoC
      clk: qcom: negcc-nord: Add frequencies for ne_gcc_sdcc4_apps_clk_src
      clk: qcom: gcc-glymur: Mark GCC AV1E AHB and XO clocks as critical
      clk: qcom: av1ecc-glymur: Add AV1E clock controller driver

Jernej Skrabec (4):
      clk: sunxi-ng: h6: Let the SPDIF clock set the audio PLL rate
      clk: sunxi-ng: h6: Keep both parents running while switching VP9 clock
      clk: sunxi-ng: de2: Fix Display Engine 3.3 definitions
      clk: sunxi-ng: de2: Export register regmap for DE33

Jerome Brunet (8):
      clk: rockchip: clean-up simple provider misuse of the consumer API
      Merge patch series "Fix the ENCP clock select field on GXBB, G12A and=
 S4"
      Merge patch series "clk: meson: g12a: fix a few clock definition erro=
rs"
      Merge patch series "Fix rate rounding for Meson read-only dividers"
      Merge patch series "Add Amlogic S7 clock controllers"
      Merge patch series "clk: nuvoton: ma35d1: Fix mux parenting and perip=
heral clock rates"
      Merge patch series "Add Amlogic S4 audio clock controller support."
      Merge patch series "Add System-1 CRG for JHB100 SoC"

Jia Wang (1):
      clk: ultrarisc: Register DP1000 clock provider earlier

Jiebing Chen (2):
      dt-bindings: clock: meson: Add audio power domain for S4 soc
      clk: meson: axg_audio: add S4 support

John Crispin (7):
      clk: en7523: do not sleep in the EN7581 PCIe clock disable
      dt-bindings: arm: airoha: add AN7589 chip SCU
      dt-bindings: clock: airoha: add AN7589
      clk: en7523: factor out the AN7583 clock registration
      clk: en7523: add support for Airoha AN7589
      dt-bindings: clock: airoha: allow MDIO controllers under the SCU
      clk: en7523: populate SCU child devices

Johnny Liu (3):
      dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP
      firmware: tegra: bpmp: Add per-SoC EMC clock ID
      clk: tegra: bpmp: Do not cache the EMC clock rate

Joonhoe Kim (1):
      clk: qcom: gcc-kaanapali: Enable FORCE_MEM_CORE_ON for UFS AXI PHY cl=
ock

Junhui Liu (8):
      dt-bindings: clk: sun60i-a733-ccu: Add Allwinner A733 support
      clk: sunxi-ng: sdm: Add dual patterns support
      clk: sunxi-ng: a733: Add PRCM CCU
      clk: sunxi-ng: a733: Add PLL clocks support
      clk: sunxi-ng: a733: Add bus clocks support
      clk: sunxi-ng: a733: Add mod clocks support
      clk: sunxi-ng: a733: Add bus clock gates
      clk: sunxi-ng: a733: Add reset lines

Karl Mehltretter (1):
      clk: tegra: Fix Tegra210 IQC2 clock lookup

Kathiravan Thirumoorthy (2):
      clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset entries
      clk: qcom: apss-ipq5424: fix 'ipa' typos

Keguang Zhang (1):
      clk: loongson1: Fix PLL bitfield definitions

Konrad Dybcio (7):
      dt-bindings: clock: qcom,gcc-sc8280xp: Add USB4 MISC resets
      clk: qcom: gcc-sc8280xp: Describe USB4 MISC resets
      clk: qcom: gcc-sc8280xp: Keep USB4 uC memory powered
      dt-bindings: clock: qcom,glymur-gcc: Add missing USB4 resets
      clk: qcom: gcc-glymur: Add missing USB4 resets
      clk: qcom: gcc-glymur: Set FORCE_MEM_ON for USB4 uC clocks
      clk: qcom: gcc-glymur: Convert USB4 clocks to use phymux ops

Krishna Kurapati (1):
      clk: en7523: drop PHY_MODE_USB_DEVICE_SS from serdes mux guards

Krzysztof Kozlowski (7):
      dt-bindings: clock: qcom,sm6375-gcc: Merge SM7150 into SM6375 (remain=
der)
      clk: qcom: apss-ipq5424: Drop unused qcom,ids.h include
      clk: qcom: Enable MSM8917 GCC by default
      clk: qcom: Consistently enable MSM8939, MDM9615, SAR2130P and SDX65
      clk: qcom: Drop redundant ARM and ARM64 dependency on IPQ_GCC_5018
      clk: qcom: Consistently handle MSM8996 and SAR2130P
      clk: qcom: hawi: Constify known static data

Lad Prabhakar (2):
      clk: renesas: r9a09g057: Add ADC clocks and reset
      clk: renesas: r9a09g056: Add ADC clocks and reset

Lee Jones (29):
      clk: lmk04832: Validate child reg index in lmk04832_probe()
      clk: tegra: bpmp: Bound num_parents by MRQ_CLK_MAX_PARENTS
      clk: composite: Initialise sub-hw pointers in determine_rate()
      clk: gpio: Reject gate clocks with multiple parents
      clk: cdce925: Use devm_of_clk_add_hw_provider() to avoid UAF on unbind
      clk: mmp: audio: Use devm_of_clk_add_hw_provider() to prevent UAF
      clk: samsung: exynos5420: Terminate PLL rate tables with sentinels
      clk: tenstorrent: Use prepare/unprepare ops for Atlantis PLL
      clk: samsung: exynos5-subcmu: Detach power domain on add failure
      clk: samsung: exynos-arm64: Do not store ERR_PTR in data->clk
      clk: samsung: artpec8: Terminate PLL rate table with sentinel
      clk: samsung: artpec9: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5250: Terminate PLL rate table with sentinel
      clk: samsung: exynos5260: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5410: Terminate PLL rate table with sentinel
      clk: samsung: exynos7885: Terminate PLL rate table with sentinel
      clk: samsung: exynos850: Terminate PLL rate table with sentinel
      clk: samsung: exynos8895: Terminate PLL rate tables with sentinels
      clk: samsung: exynosautov920: Terminate PLL rate table with sentinel
      clk: samsung: fsd: Terminate PLL rate tables with sentinels
      clk: ti: fapll: Fix output clock array allocation and bounds check
      clk: tegra: bpmp: Drop manual clock unregister on provider failure
      clk: starfive: jh7110-sys: Use devres for PLL0 clock and notifier
      clk: starfive: jh7110: Duplicate top clock bulk arrays per device
      clk: rockchip: cpu: Allocate rate_table before registering notifier
      clk: tegra: bpmp: Skip ERR_PTR entries in tegra_bpmp_clk_of_xlate()
      clk: rp1: Propagate determine_rate() return value for PLL dividers
      clk: rp1: Reference secondary PLL divider clk_hw in parent tables
      clk: versatile: icst: Check kasprintf() and put parent node on error

Linkai Gong (1):
      clk: zynq: return -ETIMEDOUT if the PLL never locks

Linus Walleij (2):
      dt-bindings: clock: stericsson,u8500-clks: Allow power domains
      clk: ux500: Power the AB8500 ULP PLL from VintCore12

Long Zhao (6):
      dt-bindings: arm: add Ambarella CV75 platforms
      dt-bindings: clock: add Ambarella CV75 RCT
      arm64: add ARCH_AMBARELLA
      clk: ambarella: add CV75 RCT clock controller
      arm64: dts: ambarella: add CV75 SoC and EVK
      MAINTAINERS: add ARM/AMBARELLA SoC support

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

Luo Jie (2):
      dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC
      clk: qcom: Add NSS clock controller driver for IPQ5210 SoC

Maarten Zanders (2):
      clk: vc5: Enable PFD frequency doubler for 5P49V6965
      clk: vc5: Enable PFD frequency doubler for 5P49V6975

Marek Szyprowski (1):
      clk: qcom: gcc-sc7280: Use retention for PCIe0 power domain

Mingjie Shen (1):
      clk: ti: composite: Use %pOFn for the component node name

Miquel Raynal (10):
      dt-bindings: clock: ma35d1: Mark HXT and LXT legacy
      clk: nuvoton: ma35d1: Use clk_hw pointers as mux parents
      clk: nuvoton: ma35d1: Avoid possible error pointer dereferencing
      clk: nuvoton: ma35d1: Retrieve HXT/LXT from DT when possible
      clk: nuvoton: ma35d1: Reparent the gates correctly
      clk: nuvoton: ma35d1: Use device managed helpers for fixed rate clocks
      clk: Create devm_clk_hw_register_fixed_rate_parent_hw()
      clk: nuvoton: ma35d1: Reparent SYSPLL correctly
      clk: nuvoton: ma35d1: Fix CCAP muxes bus width
      MAINTAINERS: Add myself as Nuvoton MA35D1 clock controller maintainer

Nickolai Zeldovich (1):
      clk: Free the parent map only in __clk_release()

Nicolai Buchwitz (2):
      dt-bindings: clock: bcm2835: add the BCM2711 GISB clock
      clk: bcm2835: register the BCM2711 GISB clock

Nicolas Frattaroli (6):
      clk: rockchip: Remove dead code from softrst driver
      clk: rockchip: softrst: Remove unused num_regs member
      dt-bindings: clock: rk3588: add PCLK_DDR_MON_CH clocks
      dt-bindings: clock: rk3576: add more DFI clocks
      clk: rockchip: rk3588: add PCLK_DDR_MON_CH gate branches
      clk: rockchip: rk3576: add missing DFI clock branch

Olivier Moysan (1):
      clk: stm32mp25: allow MDF kernel clock rate changes to propagate to p=
arent

Patrick Fischer (1):
      clk: tegra: dfll: Get the voltage step of range-based regulators

Peng Fan (1):
      clk: tps68470: Convert to subsys_platform_driver()

Pengpeng Hou (5):
      clk: rp1: select REGMAP_MMIO
      clk: sunxi-ng: r40: select REGMAP_MMIO
      clk: sunxi-ng: a523: export the MCU CCU OF module alias
      clk: sunxi-ng: a523: export the main CCU OF module alias
      clk: imx: imx8ulp: select REGMAP_MMIO

Petr Vorel (1):
      dt-bindings: clock: qcom: Mention also SM7225

Phuong Nguyen (1):
      clk: sophgo: cv1800: set mux parent in bypass_mux_set_parent()

Praneeth Balasubramanian (2):
      clk: tegra: tegra124: Stop clock init when the preamble fails
      clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing

Qiang Yu (1):
      clk: qcom: gcc: Set FORCE_MEM_CORE_ON/FORCE_PERIPH_CORE_ON for PCIe p=
ipe clocks

Radhey Shyam Pandey (2):
      dt-bindings: reset: convert zynq-reset.txt to yaml
      dt-bindings: clock: convert zynq-7000.txt to yaml

Rob Herring (Arm) (3):
      clk: hisilicon: Remove hi3516cv300 driver
      clk: hisilicon: Remove hi3559a driver
      dt-bindings: clock: Convert hisilicon,hi3519-crg to DT schema

Robert Marko (3):
      dt-bindings: clocks: qcom,gcc-ipq8074: Allow CMN PLL bias clocks
      clk: qcom: ipq-cmn-pll: Correct IPQ8074 NSS NoC rate
      clk: qcom: gcc-ipq8074: Align CMN PLL inputs with binding

Romain TISSERAND (1):
      clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations

Roman Linev (1):
      clk: qcom: dispcc-sm8250: Don't park mdp_clk_src at registration

Ronald Claveau (3):
      clk: meson: g12a: fix swapped VID_PLL and VID_PLL_DIV clock ids
      clk: meson: g12a: fix swapped VID_PLL and VID_PLL_DIV clock ids for g=
12b
      clk: meson: g12a: fix swapped VID_PLL and VID_PLL_DIV clock ids for s=
m1

Rouven Czerwinski (2):
      clk: ti: fapll: remove ti_dt_clk_name helper
      clk: ti: fapll: print clock name that fails to register

Ryan Brue (3):
      clk: mediatek: mt8173: fix the FHCTL DDS mask width
      clk: mediatek: mt6795: fix the FHCTL DDS mask width
      clk: mediatek: mt8173-mfgtop: do not use the clk API from power_on

Sarath Ganapathiraju (2):
      dt-bindings: clock: qcom: Add LPASS VA CSR HeartBeat pulse clock
      clk: qcom: Add LPASS VA CSR heartbeat pulse clock

Sebastian Reichel (1):
      clk: rockchip: rk3576: create proper platform device

Shawn Guo (1):
      dt-bindings: clock: qcom,sm8450-videocc: Fix clock inputs for Glymur

Shawn Lin (2):
      clk: rockchip: rk3562: fix wrong gate register for clk_gpll_mux_to_ddr
      clk: rockchip: rv1103b: fix wrong PMU CLKSEL register on

Shiji Yang (1):
      clk: mediatek: mt7981: fix "emmc_400m_sel" clock mux sources

Srinivas Kandagatla (4):
      dt-bindings: clock: qcom: Add LPASS AUDIOCC reset controller for Glym=
ur
      dt-bindings: clock: qcom: Add LPASSCC reset controller for Glymur
      clk: qcom: Add lpass audio clock controller driver for Glymur
      clk: qcom: Add lpass clock controller driver for Glymur

Stanislav Aleksandrov (5):
      dt-bindings: clock: qcom: document the Halliday RPMh Clock Controller
      clk: qcom: rpmh: Add support for RPMh clocks on Halliday
      dt-bindings: clock: qcom: document the Halliday Global Clock Controll=
er
      clk: qcom: common: Register clk_ref clocks from qcom_cc_desc
      clk: qcom: Add support for Global clock controller on Halliday

Sushmit Singh Rathore (3):
      clk: qcom: gcc-sm8450: Parent the eUSB3 clkref to bi_tcxo
      clk: qcom: camcc-sm8450: Retain flops across camera GDSC collapse
      clk: qcom: camcc-sm8450: Park the camera RCGs when they are disabled

Svyatoslav Ryhel (3):
      dt-bindings: clock: tegra114: Add IDs for CSI pad clocks
      clk: tegra114: Add CSI pad clock gates
      clk: tegra30: Remove CLK_SET_RATE_PARENT from CSI pad clock gates

Taniya Das (9):
      dt-bindings: clock: qcom: document the Nord DPRX Clock Controller
      clk: qcom: camcc-nord: Correct camera clock source tables
      clk: qcom: clk-alpha-pll: fix Zonda L value rounding
      clk: qcom: clk-alpha-pll: support a 28-bit ALPHA_VAL width
      clk: qcom: dprxcc: Add Nord DPRX clock controller support
      dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
      clk: qcom: segcc-nord: Add I2C and TSC clock support
      dt-bindings: clock: qcom: add Shikra PWM XO512 source clock
      clk: qcom: gcc-shikra: add PWM XO512 source clock

Thierry Reding (2):
      Merge branch 'for-7.5/dt-bindings' into for-7.5/firmware
      Merge branch 'for-7.5/firmware' into for-7.5/clk

Tim Surber (1):
      clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent r=
ate

Tobias Heider (1):
      clk: qcom: glymur-dispcc: Stop mdss_mdp and mdss_ahb clk_src from get=
ting parked

Tommaso Merciai (2):
      clk: renesas: rzv2h: Forward PLLDSI mux rate requests to the parent
      clk: renesas: rzv2h: Report the DSI duty cycle from the LVDS divider

Venkat Yadlapati (2):
      dt-bindings: clock: qcom: sm8450-gpucc: Add Molokai GPU clock control=
ler
      clk: qcom: gpucc-kaanapali: Add support for Molokai

Vladimir Zapolskiy (6):
      clk: qcom: camcc-sm8450: Use clk_rcg2_shared_ops for RCGs
      clk: qcom: gcc-qcs615: Fix GPLL0 AUX2 parent of CPUSS AHB RCG
      clk: qcom: camcc-sc8280xp: Remove unused PLL2 AUX parent of MCLK RCGs
      dt-bindings: clock: qcom: Add SM8350 camera clock controller
      clk: qcom: clk-alpha-pll: Add Lucid 5LPE PLL type
      clk: qcom: Add SM8350 camera clock controller driver

Vladyslav Tymoshchuk (1):
      clk: qcom: gcc-sm8750: Use retention for USB power domains

Wang Haoran (2):
      clk: max9485: Disable vdd on probe failure
      clk: versatile-icst: release regmap on registration failure

Weidong Wang (1):
      clk: vt8500: Return the error from vtwm_pll_determine_rate()

Wenmeng Liu (1):
      clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for PLL sourced RC=
Gs

Yal=C3=A7=C4=B1n Can (1):
      clk: rockchip: rk3188: uart0/1 pclk on rk3066 comes from hclk_ahb2apb

Yibo Tan (1):
      clk: rockchip: Unregister notifier on multi-PLL registration failure

Yixun Lan (2):
      clk: spacemit: rename to generic ccu aux register function
      clk: spacemit: register pm domain auxiliary driver

Zhongyuan Zhang (1):
      clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during gdsc_disable()

Zhu Jun (1):
      clk: stm32f4: Return ENOMEM when allocating clock components fails

zoan37 (1):
      clk: mediatek: mt8189: Don't let the GPU reference mux retune MAINPLL

 .../bindings/arm/airoha,en7581-chip-scu.yaml       |    1 +
 .../devicetree/bindings/arm/ambarella.yaml         |   24 +
 .../bindings/clock/airoha,en7523-scu.yaml          |   61 +
 .../bindings/clock/allwinner,sun60i-a733-ccu.yaml  |  107 +
 .../bindings/clock/ambarella,cv75-rct.yaml         |   64 +
 .../bindings/clock/amlogic,axg-audio-clkc.yaml     |   17 +
 .../clock/amlogic,s7-peripherals-clkc.yaml         |  125 +
 .../bindings/clock/amlogic,s7-pll-clkc.yaml        |   71 +
 .../devicetree/bindings/clock/hisi-crg.txt         |   50 -
 .../bindings/clock/hisilicon,hi3519-crg.yaml       |   62 +
 .../clock/hisilicon,hi3559av100-clock.yaml         |   59 -
 .../bindings/clock/mediatek,mt8186-clock.yaml      |  129 +-
 .../bindings/clock/mediatek,mt8186-fhctl.yaml      |    1 +
 .../bindings/clock/mediatek,mt8186-sys-clock.yaml  |   24 +-
 .../bindings/clock/mediatek,mt8188-clock.yaml      |   93 -
 .../bindings/clock/mediatek,mt8188-sys-clock.yaml  |   58 -
 .../bindings/clock/mediatek,mt8192-clock.yaml      |  191 --
 .../bindings/clock/mediatek,mt8192-sys-clock.yaml  |   68 -
 .../bindings/clock/mediatek,mt8195-clock.yaml      |  238 --
 .../bindings/clock/mediatek,mt8195-sys-clock.yaml  |   76 -
 .../bindings/clock/qcom,gcc-ipq8074.yaml           |    6 +
 .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |    4 +-
 .../devicetree/bindings/clock/qcom,gpucc.yaml      |    2 +
 .../bindings/clock/qcom,halliday-gcc.yaml          |   84 +
 .../bindings/clock/qcom,hawi-lpass-va-csr.yaml     |   62 +
 .../bindings/clock/qcom,ipq9574-nsscc.yaml         |   47 +-
 .../bindings/clock/qcom,msm8996-apcc.yaml          |    7 +-
 .../bindings/clock/qcom,nord-dprxcc.yaml           |   67 +
 .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    2 +
 .../bindings/clock/qcom,sc8280xp-lpasscc.yaml      |    8 +-
 .../devicetree/bindings/clock/qcom,seca-negcc.yaml |   61 +
 .../devicetree/bindings/clock/qcom,seca-nwgcc.yaml |   69 +
 .../devicetree/bindings/clock/qcom,seca-tcsr.yaml  |   64 +
 .../devicetree/bindings/clock/qcom,sm6375-gcc.yaml |    4 +-
 .../bindings/clock/qcom,sm8350-camcc.yaml          |   69 +
 .../bindings/clock/qcom,sm8450-gpucc.yaml          |    1 +
 .../bindings/clock/qcom,sm8450-videocc.yaml        |   28 +-
 .../bindings/clock/rockchip,rk3572-cru.yaml        |   57 +
 .../bindings/clock/st,stm32mp25-rcc.yaml           |    9 +-
 .../bindings/clock/stericsson,u8500-clks.yaml      |    3 +
 .../bindings/clock/thead,th1520-clk-ap.yaml        |    5 +-
 .../devicetree/bindings/clock/ti/dpll.txt          |    9 +-
 .../devicetree/bindings/clock/xlnx,ps7-clkc.yaml   |  145 +
 .../devicetree/bindings/clock/zynq-7000.txt        |  110 -
 .../bindings/firmware/nvidia,tegra186-bpmp.yaml    |    1 +
 .../devicetree/bindings/reset/xlnx,zynq-reset.yaml |   99 +
 .../devicetree/bindings/reset/zynq-reset.txt       |   68 -
 MAINTAINERS                                        |   39 +-
 arch/arm64/Kconfig.platforms                       |    6 +
 arch/arm64/boot/dts/Makefile                       |    1 +
 arch/arm64/boot/dts/ambarella/Makefile             |    3 +
 arch/arm64/boot/dts/ambarella/cv75-evk.dts         |   30 +
 arch/arm64/boot/dts/ambarella/cv75.dtsi            |  177 +
 arch/arm64/configs/defconfig                       |    1 +
 drivers/clk/Kconfig                                |    2 +
 drivers/clk/Makefile                               |    1 +
 drivers/clk/ambarella/Kconfig                      |    8 +
 drivers/clk/ambarella/Makefile                     |    3 +
 drivers/clk/ambarella/clk-cv75.c                   |  361 ++
 drivers/clk/anlogic/cru_dr1.c                      |    4 +-
 drivers/clk/aspeed/clk-ast2700.c                   |   30 +-
 drivers/clk/bcm/clk-bcm2835-aux.c                  |    1 +
 drivers/clk/bcm/clk-bcm2835.c                      |   17 +
 drivers/clk/clk-bm1880.c                           |   11 +-
 drivers/clk/clk-cdce925.c                          |    4 +-
 drivers/clk/clk-clps711x.c                         |    2 +-
 drivers/clk/clk-composite.c                        |    2 +
 drivers/clk/clk-devres.c                           |    4 +-
 drivers/clk/clk-divider.c                          |   93 +-
 drivers/clk/clk-divider_test.c                     |  394 ++-
 drivers/clk/clk-en7523.c                           | 1157 ++++++-
 drivers/clk/clk-gpio.c                             |    3 +
 drivers/clk/clk-lmk04832.c                         |   13 +-
 drivers/clk/clk-loongson1.c                        |   31 +-
 drivers/clk/clk-max9485.c                          |    9 +-
 drivers/clk/clk-milbeaut.c                         |    1 +
 drivers/clk/clk-rp1.c                              |   32 +-
 drivers/clk/clk-scmi-oem.c                         |   27 +-
 drivers/clk/clk-stm32f4.c                          |    8 +-
 drivers/clk/clk-tps68470.c                         |   12 +-
 drivers/clk/clk-versaclock5.c                      |    4 +-
 drivers/clk/clk-vt8500.c                           |    6 +-
 drivers/clk/clk.c                                  |   34 +-
 drivers/clk/clk.h                                  |   11 +-
 drivers/clk/clkdev.c                               |   14 +-
 drivers/clk/eswin/clk-eic7700.c                    |    4 +-
 drivers/clk/eswin/clk.c                            |   26 +-
 drivers/clk/hisilicon/Kconfig                      |   18 -
 drivers/clk/hisilicon/Makefile                     |    2 -
 drivers/clk/hisilicon/clk-hi3559a.c                |  840 -----
 drivers/clk/hisilicon/crg-hi3516cv300.c            |  317 --
 drivers/clk/imx/Kconfig                            |    1 +
 drivers/clk/imx/clk-imx8qxp-lpcg.c                 |   20 +-
 drivers/clk/imx/clk-pll14xx.c                      |    2 +-
 drivers/clk/ingenic/jz4780-cgu.c                   |    6 +-
 drivers/clk/keystone/Kconfig                       |   11 -
 drivers/clk/keystone/sci-clk.c                     |   85 -
 drivers/clk/mediatek/Kconfig                       |  101 +-
 drivers/clk/mediatek/Makefile                      |    8 +
 drivers/clk/mediatek/clk-gate.c                    |    4 +-
 drivers/clk/mediatek/clk-mt2701-aud.c              |   35 +-
 drivers/clk/mediatek/clk-mt2701.c                  |  233 +-
 drivers/clk/mediatek/clk-mt2712-apmixedsys.c       |   48 +-
 drivers/clk/mediatek/clk-mt6735-apmixedsys.c       |   51 +-
 drivers/clk/mediatek/clk-mt6735-imgsys.c           |    1 +
 drivers/clk/mediatek/clk-mt6735-mfgcfg.c           |    1 +
 drivers/clk/mediatek/clk-mt6779-aud.c              |    1 +
 drivers/clk/mediatek/clk-mt6779-cam.c              |    1 +
 drivers/clk/mediatek/clk-mt6779-img.c              |    1 +
 drivers/clk/mediatek/clk-mt6779-ipe.c              |    1 +
 drivers/clk/mediatek/clk-mt6779-mfg.c              |    1 +
 drivers/clk/mediatek/clk-mt6779-mm.c               |    2 +
 drivers/clk/mediatek/clk-mt6779-vdec.c             |    1 +
 drivers/clk/mediatek/clk-mt6779-venc.c             |    1 +
 drivers/clk/mediatek/clk-mt6779.c                  |  125 +-
 drivers/clk/mediatek/clk-mt6795-apmixedsys.c       |    7 +-
 drivers/clk/mediatek/clk-mt6795-infracfg.c         |   70 +-
 drivers/clk/mediatek/clk-mt6795-pericfg.c          |   71 +-
 drivers/clk/mediatek/clk-mt6797-img.c              |    1 +
 drivers/clk/mediatek/clk-mt6797-mm.c               |    1 +
 drivers/clk/mediatek/clk-mt6797-vdec.c             |    1 +
 drivers/clk/mediatek/clk-mt6797-venc.c             |    1 +
 drivers/clk/mediatek/clk-mt6797.c                  |  140 +-
 drivers/clk/mediatek/clk-mt7622-apmixedsys.c       |   60 +-
 drivers/clk/mediatek/clk-mt7622-aud.c              |   35 +-
 drivers/clk/mediatek/clk-mt7622-infracfg.c         |   70 +-
 drivers/clk/mediatek/clk-mt7981-apmixed.c          |   37 +-
 drivers/clk/mediatek/clk-mt7981-topckgen.c         |    2 +-
 drivers/clk/mediatek/clk-mt7986-apmixed.c          |   37 +-
 drivers/clk/mediatek/clk-mt7988-apmixed.c          |   42 +-
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c       |   48 +-
 drivers/clk/mediatek/clk-mt8167-apmixedsys.c       |   58 +-
 drivers/clk/mediatek/clk-mt8167.c                  |    1 +
 drivers/clk/mediatek/clk-mt8173-apmixedsys.c       |    9 +-
 drivers/clk/mediatek/clk-mt8173-infracfg.c         |   98 +-
 drivers/clk/mediatek/clk-mt8173-mfgtop.c           |   29 +-
 drivers/clk/mediatek/clk-mt8173-topckgen.c         |    7 +
 drivers/clk/mediatek/clk-mt8183-apmixedsys.c       |   51 +-
 drivers/clk/mediatek/clk-mt8183-audio.c            |   26 +-
 drivers/clk/mediatek/clk-mt8186-apmixedsys.c       |    4 +-
 drivers/clk/mediatek/clk-mt8188-apmixedsys.c       |   60 +-
 drivers/clk/mediatek/clk-mt8189-apmixedsys.c       |  202 ++
 drivers/clk/mediatek/clk-mt8189-bus.c              |  199 ++
 drivers/clk/mediatek/clk-mt8189-dbgao.c            |   97 +
 drivers/clk/mediatek/clk-mt8189-dvfsrc.c           |   57 +
 drivers/clk/mediatek/clk-mt8189-iic.c              |  121 +
 drivers/clk/mediatek/clk-mt8189-scp.c              |   76 +
 drivers/clk/mediatek/clk-mt8189-topckgen.c         | 1023 ++++++
 drivers/clk/mediatek/clk-mt8189-ufs.c              |  132 +
 drivers/clk/mediatek/clk-mt8189-vlpcfg.c           |  115 +
 drivers/clk/mediatek/clk-mt8189-vlpckgen.c         |  279 ++
 drivers/clk/mediatek/clk-mt8192-apmixedsys.c       |    6 +-
 drivers/clk/mediatek/clk-mt8195-apmixedsys.c       |    4 +-
 drivers/clk/mediatek/clk-mt8196-apmixedsys.c       |    2 +-
 drivers/clk/mediatek/clk-mt8196-mdpsys.c           |    2 +
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c         |    2 +-
 drivers/clk/mediatek/clk-mt8516-apmixedsys.c       |   42 +-
 drivers/clk/mediatek/clk-mt8516.c                  |    2 +
 drivers/clk/mediatek/clk-mtk.c                     |   57 +-
 drivers/clk/mediatek/clk-mtk.h                     |    6 +
 drivers/clk/mediatek/clk-pll.c                     |  133 +-
 drivers/clk/mediatek/clk-pll.h                     |   13 +-
 drivers/clk/mediatek/clk-pllfh.c                   |   33 +-
 drivers/clk/mediatek/clk-pllfh.h                   |    8 +-
 drivers/clk/meson/Kconfig                          |   30 +
 drivers/clk/meson/Makefile                         |    2 +
 drivers/clk/meson/axg-audio.c                      |  165 +
 drivers/clk/meson/clk-pll.c                        |   51 +-
 drivers/clk/meson/clk-pll.h                        |    1 +
 drivers/clk/meson/clk-regmap.c                     |   36 +-
 drivers/clk/meson/g12a.c                           |   17 +-
 drivers/clk/meson/gxbb.c                           |    5 +-
 drivers/clk/meson/s4-peripherals.c                 |   36 +-
 drivers/clk/meson/s7-peripherals.c                 | 1637 +++++++++
 drivers/clk/meson/s7-pll.c                         |  696 ++++
 drivers/clk/mmp/clk-audio.c                        |    6 +-
 drivers/clk/nuvoton/clk-ma35d1-divider.c           |    3 +
 drivers/clk/nuvoton/clk-ma35d1-pll.c               |    3 +
 drivers/clk/nuvoton/clk-ma35d1.c                   |  719 ++--
 drivers/clk/qcom/Kconfig                           |  129 +-
 drivers/clk/qcom/Makefile                          |   10 +
 drivers/clk/qcom/apss-ipq5424.c                    |   11 +-
 drivers/clk/qcom/av1ecc-glymur.c                   |  393 +++
 drivers/clk/qcom/camcc-nord.c                      |   22 +-
 drivers/clk/qcom/camcc-sc8280xp.c                  |    3 -
 drivers/clk/qcom/camcc-sm8350.c                    | 2646 +++++++++++++++
 drivers/clk/qcom/camcc-sm8450.c                    |  115 +-
 drivers/clk/qcom/camcc-x1e80100.c                  |   34 +-
 drivers/clk/qcom/clk-alpha-pll.c                   |   29 +-
 drivers/clk/qcom/clk-alpha-pll.h                   |    4 +
 drivers/clk/qcom/clk-cbf-8996.c                    |   10 +-
 drivers/clk/qcom/clk-cpu-8996.c                    |   36 +-
 drivers/clk/qcom/clk-rcg2.c                        |   21 +-
 drivers/clk/qcom/clk-ref.c                         |   88 +-
 drivers/clk/qcom/clk-rpmh.c                        |   23 +
 drivers/clk/qcom/common.c                          |   68 +-
 drivers/clk/qcom/common.h                          |    9 +
 drivers/clk/qcom/dispcc-glymur.c                   |    4 +-
 drivers/clk/qcom/dispcc-sm8250.c                   |    2 +-
 drivers/clk/qcom/dprxcc0-nord.c                    |  441 +++
 drivers/clk/qcom/dprxcc1-nord.c                    |  440 +++
 drivers/clk/qcom/gcc-eliza.c                       |    8 +-
 drivers/clk/qcom/gcc-glymur.c                      |  227 +-
 drivers/clk/qcom/gcc-halliday.c                    | 3533 ++++++++++++++++=
++++
 drivers/clk/qcom/gcc-ipq5018.c                     |    6 +-
 drivers/clk/qcom/gcc-ipq5210.c                     |    3 +
 drivers/clk/qcom/gcc-ipq8074.c                     |   16 +-
 drivers/clk/qcom/gcc-kaanapali.c                   |    4 +
 drivers/clk/qcom/gcc-msm8998.c                     |   69 +-
 drivers/clk/qcom/gcc-nord.c                        |   13 +
 drivers/clk/qcom/gcc-qcs615.c                      |    4 +-
 drivers/clk/qcom/gcc-qdu1000.c                     |    3 +
 drivers/clk/qcom/gcc-sa8775p.c                     |    6 +-
 drivers/clk/qcom/gcc-sc7280.c                      |    2 +-
 drivers/clk/qcom/gcc-sc8280xp.c                    |   27 +
 drivers/clk/qcom/gcc-sdm660.c                      |   19 +-
 drivers/clk/qcom/gcc-shikra.c                      |   25 +-
 drivers/clk/qcom/gcc-sm6375.c                      |   50 +-
 drivers/clk/qcom/gcc-sm8450.c                      |    4 +
 drivers/clk/qcom/gcc-sm8550.c                      |    4 +-
 drivers/clk/qcom/gcc-sm8750.c                      |    4 +-
 drivers/clk/qcom/gpucc-hawi.c                      |    4 +-
 drivers/clk/qcom/gpucc-kaanapali.c                 |   25 +
 drivers/clk/qcom/gpucc-msm8998.c                   |    2 +-
 drivers/clk/qcom/gpucc-sm7250.c                    |  379 +++
 drivers/clk/qcom/ipq-cmn-pll.c                     |    2 +-
 drivers/clk/qcom/lpass-va-csr.c                    |  209 ++
 drivers/clk/qcom/lpassaudiocc-sc7280.c             |    4 +
 drivers/clk/qcom/lpasscc-glymur.c                  |   89 +
 drivers/clk/qcom/mmcc-msm8960.c                    |    3 +-
 drivers/clk/qcom/mmcc-msm8996.c                    |    2 +-
 drivers/clk/qcom/mmcc-sdm660.c                     |    8 +-
 drivers/clk/qcom/negcc-nord.c                      |    5 +
 drivers/clk/qcom/negcc-seca.c                      | 1458 ++++++++
 drivers/clk/qcom/nsscc-ipq5210.c                   | 2201 ++++++++++++
 drivers/clk/qcom/nwgcc-seca.c                      | 2138 ++++++++++++
 drivers/clk/qcom/segcc-nord.c                      |  135 +
 drivers/clk/qcom/tcsrcc-seca.c                     |  147 +
 drivers/clk/qcom/videocc-hawi.c                    |    2 +-
 drivers/clk/renesas/clk-mstp.c                     |    2 +-
 drivers/clk/renesas/r8a78000-cpg.c                 |  255 +-
 drivers/clk/renesas/r9a06g032-clocks.c             |    2 +-
 drivers/clk/renesas/r9a08g046-cpg.c                |    7 +
 drivers/clk/renesas/r9a09g047-cpg.c                |    4 +-
 drivers/clk/renesas/r9a09g056-cpg.c                |   22 +
 drivers/clk/renesas/r9a09g057-cpg.c                |   22 +
 drivers/clk/renesas/renesas-cpg-mssr.c             |    2 +-
 drivers/clk/renesas/rzg2l-cpg.c                    |    6 +-
 drivers/clk/renesas/rzv2h-cpg.c                    |  197 +-
 drivers/clk/renesas/rzv2h-cpg.h                    |    8 +-
 drivers/clk/rockchip/Kconfig                       |    7 +
 drivers/clk/rockchip/Makefile                      |    2 +
 drivers/clk/rockchip/clk-cpu.c                     |   30 +-
 drivers/clk/rockchip/clk-fractional-divider-v2.c   |  354 ++
 drivers/clk/rockchip/clk-pll.c                     |   37 +-
 drivers/clk/rockchip/clk-px30.c                    |    3 +-
 drivers/clk/rockchip/clk-rk3036.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3128.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3188.c                  |    8 +-
 drivers/clk/rockchip/clk-rk3228.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3288.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3308.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3328.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3368.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3399.c                  |    6 +-
 drivers/clk/rockchip/clk-rk3562.c                  |    2 +-
 drivers/clk/rockchip/clk-rk3568.c                  |    6 +-
 drivers/clk/rockchip/clk-rk3572.c                  | 2022 +++++++++++
 drivers/clk/rockchip/clk-rk3576.c                  |   43 +-
 drivers/clk/rockchip/clk-rk3588.c                  |   14 +-
 drivers/clk/rockchip/clk-rv1103b.c                 |    4 +-
 drivers/clk/rockchip/clk-rv1108.c                  |    3 +-
 drivers/clk/rockchip/clk-rv1126.c                  |    6 +-
 drivers/clk/rockchip/clk.c                         |   12 +-
 drivers/clk/rockchip/clk.h                         |   93 +-
 drivers/clk/rockchip/rst-rk3506.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3528.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3562.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3572.c                  |  738 ++++
 drivers/clk/rockchip/rst-rk3576.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3588.c                  |    3 +-
 drivers/clk/rockchip/rst-rv1126b.c                 |    4 +-
 drivers/clk/rockchip/softrst.c                     |   54 +-
 drivers/clk/samsung/clk-artpec8.c                  |    1 +
 drivers/clk/samsung/clk-artpec9.c                  |    3 +
 drivers/clk/samsung/clk-exynos-arm64.c             |   26 +-
 drivers/clk/samsung/clk-exynos3250.c               |    8 +-
 drivers/clk/samsung/clk-exynos5-subcmu.c           |    9 +-
 drivers/clk/samsung/clk-exynos5250.c               |    1 +
 drivers/clk/samsung/clk-exynos5260.c               |    2 +
 drivers/clk/samsung/clk-exynos5410.c               |    1 +
 drivers/clk/samsung/clk-exynos5420.c               |    4 +
 drivers/clk/samsung/clk-exynos7885.c               |    1 +
 drivers/clk/samsung/clk-exynos850.c                |    1 +
 drivers/clk/samsung/clk-exynos8895.c               |    5 +
 drivers/clk/samsung/clk-exynosautov920.c           |    1 +
 drivers/clk/samsung/clk-fsd.c                      |    6 +
 drivers/clk/sifive/sifive-prci.c                   |    4 +-
 drivers/clk/socfpga/clk-agilex.c                   |  242 +-
 drivers/clk/socfpga/clk-agilex5.c                  |  153 +-
 drivers/clk/socfpga/clk-s10.c                      |  150 +-
 drivers/clk/sophgo/clk-cv18xx-ip.c                 |    5 +
 drivers/clk/spacemit/ccu-k1.c                      |    1 +
 drivers/clk/spacemit/ccu-k3.c                      |    5 +-
 drivers/clk/spacemit/ccu_common.c                  |   16 +-
 drivers/clk/spacemit/ccu_common.h                  |    1 +
 drivers/clk/starfive/Kconfig                       |   22 +-
 drivers/clk/starfive/Makefile                      |    3 +
 drivers/clk/starfive/clk-starfive-jh7100.c         |    1 +
 drivers/clk/starfive/clk-starfive-jh7110-aon.c     |    2 +-
 drivers/clk/starfive/clk-starfive-jh7110-isp.c     |   11 +-
 drivers/clk/starfive/clk-starfive-jh7110-stg.c     |    2 +-
 drivers/clk/starfive/clk-starfive-jh7110-sys.c     |   62 +-
 drivers/clk/starfive/clk-starfive-jh7110-vout.c    |   11 +-
 drivers/clk/starfive/clk-starfive-jh7110.h         |    4 -
 drivers/clk/starfive/clk-starfive-jh71x0.c         |  116 +-
 drivers/clk/starfive/clk-starfive-jh71x0.h         |   36 +
 drivers/clk/starfive/clk-starfive-jhb100-sys0.c    |  137 +
 drivers/clk/starfive/clk-starfive-jhb100-sys1.c    |   89 +
 drivers/clk/stm32/clk-stm32-core.c                 |   11 +-
 drivers/clk/stm32/clk-stm32-core.h                 |    2 +-
 drivers/clk/stm32/clk-stm32mp1.c                   |   14 +-
 drivers/clk/stm32/clk-stm32mp13.c                  |   52 +-
 drivers/clk/stm32/clk-stm32mp25.c                  |  190 +-
 drivers/clk/stm32/stm32mp25_rcc.h                  |    2 +-
 drivers/clk/sunxi-ng/Kconfig                       |   12 +
 drivers/clk/sunxi-ng/Makefile                      |    4 +
 drivers/clk/sunxi-ng/ccu-sun50i-h6.c               |    9 +-
 drivers/clk/sunxi-ng/ccu-sun50i-h616.c             |   59 +-
 drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c         |    1 +
 drivers/clk/sunxi-ng/ccu-sun55i-a523.c             |    1 +
 drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c           |  277 ++
 drivers/clk/sunxi-ng/ccu-sun60i-a733.c             | 2402 +++++++++++++
 drivers/clk/sunxi-ng/ccu-sun6i-a31.c               |   12 +-
 drivers/clk/sunxi-ng/ccu-sun8i-de2.c               |   82 +-
 drivers/clk/sunxi-ng/ccu_nkm.c                     |   30 +-
 drivers/clk/sunxi-ng/ccu_sdm.c                     |   52 +-
 drivers/clk/sunxi-ng/ccu_sdm.h                     |   29 +-
 drivers/clk/tegra/clk-bpmp.c                       |   31 +-
 drivers/clk/tegra/clk-tegra-periph.c               |    2 +-
 drivers/clk/tegra/clk-tegra114.c                   |   11 +
 drivers/clk/tegra/clk-tegra124-dfll-fcpu.c         |   26 +
 drivers/clk/tegra/clk-tegra124.c                   |   24 +-
 drivers/clk/tegra/clk-tegra30.c                    |    4 +-
 drivers/clk/tenstorrent/atlantis-prcm.c            |   12 +-
 drivers/clk/thead/clk-th1520-ap.c                  |   64 +
 drivers/clk/ti/clock.h                             |    2 +
 drivers/clk/ti/composite.c                         |    4 +-
 drivers/clk/ti/dpll.c                              |   21 +-
 drivers/clk/ti/dpll3xxx.c                          |   96 +-
 drivers/clk/ti/fapll.c                             |   39 +-
 drivers/clk/ultrarisc/clk-dp1000.c                 |    8 +-
 drivers/clk/ux500/abx500-clk.c                     |   18 +-
 drivers/clk/ux500/clk-sysctrl.c                    |   54 +-
 drivers/clk/ux500/clk.h                            |    4 +-
 drivers/clk/versatile/clk-icst.c                   |   13 +-
 drivers/clk/visconti/clkc-tmpv770x.c               |    3 +-
 drivers/clk/visconti/clkc.c                        |    2 +-
 drivers/clk/x86/clk-lgm.c                          |    2 +-
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c         |    2 +-
 drivers/clk/zynq/pll.c                             |   15 +-
 drivers/clk/zynqmp/clkc.c                          |    2 +-
 drivers/firmware/tegra/bpmp.c                      |   52 +-
 drivers/reset/starfive/Kconfig                     |    8 +
 drivers/reset/starfive/Makefile                    |    1 +
 drivers/reset/starfive/reset-starfive-jh7110.c     |   19 +-
 drivers/reset/starfive/reset-starfive-jh71x0.c     |   58 +
 drivers/reset/starfive/reset-starfive-jh71x0.h     |   24 +
 drivers/reset/starfive/reset-starfive-jhb100.c     |   97 +
 .../dt-bindings/clock/allwinner,sun60i-a733-ccu.h  |  291 ++
 .../clock/allwinner,sun60i-a733-r-ccu.h            |   38 +
 include/dt-bindings/clock/ambarella,cv75-rct.h     |   14 +
 .../clock/amlogic,s7-peripherals-clkc.h            |  245 ++
 include/dt-bindings/clock/amlogic,s7-pll-clkc.h    |   42 +
 include/dt-bindings/clock/bcm2835.h                |    1 +
 include/dt-bindings/clock/en7523-clk.h             |   12 +
 include/dt-bindings/clock/hi3516cv300-clock.h      |   36 -
 include/dt-bindings/clock/hi3559av100-clock.h      |  165 -
 include/dt-bindings/clock/mediatek,mt8189-clk.h    |  433 +++
 include/dt-bindings/clock/nuvoton,ma35d1-clk.h     |    2 +
 include/dt-bindings/clock/nvidia,tegra238.h        |  279 ++
 include/dt-bindings/clock/qcom,gcc-sc8280xp.h      |   20 +
 include/dt-bindings/clock/qcom,glymur-av1ecc.h     |   35 +
 include/dt-bindings/clock/qcom,glymur-gcc.h        |   36 +
 include/dt-bindings/clock/qcom,glymur-lpasscc.h    |   19 +
 include/dt-bindings/clock/qcom,halliday-gcc.h      |  249 ++
 include/dt-bindings/clock/qcom,ipq5210-nsscc.h     |  106 +
 include/dt-bindings/clock/qcom,nord-dprxcc.h       |   27 +
 include/dt-bindings/clock/qcom,nord-segcc.h        |    9 +
 include/dt-bindings/clock/qcom,seca-negcc.h        |   98 +
 include/dt-bindings/clock/qcom,seca-nwgcc.h        |  144 +
 include/dt-bindings/clock/qcom,seca-tcsrcc.h       |   25 +
 include/dt-bindings/clock/qcom,shikra-gcc.h        |    1 +
 include/dt-bindings/clock/qcom,sm7250-gpucc.h      |   36 +
 include/dt-bindings/clock/qcom,sm8350-camcc.h      |  149 +
 include/dt-bindings/clock/rockchip,rk3572-cru.h    |  561 ++++
 include/dt-bindings/clock/rockchip,rk3576-cru.h    |    6 +
 include/dt-bindings/clock/rockchip,rk3588-cru.h    |    4 +
 include/dt-bindings/clock/st,stm32mp25-rcc.h       |   53 +-
 include/dt-bindings/clock/stm32mp13-clks.h         |    6 +-
 include/dt-bindings/clock/tegra114-car.h           |    3 +-
 include/dt-bindings/clock/thead,th1520-clk-ap.h    |   10 +
 include/dt-bindings/interconnect/qcom,ipq5210.h    |   18 +
 include/dt-bindings/reset/airoha,an7583-reset.h    |   65 +
 include/dt-bindings/reset/airoha,an7589-reset.h    |   88 +
 .../dt-bindings/reset/allwinner,sun60i-a733-ccu.h  |  129 +
 .../reset/allwinner,sun60i-a733-r-ccu.h            |   23 +
 include/dt-bindings/reset/mediatek,mt8189-resets.h |   17 +
 include/dt-bindings/reset/qcom,ipq5210-nsscc.h     |   60 +
 include/dt-bindings/reset/rockchip,rk3572-cru.h    |  713 ++++
 include/linux/clk-provider.h                       |   35 +
 include/linux/clk.h                                |   10 +-
 include/linux/clk/ti.h                             |    9 +-
 include/soc/starfive/reset-starfive-jh71x0.h       |   12 +-
 include/soc/tegra/bpmp.h                           |    1 +
 415 files changed, 37141 insertions(+), 5782 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/arm/ambarella.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/allwinner,sun60=
i-a733-ccu.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/ambarella,cv75-=
rct.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/amlogic,s7-peri=
pherals-clkc.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/amlogic,s7-pll-=
clkc.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/hisi-crg.txt
 create mode 100644 Documentation/devicetree/bindings/clock/hisilicon,hi351=
9-crg.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/hisilicon,hi355=
9av100-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8188=
-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8188=
-sys-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8192=
-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8192=
-sys-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8195=
-clock.yaml
 delete mode 100644 Documentation/devicetree/bindings/clock/mediatek,mt8195=
-sys-clock.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/qcom,halliday-g=
cc.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/qcom,hawi-lpass=
-va-csr.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/qcom,nord-dprxc=
c.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/qcom,seca-negcc=
=2Eyaml
 create mode 100644 Documentation/devicetree/bindings/clock/qcom,seca-nwgcc=
=2Eyaml
 create mode 100644 Documentation/devicetree/bindings/clock/qcom,seca-tcsr.=
yaml
 create mode 100644 Documentation/devicetree/bindings/clock/qcom,sm8350-cam=
cc.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/rockchip,rk3572=
-cru.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/xlnx,ps7-clkc.y=
aml
 delete mode 100644 Documentation/devicetree/bindings/clock/zynq-7000.txt
 create mode 100644 Documentation/devicetree/bindings/reset/xlnx,zynq-reset=
=2Eyaml
 delete mode 100644 Documentation/devicetree/bindings/reset/zynq-reset.txt
 create mode 100644 arch/arm64/boot/dts/ambarella/Makefile
 create mode 100644 arch/arm64/boot/dts/ambarella/cv75-evk.dts
 create mode 100644 arch/arm64/boot/dts/ambarella/cv75.dtsi
 create mode 100644 drivers/clk/ambarella/Kconfig
 create mode 100644 drivers/clk/ambarella/Makefile
 create mode 100644 drivers/clk/ambarella/clk-cv75.c
 delete mode 100644 drivers/clk/hisilicon/clk-hi3559a.c
 delete mode 100644 drivers/clk/hisilicon/crg-hi3516cv300.c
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
 create mode 100644 drivers/clk/meson/s7-peripherals.c
 create mode 100644 drivers/clk/meson/s7-pll.c
 create mode 100644 drivers/clk/qcom/av1ecc-glymur.c
 create mode 100644 drivers/clk/qcom/camcc-sm8350.c
 create mode 100644 drivers/clk/qcom/dprxcc0-nord.c
 create mode 100644 drivers/clk/qcom/dprxcc1-nord.c
 create mode 100644 drivers/clk/qcom/gcc-halliday.c
 create mode 100644 drivers/clk/qcom/gpucc-sm7250.c
 create mode 100644 drivers/clk/qcom/lpass-va-csr.c
 create mode 100644 drivers/clk/qcom/lpasscc-glymur.c
 create mode 100644 drivers/clk/qcom/negcc-seca.c
 create mode 100644 drivers/clk/qcom/nsscc-ipq5210.c
 create mode 100644 drivers/clk/qcom/nwgcc-seca.c
 create mode 100644 drivers/clk/qcom/tcsrcc-seca.c
 create mode 100644 drivers/clk/rockchip/clk-fractional-divider-v2.c
 create mode 100644 drivers/clk/rockchip/clk-rk3572.c
 create mode 100644 drivers/clk/rockchip/rst-rk3572.c
 create mode 100644 drivers/clk/starfive/clk-starfive-jhb100-sys0.c
 create mode 100644 drivers/clk/starfive/clk-starfive-jhb100-sys1.c
 create mode 100644 drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c
 create mode 100644 drivers/clk/sunxi-ng/ccu-sun60i-a733.c
 create mode 100644 drivers/reset/starfive/reset-starfive-jhb100.c
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-r-ccu.h
 create mode 100644 include/dt-bindings/clock/ambarella,cv75-rct.h
 create mode 100644 include/dt-bindings/clock/amlogic,s7-peripherals-clkc.h
 create mode 100644 include/dt-bindings/clock/amlogic,s7-pll-clkc.h
 delete mode 100644 include/dt-bindings/clock/hi3516cv300-clock.h
 delete mode 100644 include/dt-bindings/clock/hi3559av100-clock.h
 create mode 100644 include/dt-bindings/clock/mediatek,mt8189-clk.h
 create mode 100644 include/dt-bindings/clock/nvidia,tegra238.h
 create mode 100644 include/dt-bindings/clock/qcom,glymur-av1ecc.h
 create mode 100644 include/dt-bindings/clock/qcom,glymur-lpasscc.h
 create mode 100644 include/dt-bindings/clock/qcom,halliday-gcc.h
 create mode 100644 include/dt-bindings/clock/qcom,ipq5210-nsscc.h
 create mode 100644 include/dt-bindings/clock/qcom,nord-dprxcc.h
 create mode 100644 include/dt-bindings/clock/qcom,seca-negcc.h
 create mode 100644 include/dt-bindings/clock/qcom,seca-nwgcc.h
 create mode 100644 include/dt-bindings/clock/qcom,seca-tcsrcc.h
 create mode 100644 include/dt-bindings/clock/qcom,sm7250-gpucc.h
 create mode 100644 include/dt-bindings/clock/qcom,sm8350-camcc.h
 create mode 100644 include/dt-bindings/clock/rockchip,rk3572-cru.h
 create mode 100644 include/dt-bindings/interconnect/qcom,ipq5210.h
 create mode 100644 include/dt-bindings/reset/airoha,an7583-reset.h
 create mode 100644 include/dt-bindings/reset/airoha,an7589-reset.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-r-ccu.h
 create mode 100644 include/dt-bindings/reset/mediatek,mt8189-resets.h
 create mode 100644 include/dt-bindings/reset/qcom,ipq5210-nsscc.h
 create mode 100644 include/dt-bindings/reset/rockchip,rk3572-cru.h

--YxonuIa2fW9YvEjt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSkbTJwWGWqPd7cKQS30t0nXX7AhwUCayPFHAAKCRC30t0nXX7A
h3CkAQCCoGysQRDbSLECP0NjpPuP8o7bhm+NiEX0rGExxzzVIAD+MpPNvpaYQWex
NSjCkfVF2QE1+zP3uttYP2zTr4UpRgQ=
=2+RT
-----END PGP SIGNATURE-----

--YxonuIa2fW9YvEjt--
