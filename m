Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986325;
	b=NCDCmJpk7xZTZnLfQG164eD7uDznG5K/mqL4ha8gzGLXECRSLlzxE3fF6yat1mU3pmIC
	 jrDoBOrdXBJxysahyHZ5mq3WkkYVi3fSaxnj+hv72iTkxWg62UDv0IGnkpRwhVKgtDd9N
	 iBNPoerAS0ec2AKSHrsQEEWX7BV1i0c+o2ykASyrPztFy+OhIBbl30904CeWDFZRKswZ3
	 X7hpWYc465dtUYLa5wEXbqEEgcLOVpvnuE1APZA752w8pyD6JvdqZUbw/u2GYy/egkgu3
	 0Gs3J3xNXjwU922lb4YwMWbZLOMTMH52zkawCgl9WNJT064lXpnbni+mTGTSiyBT3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eZ+i8NIrDJNbZRbzndthlpNNmTZw6YmmE+slZKpor+w=;
	b=h7LVRTE0fxlbGfteSh83lO1ug7UvZ/UpC9MOsWU+5eWDAdyO5zC9FamkNCDLSjWg3iAD
	 byEr+Tmj3sRmchJyZLV3hZuJev6F1Ig6Lnsflkcv3xSHK/4G5rTVr4RDnWu6zJghkX2X2
	 s44QTR35rzfFWnOqpVBdQxmJhbjUafFW8nBRbDy9MyRXZ9zvuOlqOriYE2gfJ2mU1bTRc
	 phDmxuwDxkP50KFDKA+hbUO5Jt4khuUgJ8/4vbGI/CBSiP80TipX4OQrh7J7sa4Drz40p
	 hGGuEjyk7Q7Ad7JWU+cXiVARALQ1COPvffWkkku4HRWmzJupRKenBfrTqoumz+TWtvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGu24KKv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216CD606A31A;
	Wed, 23 Dec 2026 00:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGu24KKv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55EB1F000D9;
	Wed, 23 Dec 2026 00:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986325;
	bh=eZ+i8NIrDJNbZRbzndthlpNNmTZw6YmmE+slZKpor+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iGu24KKvzDR2r3uB3ADIpaLZwyiU6ubBmm2jYwEcUz7YwRVQiJbk7JXx3Zen38Yj+
	 +wGtmn2Y63lsJmnZSIN/BTBqD+0P3dbcoZKO2d1VRYNutYWlDtWWeBjzTlzC2kYRHQ
	 ds5YRm7GxuzK/tXNJpFIpWKtHQrK9ZxHX2bcxoXhPW3WGzTwQHmWGg1GKLEBEO+WA1
	 2ah0jZJpSUKuhPuvHJjt7JDDE0ZR1Z9TZPrS55eGvlJYdAPIuK36sTxMEtO5vlTmEc
	 SgEQxtGrjBtmMx+lchpFCOd3i1Ja3/FFY+o4LPbLK3ua+eaQ1w2yEIdMRoJ9e23J1W
	 nNh0CIEpi4Fyw==
Message-ID: <sashiko-outbox-285211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/19] iommu/qcom: add the MSM8974 instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-16-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-16-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:38:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iommu/qcom: unlocked ctx removal in qcom_iommu_ctx_remove()
  races resume
- [Medium] iommu/qcom: qcom_iommu->powered set after ctx restore in
  qcom_iommu_resume()
- [Medium] iommu/qcom: missing mb() before qcom_iommu_unhalt() in
  identity attach
--

commit 31b208c09f33157d0f6a6a14381d53ee3d3d568a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: add the MSM8974 instances

This commit adds the MSM8974 MDP and Venus IOMMU configurations and OF
match entries, enabling micro-MMU halting and context bank restoration
across power collapse.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 09742d3e3afc1..c724262d769d4 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -1175,9 +1175,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops =
=3D {

[ ... ]

> +static const struct qcom_iommu_cfg msm8974_mdp_cfg =3D {
> +	.halt =3D true,

[Severity: Medium]
Can qcom_iommu_unhalt() overtake the ARM_SMMU_CB_SCTLR write in
qcom_iommu_identity_attach() now that halt is enabled?

qcom_iommu_identity_attach() calls iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0)
and then qcom_iommu_unhalt() with no barrier between them.  Both helpers
use relaxed MMIO accessors on separate mappings (ctx->base and
global_base), so on ARMv7 the unhalt write can reach hardware first and
resume translation against a domain whose page tables are about to be
freed.

qcom_iommu_program_ctx() already has an mb() before qcom_iommu_unhalt().
Adding mb() before qcom_iommu_unhalt() in qcom_iommu_identity_attach(), or
inside qcom_iommu_unhalt() itself, would order both paths.

> +	.no_stall =3D true,
> +	.fmt =3D ARM_V7S,
> +	.no_afe =3D true,
> +	.ctx_restore =3D true,

[Severity: Medium]
Can unbinding a child qcom-iommu-ctx device via sysfs cause a
use-after-free in qcom_iommu_resume() now that ctx_restore is enabled?

qcom_iommu_ctx_driver does not set suppress_bind_attrs, and
qcom_iommu_ctx_remove() clears qcom_iommu->ctxs[ctx->asid] without taking
qcom_iommu->cb_lock:

CPU0                                CPU1
qcom_iommu_resume()
  mutex_lock(&qcom_iommu->cb_lock)
  ctx =3D qcom_iommu->ctxs[i]
  qcom_iommu_program_ctx(..., ctx)
    qcom_iommu_halt()  /* sleeps */
                                    __device_release_driver()
                                      qcom_iommu_ctx_remove()
                                        qcom_iommu->ctxs[asid] =3D NULL
                                      devres_release_all()
                                        /* unmaps ctx->base, frees ctx */
    iommu_writel(ctx, ...)  <-- use-after-free / unmapped MMIO

Once qcom_iommu_ctx_remove() returns, devres frees ctx and unmaps
ctx->base while qcom_iommu_resume() is still programming that bank,
resulting in a use-after-free and an unmapped MMIO write.

Taking cb_lock in qcom_iommu_ctx_remove() (and qcom_iommu_ctx_probe()), or
setting suppress_bind_attrs on qcom_iommu_ctx_driver, would prevent this
race.

[Severity: Medium]
Can a context fault during qcom_iommu_resume() trigger an unhandled
level-IRQ storm now that ctx_restore is enabled?

qcom_iommu_resume() runs the ctx_restore loop before setting
qcom_iommu->powered =3D true, so qcom_iommu_program_ctx() enables fault
interrupts and unhalts the micro-MMU while qcom_iommu_fault() still
ignores IRQs:

qcom_iommu_resume()
  qcom_iommu_program_ctx()
    iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr)  /* CFIE =3D 1 */
    qcom_iommu_unhalt()
  <hardirq>
    qcom_iommu_fault()
      if (qcom_iommu->powered)  /* still false */
      return IRQ_NONE           <-- FSR not cleared; level IRQ re-fires
  qcom_iommu->powered =3D true    /* never reached */

If a restored bank faults before the loop finishes (for example while a
later context bank is being restored), the level-triggered interrupt
re-fires on return from hardirq until the IRQ core permanently disables
the line.

Setting qcom_iommu->powered =3D true under pm_lock before entering the
ctx_restore loop would close this window, since clocks and secure state
are already restored by that point.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D16
