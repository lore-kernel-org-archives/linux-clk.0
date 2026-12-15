Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342863;
	b=KWNUUurUQ1A+TLrr6nQJ06i/QQ4pWL2r7cwLqdqbPHHJyZ9NzEH27vWuKT71kZUNiobV
	 bMPEbqgD+h87gt5dK7c+Js6WP3hae+H6JalIEZ91Oz9xwUhgA0rVM9BCu6BUQWdzduUkn
	 fG2GQpxclJXkbt9Iwo0HXUyHsJd4VbFL9rC+jtgz9ivl9yTJETmcBgx//VslY+7JaV2PG
	 XiKomfYoAndxt1GEmBnAvz37x8UVikcVp3PzT0A6caDf330DmNsemkg+ggnwzch62wRuw
	 fj2Y0k+ul6dAmAKN0ZX0GGKWkkZwCpQnLFvCCUwiqVRwnGzlaCL3NiUA3LCgzC/qspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6n9zIrzgl4+GYD2RmhhcH88BLKFD8xYtSUmGq85jDvI=;
	b=VhjSDlTNWaLq0XHT/Qs9jj8RUC6ETAnQG75uSyy8ZgFJM8MhKF+hTSN2/Ew3XekLI05G
	 XPUgllT7g45wti3Gv+7gr1LzivJOijwVdCXiRTqtyH8xh4OvW9pqWFznpcj7yRjznfRB4
	 MuX1vNCtt8ttMyFpXWAE4vgQPaanp/Ce2T1EWfGl4qL2YHIBGz2tRqGhjxZUaZSdbtSTl
	 zAldz0W/SWzqd6jNfEKgsEeBnAQ8jfyicqVxIenn27cJn5QqSWz9a3UYyY2JtJAN10X5Y
	 mG54LCnGSaxvFesdQmg3xvdt2Mta9YSFv6hAm3jCbXKJcgH+nuwWq/Uqom6Y8Bn1ycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbeZ72AN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BF6606A31D;
	Tue, 15 Dec 2026 13:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbeZ72AN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8F11F00936;
	Tue, 15 Dec 2026 13:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342862;
	bh=6n9zIrzgl4+GYD2RmhhcH88BLKFD8xYtSUmGq85jDvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EbeZ72ANM05TAUB20CoW+hudkLGzL/Xct9iss9wmMzvgr2lcOPV484SvCVRCO6Rdz
	 L7O74rJS5IVxu+HO3E3sIFcXhfuzI7kmwiUp/+JyQgpIJmVPD960bDj15FVkzMI3wY
	 gp4AxdB+dmbX4tQK+u4BZvsUbuCwji33UFeAVsqzTa4v/KfDEGRe2KEJ1TN+Z9nbSw
	 q2WHwLRmv9+GNdpEYjw9gRQ0nRV1BR+GeIWs5tnGTDPrMfQJMXRhEfKbo3/9lTb01q
	 T9c9K/A5ivqy8+7BDqDfe0Q6U/ml96H+gY1BEcgs//7vVRN9zqFXSs5bqqLsJlXNep
	 DPmBzdNTeJYYQ==
Message-ID: <sashiko-outbox-270731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/17] arm64: dts: qcom: maili: Add GPU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 13:54:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: maili: uniform 0x0f opp-supported-hw
  disables speedbinning
--

commit 76db0a47beeba0f6345cf4028fb31a2ba5928ea5
Author: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

arm64: dts: qcom: maili: Add GPU support

This commit adds the GPU and GMU device tree nodes for the Maili SoC,
including register maps, interrupts, clocks, power domains, IOMMU,
interconnects, and OPP tables.

> diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qc=
om/maili.dtsi
> index 081cf052c77ac..2305ca2753deb 100644
> --- a/arch/arm64/boot/dts/qcom/maili.dtsi
> +++ b/arch/arm64/boot/dts/qcom/maili.dtsi
> @@ -3753,6 +3753,250 @@ tcsrcc: clock-controller@3b13040 {
>  			#reset-cells =3D <1>;
>  		};
> =20
> +		gpu: gpu@3d00000 {
> +			compatible =3D "qcom,adreno-44041400", "qcom,adreno";

[ ... ]

> +			nvmem-cells =3D <&gpu_speed_bin>;
> +			nvmem-cell-names =3D "speed_bin";

[ ... ]

> +			gpu_opp_table: opp-table {
> +				compatible =3D "operating-points-v2-adreno",
> +					     "operating-points-v2";
> +
> +				opp-1450000000 {
> +					opp-hz =3D /bits/ 64 <1450000000>;
> +					opp-level =3D <RPMH_REGULATOR_LEVEL_TURBO_L3_1>;
> +					opp-peak-kBps =3D <20832031>;
> +					opp-supported-hw =3D <0x0f>;
> +					qcom,opp-acd-level =3D <0x88295ffd>;
> +				};

[Severity: Medium]
Does setting opp-supported-hw =3D <0x0f> on every OPP in gpu_opp_table
disable speedbin frequency capping?

During probe, a6xx_set_supported_hw() reads the speed_bin fuse and maps
it in fuse_to_supp_hw() using the Adreno 845 (0x44041400) catalog entry:

drivers/gpu/drm/msm/adreno/a8xx_catalog.c:a8xx_gpus {
    ...
		.speedbins =3D ADRENO_SPEEDBINS(
			{ 0, 0 },
			{ 0xd8, 0 },
			{ 0x11c, 1 },
		),
    ...
}

This passes BIT(0) (0x01) or BIT(1) (0x02) to
devm_pm_opp_set_supported_hw().  Because all 26 OPPs from 125 MHz up to
1450 MHz set opp-supported-hw =3D <0x0f>, both speedbins match every OPP
and no upper frequencies are filtered out.

Lower-binned Maili SKUs can then scale up to 1450 MHz beyond their rated
Fmax, risking GPU hangs or instability.  The upper OPPs should narrow
opp-supported-hw to restrict each speedbin to its supported maximum
frequency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D15
