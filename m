Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985872;
	b=brp2n76voVq7TNMbpeWoiFGwnafVetZnjoc1NKhs6Lco3F3bFXRrJ0h8NumATeckClMN
	 jVZEIlCX0iIV6IQxF4oBRHNYaC8aDbrz+ceY4LIzKEeYpUmFcqb6Fa5l8C0EqPlnp2yuT
	 YtgcOIyzG25oz+z+YBY/1FjKSKNBvOM2pVHLWOMpYff8kc7mLCCKs1e20VJHtgAGHP88G
	 rbQgY334HZLAIidclVJGUFQHlx1VfDqo0XU2hbzSTFXOcxg/lDoHca+fmZUWkPYqX3aE3
	 0nER1+KNFu1UNf0BOBLKrwP3khMrWGkYSfNr2iywJB5gv03xD0ynKs6uTDvLKOj487A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qSlG2Q9j4VObQzSsczdscTtCxi3TrAhCVDSlY0pYy9k=;
	b=now+Y0iQ8JaLVeYFJK50e7XGF4r49mTkxBjrRZfzdrFK2GqH1dabnd01fMWjN6nEgjM3
	 ad5rWmeycHmOoz7fcYO2JRIQ7yqn1lnk14LJDn7rmmMMkjdiLg56ZAE0JxlODKHew1/au
	 3SuiOBMHLTxiPGe/Kze+jAyDzsHES057mGyipehy9dFpUuFL//A1mL/PbyMDwSMWG1XWq
	 pt0/db20i2K1zSrhqEwraDmXOe1qQGju6Nyc2mnd1eger7MoTPhW3F6SnG3m58aKmc2lj
	 8MYz0rHFLViBNNg6vLm/1JqmwSGWhIorBvK5QWZTmUGHfJXkSVogKcKsBXzaGgH91wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef+NKxgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A33606A31A;
	Wed, 23 Dec 2026 00:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef+NKxgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291821F000D9;
	Wed, 23 Dec 2026 00:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985872;
	bh=qSlG2Q9j4VObQzSsczdscTtCxi3TrAhCVDSlY0pYy9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ef+NKxgVPJfGU2DuHp1D1sDjEEoJrpVnC0gITal57+jzbtHaOsjDdWyC9vQcVwLdO
	 /DJ3KLGBasdp8h0jfmKr67ixSNNwD0FzUsxYxguvRf2+UeE81zLkf+S/o5+IgX39gT
	 eyGRKsR9Z2Ux4N3r0y0lcT+JLezC83AcuYTFRxxFBW0z+MFLOvcMxPj/KeMYN5DYSq
	 9/vIaMXC+fIGzymhF7b9CqXE1ISt8XKNTF1P1GEfYZ/v2Kh9qyXxFHH6liIe6a8t1Q
	 jy1vqKuBRAFURHVMnr1w+gyuzD43MVHOpUz4aWeV+TXEy0Kgw3+RUCqDxXJJqIltBM
	 25Jl2ooBl8bAA==
Message-ID: <sashiko-outbox-285191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/19] iommu/qcom: don't touch suspended context
 banks from the shared IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-5-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-5-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:31:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iommu/qcom: level-triggered fault IRQ livelock across
  suspend/resume
- [Medium] iommu/qcom: unflushed writel_relaxed() before pm_lock unlock
  and clock gating
- [Low] iommu/qcom: powered stays false under CONFIG_PM=3Dn, disabling
  fault IRQ
--

commit 3dc301c6cc3fa45de7bb1f608e005048e082bd41
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: don't touch suspended context banks from the shared IRQ

This commit adds a powered flag protected by a spinlock to prevent the
shared fault IRQ handler from accessing SMMU registers while the IOMMU is
runtime suspended.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 32dfbb04b002a..2277ab8263fa9 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -218,6 +220,20 @@ static irqreturn_t qcom_iommu_fault(int irq, void *d=
ev)
>  	return IRQ_HANDLED;
>  }
> =20
> +static irqreturn_t qcom_iommu_fault(int irq, void *dev)
> +{
> +	struct qcom_iommu_ctx *ctx =3D dev;
> +	struct qcom_iommu_dev *qcom_iommu =3D dev_get_drvdata(ctx->dev->parent);
> +	irqreturn_t ret =3D IRQ_NONE;
> +
> +	spin_lock(&qcom_iommu->pm_lock);
> +	if (qcom_iommu->powered)
> +		ret =3D qcom_iommu_handle_fault(ctx);
> +	spin_unlock(&qcom_iommu->pm_lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Can posted writes from qcom_iommu_handle_fault() still be in flight when
qcom_iommu_suspend() gates the clocks?

qcom_iommu_handle_fault() ends with iommu_writel() to ARM_SMMU_CB_FSR and
ARM_SMMU_CB_RESUME, which use writel_relaxed().  writel_relaxed() is not
ordered with respect to spin_unlock(), and qcom_iommu_suspend() on another
CPU writes to the clock controller rather than the SMMU:

CPU0                                  CPU1
qcom_iommu_fault()
  spin_lock(&pm_lock)
  qcom_iommu_handle_fault()
    writel_relaxed(..., CB_FSR)
    writel_relaxed(..., CB_RESUME)
  spin_unlock(&pm_lock)
                                      qcom_iommu_suspend()
                                        spin_lock_irq(&pm_lock)
                                        powered =3D false
                                        spin_unlock_irq(&pm_lock)
                                        clk_bulk_disable_unprepare()
  <posted writes reach unclocked SMMU>  <-- bus error / dropped write

A readback from the context bank before spin_unlock(&qcom_iommu->pm_lock)
would ensure the writes complete at the SMMU before clocks can be turned
off.

[ ... ]

> @@ -939,6 +956,12 @@ static int __maybe_unused qcom_iommu_resume(struct d=
evice *dev)
>  			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
>  	}
> =20
> +	if (!ret) {
> +		spin_lock_irq(&qcom_iommu->pm_lock);
> +		qcom_iommu->powered =3D true;
> +		spin_unlock_irq(&qcom_iommu->pm_lock);
> +	}
> +
>  	return ret;
>  }

[Severity: Low]
Does qcom_iommu->powered stay permanently false when CONFIG_PM is disabled?

QCOM_IOMMU in drivers/iommu/arm/Kconfig does not depend on or select PM,
and qcom_iommu_resume() is registered via SET_RUNTIME_PM_OPS(), which
compiles out under CONFIG_PM=3Dn.  Since qcom_iommu is zero-initialized in
qcom_iommu_device_probe(), qcom_iommu_fault() will return IRQ_NONE on every
fault interrupt.

Adding depends on PM to QCOM_IOMMU or handling !IS_ENABLED(CONFIG_PM) would
prevent this.

> @@ -946,6 +969,10 @@ static int __maybe_unused qcom_iommu_suspend(struct =
device *dev)
>  {
>  	struct qcom_iommu_dev *qcom_iommu =3D dev_get_drvdata(dev);
> =20
> +	spin_lock_irq(&qcom_iommu->pm_lock);
> +	qcom_iommu->powered =3D false;
> +	spin_unlock_irq(&qcom_iommu->pm_lock);
> +
>  	clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
> =20
>  	return 0;

[Severity: High]
Can clearing qcom_iommu->powered while a level-triggered fault is asserted
cause an IRQ storm and permanently disable the shared interrupt?

In-tree Qualcomm device trees configure qcom_iommu context fault interrupts
as IRQ_TYPE_LEVEL_HIGH and share a single GIC SPI across context banks (for
example, apps_iommu in arch/arm64/boot/dts/qcom/msm8916.dtsi has no
power-domains property and shares GIC_SPI 70).  While ARM_SMMU_CB_FSR has
fault bits set and ARM_SMMU_SCTLR_CFIE is enabled, the SMMU keeps driving
the line high:

CPU0                                  CPU1
qcom_iommu_suspend()
  spin_lock_irq(&pm_lock)
  powered =3D false
  spin_unlock_irq(&pm_lock)
                                      <hardirq>
                                      qcom_iommu_fault()
                                        spin_lock(&pm_lock)
                                        !powered -> return IRQ_NONE
                                        <-- level IRQ re-fires immediately

Because ARM_SMMU_CB_FSR is not cleared, the GIC re-fires the interrupt in a
tight loop until __report_bad_irq() permanently disables the shared IRQ
line for all sibling context banks, which also breaks fault termination via
ARM_SMMU_CB_RESUME on stall-on-fault contexts.  On instances without a
power-domains property, clk_bulk_disable_unprepare() only gates clocks and
does not power-collapse ARM_SMMU_CB_FSR, so a latched fault stays asserted
while powered is false.

A symmetric window also exists in qcom_iommu_resume(), where clocks are
enabled with IRQs unmasked before powered is set to true.

In addition, the commit message states that a fault left pending across
suspend is cleared when the context bank is next programmed, but
qcom_iommu_init_domain() returns early once qcom_domain->iommu is set and
qcom_iommu_resume() never reprograms context banks or clears
ARM_SMMU_CB_FSR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D5
