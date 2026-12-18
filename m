Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637239;
	b=p6rRFHacuU8tx5ShsvOdP2BRnCCZ10JiNcdEIXIE/8GvJ4g6XymsQe0vUjhp5PANl6E4
	 0A059P4BIkeSbC8s2hJ8jzraHPsm8nM5boPKRgYcnWueXnLPUX9ZMnAbxOUiTFmg1wviN
	 MEMxPssJqyye8kEAMHY43z4JGs9GuRf4obKOsrlL2yVwjNIMIIBHx6XoFyFWe/o3MWyHV
	 0qXLQrGriszlCKDJILd8YmoBIZyjqloyIul+mIYr4nIy38TOxifTbtQXYzE/iSmb8I/bD
	 ogVp1ceepfW+2o77UI70US6JsrbwFNtHt6+9rwmvRi0lslWs5mILMMSW3PGyMd3XGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wy54zi2zVZ0Z71L+qKDUNCKqBT71hTDx13eAdesoYBE=;
	b=Apl42LOQ2IgOqFdZjvqdQdS4VPOgKyJJJk9K7Isq9OMbOMWr/ExYHCtmDO/K5aJTWt3f
	 7WQ2Y0Ntap+7fCcZVVO0e1/sWIPDbxMadNaG6r4DF1JcreU2/MxYkqmsNKThoGcyRivTo
	 sjNSa3Euc/QBvqMlAQuCkybLiZL6CtK/94db2I+JfO1lUPsD2s+Fpx3cV8ptxtv5of6GH
	 lukJPJnxFk/RTSfSQNIyiVSp7htDR2coznB4EU6/lwf00RlFPzA8kSZDcpjlEqLOJSWfB
	 OF/THRgtd+4q/qZCEQUh5l12ziDzOtJ7iTjQJvD54VLn3a4BSvhBpJNI8JMmBSYIexA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HsMM/jJX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E49E606A32D;
	Fri, 18 Dec 2026 23:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsMM/jJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44C751F000DA;
	Fri, 18 Dec 2026 23:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637238;
	bh=Wy54zi2zVZ0Z71L+qKDUNCKqBT71hTDx13eAdesoYBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HsMM/jJXGG9T+wyDe9W8GeC8PojEbrr5BD+VVbgtaMEfuTK+weisYIhUNspRyCYXr
	 ArJlwRWFXcfH2Bofxyq29frVa88J1nNzfHGPz5Mf9e3ZZQdVKXorCwZ+KRJj/tKSJW
	 Us9DgIl8eGqw8NDXRMJykhYAnDl3KJJ5kQfRQu0ANnfUgyVOfuDRkdQsuAPx3YZm+h
	 n5jGKLvwClwZuxHOJTWKDZnjyAWbHbZyeGVHAp2YX9nSWgQU74A/aOXoNsb8XioSbg
	 xj10iGpnErJDvGlk5qTlQ/MnQnNqe+YyP1Cwa4cjK5iSXZNoz1hEMbC69+qG3BGdms
	 Wq1afPuWsk9Vg==
Message-ID: <sashiko-outbox-278819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 64/70] arm64: dts: qcom: msm8998: Configure SAWs and
 cpufreq_hw
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-64-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-64-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:40:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: msm8998: no ordering or Kconfig dep on
  QCOM_SPM for OSM
--

commit 6188012e8c8c3e2af030823fc2331c031f1d4677
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

arm64: dts: qcom: msm8998: Configure SAWs and cpufreq_hw

This commit adds the gold and silver L2 SAW2 nodes and the cpufreq_hw
node to msm8998.dtsi, and links each CPU node to its frequency domain.

> diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/=
qcom/msm8998.dtsi
> index 42be63704f19d..d6fc30182682b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi

[ ... ]

> @@ -3979,6 +3987,11 @@ glink-edge {
>  			};
>  		};
> =20
> +		power-manager@17812000 {
> +			compatible =3D "qcom,msm8998-gold-saw2-v4.1-l2", "qcom,saw2";
> +			reg =3D <0x17812000 0x1000>;
> +		};
> +
>  		apcs_glb: mailbox@17911000 {
>  			compatible =3D "qcom,msm8998-apcs-hmss-global",
>  				     "qcom,msm8994-apcs-kpss-global";
> @@ -3987,6 +4000,11 @@ apcs_glb: mailbox@17911000 {
>  			#mbox-cells =3D <1>;
>  		};
> =20
> +		power-manager@17912000 {
> +			compatible =3D "qcom,msm8998-silver-saw2-v4.1-l2", "qcom,saw2";
> +			reg =3D <0x17912000 0x1000>;
> +		};
> +
>  		timer@17920000 {

[ ... ]

> @@ -4045,6 +4063,30 @@ frame@17928000 {
>  			};
>  		};
> =20
> +		cpufreq_hw: cpufreq@179c1000 {
> +			compatible =3D "qcom,msm8998-cpufreq-hw";
> +			reg =3D <0x179c1000 0x1000>, <0x179c3000 0x1000>,
> +			      <0x179c0000 0x1000>, <0x179c2000 0x1000>,
> +			      <0x179d112c 0x8>,
> +			      <0x17914800 0x100>, <0x17814800 0x100>;
> +			reg-names =3D "freq-domain0", "freq-domain1",
> +				    "osm-domain0", "osm-domain1",
> +				    "osm-rcg", "osm-acd0", "osm-acd1";
> +
> +			clocks =3D <&rpmcc RPM_SMD_XO_A_CLK_SRC>,
> +				 <&gcc HMSS_GPLL0_CLK_SRC>;
> +			clock-names =3D "xo", "alternate";
> +
> +			/* The SMUX *must* be at 300 MHz for LUT[0] entry */
> +			assigned-clocks =3D <&gcc HMSS_GPLL0_CLK_SRC>;
> +			assigned-clock-rates =3D <300000000>;
> +
> +			nvmem-cells =3D <&cpr_efuse_speedbin>;
> +			nvmem-cell-names =3D "speed_bin";
> +
> +			#freq-domain-cells =3D <1>;
> +		};

[Severity: Medium]
Can qcom-cpufreq-osm enable the OSM before qcom_spm programs the two L2
SAW2 nodes?

On arm64 defconfig, ARM_QCOM_CPUFREQ_OSM and QCOM_CPRH default to built-in
while CONFIG_QCOM_SPM=3Dm, and neither Kconfig nor the DT links cpufreq_hw
or apc_cprh to the L2 SAW2 nodes.  qcom_osm_probe() waits for apc_cprh to
bind, but enables the OSM without waiting for the L2 SAWs.

Without spm_dev_probe() programming SPM_REG_AVS_CTL and SPM_REG_AVS_LIMIT
first, the CPU clusters stay stuck at 300 MHz until userspace loads
qcom_spm.ko (or permanently if CONFIG_QCOM_SPM=3Dn), and loading qcom_spm.ko
later writes those AVS registers while OSM DVFS is already active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D64
