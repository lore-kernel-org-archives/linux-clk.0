Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811592;
	b=Rgj+8fI4mj8wQV4rg8kb4xxdofN+CzSVscuMwVBBW1aPubL5uNK6uaePbWLDx21GGPmw
	 R+DpZqsPHusen7qfqtl7AqaCD9at6CQkg5AxajQ/gHDlvxMP18Nw6Hqj1kk4+Q0nEXMJ+
	 ZDJtz6qVd0eUdR7u3Bq/OpMXloUUUKxavcdZMkHeVpKS2jmyb9xsjcabeNCnmXM7xP2JF
	 TRVLUD/uqZIbOnQ2rgdlEgxmxPvzwrRVxcNOYpmiQE8U5+hPO9we4qEzbzuDsqGEZ/BW2
	 6FJIJKK9chzbQqWIE/YXM8YTeHPTQ5CqV9h/HZhzKgQ+ZAYmzlRoN9tCh1LZ+Fed7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KZT9McfpqIjVicHeuQk9j+WVoqdsaBNyfZ/i36Sl6mI=;
	b=WUDv4KZmTjV4Z2Cb4O0C+2ckwrreILzoATpQXfcf/g4OIfRp4AYBwXvc5+bzLqdqx2to
	 ALLuDkzaPx9IX4DOUU4AIaTV2NzrSDwt35wkI69JhE+4fjLQalvhEJljZujrwm4FYo0nK
	 uMC2xvNMHBb3Ja/nm3Ok2jtTmirW5w0/tTCnZJ1+J+4LYCbnEC1qqB2GKx5jcB6/W89Zt
	 eTVJykhZ6DrOnAGr9THHA07MtWSEKdgIEtLSwjOD2YcGIneJ+scdt3eptZT6QkZf6CZlC
	 n7Fa11mK/BJgqHaXYdU9krOmMRL7hifxqo0r6n0DXY2pQO/759kbhPlJmEt7sIsxAJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEG9Rvzf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD14606A33A;
	Mon, 21 Dec 2026 00:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEG9Rvzf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5FAE1F000DA;
	Mon, 21 Dec 2026 00:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811591;
	bh=KZT9McfpqIjVicHeuQk9j+WVoqdsaBNyfZ/i36Sl6mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bEG9Rvzf1Ont+qGwObjv9VACHk3B7B7BAdM1pU5HJXC3/O+u2EzomfvglzVZU9Th+
	 SI3X6SYYjNhCAFMR+xkZjs7zC6K1EoXciOaBEc8QXdzSLE7pGNFEphyEMxi/V7OTH6
	 HXumpieopJE3Hge4omrbf33+JsFg6qyI2L1pNdqdtKNzASDidxHcy1gNLeLeFSRUxK
	 EBoT8dtnuQypT3LLVKL8zXXCLvfupQwi5VnUNbrFY59G1HPOW6JypGnqPXh5uDbNwI
	 W7CEgYyg0IUhfhbNOfCYWIFFXc6oeVDjnv/Z44yNyHmKWXx4FRSMLWUzwade0aTAoM
	 jCMmFoOFwFUGw==
Message-ID: <sashiko-outbox-280721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/18] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:06:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iommu: qcom,iommu: description contradicts MSM8974
  reg access
--

commit 6df88e62ade4db6566bdcc70dd6a1f55088e5ba3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs

This commit adds the qcom,msm8974-mdp-iommu and qcom,msm8974-venus-iommu
compatibles to the Qualcomm legacy IOMMU binding, documents the reg property
for these instances, and marks reg as required for them.

> diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Do=
cumentation/devicetree/bindings/iommu/qcom,iommu.yaml
> index 9952b9da9a6a8..e028006aa4e80 100644
> --- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
> +++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml

[ ... ]

> @@ -51,6 +54,12 @@ properties:
> =20
>    reg:
>      maxItems: 1
> +    description:
> +      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v=
2,
> +      the optional "SMMU local" register region, used for interrupt rout=
ing
> +      configuration. On instances compatible with one of the MSM8974
> +      instance compatibles, the SMMU global register space, used for the
> +      implementation-defined halt and prefetch registers.

[Severity: Low]
Should the top-level description of this schema be updated to match?

It currently states that covered IOMMUs are "without access to the global
register space", which contradicts the new reg description for MSM8974
instances.  Scoping that statement to qcom,msm-iommu-v1 and qcom,msm-iommu-=
v2,
or noting the MSM8974 global register space usage, would keep the schema
consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D1
