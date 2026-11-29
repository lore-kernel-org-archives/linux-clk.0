Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956489;
	b=U4EP/X6vHwOvhwkQ9VcbbIUBXHqV0Dj/IRauKhhZXiGytf/b8sJ1Twp7fQxUYFzLXCwj
	 p+477JQr/aJcxsDVPw2dRKg1YQXIM3M4tXdIIyp0HztTXOIHj5g1kH+YXeUWtGec+cKh6
	 a0De9NxVBhlZjHNqt/wq0ckr/AB3SfGb9mPLu7/EGX8q1F5yM1S+evLnJe66ZukV6nOCd
	 JnRyyRe+GobdUz6FfkSI2kNr74DTiG0FM93c1zcu/CMW8kLnuYdU3Lo1gymhWQcv3jMpB
	 /9e0bwkjJT03VDGd7e2bcuZz01gvO8WFD2YUJQaP/aWBQJwqrV55TvU4Q/9T423MGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wIPcpmEXzhk/6m18sM4IovqviFX8EkAzGxiMEgR1G/M=;
	b=cSrkEFsnZFKg+VhutoH0pND/VfXA7rNex6ISLqGTh3g00XcQYcgJ0TFWUwSrjARs/NV1
	 wJtjTNQ1y7Fx3iJGjIOcpEueagUsvoGEgDcPkbrb3qlTTLhZ5mt8eFBbCssxg1FdNWbiU
	 afXno3Yn7yyjYNBjS0kHtgeAZ0+w1LkDvzo2yaF24GgyJJkbJwJTSPq04Jqzdbn1TVaPs
	 XmatD5NxbOM9X9ElfKlRDduvr7B/0RIACB5oJjjAblt71dG98xZFsIEs7N2CyR4GoabJL
	 IOJ9iHGcNdEb3cdGVPBOJbFEwKyRqiBC+wC2DZAkI4WP/bf/6rG51mGrOe4mxLeeetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztje1W3L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60D1606A31C;
	Sun, 29 Nov 2026 12:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztje1W3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2398A1F00898;
	Sun, 29 Nov 2026 12:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956489;
	bh=wIPcpmEXzhk/6m18sM4IovqviFX8EkAzGxiMEgR1G/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ztje1W3Lffz9rMbMEEN5ZXB3Ycvb/YWU/S3pOEMgedeE3rTnH3ECgwsGXjD5N25al
	 buHgO5sYwILtcXSPoZCSt/Uz2vOBpO3386XSbrXx6hNk8HjhrHH5bOFJMKXoOSDh4Z
	 kKxIiamnS6ieHYHDgUsMhd/dbT3imUwMtx8/gU41G9idMtKy4moO9/FEVwxb1rJwcj
	 T50Kafsmb8qDmp6FG7B3+RdO42KxGdTAWTaaiOdyDjR1bhxmtDfZXlVryTK9IiiADK
	 Md6xZRThGMJmrAJ2I0nUTnsyHR3Rp4BuKqxxp36lDITurWWxQGP5jzzyAKV8eXKEfX
	 Qa7ORWRmkiDGw==
Message-ID: <sashiko-outbox-239604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:48:08 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] riscv: dts: spacemit: k3: syscon_apmu clock-names mismatch with
  ccu-k3.c
--

commit ae676ef5f4ab9bc45c70f9e62a3c06fdadbd5d6b
Author: Cody Kang <codykang@vsit.ai>

riscv: dts: spacemit: k3: add display nodes

This commit adds k3-display.dtsi defining the two Saturn DPU nodes, the
two DP/eDP controller nodes with their PHY children, and an override on
syscon_apmu to supply the PHY PLL pixel clocks.

> diff --git a/arch/riscv/boot/dts/spacemit/k3-display.dtsi b/arch/riscv/bo=
ot/dts/spacemit/k3-display.dtsi
> new file mode 100644
> index 0000000000000..c870b0372d381
> --- /dev/null
> +++ b/arch/riscv/boot/dts/spacemit/k3-display.dtsi

[ ... ]

> +/*
> + * Feed the PHY PLL pixel clocks back in as the APMU mux parents. This l=
ives
> + * here, not in k3.dtsi: the PHYs only exist where this file is included.
> + */
> +&syscon_apmu {
> +	clocks =3D <&osc_32k>, <&vctcxo_1m>, <&vctcxo_3m>, <&vctcxo_24m>,
> +		 <&edp0_phy>, <&dp1_phy>;
> +	clock-names =3D "osc", "vctcxo_1m", "vctcxo_3m", "vctcxo_24m",
> +		      "edp0_pll_pxclk", "edp1_pll_pxclk";
> +};

[Severity: High]
Do the clock-names "edp0_pll_pxclk" and "edp1_pll_pxclk" match what the K3
APMU clock driver looks up for the eDP pixel clock mux parents?

In drivers/clk/spacemit/ccu-k3.c, both edp0_pclk_parents and
edp1_pclk_parents specify CCU_PARENT_NAME(external_clk), which sets
.fw_name =3D "external_clk":

drivers/clk/spacemit/ccu-k3.c {
    ...
static const struct clk_parent_data edp0_pclk_parents[] =3D {
	CCU_PARENT_HW(lcd_pxclk),
	CCU_PARENT_NAME(external_clk),
};
CCU_MUX_GATE_DEFINE(edp0_pxclk, edp0_pclk_parents, APMU_LCD_EDP_CTRL, 2, 1,=
 BIT(1), 0);

static const struct clk_parent_data edp1_pclk_parents[] =3D {
	CCU_PARENT_HW(dsi4ln2_lcd_pxclk),
	CCU_PARENT_NAME(external_clk),
};
    ...
}

Because syscon_apmu does not have a clock named "external_clk", the clock
core cannot resolve the PHY PLL parent for edp0_pxclk or edp1_pxclk, and
spacemit_dp_probe() -> clk_set_parent(dp->pxclk, dp->pll_clk) will fail
with -EINVAL when edp0 or dp1 is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-k3-display=
-v4-0-ce6cf7988202@gmail.com?part=3D13
