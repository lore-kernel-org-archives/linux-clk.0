Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637419;
	b=4VM/mY09L0tbU0sQFCP+ziKsecgDmYM/ctE1rlpsu4jHoQHo7tXlM3TnV0lbuXogiSfV
	 iJQbVV3qvyMxM0F4xtvFsFrlbLn5mkuC3CN6EWKPsulATxv08sVRN87hjR2Xfimvb8oes
	 1ynKvV4eGnBHCvMIWDPJWki/SSXkuW0nulYQcjhHbtLeAKYgdxkL0iIZJJSUwXoXOG+Ak
	 EhvotWQaOtjtY9eMHBPt2EtslmzMnkTTKXmxL5lmfN+TQU1enxu+5qUb4qrA1oa+uPZAf
	 xylyjn9nSqWlzNDynxlPekoMBxu3M3c6Q8X89fWVYUxCaEIqyoesoAfFuvmWXiv7EVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IGbiXviMbNsicJJTgPdr7abvcVU10Zg06sjIogIkzkU=;
	b=YfX/ofRik7ngUQPp+djy3l5r6Q+T8u6M4neeQuQA34bxnCP9I6jzrHegjyXpp/iekwdA
	 lAlk+PQxKkW97DyDb2zGvNotbtSR9QV2+Lmfz/ONs2YGQpDzarlSuyt1qYlsZT+eTR5iW
	 d34D9VcCXViLA7cr0CeRuVy+E477mgVPY6qv9kT8inno8zfL7ewzZkIw8aG0XgkxArQ+L
	 j4XtE971FKSbLyCSVaSGJ8dEv6byTge9ZMBL1xGMTvD5ey9SGdwxoq7dEXNyixDvGu2zp
	 MCM9p9kjVuC3+S6a+Z01SuFTI3eJU23DTWKoTNY6hNL7m59XP7nFIFDmO5DvguubjiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBd3pNmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AEA606A32D;
	Fri, 18 Dec 2026 23:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBd3pNmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C660D1F000DA;
	Fri, 18 Dec 2026 23:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637419;
	bh=IGbiXviMbNsicJJTgPdr7abvcVU10Zg06sjIogIkzkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WBd3pNmtoTHuvtTd5lo+Cu/u3xUl+H7Nd9Jjo9S7jQuzAMtKCKGqbUxCDJ0kr1/G5
	 TtNL/r4JD2tVWruEKw42BVwINPy6Kz2Nm1plv1d+XH3a0MnyIngbLHGBMezNOj8xlE
	 RRzUV+u+ZXPHynFTUtfaXMqOwVPVJ1lO/dptp1ANaiXaftZNd4LNr0MGcaeq5VSKna
	 9lcWx0Eu0aEcDkQ13W2/KeytaEzuTye9QTuIYMyyCgcytGy8KONrm2DIjsg7qvaeoN
	 oQ5O89iAFxN04b5qxaiCLMrNl0ntWGRXqqf3Ai9AQn+R5XSVyhxjcqa5KCAwoaP7LK
	 B0JJMsMRo9mWg==
Message-ID: <sashiko-outbox-278824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 66/70] arm64: dts: qcom: msm8998: wire up the GFX
 CPR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-66-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-66-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:43:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] pmdomain: qcom: cpr3-gfx: cpr_gfx_binning_override() skips
  corner and mem-acc
- [Medium] arm64: dts: qcom: msm8998: adreno_smmu still votes
  GPU_GX_GDSC instead of CX
- [Medium] drm/msm/a5xx: mis-sequenced GX GDSC and CPR4 closed-loop
  across suspend/resume
- [Medium] pmdomain: qcom: cpr3-gfx: cpr_probe() leaves last_uV 0,
  breaking ACC order
--

commit c06e23c7578477d32b44b784cee7bf12d635debe
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8998: wire up the GFX CPR

This commit adds the GFX CPR4 controller, fuse cells, and OPP table for
MSM8998, wires adreno_gpu to the GX, CPR, and MX power domains with an
additional 180 MHz OPP, and supplies gfx_cpr from PM8005 S1 on all
MSM8998 boards.

> diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/=
qcom/msm8998.dtsi
> index 9ebf2b9c151fc..6117062bac79b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi

[ ... ]

> @@ -2330,50 +2380,60 @@ adreno_gpu: gpu@5000000 {
>  			interrupts =3D <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
>  			iommus =3D <&adreno_smmu 0>;
>  			operating-points-v2 =3D <&gpu_opp_table>;
> -			power-domains =3D <&rpmpd RPMPD_VDDMX>;
> +			power-domains =3D <&gpucc GPU_GX_GDSC>,
> +					<&gfx_cpr>,
> +					<&rpmpd RPMPD_VDDMX>;
> +			power-domain-names =3D "gx", "cpr", "mx";
>  			status =3D "disabled";

[Severity: Medium]
Should adreno_smmu also be switched from GPU_GX_GDSC to GPU_CX_GDSC now
that adreno_gpu manages GPU_GX_GDSC directly?

arm_smmu_probe_device() adds a DL_FLAG_PM_RUNTIME device link from
adreno_gpu to adreno_smmu, so adreno_smmu stays runtime-active as long as
adreno_gpu does.  During GPU hang recovery, recover_worker() holds
adreno_gpu active across a5xx_pm_suspend() -> pm_runtime_put_sync(gxpd),
so adreno_smmu's remaining vote on GPU_GX_GDSC prevents gpu_gx_gdsc from
collapsing and asserting its GPU_GX_BCR reset.

An independent SMMU wake while the GPU is idle will also power on
GPU_GX_GDSC without adreno_gpu or gfx_cpr votes.  Moving adreno_smmu to
<&gpucc GPU_CX_GDSC> and removing its obsolete workaround comment would
avoid this.

[Severity: Medium]
Does wiring gx, cpr, and mx on adreno_gpu mis-sequence GPU_GX_GDSC and
the CPR4 closed loop across runtime PM and recovery?

On runtime suspend, a5xx_pm_suspend() -> disable_clk() calls
dev_pm_opp_set_rate() with 27000000 Hz, which selects opp-180000000
(gfx_cpr_opp1, state 1) instead of dropping the performance state to 0.
a5xx_pm_suspend() then puts a5xx_gpu->gxpd and collapses GPU_GX_GDSC
while cpr_set_performance_state() still has the CPR4 closed loop enabled,
and only afterward does rpm_suspend_suppliers() save rpm_pstate =3D 1 and
drop CPR to state 0.

On the next runtime resume, rpm_get_suppliers() runs before
a5xx_pm_resume(), so genpd_runtime_resume() restores state 1 and restarts
the CPR4 closed loop before GPU_GX_GDSC is powered back on.  This can
cause unpowered-sensor CPR interrupts and perturb settled voltages.

On the first runtime resume (rpm_pstate =3D=3D 0), a5xx_pm_resume() also
enables gxpd before msm_gpu_pm_resume() votes any CPR or MX OPP.  In
adreno_recover() (and pm_runtime_force_suspend() when
pm_runtime_need_not_resume() is false, since cpr3-gfx has no system PM
ops), genpd_runtime_suspend() never runs on the cpr domain, leaving the
CPR4 loop active across GX collapse and system suspend.

[ ... ]

> @@ -2404,6 +2464,77 @@ adreno_smmu: iommu@5040000 {
>  			power-domains =3D <&gpucc GPU_GX_GDSC>;
>  		};
> =20
> +		gfx_cpr: power-controller@5061000 {
> +			compatible =3D "qcom,msm8998-cpr4-gfx";
> +			reg =3D <0x05061000 0x4000>;
> +			interrupts =3D <GIC_SPI 285 IRQ_TYPE_EDGE_RISING>;
> +			clocks =3D <&gpucc RBCPR_CLK>;
> +			clock-names =3D "core";
> +			#power-domain-cells =3D <0>;
> +			operating-points-v2 =3D <&gfx_cpr_opp_table>;
> +
> +			acc-syscon =3D <&tcsr_regs_2>;

[Severity: High]
Can enabling qcom,msm8998-cpr4-gfx leave opp-257000000 severely
undervolted on partially binned MSM8998 silicon?

msm8998_gfx_cpr_desc is the only partial_binning =3D true user in
cpr3-gfx.c, with msm8998_gfx_level_fuse_corner =3D {0, 1, 1, 2, 2, 3, 3, 3}
giving fmax =3D {0, 2, 4, 7}.  When fuse corner 1 is partially binned,
cpr_fuse_corner_init() drops fuse_corners[1].fused_uV to the minimum
encodable voltage and relies on cpr_gfx_binning_override() to override its
corners:

drivers/pmdomain/qcom/cpr3-gfx.c:cpr_gfx_binning_override() {
	...
	low =3D f ? fmax[f] : 0;
	high =3D fmax[f + 1] - 1;
	...
	for (c =3D low; c <=3D high; c++) {
		cpr_gfx_copy_corner(&corners[c], &corners[fmax[src]]);
		corners[c].corner.uV =3D corners[fmax[safe]].corner.uV;
	...
}

For f =3D 1, low evaluates to fmax[1] (2) instead of fmax[0] + 1 (1), so
corner 1 (257 MHz, gfx_cpr_opp2) is skipped and keeps the artificially
lowered voltage (as low as 524 mV), which can cause GPU SRAM instability
or hangs during DVFS.

In addition, when init_fuse[0] uses CPR_GFX_BINNING_NEXT_CORNER (src =3D 1)
and fuse corner 1 is also partially binned (safe =3D 2),
cpr_gfx_copy_corner() copies corner.fuse_corner from fmax[1] while
overwriting only the voltages from fmax[2], leaving corners 0 and 1 with
fuse corner 1's TCSR mem-acc setting (0xf004 =3D 0x1) instead of fuse
corner 2's (0xf004 =3D 0x0).

[Severity: Medium]
Does cpr_probe() leaving drv->last_uV at 0 break voltage and TCSR mem-acc
ordering on the first GPU voltage transition after boot?

cpr_gfx_set_vdd() determines the transition direction via
new_uV < drv->last_uV ? DOWN : UP, so with drv->last_uV uninitialized at
0, the first transition is always treated as UP.  If the bootloader left
PM8005 S1 at a higher voltage with TCSR 0xf004 =3D 0 and the first GPU OPP
steps down to fuse corner 0 or 1, cpr_pre_voltage() skips setting
0xf004 =3D 1 and regulator_set_voltage() drops VDD_GFX before mem-acc is
updated, transiently violating GPU SRAM margins.

Initializing drv->last_uV from regulator_get_voltage(drv->vreg) in
cpr_probe() (matching cpr3-cpu.c) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D66
