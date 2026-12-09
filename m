Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823059;
	b=XebKPyWb+ce4zblAF6m36itX3WfqWzQpUDhalTr7c2pQI4FKCJIsyCyiqfmY7iuu9KIQ
	 HtYoG7u4k7PGpHXTz6x1kJIpHaj4G1Dk6Ku80Hd5glA7p8Qh5JnHXLF0uJyV9Ry0Bzjcn
	 1pMpH08HNIygjCIUufgnek91zY63GBaP6drDeidmE5qfXRQNexm+he3QVLc1kvQ3jnCGU
	 U6C/qRYS6SIkE2mz0u9LhE/B4UpXmIUKdiv0iaVnkVVvt6KrVZhz6nnXSoq1ex2cAlbj6
	 iLNjmD0C0MB95NAWgbee7KTbDciJegbvvmZT+rI5z965KlW/tHfAe0oBA/IYa50YljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p4gb4aIaj/Uo63SFhN+yWFhcNCXgzx2DQrwUJoT74DY=;
	b=m+8eHKp0MLAMJaWAW5uG4+JS60DOYVbMCX+DHaZSCWUAKmrgUjNdAIxxVCME8+zWsO9A
	 X3cLUAnqt+bGPJfIcad3aayiXg/LTXHP/MHCtE8W3ztdh4sC9a80DdG9K7PVMdn+ACVoS
	 4bNbXKyxuTFqK+iRHzxX0EzbL+9xXxYvz+E2OA31GjCXUPKAx1TCI3adggSxCBEv4/qwL
	 m01m0zkZCMUFLB5Kx0xdGl0+nzlPCLAUsxRC34vq5tZLXccoSxZIxDlNfJrGxSPqTnmXf
	 sIGc6uEu47QOJnyRHsRfng0sCjip/MMV6EIUBabP5oY2P8n/o57h9zK5KS8IjCjxRjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYtq7Vdm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD502606A32D;
	Wed,  9 Dec 2026 13:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYtq7Vdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3001F0092B;
	Wed,  9 Dec 2026 13:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823059;
	bh=p4gb4aIaj/Uo63SFhN+yWFhcNCXgzx2DQrwUJoT74DY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GYtq7Vdm3BH6G5tWLYH3aM5PEb6JY2mmm1GiCaVRLIb0BW8AUaLyWkZ1bZl56Ih+s
	 unFB/XJFLWI1g0ysQ5EXFO0mO1bQSqdlhtxJGP0pPL3ysyRTlL2lUsW3nnMX7dkPRD
	 WpV87RPPrZj6ZXyjcWVVOJqOGypYZ8WitrROB0RezepHbI/E9o5TX/IMLIbxDvvNiK
	 fWeiG39Ou4jBcCbIGKPwG8D+iWKNLN1gfi3JP07ls73yzD5VyzhDdcZP5l0iqEJK1M
	 osLohez6pxmWXhmb1Oh/1ayK917lm+0E95ri8m+4t7hdfUSytjvg9axTm6cupS/eZW
	 +berEFnNzT4TA==
Message-ID: <sashiko-outbox-258809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209132001.1163105-5-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
 <20261209132001.1163105-5-elder@riscstar.com>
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
Date: Wed, 09 Dec 2026 13:30:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: BAR4 translation fails for TC9564
  clock-controller@1004
- [High] clk: toshiba: uninitialized adev passed to
  devm_add_action_or_reset()
- [Medium] clk: toshiba: parent clk reference leak on rate mismatch in
  pll_register()
--

commit 71aa52800f2c08068f27365fca805867db36286b
Author: Alex Elder <elder@kernel.org>

arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node

This commit adds the TC9564 clock and reset controller node under
pci-ep-bus@4 along with its 25 MHz fixed-clock crystal source on QCS6490
RB3Gen2.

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
Does tc9564_reset_auxdev_create() in drivers/clk/clk-tc9564.c (from commit
"clk: toshiba: introduce a TC9564 clock driver") pass an uninitialized adev
pointer to devm_add_action_or_reset()?

drivers/clk/clk-tc9564.c:tc9564_reset_auxdev_create() {
	...
	ret =3D devm_add_action_or_reset(dev, reset_adev_id_free, adev);
	if (ret)
		return ret;

	adev =3D __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
					      TC9564_RESET_DEV_NAME,
					      aux_data, id);
	...
}

When reset_adev_id_free() runs on probe failure or device unbind, it reads
adev->id from stack garbage and crashes while leaking the IDA id.

Even if adev were initialized, devres runs in LIFO order so
auxiliary_device_destroy() frees adev before reset_adev_id_free() runs,
causing a use-after-free.  Passing id directly as (void *)(unsigned long)id
avoids both problems.

> +						reg =3D <0x1004 0x10>;

[Severity: High]
Can reg =3D <0x1004 0x10> translate into a valid MMIO resource without dyna=
mic
updates to dev@0,0's ranges?

Because dev@0,0 is a static DT node, of_pci_make_dev_node() returns early
and leaves the placeholder BAR 4 range (0x84000) unmodified.  Translating
0x1004 yields 0x85004, which is below pcie1's 0x40300000 MMIO window in
kodiak.dtsi, so of_bus_default_map() returns OF_BAD_ADDR.

As a result, of_address_count() returns 0 and tc9564_clk_probe() fails in
devm_platform_ioremap_resource() with -EINVAL on every boot until the
prerequisite PCI DT ranges update series is merged.

> +						clocks =3D <&tc9564_xo_board>;

[Severity: Medium]
Does pll_register() in drivers/clk/clk-tc9564.c leak the parent clock
reference when the oscillator rate is not 25 MHz?

After acquiring parent via of_clk_get(), pll_register() returns
ERR_PTR(-EINVAL) on a rate mismatch before reaching clk_put(parent).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209132001.1163=
105-1-elder@riscstar.com?part=3D4
