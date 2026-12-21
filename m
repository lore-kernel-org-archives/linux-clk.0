Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812464;
	b=TWdRSe2M7xhJwhkKptx48LjC3d9Xq0jgN/JE7tUePSto0sjb8bs+iekopBZKUCE5JLlV
	 q8RDrCP7gyenV3Hl+WdesjwnCusrd+1kl9yfmnJ57hRu/TjC2upTFZGw4XGrBk1/qy17J
	 0vB2Cn/O3aA32XVMGUbfi9LS5Zf00Zd22PFPMcUdS6Ig5xqyznEGeVFqznSCy1f8kg8eS
	 FGsFS/AGtcM/s+RuNMYoWtvahxijjTmHHKd1eMLDiUm1whmZjvFzISBqwJM+CLKUV85cv
	 H+1Xd9s7Ty8UwMKVmRcc34aNPtkkAUWmWJa7IyptrbQPERqLXR3zpK5CSQTEPEKKPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rJr5LMf+LebN0YJDH3D01p4/zkGvwwLqhuu6miuxHa0=;
	b=UhdqGe4sukDBVTEPAbmq4+lz8AvxZO0sjehJnJ2ibsmW5GiPy0aDW+CH4fXbovwDjzyy
	 q4chLPGA4Hr0M+d6kmXCNXGN9t9DZcBdFzcp88BkX3U28UNPOIahap30Yeh4Cpq9rG8bi
	 JYk6/CCkHTZaDXFf0Bi7yX0InKGwN1SS0Qsx6QGlxYedWw3TY8XhJvudbAn+PaESEfDW5
	 OBHv4K/UbWA4He2jUupJj15HXudJItr3oDVD3k5ooj11+cbZl2PfWc/6xwwcgQ0K0MdL9
	 wES09DrjnDHGVRZDh9Y1WFmOOpJWUTJeYd1E1IgEyjMU2E6wxRfwjDHgOrBz4hFwO5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9Kw+gv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8533A606A31A;
	Mon, 21 Dec 2026 00:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9Kw+gv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78811F000DB;
	Mon, 21 Dec 2026 00:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812464;
	bh=rJr5LMf+LebN0YJDH3D01p4/zkGvwwLqhuu6miuxHa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n9Kw+gv2s7sLaDU59I2HktPEchrbXllSV3Us8qIvWSHZQK5ULNynyfhaoaFcN1WXZ
	 6noILmBTo7Ww8stIkhy/7DlhqND0T3HSE8USdkLeByrPWTGCqMQ2akth2RXLUJHsmj
	 /GSvIeR9HqKiRF0zXN/N0wPMN+qvJoQ/5KGf+3j/fWtngY4YSF9aSDFmkyeNJHQ+BO
	 kihrzkLJwdJSU/I6Aj7/fO6F3w+PQUNh/c1wHX9jesc6eKAt0ypL8taguBLx3A0uM6
	 rdzM0P0UfUPnoSlxtTHlPxIA8nlVGvOEtqAXdsWnfV/l/IOCEQ7qntWwn3bVs2P2ZH
	 ZhRQdSBa91/SQ==
Message-ID: <sashiko-outbox-280741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/18] iommu/qcom: add the MSM8974 instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-15-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-15-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:21:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/qcom: missing micro-MMU halt and lock when disabling
  context banks
--

commit 1642724f7c08395b8a0c2e537f2b9f7256802e8e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/qcom: add the MSM8974 instances

This commit adds per-instance configurations and OF match entries for the
MSM8974 MDP and Venus IOMMUs, including BFB register tables and enabling
micro-MMU halting, short-descriptor pagetables, and context restore.

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 640e8d4e3952b..811704f728d7a 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -1127,9 +1127,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops =
=3D {
[ ... ]
> +static const struct qcom_iommu_cfg msm8974_mdp_cfg =3D {
> +	.halt =3D true,
> +	.no_stall =3D true,
> +	.fmt =3D ARM_V7S,
> +	.no_afe =3D true,
> +	.ctx_restore =3D true,
> +	.bfb =3D msm8974_mdp_bfb,
> +	.num_bfb =3D ARRAY_SIZE(msm8974_mdp_bfb),
> +};

[Severity: Medium]
Should disabling context banks also hold qcom_iommu->halt_lock and halt the
micro-MMU?

msm8974_mdp_cfg and msm8974_venus_cfg are the first instances to set
.halt =3D true.  qcom_iommu_program_ctx() holds qcom_iommu->halt_lock and
calls qcom_iommu_halt() / qcom_iommu_unhalt() around context bank writes.

Both qcom_iommu_identity_attach() and the out_disable_ctx unwind path in
qcom_iommu_init_domain() clear ARM_SMMU_CB_SCTLR directly without taking
qcom_iommu->halt_lock or halting the micro-MMU.

On device detach or unbind, this can race with in-flight DMA or concurrent
programming of a sibling context bank, risking translation faults, bus
errors, or a micro-MMU hang.  A small helper that takes halt_lock and
halts/unhalts around the ARM_SMMU_CB_SCTLR write would cover both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D15
