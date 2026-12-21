Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812070;
	b=q3Msv3fasCqhVo1FVc+aPvCMvTwv7OtGARf4MJKz5SAqolHESHZPeL07lb87HmPiW7CJ
	 m33b7d12He3xyQADzzVnLWPdL1fg07xEw3bBoL8sD+uR3GrMsXGV1czJFAHtHjWds8cWY
	 DGiOI6rTiIbHzBHD+UIriohSwUtKVxriT4vtpx8e+xlMRSwNMMVW6UknOoz5QtIiexXkY
	 mpnobZsH/Z24bgyeaE1AJwo7OV/8d5tT8gbeUwkkSI1Lh48MCGtoKH3uigGXuuxtfwZ2W
	 Rho2k3J/N/F4SIgTYzG/XwMNYuGaqY8MFRejsBF2UmfNWcxNRYky9CFWFAhbDaD6cNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VHgzFhxCjiB2tEHlldlAlQsi3GTRFEx+QRW/au0OXKE=;
	b=VDgAsnRPn9uWAhYv/JpTG1G3LIIi3XaiwHiq2Ljipy6yulk8FyE7atwiOKd55Yu8VHKA
	 o2a7IjyBoiHMc7Yr3OEpN/w4dTfNdVeXg1IYzZgJSmYKvHJL61eE5mo8JKZRmsFGfMD6F
	 d4VNwNxcdXys5Qs3MGA/T2SgATAEHZR7SHZbSLMHQUpPCYhuRV6tHupCtYVKaJVTfk0Lt
	 tjuqnpMdHTs1yLbgDnlpRax0emIPVz3IAvVPxTPKv/XzSw289crs4ZaUaa4Hqgy98yec2
	 A0D+rbZZdp3R5GR1TIiCwSHMYc8uTsPDvOxDEFXmi6HXiG0Ax7acywzFv/MYsq53S2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNLvVwh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49003606A31A;
	Mon, 21 Dec 2026 00:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNLvVwh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23D01F000D9;
	Mon, 21 Dec 2026 00:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812069;
	bh=VHgzFhxCjiB2tEHlldlAlQsi3GTRFEx+QRW/au0OXKE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MNLvVwh37ayMe2t4t/lM89mT4xsQv7FBC/H9B1uufGzpSebBnirm1nKf3JwJt3yBo
	 vk0bpa7XyoD2AdDFuZXj8gaimat3Ib4f4RH/BEcucGq/Qq44A/O/GkxiTPcg6Ed7mB
	 oXAEyM1ABIMuy+OqcbxMVbwPdiq5HuB4jF+mXar+WhrCmKnZTmNxPTnAmrXpkcAgJi
	 sIN0FM8Utht8PMAQaOBrmwVAA4yuYNV97Z7yK4287ecuxZWBp6buUdEDEfLPJa4nEb
	 tsP3JYp+gC/DPp2FnQ1AGvXCL8MieBmOrqxWLWweri07d4ihZFl/+Gr0T/wAUC4jb/
	 7yqnzbhWqHQpA==
Message-ID: <sashiko-outbox-280736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/18] iommu/qcom: restore context bank state after
 power collapse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-11-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-11-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:14:29 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] iommu/qcom: qcom_iommu_resume() replays freed page tables on
  device release
- [High] iommu/qcom: missing TLB invalidation and sync in
  qcom_iommu_resume()
- [Medium] iommu/qcom: missing MMIO barrier or readback after SCTLR
  write on resume
- [Medium] iommu/qcom: unsynchronized ctxs[] read in qcom_iommu_resume()
  races remove
- [Medium] iommu/qcom: pm_runtime_force_resume() races concurrent IOMMU
  callbacks
- [Low] iommu/qcom: commit message falsely claims patch adds attach-time
  CB caching
--

commit 74395109e85e40d0e796e66ece5a8c4e53179cce
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: restore context bank state after power collapse

This commit adds a ctx_restore configuration flag to struct qcom_iommu_cfg
and replays the cached context bank register state in qcom_iommu_resume()
for instances that opt in.

> Cache the computed context bank register values at attach time and
> replay the context bank programming on runtime resume, for instances
> that opt in through the new ctx_restore configuration flag.

[Severity: Low]
Does this commit actually add attach-time caching?  Caching of the context
bank register values in struct qcom_iommu_ctx was already added by commit
"iommu/qcom: extract context bank programming into a helper" and commit
"iommu/qcom: support the short-descriptor pagetable format", while this
patch only adds ctx_restore and the resume replay loop.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 61e2695c96a1d..2e4c48028c74c 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -1002,11 +1005,23 @@ static int __maybe_unused qcom_iommu_resume(struc=
t device *dev)
> =20
>  	if (dev->pm_domain) {
>  		ret =3D qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, 0);
> -		if (ret)
> +		if (ret) {
>  			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
> +			return ret;
> +		}
>  	}
> =20
> -	return ret;
> +	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
> +		/* Restore context banks lost over power collapse */
> +		for (i =3D 0; i <=3D qcom_iommu->max_asid; i++) {
> +			struct qcom_iommu_ctx *ctx =3D qcom_iommu->ctxs[i];

[Severity: Medium]
Can this unsynchronized read of qcom_iommu->ctxs[i] race with child context
bank unbind and cause a use-after-free?

qcom_iommu_ctx_driver does not set suppress_bind_attrs =3D true, and child
context bank devices do not use runtime PM.  Unbinding a child device via
sysfs runs qcom_iommu_ctx_remove() without any lock or parent runtime PM
synchronization, and device_unbind_cleanup() immediately frees ctx and
unmaps ctx->base:

CPU0                              CPU1
qcom_iommu_resume()
  ctx =3D qcom_iommu->ctxs[i]
                                  __device_release_driver()
                                    qcom_iommu_ctx_remove()
                                      qcom_iommu->ctxs[asid] =3D NULL
                                    device_unbind_cleanup()
                                      devres_release_all()
  qcom_iommu_program_ctx(..., ctx)
    iommu_writel(ctx, ...)        <-- use-after-free / unmapped MMIO

In addition, qcom_iommu_device_probe() enables parent runtime PM before
devm_of_platform_populate(), and qcom_iommu_ctx_probe() publishes
qcom_iommu->ctxs[ctx->asid] with a plain store, so a concurrent resume can
observe ctx before its fields are visible.

> +
> +			if (ctx && ctx->domain && !ctx->secured_ctx)

[Severity: High]
Can ctx->domain be a dangling pointer here and cause qcom_iommu_resume() to
reprogram freed page tables into hardware?

qcom_iommu_ops sets .identity_domain but omits both .release_domain and
.release_device.  When a client device is removed (for example, unbinding
qcom-venus calls of_platform_depopulate()), iommu_deinit_device() skips
detaching the domain and calls qcom_iommu_domain_free(), which frees the
I/O page tables and qcom_domain without clearing ctx->domain.

Every subsequent qcom_iommu_resume() then writes the freed page table
address from ctx->ttbr0 into ARM_SMMU_CB_TTBR0 and re-enables translation
in ARM_SMMU_CB_SCTLR, breaking DMA isolation.  Setting .release_domain to
&qcom_iommu_identity_domain in qcom_iommu_ops would ensure ctx->domain is
cleared on device removal.

[Severity: Medium]
Can this loop race with concurrent IOMMU callbacks during system resume?

qcom_iommu_pm_ops uses pm_runtime_force_suspend() and
pm_runtime_force_resume().  When the IOMMU was active at suspend,
pm_runtime_force_suspend() increments dev->power.disable_depth while
leaving runtime_status and last_status as RPM_ACTIVE, and
pm_runtime_force_resume() calls qcom_iommu_resume() before
pm_runtime_enable().

A concurrent non-freezable kernel thread calling pm_runtime_get_sync() in
qcom_iommu_identity_attach() then sees disable_depth > 0 with RPM_ACTIVE
and returns 1 immediately without waiting for qcom_iommu_resume():

CPU0                              CPU1
pm_runtime_force_resume()
  qcom_iommu_resume()
    if (ctx && ctx->domain ...)
                                  qcom_iommu_identity_attach()
                                    pm_runtime_get_sync() -> 1
                                    iommu_writel(ctx, SCTLR, 0)
                                    ctx->domain =3D NULL
    qcom_iommu_program_ctx(...)
      iommu_writel(ctx, ...)      <-- re-enables detached CB

The same lack of locking allows qcom_iommu_resume() to race with
qcom_iommu_init_domain() updating cached register fields and with
concurrent TLB invalidation or sync operations.

> +				qcom_iommu_program_ctx(qcom_iommu, ctx);

[Severity: High]
Does qcom_iommu_resume() need to invalidate and synchronize the context
bank TLB before re-enabling translation?

Neither qcom_iommu_program_ctx() nor qcom_iommu_resume() issues a TLB
invalidation or TLBSYNC wait before writing ARM_SMMU_CB_SCTLR.  After a
GDSC power collapse, ARM SMMU v1/v2 TLB RAM contents are unknown until
invalidated, and if the GDSC did not collapse during runtime suspend, stale
entries may still be present.

Resuming DMA masters can then hit garbage or stale TLB entries, causing
erroneous translations, DMA corruption, or TLB conflict faults.  Both
arm_smmu_device_reset() and __program_context() in msm_iommu.c invalidate
the TLB before enabling translation.

> +		}
> +	}
> +
> +	return 0;

[Severity: Medium]
Should there be a register readback or barrier after programming
ARM_SMMU_CB_SCTLR before returning to resuming DMA masters?

qcom_iommu_program_ctx() uses iommu_writel() (writel_relaxed()) and ends
with a posted write to ARM_SMMU_CB_SCTLR.  Because client devices are
linked with DL_FLAG_PM_RUNTIME, a resuming master can start DMA via a
separate interconnect port before the posted write reaches the SMMU,
causing spurious translation faults or temporary translation bypass.

Reading back ARM_SMMU_CB_SCTLR (or polling ARM_SMMU_CB_TLBSTATUS after a
TLB sync) before returning would ensure the configuration is visible to
hardware first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D11
