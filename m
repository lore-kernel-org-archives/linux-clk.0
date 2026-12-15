Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360919;
	b=xNnAY63aBOk1gOJUNuRzZVBVtBLgUNCZfu1Mz2u0ekeV+ekW6EnM25U0HD0DMb0AYYk7
	 ixWOr8SO+AORbH1p+9H4/1bPNECv7LAXCsQv/vMnzb/TgNnlcjYSmBbGw3JL3o9SpeusB
	 Qok19/1eUA+Mu82702DCrBrBmtN8Gl/TluZ/GPpMSeClukwAqHLcPb4Ncev1k/koSEtpD
	 9RUYPVzJC/ewKqPQEI5wZR4euSDbkU49lqBDB6SNf3iicT+qow5I6w4sNyQnVpZAc+3/h
	 HYx7c+iWcvAsMii83EDQiqD9zG14sdaqZ9Bj4moNREhe4dWnUSEQMH0sYLWxSkyoU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PnbkQ6xE8qFC3cIJv1OhHRmfsOkBPNFFsgK7XsO2IiY=;
	b=UucbsiNpLs7K0p61MDvGoV50/RDgn2r6Rfvgx7PZQk5GViFTaQTNCeXU8OFBRk52+M9n
	 OF50G2GHqfOkHgEsEyge/Eq1QdzsJThLvSlG7CKsjhqSnGMSMpfTdwb1WLq9Ca4l6NKqU
	 FLY2Dwqck364ySJRGRIqbgPMwGyaDmUxZTlLnIcdK9UoE/6o5gHnEohVXj2lEXOX6kC43
	 Es6iIcV6svDrSKdaVFPZTJWcg1g7KtiBYZpw7CE65JdE60mp0dnFYyWbiPCJfJPIb6yWh
	 1BA1/f4Qfd393Kr2/ehQruF7HmHO7f6okhVO5ngw+geshJbbvnjvM1QDHRc46UvtYPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYs8NLo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C161D606A680;
	Tue, 15 Dec 2026 18:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYs8NLo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69AE81F00936;
	Tue, 15 Dec 2026 18:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360919;
	bh=PnbkQ6xE8qFC3cIJv1OhHRmfsOkBPNFFsgK7XsO2IiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XYs8NLo4yni0sTb+bORgGsGTb6wMUDIa+pxMm8uiO+qObEbGVVuL9E2A22rjPOL9i
	 qNBsLwA3gBCOp0PT0oZwrTZwWV2iLPPCN/GVeErQGw2oCTGYEqo9YRQRRISBwATeQ3
	 rOJPUOI8jBf3vn7KEoqGJNKL8ZlpAuD4eQ6ZNql/mnRUfbn347C3bsQtBLZaiBg2Ko
	 heiZpmoT3sgifZRz1PUz6GQOhrNkGKJFXpghyk2q4DnlGDrR6+DPA7QnAoAtZo0lwl
	 3R9Djv9ArZQa3FaDLf9y/66qUjovgjz652Clx2gYrpg/8FFIbRZwgmr1SoF62BDGOq
	 8G+wKuDnktx8Q==
Message-ID: <sashiko-outbox-271286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 5/5] arm64: dts: qcom: msm8952: Add General Mobile
 Shamrock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-msm8952-initial-support-v10-5-47ac8807958b@mainlining.org>
References: <20261215-msm8952-initial-support-v10-0-47ac8807958b@mainlining.org>
 <20261215-msm8952-initial-support-v10-5-47ac8807958b@mainlining.org>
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
Date: Tue, 15 Dec 2026 18:55:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: lab/ibb regulators unreferenced by
  simple-framebuffer
- [Low] arm64: dts: qcom: missing vdd_s5-supply on
  pm8950_spmi_regulators
- [Low] arm64: dts: qcom: missing vin-supply on sgmicro,sgm3140
  flash-led-controller
--

commit e47ff4a915d27a04b659404e8b98397f1a31d043
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

arm64: dts: qcom: msm8952: Add General Mobile Shamrock

This commit adds the devicetree for the General Mobile GM 5 Plus (shamrock)
smartphone based on the Qualcomm MSM8952 SoC, and wires it into the qcom
DTB Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts =
b/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
> new file mode 100644
> index 0000000000000..d9ffdcf246344
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/msm8952-generalmobile-shamrock.dts
> @@ -0,0 +1,442 @@

[ ... ]

> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +
> +		framebuffer {
> +			compatible =3D "simple-framebuffer";
> +			memory-region =3D <&cont_splash_mem>;
> +
> +			width =3D <1080>;
> +			height =3D <1920>;
> +			stride =3D <(1080 * 3)>;
> +			format =3D "r8g8b8";
> +
> +			power-domains =3D <&gcc MDSS_GDSC>;
> +
> +			clocks =3D <&gcc GCC_MDSS_AHB_CLK>,
> +				 <&gcc GCC_MDSS_AXI_CLK>,
> +				 <&gcc GCC_MDSS_VSYNC_CLK>,
> +				 <&gcc GCC_MDSS_MDP_CLK>,
> +				 <&gcc GCC_MDSS_BYTE0_CLK>,
> +				 <&gcc GCC_MDSS_PCLK0_CLK>,
> +				 <&gcc GCC_MDSS_ESC0_CLK>;
> +		};
> +	};

[Severity: Medium]
Should simple-framebuffer reference the display bias regulators (such as
lab-supply and ibb-supply)?

pmi8950.dtsi enables lab and ibb without regulator-always-on, and
qcom-labibb-regulator reports their live enable state.  If
CONFIG_REGULATOR_QCOM_LABIBB is enabled and the panel uses LAB/IBB,
regulator_late_cleanup() will disable both rails after 30s and blank it.

If pm8950_l6 is also shared with the panel VDDIO, a failed probe of
touchscreen@5d (for example on units with the Himax touchscreen) would
similarly vote it off unless framebuffer holds a supply reference.

> +
> +	/* Front Flash */
> +	flash-led-controller {
> +		compatible =3D "sgmicro,sgm3140";
> +
> +		enable-gpios =3D <&tlmm 33 GPIO_ACTIVE_HIGH>;
> +		flash-gpios =3D <&tlmm 128 GPIO_ACTIVE_HIGH>;
> +
> +		pinctrl-0 =3D <&front_flash_default>;
> +		pinctrl-names =3D "default";
> +
> +		front_flash_led: led {
> +			function =3D LED_FUNCTION_FLASH;
> +			color =3D <LED_COLOR_ID_WHITE>;
> +			flash-max-microamp =3D <1000000>;
> +			led-max-microamp =3D <625000>;
> +			flash-max-timeout-us =3D <1280000>;
> +		};
> +	};

[Severity: Low]
Should flash-led-controller specify vin-supply (e.g. <&vph_pwr>)?

sgm3140_probe() requests the non-optional vin regulator via
devm_regulator_get(), so omitting vin-supply logs a dummy-regulator
fallback warning on every boot.  If VIN is wired to a switchable rail
rather than vph_pwr, the flash LED would also stay unpowered when strobed.

[ ... ]

> +&pm8950_spmi_regulators {
> +	/* PM8950 S5 + S6 =3D VDD_APC supply */
> +	pm8950_s5: s5 {
> +		regulator-min-microvolt =3D <1050000>;
> +		regulator-max-microvolt =3D <1350000>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};
> +};

[Severity: Low]
Is vdd_s5-supply =3D <&vph_pwr> missing from &pm8950_spmi_regulators?

pm8950_regulators[] in qcom_spmi-regulator.c expects a vdd_s5 supply for
s5, so without it regulator_resolve_supply() binds pm8950_s5 to
dummy_regulator_rdev instead of vph_pwr.  Other PM8950 boards (for example
msm8976-longcheer-l9360.dts) set vdd_s5-supply =3D <&vph_pwr> here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8952-in=
itial-support-v10-0-47ac8807958b@mainlining.org?part=3D5
