Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361453;
	b=Cidw90DdFQYFe38X6B5KxxpN9bnzvNyD556ldpqEp8tIDC5KUniP8amJB/PeKn3e8Tsi
	 zpnqXukfreiSMPwT3MxQPrlsCxbA1ooQuCYo96ff7w9AJw93IR4JfgrFbvgDy4B/70w/x
	 /ZusEK1UIpVcL6GEa2Be+lJ26509Wzc7S2zJXkHQfePU/ifWydqRF2EN5yUwUKBqnBFPJ
	 BoYIzY6nwZr8yBCxbKSal03JWuOaZRvXLrcMhim4+TmT7/ScEauwRw75m2OQOf4Y4ntzE
	 /L8dWAdt1Ar1M07gX42dFe5azZw2YnNVUPWx6aX+eh4MDbHY0u/cv40cDc3WZy6TUTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NquMs0yJJzOuiu0ompA+umi6p7fYKT6cXTlT6cZMQVE=;
	b=P4k6I1qCX+6/Nf2AvJKs2u8y+1VTQ0KLQDYy6vsxuPsWmuArPldKf7CtO7wIy3B1RSPM
	 66qEG2R420EqNJp8Qyu5odEoJK9yKqnhbHD+4UYnXxkwvjbEqXI7D6/eZP3HL2RkIOBVq
	 hS7cPOh52FQrZbVzLFriPhUzs072rk0hog8K3a62SWvzkzg25YsiOjzOa14IFkHQSA21T
	 WoeUIVgWbJ64lYYrwad03rNTK0hfBHavumg2Y6bl86c9WCsBDe5Q1YgKFB1s7Rkuiz4aO
	 8YRToWVoHKncY1FUexHNdlzM8i+7ZNGmmfRfbZ8XS/pe02hf9c74gUPmRe946Ur+MMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hXnL/ypY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B93606A31D;
	Tue, 15 Dec 2026 19:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXnL/ypY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA721F00936;
	Tue, 15 Dec 2026 19:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361453;
	bh=NquMs0yJJzOuiu0ompA+umi6p7fYKT6cXTlT6cZMQVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXnL/ypYBNCCRBEfQfXli1WRtfECIoZcRoCa7uxo8BEoqmKr+wWqf0rxarBrr94a7
	 LZ5rawMghySXpNW7gEl7Ry5kbR3O8tomDht6mWrdwihLQb5XZdO9IGDqlfzacy6oBP
	 mF+EheUHH+O/d20bnOl5XpVDjA57mtyCNkhbsGhN0zzEAxtWP1gqtlWn0u65Q1S0gX
	 4U9lY1xl1lIpOTzgl5ZBc80XL4ZcXq99lw+r5Trj/mF+DRmOzBcEQHU9caiC7hBkiV
	 HILiCUWEM4ieM5zZFYib4+mp23mIHdNGNxm9l0FnSGS8KDLN0aP4KiuKIfa3hLRn+n
	 4ofdrlQId0b1w==
Message-ID: <sashiko-outbox-271306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/5] arm64: dts: qcom: Add initial support for
 MSM8952
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-msm8952-initial-support-v10-4-47ac8807958b@mainlining.org>
References: <20261215-msm8952-initial-support-v10-0-47ac8807958b@mainlining.org>
 <20261215-msm8952-initial-support-v10-4-47ac8807958b@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:04:12 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] iommu/qcom: missing ctx->secured_ctx guards in TLB and detach
  paths
- [Medium] arm64: dts: qcom: msm8952: sdhc_1 cqhci reg too small for
  CQHCI_VENDOR_CFG1
- [Medium] arm64: dts: qcom: msm8952: gpu attaches to secured iommu
  context bank
- [Medium] arm64: dts: qcom: msm8952: dynamic reserved-memory
  fragmentation causes ENOMEM
- [Medium] arm64: dts: qcom: msm8952: missing polling-delay-passive on
  CPU thermal zones
- [Medium] arm64: dts: qcom: msm8952: adsp xo clock wired to
  RPM_SMD_BB_CLK1
- [Low] arm64: dts: qcom: msm8952: non-generic qfprom name and duplicate
  cell addrs
- [Low] arm64: dts: qcom: msm8952: unused qcom,acc and misnamed
  clock-controller acc
- [Low] arm64: dts: qcom: msm8952: sdhc_2 hc reg size 0x11c excludes
  vendor regs
- [Low] arm64: dts: qcom: msm8952: gpu-thermal omits passive trip and
  cooling-maps
- [Low] arm64: dts: qcom: msm8952: invalid 80 MHz rate on
  GCC_USB_HS_SYSTEM_CLK
- [Low] arm64: dts: qcom: inconsistent 0x500 reg size on blsp1_spi1 and
  blsp1_i2c2
- [Low] arm64: dts: qcom: msm8952: deprecated qcom,crypto-v5.4
  compatible on crypto
--

commit 0fadd20cf74ab89c4efa271b61c438306cf63506
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

arm64: dts: qcom: Add initial support for MSM8952

This patch adds the initial devicetree source include file for the
Qualcomm MSM8952 SoC, describing CPUs, clocks, RPM, reserved memory,
storage, display, GPU, IOMMUs, BLSP peripherals, USB, ADSP, and thermal
zones.

> diff --git a/arch/arm64/boot/dts/qcom/msm8952.dtsi b/arch/arm64/boot/dts/=
qcom/msm8952.dtsi
> new file mode 100644
> index 0000000000000..c94abdd244150
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/msm8952.dtsi
> @@ -0,0 +1,2905 @@

[ ... ]

> +		cpu0: cpu@0 {
> +			device_type =3D "cpu";
> +			compatible =3D "arm,cortex-a53";
> +			reg =3D <0x0>;
> +			enable-method =3D "psci";
> +			operating-points-v2 =3D <&cpu_opp_table_c0>;
> +			next-level-cache =3D <&l2_0>;
> +			clocks =3D <&apcs0>;
> +			#cooling-cells =3D <2>;
> +			qcom,acc =3D <&acc0>;

[Severity: Low]
Are qcom,acc and the acc0..acc7 nodes needed on MSM8952?

All eight CPUs use enable-method =3D "psci" without qcom,saw, and nothing on
arm64 consumes qcom,acc or qcom,kpss-acc-v2.  cpus.yaml only allows
qcom,acc with psci as a legacy workaround for msm8916 and msm8939
bootloaders.  If firmware does require acc0..acc7, they should be named
power-manager@<addr> per qcom,kpss-acc-v2.yaml rather than
clock-controller@<addr> without #clock-cells.

[ ... ]

> +		reserved@86400000 {
> +			reg =3D <0x0 0x86400000 0x0 0x400000>;
> +			no-map;
> +		};
> +
> +		mpss_mem: mpss@86c00000 {
> +			reg =3D <0x0 0x86c00000 0x0 0x5600000>;
> +			no-map;
> +		};
> +
> +		adsp_fw_mem: adsp@8c200000 {
> +			reg =3D <0x0 0x8c200000 0x0 0x1700000>;
> +			no-map;
> +		};

[ ... ]

> +		gps_mem: gps {
> +			size =3D <0x0 0x200000>;
> +			alignment =3D <0x0 0x100000>;
> +			alloc-ranges =3D <0x0 0x86800000 0x0 0x8000000>;
> +			no-map;
> +
> +			status =3D "disabled";
> +		};
> +
> +		mba_mem: mba {
> +			size =3D <0x0 0x100000>;
> +			alignment =3D <0x0 0x100000>;
> +			alloc-ranges =3D <0x0 0x86800000 0x0 0x8000000>;
> +			no-map;
> +
> +			status =3D "disabled";
> +		};
> +
> +		wcnss_mem: wcnss {
> +			size =3D <0x0 0x700000>;
> +			alignment =3D <0x0 0x100000>;
> +			alloc-ranges =3D <0x0 0x86800000 0x0 0x8000000>;
> +			no-map;
> +
> +			status =3D "disabled";
> +		};
> +
> +		venus_mem: venus {
> +			size =3D <0x0 0x500000>;
> +			alignment =3D <0x0 0x100000>;
> +			alloc-ranges =3D <0x0 0x86800000 0x0 0x8000000>;
> +			no-map;
> +
> +			status =3D "disabled";
> +		};
> +
> +		adsp_mem: adsp {
> +			compatible =3D "shared-dma-pool";
> +			size =3D <0x0 0x400000>;
> +			alignment =3D <0x0 0x100000>;
> +			alloc-ranges =3D <0x0 0x86800000 0x0 0x8000000>;
> +			no-map;
> +
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Will adsp_mem fail reserved-memory allocation with -ENOMEM when a board
enables these dynamic regions?

fdt_scan_reserved_mem() reserves static regions first, so mpss_mem and
adsp_fw_mem split [0x86800000, 0x8e800000) into a 4 MiB hole below
0x86c00000 and a 15 MiB hole above 0x8d900000.  Because reserved@86400000
ends at 0x86800000, __reserved_mem_alloc_in_range() forces bottom-up
allocation in node order: enabling gps_mem (2 MiB) or mba_mem (1 MiB)
shrinks the 4 MiB hole, wcnss_mem (7 MiB) and venus_mem (5 MiB) leave
only 3 MiB in the 15 MiB hole, and adsp_mem (4 MiB) then fails to fit in
either hole.

[ ... ]

> +		qfprom: qfprom@5c000 {
> +			compatible =3D "qcom,msm8952-qfprom",
> +				     "qcom,qfprom";
> +			reg =3D <0x0005c000 0x1000>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
> +
> +			tsens_base0: base0@a0 {
> +				reg =3D <0xa0 0x1>;
> +				bits =3D <0 8>;
> +			};
> +
> +			tsens_s5_p1: s5-p1@a1 {
> +				reg =3D <0xa1 0x1>;
> +				bits =3D <0 6>;
> +			};
> +
> +			tsens_s5_p2: s5-p2@a1 {
> +				reg =3D <0xa1 0x2>;
> +				bits =3D <6 6>;
> +			};

[Severity: Low]
Should qfprom@5c000 be renamed to efuse@5c000, and should the NVMEM cell
unit addresses include bit-offset suffixes?

qcom,qfprom.yaml and the Devicetree generic node naming rules expect
efuse@5c000.  In addition, six enabled sibling cell pairs share identical
unit addresses (@a1, @a4, @d0, @d1, @d4, and @f0), which triggers
-Wunique_unit_address_if_enabled warnings on W=3D1 DTB builds; appending
bit-offset suffixes (e.g. s5-p1@a1,0 and s5-p2@a1,6) or using a
fixed-layout nvmem-layout subnode avoids those warnings.

[ ... ]

> +		crypto: crypto@73a000 {
> +			compatible =3D "qcom,crypto-v5.4";
> +			reg =3D <0x0073a000 0x6000>;

[Severity: Low]
Should crypto@73a000 avoid the deprecated qcom,crypto-v5.4 compatible?

Documentation/devicetree/bindings/crypto/qcom-qce.yaml marks
qcom,crypto-v5.4 as deprecated and kept only for existing DTB ABI
compatibility.  drivers/crypto/qce/core.c already matches qcom,qce with
the same match data, so adding qcom,msm8952-qce to the binding and using
"qcom,msm8952-qce", "qcom,ipq4019-qce", "qcom,qce" avoids introducing a
deprecated compatible in a new SoC DTSI.

[ ... ]

> +		gpu: gpu@1c00000 {
> +			compatible =3D "qcom,adreno-405.0",
> +				     "qcom,adreno";

[ ... ]

> +			iommus =3D <&gpu_iommu 0>,
> +				 <&gpu_iommu 1>;

[Severity: Medium]
Should gpu@1c00000 attach only to <&gpu_iommu 0> instead of also
attaching to the secured context bank <&gpu_iommu 1>?

gpu_iommu defines ASID 1 (iommu-ctx@3000) as qcom,msm-iommu-v2-sec, so
qcom_iommu_init_domain() skips programming its page-table registers while
leaving ASID 1 in fwspec->ids.  Once a board enables gpu@1c00000, buffer
unmap or flush via msm_iommu_unmap() reaches qcom_iommu_tlb_sync() and
other TLB/detach helpers that issue unguarded Non-Secure EL1 MMIO accesses
to ASID 1, risking an external abort (SError) or 5-second TLB sync
timeouts.  Sibling QSMMU-v2 SoCs (msm8953.dtsi, msm8976.dtsi) only attach
gpu to <&gpu_iommu 0>.

[ ... ]

> +			/* gfx3d priv */
> +			iommu-ctx@3000 {
> +				compatible =3D "qcom,msm-iommu-v2-sec";
> +				reg =3D <0x3000 0x1000>;
> +				interrupts =3D <GIC_SPI 245 IRQ_TYPE_LEVEL_HIGH>;
> +				qcom,ctx-asid =3D <1>;
> +			};

[Severity: High]
Does wiring gpu@1c00000 to this qcom,msm-iommu-v2-sec context bank expose
missing ctx->secured_ctx guards in drivers/iommu/arm/arm-smmu/qcom_iommu.c?

qcom_iommu_ctx_probe() and qcom_iommu_init_domain() skip MMIO writes when
ctx->secured_ctx is set, but qcom_iommu_tlb_sync(),
qcom_iommu_tlb_inv_context(), qcom_iommu_tlb_inv_range_nosync(), and
qcom_iommu_identity_attach() do not:

drivers/iommu/arm/arm-smmu/qcom_iommu.c:qcom_iommu_identity_attach() {
	...
	for (i =3D 0; i < fwspec->num_ids; i++) {
		struct qcom_iommu_ctx *ctx =3D to_ctx(qcom_domain, fwspec->ids[i]);

		/* Disable the context bank: */
		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);

		ctx->domain =3D NULL;
	}
	...
}

No existing in-tree DTS attaches a client device to a
qcom,msm-iommu-v2-sec context bank.  Once a board enables gpu@1c00000,
DRM GEM unmap/flush or domain detach will perform unguarded Non-Secure
EL1 MMIO reads and writes on hypervisor-locked context bank registers,
causing an SError kernel panic or 5-second TLB sync timeouts.  If a
secured context is intentionally attached, those four qcom_iommu.c paths
need ctx->secured_ctx checks before touching ctx->base.

[ ... ]

> +		sdhc_1: mmc@7824900 {
> +			compatible =3D "qcom,msm8952-sdhci",
> +				     "qcom,sdhci-msm-v4";
> +			reg =3D <0x07824900 0x500>,
> +			      <0x07824000 0x800>,
> +			      <0x07824e00 0x200>;
> +			reg-names =3D "hc",
> +				    "core",
> +				    "cqhci";

[Severity: Medium]
Is the 0x200-byte cqhci reg window too small for sdhci_msm_cqe_add_host()?

cqhci_pltfm_init() maps only resource_size(cqhci_memres) bytes, which for
<0x07824e00 0x200> is a single 4 KiB page ending at 0x07825000 with
cq_host->mmio at page offset 0xe00.  If a board enables supports-cqe on
sdhc_1, sdhci_msm_cqe_add_host() reads and writes CQHCI_VENDOR_CFG1
(offset 0xA00), reaching 0x800 bytes past the mapped page into the guard
page and causing an immediate kernel oops.

[ ... ]

> +		sdhc_2: mmc@7864900 {
> +			compatible =3D "qcom,msm8952-sdhci",
> +				     "qcom,sdhci-msm-v4";
> +			reg =3D <0x07864900 0x11c>,
> +			      <0x07864000 0x800>;
> +			reg-names =3D "hc",
> +				    "core";

[Severity: Low]
Is the 0x11c-byte hc reg size on sdhc_2 undersized for qcom,sdhci-msm-v4?

drivers/mmc/host/sdhci-msm.c accesses host->ioaddr vendor/DLL/DDR
registers from core_vendor_spec_capabilities0 (0x11c) through
core_ddr_config (0x1bc), starting with a write to offset 0x11c during
sdhci_msm_probe().  Page-granularity ioremap masks a fault on arm64, but
this should be 0x500 to match sdhc_1 and sibling SoCs (msm8937.dtsi,
msm8953.dtsi).

[ ... ]

> +		blsp1_i2c1: i2c@78b5000 {
> +			compatible =3D "qcom,i2c-qup-v2.2.1";
> +			reg =3D <0x078b5000 0x600>;

[ ... ]

> +		blsp1_spi1: spi@78b5000 {
> +			compatible =3D "qcom,spi-qup-v2.2.1";
> +			reg =3D <0x078b5000 0x500>;

[ ... ]

> +		blsp1_i2c2: i2c@78b6000 {
> +			compatible =3D "qcom,i2c-qup-v2.2.1";
> +			reg =3D <0x078b6000 0x500>;

[ ... ]

> +		blsp1_spi2: spi@78b6000 {
> +			compatible =3D "qcom,spi-qup-v2.2.1";
> +			reg =3D <0x078b6000 0x600>;

[Severity: Low]
Should blsp1_spi1 and blsp1_i2c2 use a 0x600-byte reg size instead of
0x500?

Each pair describes the same physical QUP block, yet blsp1_spi1 uses
0x500 while blsp1_i2c1 uses 0x600, and blsp1_i2c2 uses 0x500 while
blsp1_spi2 and all other 12 BLSP QUP nodes in this file use 0x600.

[ ... ]

> +		usb: usb@78db000 {
> +			compatible =3D "qcom,ci-hdrc";

[ ... ]

> +			assigned-clocks =3D <&gcc GCC_USB_HS_SYSTEM_CLK>;
> +			assigned-clock-rates =3D <80000000>;

[Severity: Low]
Is 80000000 Hz a valid rate for GCC_USB_HS_SYSTEM_CLK on MSM8952?

In drivers/clk/qcom/gcc-msm8952.c, ftbl_gcc_usb_hs_system_clk only
defines 57140000, 100000000, 133330000, and 177780000 Hz.  Because
usb_hs_system_clk_src uses clk_rcg2_ops CEIL lookup, 80000000 Hz silently
rounds up to 100000000 Hz while usb@78db000 declares no power-domains or
OPP vote on RPMPD_VDDCX.

[ ... ]

> +		adsp: remoteproc@c200000 {
> +			compatible =3D "qcom,msm8952-adsp-pil",
> +				     "qcom,msm8996-adsp-pil";

[ ... ]

> +			clocks =3D <&rpmcc RPM_SMD_BB_CLK1>;
> +			clock-names =3D "xo";

[Severity: Medium]
Should the adsp "xo" clock be <&rpmcc RPM_SMD_XO_CLK_SRC> instead of
<&rpmcc RPM_SMD_BB_CLK1>?

In drivers/clk/qcom/clk-smd-rpm.c, RPM_SMD_BB_CLK1 is an external PMIC XO
buffer pin rather than the bi_tcxo SoC XO root clock
(RPM_SMD_XO_CLK_SRC).  When qcom_q6v5_pas boots ADSP, it will toggle the
wrong PMIC buffer instead of holding a vote on the SoC XO clock.

[ ... ]

> +		cpu4-thermal {
> +			thermal-sensors =3D <&tsens 5>;
> +
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&cpu4_alert0>;
> +					cooling-device =3D <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +				};
> +			};

[Severity: Medium]
Does omitting polling-delay-passive on cpu4-thermal through cpu7-thermal
and cpu0-3-thermal stall passive CPU throttling?

Without polling-delay-passive, thermal_of_monitor_init() leaves
passive_delay_jiffies at 0, so monitor_thermal_zone() never schedules
periodic updates above the 75 C passive trip.  Under the default
step_wise governor, the TSENS interrupt only advances the cooling state
by +1 at 75 C and +1 again at 85 C instead of stepping through all 5-7
CPU OPPs, risking thermal shutdown at 110 C.  With the power_allocator
governor and non-zero k_d, pid_controller() also divides by zero on
jiffies_to_msecs(0).  Setting polling-delay-passive =3D <250> as on sibling
SoCs (such as msm8937.dtsi) fixes this.

[ ... ]

> +		gpu-thermal {
> +			thermal-sensors =3D <&tsens 10>;
> +
> +			trips {
> +				gpu_crit: gpu-crit {
> +					temperature =3D <110000>;
> +					hysteresis =3D <2000>;
> +					type =3D "critical";
> +				};
> +			};
> +		};

[Severity: Low]
Should gpu-thermal define a passive trip, cooling-maps referencing <&gpu>,
and polling-delay-passive?

gpu@1c00000 declares #cooling-cells =3D <2> and six OPPs, but nothing in
thermal-zones references it, so sustained GPU loads on boards that enable
the GPU will not throttle before hitting the 110 C shutdown trip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8952-in=
itial-support-v10-0-47ac8807958b@mainlining.org?part=3D4
