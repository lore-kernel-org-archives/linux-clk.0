Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826674;
	b=PrkUHLFXWx39ZIJeSWdjg3wJ2mmtUq6SyFEJzKLrFhZa3euZCSxlFTSgcFHRzSK5UmCp
	 hkSx/KvrYqJN4CjtNIfug/djVEqM0xqeCGtHdJLmoOZhxKH8ddOnBYP5HY9+QNhVuI+S5
	 0p8rvW8QBKmhw495ahZ48PAOk2weaUzDL26zdzmCa9C8C+30tH+Cxn4LhCMFj8bWqbjR1
	 Kg05YJ9npJijfOn7EGNN++3/ayMCIUuLEU9A+e0yuTtM3QQ0dOASbgw+XaOVmQUm+GshU
	 j3vpHz9jVLqt8FxU3+s/kNjB4N+wVnwn3y5lbHvneCT7yfLpj2ius36Mrn0yDYhGdMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ebmPmdxhah+WG0qKgPtAIQj5JCTjJy1grAUDcEWCumo=;
	b=gpd59FPRq6r4S5V3HC0US2/k32zwGFFPOCGFWQVYlfuOGESLkoXjBn+W2wq+u75eVQuq
	 UTEcnsiUyxo/0xvtDt/Q22QQMAx/JFQZrjeBniEz++to7O2BOvuv6OIPBOzcYlwRdbOea
	 iK861BCgIaTHpF+Z9K4HmRe0vtdFvlKTbzqUKFbE34ftknRS2mQDrFyIy/6lc1lGUT6BZ
	 e8dQpU8aJNLWpN7zp2tdytnPG2AxhKHqNDoaNWVlY9mHqO7AV2uuhuLK/iGRoWH21OwR3
	 inr+BtC0lFp83j/7ZUllwn+EEA2QO798dbt5OxIkwEbIH2iEC1XHP6GJD58PkiBBK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQ4PvA50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28551606A31D;
	Wed,  9 Dec 2026 14:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQ4PvA50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69451F00936;
	Wed,  9 Dec 2026 14:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826674;
	bh=ebmPmdxhah+WG0qKgPtAIQj5JCTjJy1grAUDcEWCumo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lQ4PvA50flIVlNQZDS1zMOepU/iwBStT4Q5LKgQd4phZ5rIcsK+tS3eMAapSxg90y
	 vmYGM0Mohdr+7JSCvLCng/Cx7hJqjUcXWq0xEbFYZbpikKNNhqshKLwdlaKIUujaX5
	 KEWEmZbZLOH2HUME3sIQvWPU/gGmN9wq7qPCwW07Pm7z5WnlJmuqFYjhE3qdpvDmXo
	 3h1KW0nnj8OLYZg6Lan7GfFBr1h598qYlALZ5G+eOX2gLgh+B6nlDd0bNdkXux8Too
	 BJWKmg3L3LbThL7hijZS6yPXfR4C9WxWLUlM8T84SsZNVkyy3U6jXlpVf6oBWz4Kee
	 u15gucxPJvsYw==
Message-ID: <sashiko-outbox-258918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209141839.1235590-5-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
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
Date: Wed, 09 Dec 2026 14:31:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: BAR4 translation fails for TC9564
  clock-controller@1004
- [High] clk: toshiba: direct int/pointer casts break 64-bit builds in
  clk-tc9564
--

commit f2fd9e33ccfab50083de967ab8bd2f4f555a73f7
Author: Alex Elder <elder@kernel.org>

arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node

This commit adds the TC9564 clock and reset controller node under
pci-ep-bus@4 along with its fixed 25 MHz crystal clock node on the
QCS6490 RB3 Gen2 board.

> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/bo=
ot/dts/qcom/qcs6490-rb3gen2.dts
> index 6cdaf5d235461..dc62fc487645d 100644
> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts

[ ... ]

> @@ -979,6 +986,14 @@ pci-ep-bus@4 {
>  					#size-cells =3D <1>;
>  					/* Map 0x0-0x1fffff to BAR 4 */
>  					ranges =3D <0x0  0x4 0x0 0x0  0x200000>;
> +
> +					clock-controller@1004 {
> +						compatible =3D "toshiba,tc9564-clock";

[Severity: High]
Does the driver for this node fail to build on 64-bit architectures such
as arm64?

In commit "clk: toshiba: introduce a TC9564 clock driver",
drivers/clk/clk-tc9564.c casts directly between 32-bit int and 64-bit
void *:

drivers/clk/clk-tc9564.c:reset_adev_id_free() {
	unsigned int id =3D (unsigned int)data;
}

drivers/clk/clk-tc9564.c:tc9564_reset_auxdev_create() {
	ret =3D devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
}

On 64-bit builds these trigger -Wpointer-to-int-cast and
-Wint-to-pointer-cast warnings, which become build errors under
CONFIG_WERROR=3Dy.  Casting through unsigned long or uintptr_t avoids the
warnings.

> +						reg =3D <0x1004 0x10>;
> +						clocks =3D <&tc9564_xo_board>;
> +						#clock-cells =3D <1>;
> +						#reset-cells =3D <1>;
> +					};

[Severity: High]
Can clock-controller@1004 translate its reg property when dev@0,0 is
already a static DT node?

dev@0,0 defines placeholder ranges mapping BAR 4 to 0x84000.  Because
pci_set_of_node() binds this static node during enumeration, the Toshiba
0x0220 fixup of_pci_make_dev_node() sees pci_device_to_OF_node(pdev) is
already set and returns without calling of_pci_prop_ranges().

When tc9564_function_probe() calls of_platform_default_populate(), 0x1004
translates through that stale range to 0x85004, below pcie1's 0x40300000
MEM window in kodiak.dtsi.  of_bus_default_map() returns OF_BAD_ADDR, so
tc9564_clk_probe() fails in devm_platform_ioremap_resource() with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209141839.1235=
590-1-elder@riscstar.com?part=3D4
