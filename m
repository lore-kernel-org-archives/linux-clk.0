Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920223;
	b=pfRbgBQwOcwt2tuD5OyayMcpRj0PMEoewR2bPv2wYodnbhAAZIYx0co6ZbY1UR4C960a
	 FkPNvFJiogmjrn5OhWvWwHnqk2DxltMCdXDI34QMbJM0kSlp9LXisCX4XcVh/ilXnzmiK
	 PFVJH3DYQR+Ud6oCFdCmBdV36GT150oPabw+Yq9/Gmf9Z186138QgxY2CjI1MwNT8E94t
	 hamlZP3QYbY/6BE22VS555CvB86jzAmANsB9bNPrW6zP2DMFYlLwpuhvsDsCMWo4FdzP/
	 u+zMAvogCYSLTee6KW25YHdJ2bFudA32rMYFybbKyeZLwHlSApaYq4wtxq9YE+9BlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g17pXsx+FqcfzG7qoNRiFFUa0rqTIltYkt5SHf7oFZk=;
	b=DeSrZl7Dg+/XwsyKiQqSwbg7q9Vnc8CrCgLTg/jtzLgmGXL5e2IGK7ZUAUkoplN73WB4
	 rGIvJFooz1QhjsYPEFho/1wdOxp9oGyeBJS2Ubek5H7uIQP2GJsl993Dl9lQMod4yXMzi
	 T32q/FB/kGGcOc/JivuRv6eh5rcsHtlh8wiKlHhbHU5yZhmUHO2GkaQFkuP1LA943g7fM
	 x7kVm/DS8fn8dXv0v1ascLKnNMGcE5xNMyOdcHaBRnAHefZC/NvQCOPMSxm5Xo10CnOB4
	 I/ZTCTAK69AcqGFtY/6nJsL+DgC/+B+0THRA0ZJ+gx1bI8f4qH71mIyDszh3VeoCYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5NMkp+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282C4606A33E;
	Tue, 22 Dec 2026 06:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5NMkp+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923491F000DA;
	Tue, 22 Dec 2026 06:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920222;
	bh=g17pXsx+FqcfzG7qoNRiFFUa0rqTIltYkt5SHf7oFZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5NMkp+ZSsF5w+2InST5RGcfZ/rLfu/I3cHVYicIIV7aJFLo3YtqJ1IUnTMZ+Z7og
	 +/A+qoFusCfV8e2DFzRgXNQ6/J6BmHWs/znIROixVbFsiKHrG2HkAfNm3zJhCH3Xlt
	 SKz92Q3rZFmoMoKsAElS6KxtT0VG3lp+DS/qSD2c5HoFUcWG6V4tgXSycphJ0FnKQD
	 2PY629ZrwNe2R/3lnHubh78C/sEnw30qeVCvlGXc3R3F9njXKDeC1WrtJwcaOKMK3l
	 CISkyjGt7WlaG73kZeWL4SJ5E6UFnEPGDLwVBWOlf6kWoHhkWtydZqUfmMpgCFNRMl
	 I1QhNYUDwkfWg==
Message-ID: <sashiko-outbox-283837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/14] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-4-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
 <20261221-b4-pdm_clk_gp_mnd_v2-v4-4-48b583f54dd6@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:17:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: qcom: gcc-hawi: ID 188 collision in gcc_hawi_probe() drops
  PDM divider
--

commit 7537327bf0eec26b94f362c01564dd45e73eb36f
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: gcc: Add configurable PDM XO4 div clocks across targets

This commit adds PDM XO4 divider clocks and configures the PDM XO4 branch
clocks to propagate rate requests to them across ten Qualcomm GCC drivers.

> diff --git a/drivers/clk/qcom/gcc-hawi.c b/drivers/clk/qcom/gcc-hawi.c
> index 39fd5f56ca614..6a09c0ff57ed4 100644
> --- a/drivers/clk/qcom/gcc-hawi.c
> +++ b/drivers/clk/qcom/gcc-hawi.c

[ ... ]

> @@ -3503,6 +3522,7 @@ static struct clk_regmap *gcc_hawi_clocks[] =3D {
>  	[GCC_PDM2_CLK_SRC] =3D &gcc_pdm2_clk_src.clkr,
>  	[GCC_PDM_AHB_CLK] =3D &gcc_pdm_ahb_clk.clkr,
>  	[GCC_PDM_XO4_CLK] =3D &gcc_pdm_xo4_clk.clkr,
> +	[GCC_PDM_XO4_DIV_CLK_SRC] =3D &gcc_pdm_xo4_div_clk_src.clkr,
>  	[GCC_QUPV3_I2C_CORE_CLK] =3D &gcc_qupv3_i2c_core_clk.clkr,
>  	[GCC_QUPV3_I2C_S0_CLK] =3D &gcc_qupv3_i2c_s0_clk.clkr,
>  	[GCC_QUPV3_I2C_S0_CLK_SRC] =3D &gcc_qupv3_i2c_s0_clk_src.clkr,

[Severity: High]
Does GCC_PDM_XO4_DIV_CLK_SRC collide with GCC_QUPV3_WRAP5_CORE_2X_CLK on
qcom,maili-gcc?

In commit "dt-bindings: clock: qcom: Add PDM XO4 divider clock IDs",
GCC_PDM_XO4_DIV_CLK_SRC is defined as 188 in qcom,hawi-gcc.h, but
qcom,maili-gcc.h includes that header and already starts its Maili clock
IDs at 188 (GCC_QUPV3_WRAP5_CORE_2X_CLK through 195).

On qcom,maili-gcc, gcc_hawi_probe() overwrites slot 188 in
gcc_hawi_clocks[] with gcc_qupv3_wrap5_core_2x_clk before calling
qcom_cc_probe().  This drops gcc_pdm_xo4_div_clk_src from registration,
leaving gcc_pdm_xo4_clk orphaned with rate 0 and aliasing DT ID 188.

Using an ID after Maili's range (such as 196) for GCC_PDM_XO4_DIV_CLK_SRC
in qcom,hawi-gcc.h would avoid the collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-pdm_clk=
_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com?part=3D4
