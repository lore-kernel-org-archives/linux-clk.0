Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610867;
	b=RjmMhLRictIm+Io6vKCzo13Df/68zkBV47ygUvaKssjXMY0VvehMlZKYApOl7eIkbLsj
	 5vZqzOD0HK51DedKzlZ6wTIaO1W3/HgAjbLl+0K5yS5H5W0GCDQi9g4ndX8YOy64D5Heo
	 xxaHyymMtZpOo7dtI1EM7HIEBhwjbtxbi8aUO0/dMfrtG0QLy1YleNDDR37nJhlC5s0oG
	 DmOjCmEzfg9PsoVYsFRasQUiZ4OTKeQHCIMLw8uIDFYtAMwjdo/7Z6pGQ6CP55b+/g23q
	 SIMCHxVShIPlRsKPfXSuGsdlJ6qGiJ1jwjm6b3/5tR/WRksySCbw+Y3/43rBEgcdJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nsggerBxK3gK+F9SqZ4VxVMAVydwRC56wNm9KAyn8Ks=;
	b=4frnouyyfcFxpSMU5cDJXvhFlHOulqRmdw9PGbf/a3Sk8owABn8mJqMi9GXiSRjXHhtK
	 6shnr4llMg7ZeOaNuNiC2TdtgvkXceLO9HxJERlsPWtCQrDbxK3N2mEzIQ4XbqrEN26zG
	 2N0rxiBI+PR8SFkyghUDtx4XZ6OoW1ArD2d+1HyS1UJF3xS4MSSE0lruyMyVuGMPq87Vk
	 1ReCv58F97rDAzN66zwXpa012ulf34shfjd0Ht/hoiBHD7S6MIv5TeO8z4+G/WKJZ3LpL
	 zO0MiWrBgI2jfrxPjyUQfbpmerlhp4iDdcKhyRNc+sB+uUO9T/L5H94gGe90QwCjmwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrpYV3zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824A0606A31F;
	Wed, 30 Dec 2026 06:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrpYV3zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB65D1F000DA;
	Wed, 30 Dec 2026 06:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610867;
	bh=nsggerBxK3gK+F9SqZ4VxVMAVydwRC56wNm9KAyn8Ks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UrpYV3zcTXaO9ZYgQHE2KtZmppwPShWUJULT62HQ/LbMAOtJGWgbzc+PEsdNw8oD3
	 /6WdL6ghgt17N6im5d2BEOHFMDBx3lziwgQkqmRNbmkisPR186VZT/J8qnZ0OwfOqW
	 /6+Gk+GwkzikKbnV5FZb1RPap9Z1a37Foqygh5+6DQ3d+0Hy0/I44PrtigeyyLioLM
	 HmeqkePi4FurWu5s2D0sOw5o3X7MZlhHGO5RgWWkviRZv3bxz1By2wGkrgv4DO0ihR
	 O3MbMKQ7y44vaslFqSyY3BQHQ09hkioTGukW5uYHNDQRqbJ6lchimUWiIEuWfQIHCP
	 KiGmet5fOmckA==
Message-ID: <sashiko-outbox-292335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] clk: qcom: Add the Netrani global clock
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: SignKirigami <prcups@krgm.moe>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-netrani-clock-v3-v4-2-d9c833c70099@krgm.moe>
References: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
 <20261230-netrani-clock-v3-v4-2-d9c833c70099@krgm.moe>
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
Date: Wed, 30 Dec 2026 06:07:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: qcom: gcc-netrani: asymmetric QUPv3 SE5 div and QSPI0
  offsets
- [Medium] clk: qcom: gcc-netrani: wrong BRANCH_HALT check on clkref_en
  clocks
- [Medium] clk: qcom: gcc-netrani: NULL deref on rebind without
  suppress_bind_attrs
--

commit 4348051a6dd1413635cce252e34fb245c3cb60f3
Author: SignKirigami <prcups@krgm.moe>

clk: qcom: Add the Netrani global clock controller

This commit adds the Global Clock Controller (GCC) driver for Qualcomm
Netrani, providing clocks, reset controls, and power domains for peripherals
including QUP, PCIe, USB, and UFS.

> diff --git a/drivers/clk/qcom/gcc-netrani.c b/drivers/clk/qcom/gcc-netran=
i.c
> new file mode 100644
> index 0000000000000..93645c3e6d3a0
> --- /dev/null
> +++ b/drivers/clk/qcom/gcc-netrani.c
> @@ -0,0 +1,2764 @@

[ ... ]

> +static struct clk_branch gcc_eusb3_0_clkref_en =3D {
> +	.halt_reg =3D 0x9c00c,
> +	.halt_check =3D BRANCH_HALT,
> +	.clkr =3D {
> +		.enable_reg =3D 0x9c00c,
> +		.enable_mask =3D BIT(0),
> +		.hw.init =3D &(const struct clk_init_data) {
> +			.name =3D "gcc_eusb3_0_clkref_en",
> +			.ops =3D &clk_branch2_ops,
> +		},
> +	},
> +};

[Severity: Medium]
Should gcc_eusb3_0_clkref_en and the other four *_clkref_en clocks
(gcc_pcie_0_clkref_en, gcc_ufs_0_clkref_en, gcc_ufs_pad_clkref_en, and
gcc_usb3_0_clkref_en) use BRANCH_HALT_DELAY instead of BRANCH_HALT?

These 1-bit CLKREF_EN registers lack BIT(31) halt status, and the
register-compatible gcc-sm4450.c uses BRANCH_HALT_DELAY at the same 0x9c0xx
offsets.  With BRANCH_HALT, disabling one during suspend or unbind makes
clk_branch_wait() spin 200 us and WARN("... status stuck at 'on'").

[ ... ]

> +static struct clk_regmap_div gcc_qupv3_wrap0_s5_div_clk_src =3D {
> +	.reg =3D 0x2774c,
> +	.shift =3D 0,
> +	.width =3D 4,

[ ... ]

> +static struct clk_branch gcc_qupv3_wrap0_qspi0_clk =3D {
> +	.halt_reg =3D 0x27744,
> +	.halt_check =3D BRANCH_HALT_VOTED,

[ ... ]

> +static struct clk_regmap_div gcc_qupv3_wrap1_s5_div_clk_src =3D {
> +	.reg =3D 0x28744,
> +	.shift =3D 0,
> +	.width =3D 4,

[ ... ]

> +static struct clk_branch gcc_qupv3_wrap1_qspi0_clk =3D {
> +	.halt_reg =3D 0x28748,
> +	.halt_check =3D BRANCH_HALT_VOTED,

[Severity: Medium]
Are the register offsets for the QUPv3 wrapper 0 and wrapper 1 SE5 dividers
and QSPI0 branch clocks swapped or misaligned?

Every other register in wrapper 0 (0x27000) and wrapper 1 (0x28000) is
symmetric with a +0x1000 stride.  Here, wrapper 0 puts qspi0_clk at +0x744
and s5_div_clk_src at +0x74c, while wrapper 1 reverses them with
s5_div_clk_src at +0x744 and qspi0_clk at +0x748.

Sibling QUPv3 drivers (gcc-halliday.c and gcc-sc8280xp.c) place qspi0_clk
symmetrically 4 bytes before the SE divider.  On the misconfigured wrapper,
enabling or disabling qspi0_clk polls CBCR_CLK_OFF on the wrong register, a=
nd
rate queries on s5_div_clk_src read a CBCR or wrong register as the divider.

[ ... ]

> +static struct platform_driver gcc_netrani_driver =3D {
> +	.probe =3D gcc_netrani_probe,
> +	.driver =3D {
> +		.name =3D "gcc-netrani",
> +		.of_match_table =3D gcc_netrani_match_table,
> +	},
> +};

[Severity: Medium]
Can unbinding and rebinding gcc-netrani via sysfs cause a NULL pointer
dereference?

gcc_netrani_clocks[] holds file-scoped static clk_regmap structs, and
__clk_register() clears hw->init to NULL on first probe.  Without
.suppress_bind_attrs =3D true, rebinding via sysfs re-enters __clk_register=
()
with hw->init =3D=3D NULL and dereferences init->name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-netrani-cl=
ock-v3-v4-0-d9c833c70099@krgm.moe?part=3D2
