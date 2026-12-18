Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636745;
	b=qjH0qqIcFtYjrUhtUUshna/fSu3xZ1PlrNBARWoFGmNmVyNgds383Ih1r+mSH6YXKusm
	 GKicGO+NTociL9SzCD6jaCViwMXbvUjzPfUu+lIiQX4tiYprLgt4i/B+QDeKvCUFqOQdj
	 KSoLRhTCIVQAb9QcpXhQ+/mCmbpuUrZ1dJnklRdkOxDLo9CHwF8vFKIvhXLdJcwAlU61l
	 yfnQv1NdoavxBROQeWnQEOrSwkWhfDqWxpsx7j8qZ1Gfwt3QLSrmLt1qLJXOCXyOkh6df
	 Y6Gmh9ODFv70nriUmO/Hzbuvg/uUuuVLUEmoXpNAWD7kWcuKauy+TtKk8Wb7NRqHaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UPBSAJWklMuNK5kX/ErOdxlfBb7Rj4IaQTKPaX3tinI=;
	b=W1d3OcsQZoZCx6jWEqqcnUDfH9lGIBJoKawzeT5BNUiMuVY3lWtvoMGj8O+NPD9gIVkz
	 QmBiTL+LZpPaPHzVXoL9msskiQJjBfCPy+8oHo5K+776SMsi8m54rRer6DR/69BjHLs0b
	 0v9owyzpa84iovHp/GS8IVLViJe0fKrNxWkCziOwGdI/eeN3DSR0DQD8b6ocn1hZwo7EE
	 waYs7HpCNVonTI64luwz0IKflRaB22WVDPzaP8eH4w7odOVCmHKlKrpMxw9jXLzhgIo0e
	 KdYd+GSCIqdsdsNou+S5NCBRCc8QNVRJw1r6Xcv2GGeLkV8BfjZ4lCTKki8Q2ydHrWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTrWoD0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5978B606A33A;
	Fri, 18 Dec 2026 23:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTrWoD0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C9B1F000DD;
	Fri, 18 Dec 2026 23:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636745;
	bh=UPBSAJWklMuNK5kX/ErOdxlfBb7Rj4IaQTKPaX3tinI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CTrWoD0tdpNJlU7tLbOCmRKCw93yH4fhiOI2oUS+QKqCf8BjgWnjfjXsJCFPTturk
	 /M6no2Hgr8/JKSiok0d3Ljx9TMqi7Ge+wfUEf6QXFxaXeCSaRvqAIAWR8PqUbbov/b
	 UR8cA02QfTzeXereLNBVHjbfdZQNDidCvwSJG6xnsVkgzfrjwPusvLoPP847bpb1YM
	 urTZtrR6z9FIQzfk9M3kieiEdTXwhmvj1FZKReWL8L04iPugqPvtG4hT/51U5CupYx
	 fG1p2ThjqMmiDdJxeHlgU9CcWUcMnsHQ0hEZZCCUsMVFsSmq3OZC55l0WdmyXwxGwk
	 YMZ2/Xh6NGP7Q==
Message-ID: <sashiko-outbox-278797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 44/70] pmdomain: qcom: cpr3-cpu: add MSM8996Pro
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-44-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-44-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:32:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pmdomain: qcom: leaked bypass_count in cpr3_cpu_ldo_init()
  error paths
--

commit a452803fd0d0cea066c653d610a952d6d51000b0
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-cpu: add MSM8996Pro support

This commit adds MSM8996Pro support to the Qualcomm CPU CPR3 driver,
including the Pro corner and fuse adjustment tables, fused voltage
offsets for the CPU bus fabric, and hardware clock recalibration delay
programming.

> diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr=
3-cpu.c
> index af7799d58047f..f27b66e925e4e 100644
> --- a/drivers/pmdomain/qcom/cpr3-cpu.c
> +++ b/drivers/pmdomain/qcom/cpr3-cpu.c

[ ... ]

> @@ -1979,8 +2070,227 @@ static const struct cpr3_cpu_desc msm8996_cpu_des=
c =3D {

[ ... ]

> +static const struct cpr3_cpu_domain_desc msm8996pro_cpu_domains[] =3D {
> +	/* Power cluster */
> +	{
> +		.thread =3D 0,

[ ... ]

> +		.ldo_supply =3D "pwrcl-ldo",
> +		.ldo_min_headroom_uV =3D 80000,
> +		.cluster =3D 0,
> +		.mem_acc_mask =3D GENMASK(1, 0),
> +		.mem_acc_low =3D 2,
> +	},
> +	/* Performance cluster */
> +	{
> +		.thread =3D 1,

[ ... ]

> +		.ldo_supply =3D "perfcl-ldo",
> +		.ldo_min_headroom_uV =3D 130000,
> +		.cluster =3D 1,
> +		.mem_acc_mask =3D GENMASK(3, 2),
> +		.mem_acc_low =3D 2 << 2,
> +	},

[Severity: Medium]
Can cpr3_cpu_ldo_init() (added in commit "pmdomain: qcom: cpr3-cpu: run the
CPU clusters from their LDOs") leak rdev->bypass_count on the cluster LDO
regulators when probe fails or defers?

If devm_regulator_get_optional() returns -EPROBE_DEFER for perfcl-ldo after
pwrcl-ldo has already called regulator_allow_bypass(ldo, true), neither
cpr3_cpu_ldo_init() nor cpr3_cpu_ldo_remove() calls
regulator_allow_bypass(ldo, false) before devres releases the regulator.

destroy_regulator() in drivers/regulator/core.c decrements rdev->open_count
without decrementing rdev->bypass_count when regulator->bypass is still set,
so on a later successful probe rdev->bypass_count becomes 2 while
rdev->open_count is 1.

When cpr3_cpu_ldo_enter() later calls regulator_allow_bypass(dom->ldo, fals=
e),
rdev->bypass_count drops to 1 (matching rdev->open_count), so
kryo_ldo_set_bypass() is skipped while returning 0.  The driver then sets
dom->ldo_on =3D true and updates APCC_MEM_ACC while the cluster stays in BH=
S.

Calling regulator_allow_bypass(ldo, false) on the error paths in
cpr3_cpu_ldo_init() and in cpr3_cpu_ldo_remove() (or via a devm action)
would keep rdev->bypass_count balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D44
