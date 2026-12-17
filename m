Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480229;
	b=gxpSiaj0BDM7ZJK49Wf6tJGzu/yAsdFHE0L13effD/vdtoqlOGfSXL9nZR6FUFnrOI0r
	 h12hfM07Wc8EwK/jmnDZI6/a0yu2gyv635Cvm/IPXktm0kxAKtWHkjTsyKwCVBbRbFNo8
	 i4B23JxRFdxpoMp1BQskUbdh2RRCuGclCprvA/FcmMvcp4aXqiSA+2H1kbmK6dYSh9Dtl
	 GjkfAfByUZ45wBwZAnO9QDe5dtwM8P5gnYu7OhXeVHX1bvhbPJ9/JkUjGoavpQPknCTwn
	 oRwM00M4RaCc6nQAthFnp9GBEACvLqy3G7b0qra51/+/m9WWBMQWyzUje5NRQi2Xjdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Boqsk/urbhLZylvftK0gQthZoDuE6cJtapyqWlmceHo=;
	b=nBM1bbpRwlwTUr+hY+GTuhipQ17I3yQmu1gcyXrvI8jyu/vPo8tpjisDRw/5neeOMUUb
	 eng/vrlfjTTGXwxZUQXwouKnhmvcPHOGrLk5UU+Zk0PhFG0YZFtRcoQVtSkkogazoko7+
	 S1mbXOM6oHXPebce2ASu86iWQdMOkHsmjeHCzfqZvXI/wB0UPYLvDKiPRDcBr08AmFQa9
	 eQEKYrqcyGkFlMxOR2zx4RcDFmNzlSJeAXq6dxUFrBoHy2FEa8y7b31ceCHSBXyw9pZf2
	 w08Asu8ZI/WX8fSE8wEc6yqZgTKa4/NS5rU0LvakBS5NJsI/P2FInfNsZPiIefEnuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm+L4WfQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DCA606A331;
	Thu, 17 Dec 2026 04:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm+L4WfQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5EC1F00936;
	Thu, 17 Dec 2026 04:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480228;
	bh=Boqsk/urbhLZylvftK0gQthZoDuE6cJtapyqWlmceHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nm+L4WfQwttRlFTDdotoOm4SaTTRhWoEIYSAtiZM6XTaAZXZEVhfDv87kr/yq3AoW
	 DjcJnaQN/ugVPo+2xNkkHCUswxjv4FegPg+kvD+tF1xdpMhfIAVE7A4hhNjC9BLS4e
	 PNBmtea9beQMWyeIOCf/ULoArIiD/bYZGqEblAfAn6i2+nmySzhBfR9xcvTKkGWtYZ
	 1xhmidbyrHllcpej9TfYa6LoQtYDr+P86gh74t3S6Tk24rmMCeCapHMHwwUCqe0TfF
	 +ZP8HHScf1i8INo4wWP1cbQhqAUR+GvrDXBmEQOIlkX6qIH//i6yU5mPXXmx85+DoD
	 koI6P4JMNZ/HQ==
Message-ID: <sashiko-outbox-274441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 04:03:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: CLK_NORD_DPRXCC unconditionally selects both Nord and
  Seca GCCs
--

commit fb0bf54ec4f9b7756bf3401e936b6106278e1215
Author: Taniya Das <taniya.das@oss.qualcomm.com>

clk: qcom: dprxcc: Add support for Seca DPRX

This commit adds the "qcom,seca-dprxcc0" compatible string to the Nord DPRX
clock controller driver and updates CLK_NORD_DPRXCC in Kconfig to also
select CLK_SECA_GCC.

> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index d076d28c10a5b..8f1b4cd795308 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -282,11 +282,12 @@ config CLK_NORD_DPRXCC
>  	tristate "Nord DPRX Clock Controller"
>  	depends on ARM64 || COMPILE_TEST
>  	select CLK_NORD_GCC
> +	select CLK_SECA_GCC
>  	default m if ARCH_QCOM

[Severity: Low]
Should CLK_NORD_DPRXCC unconditionally select both CLK_NORD_GCC and
CLK_SECA_GCC?

Enabling CLK_NORD_DPRXCC now forces a Nord-only kernel configuration to
build CLK_SECA_GCC (negcc-seca.o and nwgcc-seca.o), and forces a Seca-only
configuration to build all four Nord GCC drivers plus dprxcc1-nord.o even
though Seca only has DPRX0.

Using "depends on CLK_NORD_GCC || CLK_SECA_GCC" as in commit ecaec7714842
("clk: qcom: videocc-sm8350: use depend on instead of select"), or adding
a separate CLK_SECA_DPRXCC symbol for dprxcc0-nord.o, would avoid pulling
in the other SoC's clock drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-seca_clock=
s-v1-0-9ecfc2684fc9@oss.qualcomm.com?part=3D2
