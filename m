Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811808;
	b=piwdobYQI8xUQqvyBL2G4L4mkEqEcMBaRdMDYS0tyir7n7p//t3ueeGNo1zJYwjyVOdo
	 kpN/hLLRhx8UFtkJpE7o3mtvFShBwcMhpVViGBbRFyya2iO7CrytNbl10P0yfAXkH8VlL
	 DVNLYRs163W+kRgteBj07ECs8LT+Yg1FIWvuepAdNBG3BV2CVrrqRss3l4FsGyKiyv5Cf
	 RYq3e7CtPn4vE8ZdH/fmRURs/4W8K6eozkVINoS+WF06zgZ6FPIRoFj7USOefVxjDhdgP
	 KUbXHAqvyb5KlZWS6EMMt4qCrKNnpi81BAGTxXFylfWlWVCw/SKKpdyiD4luPb0tFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5Xk/7DVKe+kCzLvpP4qi2/4aa3K9gHSRdMyZrtTau8U=;
	b=wIFGlfj5AZolu6nqWYB9hP0NySKWCptlXgfoA3K2WfVAmlKKMGBJnpbyOvvaVgRwkcDq
	 mFqCE0OrEr5GR2MEK8M8T9fjf1bQNgayvKoV9vCFsPbb7glRop412e8TUolMIRZN6O6m4
	 npCyZMWgej1cAWNP/h9z5Z0WzjQbYsiDY5czgzn12sZCY+T7/w6vXXdpfk+x+Bvm8IOhs
	 iE6U2L0HI5uMMZGoj5wmkrszs/W28MXfUIWxOaRVncdKX9No5sy/3dcJY6rfDcMyzIUtV
	 ZK/V9cqGMau5xXdnWdZBTUX9no/KAXL3fsJfcMgJOPHgDC6Myl7HzZXULxx94MdHugA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avYTNo2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AE9606A31A;
	Mon, 21 Dec 2026 00:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avYTNo2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1E491F000D9;
	Mon, 21 Dec 2026 00:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811807;
	bh=5Xk/7DVKe+kCzLvpP4qi2/4aa3K9gHSRdMyZrtTau8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avYTNo2Ri3+7Hsr7CfQk34gId0DTQ1dRdwWMJb88/hjMz/e3+06e7NsOKFHKrvkeF
	 UDQ55qT3xJv7gP1fUpc9icT8CyoPPY+hDe/qQz4FkWLmR+oBBg+zMnENDL+ZV+JBga
	 avN4ITcaOQc4fLk9+6xnaCeOSezwIQpx6Y5hk5F8AUclulViy5R4Qu5H/maEIG7Ima
	 y/169l8pSZteIG0yzXxm3FtGvxWu/sXVjxamY2f7PkkZ2zFWOUmhFOU4JnQc9e3rVT
	 JwHaT59mVFuNKfd4LtsUzEtftMWrXoPWF9KFG4ol3DIYc2LlTOlu7yTu/u5M0BUL57
	 ZuNunW+Nedxrg==
Message-ID: <sashiko-outbox-280723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/18] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-2-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-2-12882002dc07@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 00:10:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: iommu: arm,smmu: use items list for msm8974
  interrupts
- [Low] dt-bindings: iommu: arm,smmu: constrain #global-interrupts and
  require clocks
- [Low] dt-bindings: iommu: arm,smmu: order clocks before clock-names
  for msm8974
--

commit 25bab1f075473dfb200a7ed523726dea3ea8a835
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: iommu: arm,smmu: document the MSM8974 GPU SMMU

This commit adds the qcom,msm8974-gpu-smmu compatible string to the Arm
SMMU binding along with its clocks, interrupts, and power-domains
constraints.

> diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Docu=
mentation/devicetree/bindings/iommu/arm,smmu.yaml
> index e486d369c760f..a746a0c9cc150 100644
> --- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
> +++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml

[ ... ]

> @@ -394,6 +398,37 @@ allOf:
>                  - description: bus clock required for downstream bus acc=
ess
>                  - description: bus clock required for the smmu ptw
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,msm8974-gpu-smmu
> +    then:
> +      properties:
> +        clock-names:
> +          items:
> +            - const: iface
> +            - const: bus
> +            - const: tbu
> +
> +        clocks:
> +          items:
> +            - description: Clock required for SMMU register group access
> +            - description: Clock required for underlying bus access
> +            - description: Clock required for Translation Buffer Unit ac=
cess

[Severity: Low]
Should clocks be listed before clock-names here?  DT binding schemas follow
the canonical property order of clocks, clock-names, interrupts, and
power-domains.

> +
> +        interrupts:
> +          description:
> +            The two non-secure global interrupts, followed by two context
> +            interrupts. The hardware signals context faults on context
> +            interrupt index 1, so both context entries describe the same
> +            interrupt line.
> +          minItems: 4
> +          maxItems: 4

[Severity: Low]
Can interrupts use a 4-entry items list with per-entry descriptions instead
of minItems/maxItems and free-form prose?  That matches clocks above and
lets dtschema enforce the fixed length directly without restating counts in
the description.

> +
> +      required:
> +        - power-domains

[Severity: Low]
Does this block also need #global-interrupts constrained to const: 2, and
clocks and clock-names in required?

Because arm_smmu_device_probe() derives num_context_irqs from
#global-interrupts, a node with 4 interrupts and a different
#global-interrupts value passes validation but either misassigns a global
interrupt or fails probe.

Similarly, arm_smmu_device_probe() uses devm_clk_bulk_get_all(), which
succeeds with zero clocks if the property is omitted.  Requiring clocks,
clock-names, and power-domains prevents a node from passing validation and
accessing unclocked registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-msm8974-io=
mmu-upstream-v2-0-12882002dc07@oss.qualcomm.com?part=3D2
