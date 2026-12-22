Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920223;
	b=1iXpZjEFIjGszdhotgf0BzDqmcLqP5uSclHB5A3EKZbrV2oDj6ckH3e6Q5AEE2pzNzaD
	 Yb8bkVoplQXOW8iEMnjzn7CwvWq3Z0iGDBt47lxd+4MpBUWItx4S/ygxtrsqj5oWVel9b
	 Ph7FKJ7H5O75plhUtBcXEOjbOsm2AY59ZnMoa+VCC7qItBSHG7U9kWnnops60AbOg7ysl
	 pbqumIlJG5H/MzgVdAFrSzfoILy2SPb2SiNtnBXpMnoU6vzNTDe5KOsq/2/Mh7bCXnleK
	 XVFLQ5NJGU87O+wOmsmgSmMT676LYVWu61YAAjDftM6IAZw/sOs6lP/kk5yHC7LdHMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BtIXXgSyjCJxQWVmfy0owAKUqRDYmXp/nPbP1bUccx8=;
	b=VqBfW3fT1QMkY/eAxMd3CfpprRImsUO4jCqKg+qdF0fbYhXx6suFmCmhiz7zyxxhJzUV
	 l6/OeMfByEhFVs/iQuH+IXtLvN01FDRIWN/IMNofVEr0KQ5sVGCrbBaKz2P0esMtOYH0K
	 J4mRqS97AnxLfkPN85xY8Z2FMh1TrjVIVui/2vKTHV2DoJEu6gqKSx+uSzt0+nx1GL9ie
	 3R1ryV+diubiMIiXXbP5Nhbgc2o1GBXWFFtTsr5wyHtecoL6UvXkqvU3OcqwkULZbF2YI
	 c3Lg1o6ZKq2+BdzE28k/rVMV5zxX1GOEeVs6CTqqGajvP2vR6ClMKTlxF2Ir0nFlOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orZZY1vO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3184606A33E;
	Tue, 22 Dec 2026 06:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orZZY1vO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6253B1F000D9;
	Tue, 22 Dec 2026 06:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920223;
	bh=BtIXXgSyjCJxQWVmfy0owAKUqRDYmXp/nPbP1bUccx8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=orZZY1vOImdnMHp7l92hlPNhTckMeyhCua8RZGKagY3EoX22iiQxjscAjGgGUU5oU
	 x2H8YoeOfueLHfXw5HWP5azW5ViU0vx1KqnaKaI7nEPpHds8vFoJCtowvOJWW1+P0V
	 KjgmMEf9tRXW2C1GM9dGep1y//z2tvYYuUKnR7Q8on7JDP2EiyU8FuFTAtjEq+vQHN
	 4Twr2lzkWyafn9YIGySWba2+5iAh0At83xn1zmGKndEsyuB3IW0rHEAEY338hIvPgn
	 77yaMrgAhUassqvZpKejHzg5bpqfRwmFeu1XepjwQQZZcUFfTQs8sHMLctioTJoCn9
	 z+Dut1YUzrwfA==
Message-ID: <sashiko-outbox-283840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/14] arm64: dts: qcom: sc7280: Add GP M/N clock
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-7-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
 <20261221-b4-pdm_clk_gp_mnd_v2-v4-7-48b583f54dd6@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:17:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: sc7280: gp_mn node placed out of unit-address
  order
- [Low] arm64: dts: qcom: sc7280: gp_mn_active subnode placed out of pin
  order
--

commit 1a806eb985696a9d0b8abf261a8c02600fa97aac
Author: Taniya Das <taniya.das@oss.qualcomm.com>

arm64: dts: qcom: sc7280: Add GP M/N clock controller

This commit adds the GP M/N clock controller node and its gpio60 pinctrl
state to kodiak.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 3c68b84ee29e8..dfb838a0239f2 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
> @@ -4459,6 +4459,20 @@ usb2_role_switch: endpoint {
>  			};
>  		};
> =20
> +		gp_mn: clock-controller@88d3000 {
> +			compatible =3D "qcom,sc7280-gp-mnd";
> +			reg =3D <0x0 0x088d3000 0x0 0x1000>;
> +			clocks =3D <&gcc GCC_PDM_XO4_CLK>,
> +				 <&gcc GCC_PDM_AHB_CLK>;
> +			clock-names =3D "pdm", "ahb";
> +			#clock-cells =3D <0>;
> +			pinctrl-0 =3D <&gp_mn_active>;
> +			pinctrl-names =3D "default";
> +			assigned-clocks =3D <&gcc GCC_PDM_XO4_CLK>;
> +			assigned-clock-rates =3D <4800000>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Should clock-controller@88d3000 be placed in ascending unit-address order
between sdhc_2 (mmc@8804000) and usb_1_hsphy (phy@88e3000)?  Right now it
follows usb_2 (usb@8c00000), which violates the ascending order in
Documentation/devicetree/bindings/dts-coding-style.rst.

[ ... ]

> @@ -6689,6 +6703,13 @@ mi2s0_ws: mi2s0-ws-state {
>  				function =3D "mi2s0_ws";
>  			};
> =20
> +			gp_mn_active: gp-mn-active-state {
> +				pins =3D "gpio60";
> +				function =3D "gp_mn";
> +				drive-strength =3D <2>;
> +				bias-disable;
> +			};
> +
>  			mi2s1_sclk: mi2s1-sclk-state {
>  				pins =3D "gpio106";
>  				function =3D "mi2s1_sck";

[Severity: Low]
Could gp-mn-active-state be moved next to the other gpio60 pinctrl
subnodes (around edp_hot_plug_det)?  Commit a732b12f1fcc ("arm64: dts:
qcom: kodiak: Sort pinctrl subnodes by pins") sorted tlmm subnodes by
pins, whereas this sits between mi2s0_ws (gpio100) and mi2s1_sclk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-pdm_clk=
_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com?part=3D7
