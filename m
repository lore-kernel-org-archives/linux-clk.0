Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985944;
	b=oSWdkW9jid+JH5duEbtfZ/H9otNMAn75Udylds2mgRbG05WN5eZGMF2+80kvd16+iu/1
	 8cXYDj+EoT9vgQAuusu1cVuazKT/r9biOlm8hGVZnZkcnaMM3yyPySuIyQQkxnnLHEzVv
	 hilEeCyR22q6KTPkpyoUDHa1IvtXC25iPQxTcECxT0vqxSk9j37ft9ZHtRnDjGGQ47J6o
	 fn30h6zRgfpJz9c1u63X58mw8NenbLHC5MTGpsM5Ca3MGK6yrD2Kc2MURCIotjQzBmiCl
	 wDfrqYQ17NrIhgVTnk5zLGuO+GWoUF8AZODa++WuJFyE78vQe4Z1L91P7rrlOC1Vecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tl8bofgvd8taRoyZiyuglRH75M8PLVdUlOgmrksBYfQ=;
	b=J0mWLxQjvvUX9nDJ3zpqRqo38qbSeYoKmMmOX806z1hoBXB3YyIlEdQuQ9ervJiBYPDh
	 zO6KT8KSCO5xeq07HnbW3mtMmLTcVRelX3P0D4fhtWHz8xJAu0qJ+6vydkbMumQsiIZpo
	 hY03+jV3fhyXLA7rd4nUp5WFZ0NXEh55VPHCpIYqzmgJ6xch8qHnxLNjWdjYat8WjsKpc
	 wfCW4xIF+2jwQteOP26M5W7y1Bok8KtMTe/Wy88AyisHibQF0/+Q0bBs/tytDq94+1Paj
	 246qNjwsvjf3NQNX9KPx/N512GxqUIgFV9cziRgKWPbmVLf3jidOXdaHswXVR+OuzgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jp40VICi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721D8606A31A;
	Wed, 23 Dec 2026 00:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jp40VICi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB271F000D9;
	Wed, 23 Dec 2026 00:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985944;
	bh=tl8bofgvd8taRoyZiyuglRH75M8PLVdUlOgmrksBYfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jp40VICiJAVLLOnb2hQ/wR8nvEtNoaKiagcsqDWT2cfnGGFf5NKNKC4WwCE6EG69G
	 NzYa6ELR/Cyv7f3GEDGjsb2g2EYC4hJsK/McmAlbz9XP8SQXJ/jtqEhSo0ENXqXiyI
	 62tNTR7Vje19TqdXHExlP7skjfudn55rDagEwT7qIWz3EGpUS7MADuRt3uUcEt1XCR
	 N2PkynGipgBCMDNwamwZZXqj0osDfIiP4kdH7SnSf9mpoMGEaRkA11SNODbx7VGcy/
	 BHWI7WSkbK2Ffqx7IlN4d+W527kPAfBlhAz5dYZ6AIjzX2x8WyyNLQx0rgrttG4xn2
	 0YmdAumREH/KQ==
Message-ID: <sashiko-outbox-285194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/19] iommu/qcom: detach the context banks when a
 device is released
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-7-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-7-4a3c5e71e61f@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 00:32:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iommu/qcom: unclocked MMIO on release_domain attach during
  remove/probe unwind
- [Medium] iommu/qcom: qcom_iommu_identity_attach() writes SCTLR on
  secured contexts
- [Low] iommu/qcom: spurious WARN_ON in qcom_iommu_identity_attach() on
  probe unwind
--

commit b4fb1739fd8fb59c85dd784197d23a589ce27dec
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: detach the context banks when a device is released

This commit sets qcom_iommu_ops.release_domain to
qcom_iommu_identity_domain so the IOMMU core attaches the identity
domain before releasing a client device.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 26a8a94c64b0b..841d09838c971 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -640,6 +640,7 @@ static int qcom_iommu_of_xlate(struct device *dev,
> =20
>  static const struct iommu_ops qcom_iommu_ops =3D {
>  	.identity_domain =3D &qcom_iommu_identity_domain,
> +	.release_domain =3D &qcom_iommu_identity_domain,
>  	.capable	=3D qcom_iommu_capable,
>  	.domain_alloc_paging =3D qcom_iommu_domain_alloc_paging,
>  	.probe_device	=3D qcom_iommu_probe_device,

[Severity: High]
Can this perform an unclocked MMIO write to ARM_SMMU_CB_SCTLR when the
IOMMU driver is unbound?

qcom_iommu_device_remove() suspends the device and disables runtime PM
before unregistering the IOMMU:

drivers/iommu/arm/arm-smmu/qcom_iommu.c:qcom_iommu_device_remove() {
	pm_runtime_force_suspend(&pdev->dev);
	iommu_device_sysfs_remove(&qcom_iommu->iommu);
	iommu_device_unregister(&qcom_iommu->iommu);
}

With release_domain set, iommu_device_unregister() invokes
qcom_iommu_identity_attach() for client devices attached to a paging
domain.  Because runtime PM is disabled, pm_runtime_get_sync() never
runs qcom_iommu_resume() and its return value is ignored.

iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0) then runs with the clocks gated,
causing a bus error, SError, or hang (and the same happens on the
qcom_iommu_device_probe() error path if pm_runtime_resume_and_get()
fails).

Unregistering the IOMMU before pm_runtime_force_suspend() and skipping
the MMIO write when pm_runtime_resume_and_get() fails would avoid this.

[Severity: Medium]
Does qcom_iommu_identity_attach() write ARM_SMMU_CB_SCTLR on secured
context banks during device release?

For qcom,msm-iommu-v2-sec contexts, qcom_iommu_ctx_probe() sets
ctx->secured_ctx and qcom_iommu_init_domain() skips all context bank
register writes because non-secure Linux cannot program them.

Setting release_domain now routes every device teardown through
qcom_iommu_identity_attach(), which unconditionally calls
iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0) and risks a hypervisor trap, bus
error, or SError.

Guarding the iommu_writel() with if (!ctx->secured_ctx) while still
clearing ctx->domain and synchronizing ctx->irq would match
qcom_iommu_init_domain().

[Severity: Low]
Can this trigger a spurious WARN_ON(!qcom_domain->iommu) in
qcom_iommu_identity_attach() when initial default-domain setup fails?

If qcom_iommu_init_domain() fails during __iommu_probe_device(),
qcom_domain->iommu stays NULL, but __iommu_group_set_domain_internal()
still sets group->domain because IOMMU_SET_DOMAIN_MUST_SUCCEED is used.

The unwind path then calls iommu_deinit_device() ->
qcom_iommu_identity_attach() with old pointing to that uninitialized
domain, hitting WARN_ON(!qcom_domain->iommu).  Returning 0 when
!qcom_domain->iommu would avoid the extra warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm8974-io=
mmu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com?part=3D7
