Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986386;
	b=KDGdmQpJDIUh1IcNgD55HZMP9skglUPi305IsbS6wMLWt9Knb11kJt+k/Vgixt3wYUTR
	 nrEVy+TcNDpy1Id8tEypj4rJsqYFTGj3Qb6gKj6VznVkvWfpXDLkFV/OGZ/uqj6FAtQY7
	 vm/IhHwyIW9jK55M5RUrl0i1NI0IqlbSVw5lAYI+lHUKUKlYliESCg0IcjgN/2LkLfSSe
	 QAy3q73BKtwh/ho3NvO5KvkEkg0NvW7SvJWrtydhlWtwYBaKbm9GOnSMFrhgQMqtiBLNp
	 4pt4Zsk1iHXYIhYBCm0gYZZFPch2sFahIoAXjLCZmxAHtsUS8eC+cxHuQxYppwtrbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r7u2rccS+h3TTTHLkTiifkfWvdjtacZ2NBSsDYAfrAc=;
	b=BDTlyDuYv3GV48aHLcXiJs+aNbHC5WKLbPSErMYJQ5I1FxqehgNU+kO6GCAlt0pASv1d
	 x+v1L4o1Yf8LAvGLCETmKiadp7B7O1MXIlcLRh0y2ijor2siKUUyduq4MokDfruGe/L4T
	 IwL1zNkU/LCc01LFt+JrS67Z3hk9XMv5fIi8aylnjzkOzTSzbCvwlX39PLIYwTb2G1tse
	 bFnvrvAEuMjyndm+1AP8EQaTxmcvZnbiCiwl9C9qODtqo2ZWPgjKHSuD0DRyUZFjm8PoK
	 EupoY2ss9/IXuXdC/1v5ZzlDtTQnAfpwHz+s+2d9RC/JjRlbS/v3UPNkly+zae7VMhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNpqgjQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35480606A31A;
	Wed, 23 Dec 2026 00:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNpqgjQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84EB81F000DC;
	Wed, 23 Dec 2026 00:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986385;
	bh=r7u2rccS+h3TTTHLkTiifkfWvdjtacZ2NBSsDYAfrAc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XNpqgjQEbUuDFK9lmCo/78jjTfXgD8X0J6if0ZaHhRfIIYsLXa/TcW9ZW6hgJ6nyS
	 fpexQw5rquj5jl7ARBM+zE3ZsneShbshUsm9Mzy+c3/hr9jlH0DtVkfdZZWyiHSTlh
	 75fVuBeUPczuV8JdiIxjJu6nlEIpGQR9N4UTgH5naU22Kr9cW0WM/sYP14VSSJbLP6
	 zHTesSUi4pmvcg5oZWzV+HVnz8dOrFMG5OwH6K6j3hs9zXzpEGPpNBJ1tA5/4Gs9co
	 /0u0tWGdZhTRQ+W0t7fYR77Yh92951OYRr+UwM9e7sPLM4hqATtP8einTnczFVcywT
	 FzUOjP0KEZwjQ==
Message-ID: <sashiko-outbox-285212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/19] iommu/qcom: restore context bank state after
 power collapse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-12-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-12-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:39:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] iommu/qcom: unsynchronized ctxs[] updates race with
  qcom_iommu_resume()
- [Medium] iommu/qcom: attach/detach MMIO races clocks and SCM in
  suspend/resume
- [Medium] iommu/qcom: TLB callbacks race qcom_iommu_resume() during
  force resume
- [Medium] iommu/qcom: qcom_iommu_program_ctx() uses TLBIASID instead of
  TLBIALL
- [Low] iommu/qcom: unconditional TLB invalidation in
  qcom_iommu_program_ctx()
--

commit a2c0ff7f4ff55f20f22538d532d6ca0d321a9db2
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: restore context bank state after power collapse

This commit adds a ctx_restore flag and a cb_lock mutex to replay cached
context bank register state and invalidate the TLB on runtime resume
after GDSC power collapse.

> The TLB contents are unknown after the collapse, so invalidate the TLB
> of the context bank before enabling translation again, as the
> downstream driver does. Attaching a domain needs no such invalidation:
> freeing the page tables of the previous domain already flushed the TLB
> of the context bank.

[Severity: Low]
Does this match what the code does?  qcom_iommu_program_ctx() now
unconditionally issues ARM_SMMU_CB_S1_TLBIASID and
qcom_iommu_ctx_tlb_sync(), and qcom_iommu_init_domain() calls it on every
domain attach across all instances, including legacy ones with cfg =3D=3D N=
ULL.

Should the commit message state that attach also invalidates the TLB, or
should the invalidation be restricted to the resume path?

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 820051d6b6c7f..2bcb5fb8839ef 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -282,8 +291,19 @@ static void qcom_iommu_program_ctx(struct qcom_iommu=
_dev *qcom_iommu,
>  	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
>  	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
> =20
> +	/*
> +	 * The TLB contents are unknown after a power collapse. The ASID
> +	 * registers are more than 1K away from TLBIASID, so order them
> +	 * explicitly before invalidating by ASID.
> +	 */
> +	mb();
> +	iommu_writel(ctx, ARM_SMMU_CB_S1_TLBIASID, ctx->asid);
> +	qcom_iommu_ctx_tlb_sync(ctx);

[Severity: Medium]
Is ARM_SMMU_CB_S1_TLBIASID enough to scrub unknown TLB contents after a
power collapse?

Under ARM SMMUv1/v2, TLBIASID only invalidates non-global (nG=3D1) entries
matching the given ASID and leaves global (nG=3D0) entries intact.  If the
TLB powers up with unknown valid entries that have nG=3D0 (or firmware left
global entries behind), subsequent DMA can hit stale or corrupt
translations.

Using the stage-1 context bank TLBIALL register (offset 0x618) would
invalidate all entries for the context bank regardless of nG or ASID.

[ ... ]

> @@ -1006,6 +1036,7 @@ static void qcom_iommu_device_remove(struct platfor=
m_device *pdev)
>  static int __maybe_unused qcom_iommu_resume(struct device *dev)
>  {
>  	struct qcom_iommu_dev *qcom_iommu =3D dev_get_drvdata(dev);
> +	unsigned int i;
>  	int ret;
> =20
>  	ret =3D clk_bulk_prepare_enable(CLK_NUM, qcom_iommu->clks);
> @@ -1014,17 +1045,29 @@ static int __maybe_unused qcom_iommu_resume(struc=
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
> -	if (!ret) {
> -		spin_lock_irq(&qcom_iommu->pm_lock);
> -		qcom_iommu->powered =3D true;
> -		spin_unlock_irq(&qcom_iommu->pm_lock);
> +	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
> +		/* Restore context banks lost over power collapse */
> +		mutex_lock(&qcom_iommu->cb_lock);

[Severity: Medium]
Can domain attach or detach still access context bank registers while
clocks are off or before qcom_scm_restore_sec_cfg() completes?

qcom_iommu_pm_ops uses pm_runtime_force_suspend() and
pm_runtime_force_resume().  When the SMMU was active before suspend,
pm_runtime_force_resume() runs qcom_iommu_resume() while
dev->power.disable_depth > 0 and runtime_status =3D=3D RPM_ACTIVE, so
pm_runtime_get_sync() in qcom_iommu_attach_dev() and
qcom_iommu_identity_attach() returns immediately without waiting:

CPU0                              CPU1
pm_runtime_force_resume()
  qcom_iommu_resume()
    clk_bulk_prepare_enable()
                                  qcom_iommu_attach_dev()
                                    pm_runtime_get_sync() /* returns 1 */
                                    qcom_iommu_init_domain()
                                      mutex_lock(&cb_lock)
                                      qcom_iommu_program_ctx() <-- races
    qcom_scm_restore_sec_cfg()
    mutex_lock(&cb_lock)

The same race occurs against clk_bulk_disable_unprepare() in
qcom_iommu_suspend(), which does not take cb_lock, and both callers also
ignore pm_runtime_get_sync() failures.  This can cause unclocked MMIO
accesses or register writes that fail or get overwritten by SCM restore.

> +		for (i =3D 0; i <=3D qcom_iommu->max_asid; i++) {
> +			struct qcom_iommu_ctx *ctx =3D qcom_iommu->ctxs[i];
> +
> +			if (ctx && ctx->domain && !ctx->secured_ctx)
> +				qcom_iommu_program_ctx(qcom_iommu, ctx);
> +		}
> +		mutex_unlock(&qcom_iommu->cb_lock);
>  	}

[Severity: Medium]
Can this loop hit a use-after-free on ctx and an unmapped ctx->base if a
child context bank device is unbound concurrently via sysfs?

qcom_iommu_ctx_driver does not set suppress_bind_attrs, and
qcom_iommu_ctx_remove() clears qcom_iommu->ctxs[ctx->asid] without
holding cb_lock right before device_unbind_cleanup() runs
devres_release_all():

CPU0                              CPU1
qcom_iommu_resume()
  mutex_lock(&cb_lock)
  ctx =3D qcom_iommu->ctxs[i]
                                  __device_release_driver()
                                    qcom_iommu_ctx_remove()
                                      ctxs[ctx->asid] =3D NULL
                                    devres_release_all()
                                      /* frees ctx, unmaps ctx->base */
  qcom_iommu_program_ctx(ctx)     <-- use-after-free / unmapped MMIO

qcom_iommu_ctx_probe() also publishes qcom_iommu->ctxs[ctx->asid] without
cb_lock after parent runtime PM is already enabled.  Taking cb_lock around
ctxs[] updates in qcom_iommu_ctx_probe() and qcom_iommu_ctx_remove() (or
setting suppress_bind_attrs =3D true) would close the race.

[Severity: Medium]
Do TLB invalidation and sync callbacks race with this restore loop during
pm_runtime_force_resume()?

qcom_iommu_unmap(), qcom_iommu_flush_iotlb_all(), qcom_iommu_iotlb_sync(),
and qcom_iommu_domain_free() do not acquire cb_lock.  Because
pm_runtime_force_resume() invokes qcom_iommu_resume() while
dev->power.disable_depth > 0, pm_runtime_get_sync() in those paths returns
immediately when the device was active before suspend:

CPU0                              CPU1
pm_runtime_force_resume()
  qcom_iommu_resume()
    mutex_lock(&cb_lock)
    qcom_iommu_program_ctx()
      iommu_writel(SCTLR, 0)
                                  qcom_iommu_flush_iotlb_all()
                                    pm_runtime_get_sync() /* returns 1 */
                                    qcom_iommu_tlb_inv_context()
                                      iommu_writel(TLBIASID) <-- races
                                      qcom_iommu_ctx_tlb_sync()
      iommu_writel(TLBIASID)
      qcom_iommu_ctx_tlb_sync()

Concurrent TLB invalidations and TLBSYNC/TLBSTATUS polls while
qcom_iommu_program_ctx() clears SCTLR and reprograms the context bank can
cause TLB sync timeouts or leave stale TLB state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D12
