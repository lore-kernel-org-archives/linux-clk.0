Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342627;
	b=QO5BrJFH0OIC82NVT+7EE0a6FXw9W1+Fn2d4hKdBl9mTC6lMsajlNihuBRrg+OxGRqmI
	 t/gyE6AVCql8BSGjnmMSxKC1RVI42JUSDTkXl0JOv9+2PIpEPpFGhOg/S6uEHtU4lRgOb
	 ovfaAn/khSxuMBVgta+vAKhLxhXcTMXJnVrBPp8kZ1PfSNNGEyUE9hmmEv00QWte/uks4
	 uRLTK9nQw/XdKKWD8C9apv0efJtI9+xL55E+AGCGeRhWX8Ss194cZBXKk+3SmDtnvXZbe
	 7+3a8QqDoCb49f8DwpeCwN/4YLIkSq2V85CEYDb/nV2p6SkIr8/al3JcWQI2vwk9yZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xA+nP4sRRvH+GaZz5a/PV7tttbD1Tgy0NGB9WRfGNRY=;
	b=jBFVAQ90CnYlll5iZ8xccWor+7S8M/B8eDcUjEXC5HY4J94ip6z708Wlh2nHDD0P+iDe
	 ncqVlgcfOwhVT1+yCYychiqtIh9Z9rAfsM2SDk9keqUjVDaYCP50c77ZqAs9bSUTKdfyc
	 2SfDxUnaAF6uKEVrOrafhP9vZfYhYXsgndmWLIf+ShZ3zWQesTnHkCyWPvdq2qufETIXj
	 NT1GSX+Vgpi3V4sGQQIc9Mob7a6VAMyUhco5irKXJ551r5YYOjXMH7ApvE6UWHNgtINAo
	 Dad7AeztvClw0fA71zRsXaDa94D3pHDnDJ5Y2MRuVUO5jsZKxfdais2YEzn6p2TaKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKfFJTiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1629F606A31D;
	Tue, 15 Dec 2026 13:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKfFJTiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0891F00936;
	Tue, 15 Dec 2026 13:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342626;
	bh=xA+nP4sRRvH+GaZz5a/PV7tttbD1Tgy0NGB9WRfGNRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kKfFJTiHdUcpgDcXlKyx13NRHHQseNxPrgRn1XqdUyZ8eT7ijPVBxgejBDPDf8Xu7
	 JWuimgs4Z6GdPOyP+KCNXYqusKxbKBxWWNc4i9Oud8llqffnxPd23GwlXeSIZbAzv7
	 XCzbsuDbfPsJrp4JoCwK0yRiBETjLgXDgZfkagU9kOebDr7uTCA0Eu5LO8/R6PdTSl
	 RL+SGhM580niV7dWaJoHJc2vnVrXZ9FKw+jYI3kb67T1FqVjUGRUsKW0QT7GteXBgo
	 V7E/lF5uCSaq/9abzgfl6tT4hRhRk5X07HJAT2b5wZri3tHxXZY+4D8/4nl3T3BKeW
	 f1GWV0hw+AU7w==
Message-ID: <sashiko-outbox-270722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/17] arm64: dts: qcom: hawi: Add GPU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-12-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-12-25da554ab8bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 13:50:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: hawi: GMU bringup runs 788 MHz at
  LOW_SVS_D3 undervolt
--

commit b98b9f8b66eb9cb3a7b0c0449dda8fbd621fae44
Author: Akhil P Oommen <akhilpo@oss.qualcomm.com>

arm64: dts: qcom: hawi: Add GPU support

This commit adds the Adreno 850 GPU and GMU device tree nodes, including
register maps, interrupts, clocks, power domains, IOMMU, interconnect
paths, and OPP tables, to hawi.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 8d594920c14b5..91d68be453e13 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi

[ ... ]

> @@ -3629,6 +3899,73 @@ gxclkctl: clock-controller@3d64000 {
>  			#power-domain-cells =3D <1>;
>  		};
> =20
> +		gmu: gmu@3d6c000 {

[ ... ]

> +			gmu_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				opp-556000000 {
> +					opp-hz =3D /bits/ 64 <556000000>;
> +					opp-level =3D <RPMH_REGULATOR_LEVEL_LOW_SVS_D3>;
> +				};
> +
> +				opp-788000000 {
> +					opp-hz =3D /bits/ 64 <788000000>;
> +					opp-level =3D <RPMH_REGULATOR_LEVEL_LOW_SVS>;
> +				};

[Severity: Medium]
Does this mismatch with ftbl_gpu_cc_gmu_clk_src undervolt the GMU at
788 MHz during bringup?

In drivers/clk/qcom/gpucc-hawi.c, ftbl_gpu_cc_gmu_clk_src has no 556 MHz
entry, so its lowest frequency above 19.2 MHz is 788 MHz.  During
a6xx_gmu_resume(), clk_set_rate(gmu->core_clk, 200000000) rounds up to
788 MHz via clk_rcg2_shared_ops before GMU firmware boots.

Meanwhile, the gpucc node only votes rpmhpd_opp_low_svs_d3 on RPMHPD_CX,
RPMHPD_MX, and RPMHPD_GMXC before GMU firmware starts.  Running the GMU
at 788 MHz on LOW_SVS_D3 instead of the LOW_SVS corner required here
risks GMU boot failure or hangs on runtime resume.

Should 556 MHz be added to ftbl_gpu_cc_gmu_clk_src, or should gpucc
raise its required-opps to rpmhpd_opp_low_svs?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D12
