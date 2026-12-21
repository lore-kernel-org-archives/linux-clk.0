Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812458;
	b=y9ASKpUk+Vy834Mr7KTyl2pWVqKBHeFeADlj1ViLccparKs+wOpqNNDKJ1bnD5nHZx9f
	 vIkj9iXDLTRtR3J2x7qK6Ltaw9asSM9QGwMEBIjtDPPCZIQG7n6elW+wAJB4VuHzS1l5V
	 PVjh4R4t/P4jq0/M6HLbxfZDdzyUhiY5gQ8Zrg1BgMP5IR9oAtWA2UsCIm2NFxDjU4zAK
	 z3OJDN3srPRpF4PUzxnlUDoMRiOkDKDdLwC/WQoDWJnWKAhYiv8JZuCFwVjt1zUhklUvT
	 66Uh5hgBFuIdpqQ8ZOQrbKOvRLhdjirrolX8NSjiUXkWxxdk5SnDkQJE4n9Ua2oU7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3wV81EyOK09/i4r5nj3it68vVg4aws84gpoM1RyqoDc=;
	b=ibNE40dDOhgEUUsMTl5y18/VaI3xV5sdYZkkG4VDgyyHmLeEsjUaZFUbZPQ1lQKXDm8A
	 B2fLk010N2y86XmsUYqyVxV5viqFNffxp31skqlfm238A/sSHJxPaxysfIbMpqntabHtk
	 OYJ0LvfN5+IsVgpAKIPCFe7LG4ByVPAVC+2mclwm5acfllOsFkKhFs86EsmPxbW1Yfg4m
	 mS7XbmKyksJEZeOQvr4VMSf+Xo6uVUt5TCdIHXafGnEnkeg/Z/DZ5stjC72USmyxSXjRE
	 z4rpym2hM8R1wF+hn/cj75JxrNo3Phr8CKoKdSUTWj4HQIY4pv7gcjtgpvGDoPYyv/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO7N10uh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A047D606A31A;
	Mon, 21 Dec 2026 00:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO7N10uh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E691F000D9;
	Mon, 21 Dec 2026 00:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812458;
	bh=3wV81EyOK09/i4r5nj3it68vVg4aws84gpoM1RyqoDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CO7N10uhHtN3SQHO/z/SlZrOLqF1WujwmiXp2oNCb5Du2aYthFITKr1ANB/79iLEy
	 GINpmX0hnbi9yZMtl2hsiHSs2hQCg1/1pWTHMzum915Ss8nnr++b9k5MvagpDsqz57
	 cyLt2uuJXPb9mt2eyzbtoo+f18uI+JkVu7gfCvd+3bgkpuT5ZiugtIDlafm1BxpqvL
	 FsnyciSzU0yOdoEU70YuDdvmVj1q1QCsjf25HFLCVRTFAMbGnAkrssDcUisWLhGav4
	 pWqLG0/T47QJWeiPftQNKW3bZ5pNrcpweHEQe5x1Q2olYC60qVvocAqn/q6NM3yABm
	 d7zUOsIHjgLjQ==
Message-ID: <sashiko-outbox-280740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/18] iommu/arm-smmu: add support for the MSM8974
 GPU SMMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-16-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-16-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:20:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/arm-smmu: MSM8974 GPU SMMU neither selects ARMv7s nor
  disables LPAE
--

commit 31e3634a68deaa79f824bb8d1237c82b474acf40
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

iommu/arm-smmu: add support for the MSM8974 GPU SMMU

This commit adds an arm-smmu implementation driver for the MSM8974 GPU
SMMU to handle its global space size quirk, reset-time BFB register
programming, context interrupt index, and access flag fault quirk.

> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c b/drivers/iomm=
u/arm/arm-smmu/arm-smmu-qcom-v1.c
> new file mode 100644
> index 0000000000000..8ec2998e8f166
> --- /dev/null
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
> @@ -0,0 +1,138 @@

[ ... ]

> +static const struct arm_smmu_impl qsmmu_v1_impl =3D {
> +	.read_reg =3D qsmmu_v1_read_reg,
> +	.reset =3D qsmmu_v1_reset,
> +	.init_context =3D qsmmu_v1_init_context,
> +	.write_sctlr =3D qsmmu_v1_write_sctlr,
> +};

[Severity: Medium]
Can this silently configure broken LPAE page tables when
CONFIG_IOMMU_IO_PGTABLE_ARMV7S is disabled?

arm_smmu_device_cfg_probe() sets ARM_SMMU_FEAT_FMT_AARCH32_L for SMMUv1,
and neither CONFIG_ARM_SMMU nor CONFIG_ARM_SMMU_QCOM selects
IOMMU_IO_PGTABLE_ARMV7S.

Without a cfg_probe callback clearing ARM_SMMU_FEAT_FMT_AARCH32_L,
arm_smmu_init_domain_context() falls back to ARM_SMMU_CTX_FMT_AARCH32_L
instead of failing with -EINVAL.  Because SCTLR.AFE has no effect in LPAE
mode, GPU DMA translations then raise access flag faults.

Even with CONFIG_IOMMU_IO_PGTABLE_ARMV7S enabled, leaving
ARM_SMMU_FEAT_FMT_AARCH32_L set causes arm_smmu_device_cfg_probe() to
advertise unsupported LPAE page sizes (SZ_2M | SZ_1G) in
smmu->pgsize_bitmap.

Clearing ARM_SMMU_FEAT_FMT_AARCH32_L in a cfg_probe callback and selecting
IOMMU_IO_PGTABLE_ARMV7S for ARM in CONFIG_ARM_SMMU_QCOM would prevent the
fallback and fix the advertised page sizes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D16
