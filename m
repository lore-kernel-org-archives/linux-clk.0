Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811891;
	b=czB5LsVeUa9R/3/z76VLLF3TDtZ2Rd/zDdI3SUf2sQns+75z+tJNRckwNDk9JWVfuNO/
	 Gy7Z2WSJBu4EKaNrYOb+cbCKlT/Xki1LYouYyLuR7d57CpzBl2+gxIR8SNtmNVNz2hzgo
	 GGjfz/oM/9QnyXSpVm1LwqKTgTaWH4Ft5KxVPOV8zui1AXkd+WCaz3MocY7CJ7bniWMiQ
	 W8Z5byzioozU9VNRk5VwP0PpThHJ5TD688lzD9geBQSos8UkmV2Qu2x8iIN3hQ/fd/7kH
	 jqoPm3suY23KRNiow4TkD3wCC6ijST+BeKOzHEmv4rW0QULVG2KCg4dfBac9fSO40WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3NsT1bATPZcO8q6PzP4rbUz3Pd3ZH8PYpqlIf/UyA0U=;
	b=UtfOTzMbUTxPNj9VOV5CEDJQyFN44cQsHHNvyWQVdIjZDM5U/+gBqXW7rWUY5SRn/3FD
	 +ftbzLtIYEX+CIRe6H77RF09tNXMrdmVEiAzvEgl8Uh5rWn42Tf9l6leGIoGtVm+8QhND
	 CNvEhUc/fqIfCaxBqja0eWvWZI3nn8C2+bY6hOwG81thetKEtmKqr6n16Nutqmv1m820p
	 Q+5G+U8WEGoHt06a+wnE4ZytqCe1U4hxaTdMM82UwpNKvnxlY4WhjJhlBjYaeFPWfqKTd
	 +dmMYah9g78NBu5ACVPRY93w2IIW/pnQ09d4d/bJ3OG+n/qqscNpf00CkYend3zZlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rix8tytR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28478606A31A;
	Mon, 21 Dec 2026 00:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rix8tytR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CB21F000D9;
	Mon, 21 Dec 2026 00:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811891;
	bh=3NsT1bATPZcO8q6PzP4rbUz3Pd3ZH8PYpqlIf/UyA0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rix8tytRQB79S7FMMvAc2BRYzh/fRJOl+xqK38LcTjqFhRLttA7f7dEam9oz/dsk/
	 J7crVSkYHWQUBMJ7CmonAXrfuV2SVYaviCqR5Pk/Zrp0amoE+qNulp6sC1qWHXcvqi
	 b4pUTRd30eLStDGdg/x6TVUNbkYhPtRyNZaCLIkG7VPjV4KSsMFDa3SqXvSw2XqXxK
	 /eo/eJTd5HeRwYkd2DuvUGH5hFDX6CDPzuODZwnB8YBvtki4Z4erjcI/zCDJVZ3qAH
	 PmYxC+jmsh14AD+jCBgugPm0oLpLbgRrReOfOp8A+wOa8gTnEl86yCeXmmNaQATClT
	 JvHpJKK8r0XSg==
Message-ID: <sashiko-outbox-280729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/18] iommu/qcom: don't touch suspended context
 banks from the shared IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-5-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-5-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:11:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iommu/qcom: level-triggered IRQ livelock when
  pm_runtime_get_if_active() fails
--

commit 5944ca4bed84ab6bbb3fdfd27c5e7377bf8b4cff
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: don't touch suspended context banks from the shared IRQ

This commit guards register accesses in qcom_iommu_fault() with
pm_runtime_get_if_active() and pm_runtime_put() so the shared fault IRQ
handler returns IRQ_NONE when the IOMMU is not runtime active.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index a54765620d23c..8a2f803dc0751 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -191,13 +191,18 @@ static const struct iommu_flush_ops qcom_flush_ops =
=3D {
>  static irqreturn_t qcom_iommu_fault(int irq, void *dev)
>  {
>  	struct qcom_iommu_ctx *ctx =3D dev;
> +	struct device *iommu_dev =3D ctx->dev->parent;
> +	irqreturn_t ret =3D IRQ_NONE;
>  	u32 fsr, fsynr;
>  	u64 iova;
> =20
> +	if (pm_runtime_get_if_active(iommu_dev) <=3D 0)
> +		return IRQ_NONE;

[Severity: High]
Can returning IRQ_NONE here livelock the CPU on a level-triggered context
fault interrupt?

qcom_iommu context fault interrupts are IRQ_TYPE_LEVEL_HIGH and stay
asserted while ARM_SMMU_CB_FSR has fault bits set.
pm_runtime_get_if_active() returns 0 whenever runtime_status is not
RPM_ACTIVE, including during RPM_SUSPENDING before clocks are gated:

rpm_suspend()
  __update_runtime_status(dev, RPM_SUSPENDING)
  __rpm_callback()
    spin_unlock_irq(&dev->power.lock)
    <hardirq>
      qcom_iommu_fault()
        pm_runtime_get_if_active(iommu_dev)  <-- returns 0 (RPM_SUSPENDING)
        return IRQ_NONE                      <-- CB_FSR stays set, re-fires

Because ARM_SMMU_CB_FSR is never cleared, the GIC immediately re-asserts
the IRQ on exit, blocking qcom_iommu_suspend() until note_interrupt()
disables the shared IRQ line.  With ARM_SMMU_SCTLR_CFCFG set, losing the
shared fault IRQ also leaves faulting DMA clients stalled indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D5
