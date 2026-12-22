Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920224;
	b=4JQtnNAB9ehTwJKSZ9BKnDwztnxP8nrbeqZYhHDB0xxfPc7pwPxRW86WonCYKTcmuBJB
	 LnH2UThOPyziNbYyrHVvj4/GXwVQaBeSamJSKg8U4ZKytwA13pzKRd8TyKrTKqV7t8nJq
	 R6rJ/BXWCcob4rDO2sLlD4K/nK2u82lVGtomzcleCaigvGuEuDTLTmBUyvHn28GLsP+pm
	 wnvEftER6r2TJoATORs/MYwYOysp9hLZPrAfMCjkv6s0IwZBIzk25zm8lfk4vjiUibj8W
	 EJOMu44HoaSbPX914mGh6yBFfCaQEtgnRDt0lsbkLQfqRVImZGRAJoidhfkW3WvtMUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/ok63mt4FgGt+cLIqFYhax08VjmuICld9u5jFZHaHQc=;
	b=A+lpL9F8KyANdEmRp22GK7l5oqlPhJeKJCy+bnkpjNSq4rJTAAsV6NQ3eqJM2b9R2LkE
	 Z0AY68R7mzFWOmRY6kz7DD9S3Hl4Lx54dRhfT0AV15OU4xG/WSv18dBSUCQtnctRcnrZn
	 XuaP7OIIH0sCr1/54tCxTtD8LCdVoqEx8huxebJZu1UOyml11oUpZbWYKSh/D1qKiN2HS
	 1jkoSJduZoSf/PSm9HfKaencbHfHDxIDe9ve4S8ycVJxMdaTqDaIrZGVS0TrjfDlClnIM
	 /oKwS9Wlnqaq4cc2UUR5CRYAGkqqWXwqmXYRl0bHa5dkf+qWO89qeY1gF/qNSEUbPJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp16t9Ul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1D1606A33E;
	Tue, 22 Dec 2026 06:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp16t9Ul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D02F1F000D9;
	Tue, 22 Dec 2026 06:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920224;
	bh=/ok63mt4FgGt+cLIqFYhax08VjmuICld9u5jFZHaHQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mp16t9UlP3MIfM4Wo1CGlp2HFS/ms+WoYWYxVfCnxiIEFwRFu22iovaATnfoabrpS
	 IqdAv2TUMG+zC5Ejzsyij8T05OEnJlLGkokFsBlZOEJy1Htq0FT3z8IKS7MOtVQi0r
	 8RVWaZS36MbeojS0PAmKHDWTAqc94MQSPvOjEIxVxpVMoscJ2LplyVp+cR8idM24Es
	 tZT2FWsZYOq/Xy1P3hL1ShY9E9Ik72ZgSitHgbK+RG2Znotc7VYwGRMPQbA8Q+sq3r
	 wIj3vDQi0idfikB20DR9u9neSa9tkz48uWFtZw4GqxuaM6H3mpCGjbstPV+r14ArMu
	 9hkWdLN2E+OLw==
Message-ID: <sashiko-outbox-283844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/14] arm64: dts: qcom: hawi: Add GP M/N clock
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-11-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
 <20261221-b4-pdm_clk_gp_mnd_v2-v4-11-48b583f54dd6@oss.qualcomm.com>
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
- [High] clk: qcom: gcc-hawi: clock ID 188 collision drops PDM XO4 div
  clock on Maili
- [Medium] clk: qcom: clk-gp-mnd: pm_clk_add() swallows ahb clock
  lookup/prepare errors
--

commit 489e0e0489d562fc8de8225af52910e626663cbd
Author: Taniya Das <taniya.das@oss.qualcomm.com>

arm64: dts: qcom: hawi: Add GP M/N clock controller

This commit adds the GP M/N clock controller node and its gpio53 pin
configuration to the Hawi devicetree.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 77d704fa6cf74..b0b739a7cd377 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
> @@ -2018,6 +2018,20 @@ cambistmclkcc: clock-controller@1760000 {
>  			#reset-cells =3D <1>;
>  		};
> =20
> +		gp_mn: clock-controller@176b000 {
> +			compatible =3D "qcom,hawi-gp-mnd", "qcom,sc7280-gp-mnd";
> +			reg =3D <0x0 0x0176b000 0x0 0x1000>;
> +			clocks =3D <&gcc GCC_PDM_XO4_CLK>,

[Severity: High]
Does GCC_PDM_XO4_DIV_CLK_SRC collide with GCC_QUPV3_WRAP5_CORE_2X_CLK on
Maili?

Earlier in this series, commit "dt-bindings: clock: qcom: Add PDM XO4
divider clock IDs" assigns 188 to GCC_PDM_XO4_DIV_CLK_SRC in
qcom,hawi-gcc.h.  qcom,maili-gcc.h includes that header and already
defines GCC_QUPV3_WRAP5_CORE_2X_CLK as 188.

When gcc_hawi_probe() runs for qcom,maili-gcc, it overwrites
gcc_hawi_clocks[188] with &gcc_qupv3_wrap5_core_2x_clk.clkr before
qcom_cc_probe().  That skips registering gcc_pdm_xo4_div_clk_src on
Maili, orphaning gcc_pdm_xo4_clk and causing a DT clock-ID ABI collision.

> +				 <&gcc GCC_PDM_AHB_CLK>;
> +			clock-names =3D "pdm", "ahb";

[Severity: Medium]
Does clk_gp_mnd_probe() silently ignore lookup and prepare failures for
the "ahb" clock?

Commit "clk: qcom: Add a driver for PDM GP_MN fractional clock divider"
calls pm_clk_add(dev, "ahb") and expects it to return clock errors.
However, pm_clk_acquire() records PCE_STATUS_ERROR on clk_get() or
clk_prepare() failure, so pm_clk_add() still returns 0.

If clk_get() fails (for example with -EPROBE_DEFER), devm_clk_hw_register()
still calls gp_mnd_clk_recalc_rate().  pm_clk_resume() -> __pm_clk_enable()
returns 0 for PCE_STATUS_ERROR without enabling the AHB clock, allowing
unclocked MMIO regmap reads of the PDM block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-pdm_clk=
_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com?part=3D11
