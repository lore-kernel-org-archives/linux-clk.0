Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731077;
	b=HzZLqYlA0r8tdhAjSzgZcwsYoHsCaLVKCkBqZ7WQaSpfC485YJP7zEicPJyRMlc2+Hyc
	 LVFOfYXpZY8U8b/xsgjcBdY3h1FjWs6/2E+raiCwQC+EZDaGKr+M03ivnOpZTioqEPJTR
	 ksKY1bn9Os6Cd+fH/UpRoNcgJ47RArQ1RyP6J7OhM46Xp6W1EMY3SIaD+Ud3u8TX7K1WL
	 LU+wvIhaNZR7SORvqBEkc3uNum72+f37ooqopHScTw4LT8MwjMrSa1fND76WHrpWECqSu
	 vyVS5d5BtXWMVwM9eN88yEp1uWl7Iahf2MS8VVA4UGtVfBdwrglzPn3BlBngT/xZE2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aOrPMth2lISk2+Pe5m0uSWX2LQ7N5v7F/crFWaPmfSE=;
	b=K/ptlrvIceJgmMmX+dxiX1m5/RTTKXSSCu83du7WrEqnrxHbFpSMnwe5+Reo8AUzlm7C
	 jBL5pmwqwbneRveLJEmaEWer3+edCU0KpChiJhQwTWbLWhZyrApCzm016FD0NMcOq5k8Z
	 YpnXmJEnSp0Mxwo7VD0E4HWrkwT3Ycv2hgbnZ2pC4e8efVmf0rtMOAuqFQY5mB2MVR7De
	 HvzYCC6Dt3dG7pFb73MxU8NUQGOdKZ76yAY2bDuuDxricA4WZHlrJS3SJB0hW1P+uVy8P
	 cU1kzFfV9VMp0Vnw9j668KRTXEXKMSg59/sCw+/X/AEvl0qO5/XYMhAVq7Xn4PTylXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayfY0XWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB16606A684;
	Thu, 31 Dec 2026 15:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayfY0XWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846921F000C4;
	Thu, 31 Dec 2026 15:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731077;
	bh=aOrPMth2lISk2+Pe5m0uSWX2LQ7N5v7F/crFWaPmfSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ayfY0XWilRLczfRBxCebzP4XELmJ+hJIHt/gu4TyIPyfJEHWdbWJnCmcURtSKDhM4
	 MLsgV++96OydoIledOsjfSxdlQSk1GHf3ljCJkp/0xls47XI51FquoSL/xAeANCThf
	 ELw3kuMgVg+D9nfovPOL21Nb6LQp7Jg3r1SLmBL4MhPWIZsWe4tfe6lwEqPXXBPJLA
	 BbLg6NNx0kAAEOT4lH/oSoDMAHXOjpPsMpWQ01bmDHtuiZgZj0tdc2wHMhbZEY27zI
	 23tSD0nJ1HKAwI0ReYX1HTsOIXAoTeZ3BXJbmb5kAmNUpPT/2Ke0df3QJFsQ34Db6F
	 iumX12bN40TAQ==
Message-ID: <sashiko-outbox-294067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
 <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 15:31:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ARM: dts: qcom: msm8974: VDDCX pinned on and suspend_noirq
  SMD-RPM timeout
--

commit 83361c95d24cabb6286a7532c063de1b544c661f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: msm8974: attach the CX power domain to the GCC

This commit adds the MSM8974_VDDCX RPM power domain to the GCC device
node in qcom-msm8974.dtsi.

> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index 75ef02f2a6756..c7854ae0f2f99 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -1201,6 +1201,7 @@ gcc: clock-controller@fc400000 {
>  			#reset-cells =3D <1>;
>  			#power-domain-cells =3D <1>;
>  			reg =3D <0xfc400000 0x4000>;
> +			power-domains =3D <&rpmpd MSM8974_VDDCX>;
> =20
>  			clocks =3D <&rpmcc RPM_SMD_XO_CLK_SRC>,
>  				 <&sleep_clk>;

[Severity: High]
Does attaching MSM8974_VDDCX to gcc pin the power domain on and cause a
5-second SMD-RPM timeout during system suspend?

platform_probe() attaches gcc to MSM8974_VDDCX and powers it on, but
gcc_msm8974_desc in drivers/clk/qcom/gcc-msm8974.c omits .use_rpm =3D true.
Without runtime PM enabled in qcom_cc_really_probe(),
pm_runtime_suspended() stays false and genpd_power_off() pins VDDCX on.

During system suspend, genpd_suspend_noirq() -> genpd_finish_suspend() ->
genpd_sync_power_off() then tries to power off MSM8974_VDDCX via
qcom_rpm_smd_write() after suspend_device_irqs() has disabled
qcom_smd_edge_intr (requested without IRQF_NO_SUSPEND).

qcom_rpm_smd_write() blocks for 5 seconds and returns -ETIMEDOUT, leaving
VDDCX off in the RPM while Linux still considers it on and skips powering
it back on at resume.  When IRQs resume, the late reply also completes
rpm->ack with no waiter and desynchronizes the next SMD-RPM request.

Setting .use_rpm =3D true in gcc_msm8974_desc would allow gcc to runtime
suspend so MSM8974_VDDCX is not pinned on into suspend_noirq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-msm8974-us=
b-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com?part=3D5
