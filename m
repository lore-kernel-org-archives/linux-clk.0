Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330152;
	b=an6XvtuWYtoAZBvYE1CYItqlsKYUwapzJX6aLz4UQ/ml5H62UTnbMpfa6J+Rb3hS/WVa
	 jJWSizmsjyIygpksTtbTI8aNDGdcuK5MapeplWsPee5qb4NhehlKkisyO8AMWQSqykIjY
	 l5x9xvYZylGIxr9Cx0x+wpL9SF2Tmx/o29O2tAFwiI8l5oSR/7/bmK7R+nFvyjvYpp/C1
	 Sd1cZd1HVKCgM+FEWyZ79lQ/o1deHWcrIZqP6paqt71I8bHYTMNEuRO0VPQwVd5nCfaYW
	 YSTJAbzNz/keAf9qksFyraFHawc2+6gIKkm5Jo3G1wfZEXBoT3/W+V2Tu8IPmTqbB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330152;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ieyRJa7GpdjsRdENY3kUkuGI9Mr86ww2HWsV5HJ/sfk=;
	b=CbKjCfIdAreOZaQ0cd7AAnadMOBhIRKVHQh5RfQw1CNhm4kKSJFzFzSKPgmKhttC19rG
	 DezgH54zycCAsWs2Ou3lvC+r5+PyWzOwEJJ7aHpXpdaRmnDrDi/5S/CkbIWwDPPF4ZErz
	 v2zqz8atlUo+S8C3YFl+WnEuCxd4/XybuNnJnWPSByY9CM+zLLlbK/cCK0kvlImRyPeGU
	 4bPKny0cVIOHNMpX7DyH1S09DSAP8sGGFYs9uUUkQbxCKH3xheopxnw3GIPstIJSLA0iM
	 mnNq6Fc0i3sheJ1Z2mEECKJJ7zB/dwKzMQLzqD6wdnhTcfWs8sT46pQEt0f2oPOts4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Hi2GR7T0;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC54606A31F;
	Tue, 15 Dec 2026 10:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Hi2GR7T0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797330148; x=1797589348;
	bh=ieyRJa7GpdjsRdENY3kUkuGI9Mr86ww2HWsV5HJ/sfk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Hi2GR7T0A0C1JVSe6SrtAX0zRvsG3OljGznFMitCYHAXrUWsvcGYTaiQVsXl9HSbc
	 zpaOmxGXrdTUFUZGBYswo4vxPwVjybjKYg1WffDPm+sO+iEVHHqRelcPMsQE9MdKhC
	 OmVBBbd1w2z5WYNh9t/PvCmzkgKeusefhAWVCPyU0yCDqlTD2fiXHOQeM0ieFGXUZZ
	 Qo49pX+qA82ivJcqTKxzrqgHEE7j0N3pqUmfJF8kDwwP7nt1soZh02IGnG+AH/o/RB
	 jhcs4LdMsO5v76BIdvXfw/Uh44Y2W6gTn1bVFTAzMlLaL/SVL3jt6IzV7LmJu1zRD4
	 pTQGlJm8mbp8w==
Date: Tue, 15 Dec 2026 10:22:21 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, Eugen Hristev <ehristev@kernel.org>, Chun-Jie Chen <chun-jie.chen@mediatek.com>, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Message-ID: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com>
In-Reply-To: <20261213-aries-clk-v1-2-040b3aa93f07@yahoo.com>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com> <20261213-aries-clk-v1-2-040b3aa93f07@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 1f12e3b1381da10d218f78d717510d9143f58186
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Sunday, December 13th, 2026 at 12:24 PM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> Add the clock drivers for the MediaTek MT6983 (Dimensity 9000) PLLs
> (apmixedsys), the topckgen and VLP muxes and dividers, and the
> infracfg_ao and pericfg_ao gates.
>=20
> The PLL, mux and gate data are based on the MediaTek downstream driver.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/clk/mediatek/Kconfig                 |   12 +
>  drivers/clk/mediatek/Makefile                |    3 +
>  drivers/clk/mediatek/clk-mt6983-apmixedsys.c |  130 +++
>  drivers/clk/mediatek/clk-mt6983-infra_ao.c   |  162 +++
>  drivers/clk/mediatek/clk-mt6983-peri_ao.c    |  170 ++++
>  drivers/clk/mediatek/clk-mt6983-topckgen.c   | 1416 ++++++++++++++++++++=
++++++
>  drivers/clk/mediatek/clk-mt6983-vlpckgen.c   |  247 +++++
>  7 files changed, 2140 insertions(+)
>=20

...

> +static const struct mtk_pll_data apmixed_plls[] =3D {
> +=09PLL(CLK_APMIXED_MAINPLL, "mainpll", MAINPLL_CON0, MAINPLL_CON3,
> +=09    0xff000000, HAVE_RST_BAR | PLL_AO, BIT(23), 22, MAINPLL_CON1, 24,=
 0,
> +=09    0, 0, MAINPLL_CON1, 0),
> +=09PLL(CLK_APMIXED_UNIVPLL, "univpll", UNIVPLL_CON0, UNIVPLL_CON3,
> +=09    0xff000000, HAVE_RST_BAR | PLL_AO, BIT(23), 22, UNIVPLL_CON1, 24,=
 0,
> +=09    0, 0, UNIVPLL_CON1, 0),
> +=09PLL(CLK_APMIXED_MSDCPLL, "msdcpll", MSDCPLL_CON0, MSDCPLL_CON3, 0, 0,=
 0,
> +=09    22, MSDCPLL_CON1, 24, 0, 0, 0, MSDCPLL_CON1, 0),
> +=09PLL(CLK_APMIXED_MMPLL, "mmpll", MMPLL_CON0, MMPLL_CON3, 0xff000000,
> +=09    HAVE_RST_BAR | PLL_AO, BIT(23), 22, MMPLL_CON1, 24, 0, 0, 0,
> +=09    MMPLL_CON1, 0),

Why this PLL is marked with PLL_AO?

> +=09PLL(CLK_APMIXED_ADSPPLL, "adsppll", ADSPPLL_CON0, ADSPPLL_CON3, 0, 0,=
 0,
> +=09    22, ADSPPLL_CON1, 24, 0, 0, 0, ADSPPLL_CON1, 0),
> +=09PLL(CLK_APMIXED_TVDPLL, "tvdpll", TVDPLL_CON0, TVDPLL_CON3, 0, 0, 0, =
22,
> +=09    TVDPLL_CON1, 24, 0, 0, 0, TVDPLL_CON1, 0),
> +=09PLL(CLK_APMIXED_APLL1, "apll1", APLL1_CON0, APLL1_CON4, 0, 0, 0, 32,
> +=09    APLL1_CON1, 24, APLL1_TUNER_CON0, AP_PLL_CON3, 0, APLL1_CON2, 0),
> +=09PLL(CLK_APMIXED_APLL2, "apll2", APLL2_CON0, APLL2_CON4, 0, 0, 0, 32,
> +=09    APLL2_CON1, 24, APLL2_TUNER_CON0, AP_PLL_CON3, 5, APLL2_CON2, 0),
> +=09PLL(CLK_APMIXED_MPLL, "mpll", MPLL_CON0, MPLL_CON3, 0, PLL_AO, 0, 22,
> +=09    MPLL_CON1, 24, 0, 0, 0, MPLL_CON1, 0),
> +=09PLL(CLK_APMIXED_IMGPLL, "imgpll", IMGPLL_CON0, IMGPLL_CON3, 0, PLL_AO=
,
> +=09    0, 22, IMGPLL_CON1, 24, 0, 0, 0, IMGPLL_CON1, 0),

Same.

> +};
> +
> +static const struct mtk_clk_desc apmixed_desc =3D {
> +=09.plls =3D apmixed_plls,
> +=09.num_plls =3D ARRAY_SIZE(apmixed_plls),
> +};

This SoC has no apmixed gates?

> +
> +static const struct of_device_id of_match_clk_mt6983_apmixed[] =3D {
> +=09{ .compatible =3D "mediatek,mt6983-apmixedsys", .data =3D &apmixed_de=
sc },
> +=09{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, of_match_clk_mt6983_apmixed);

...

> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6983-infra_ao.c
> @@ -0,0 +1,162 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> + *
> + * Register layout from the MediaTek MT6983 vendor clock driver.

I don't think this needs comment in the driver. You can put Link: tag in
the commit message for vendor driver reference.

> + */
> +
> +#include <dt-bindings/clock/mediatek,mt6983-clk.h>
> +#include <dt-bindings/reset/mediatek,mt6983-resets.h>

Split to dt-bindings/{clock,reset}/mediatek,mt6983-infracfg-ao.h

> +#include <linux/clk-provider.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#include "clk-gate.h"
> +#include "clk-mtk.h"
> +#include "reset.h"
> +
> +static const struct mtk_gate_regs ifrao2_cg_regs =3D {
> +=09.set_ofs =3D 0x80,
> +=09.clr_ofs =3D 0x84,
> +=09.sta_ofs =3D 0x90,
> +};
> +
> +#define GATE_IFRAO2(_id, _name, _parent, _shift)=09=09=09\
> +=09GATE_MTK(_id, _name, _parent, &ifrao2_cg_regs, _shift,=09\
> +=09=09 &mtk_clk_gate_ops_setclr)
> +
> +static const struct mtk_gate_regs ifrao3_cg_regs =3D {
> +=09.set_ofs =3D 0x88,
> +=09.clr_ofs =3D 0x8c,
> +=09.sta_ofs =3D 0x94,
> +};
> +
> +#define GATE_IFRAO3(_id, _name, _parent, _shift)=09=09=09\
> +=09GATE_MTK(_id, _name, _parent, &ifrao3_cg_regs, _shift,=09\
> +=09=09 &mtk_clk_gate_ops_setclr)
> +
> +#define GATE_IFRAO3_FLAGS(_id, _name, _parent, _shift, _flags)=09\
> +=09GATE_MTK_FLAGS(_id, _name, _parent, &ifrao3_cg_regs, _shift,=09\
> +=09=09       &mtk_clk_gate_ops_setclr, _flags)
> +
> +static const struct mtk_gate_regs ifrao4_cg_regs =3D {
> +=09.set_ofs =3D 0xa4,
> +=09.clr_ofs =3D 0xa8,
> +=09.sta_ofs =3D 0xac,
> +};
> +
> +#define GATE_IFRAO4(_id, _name, _parent, _shift)=09=09=09\
> +=09GATE_MTK(_id, _name, _parent, &ifrao4_cg_regs, _shift,=09\
> +=09=09 &mtk_clk_gate_ops_setclr)
> +
> +static const struct mtk_gate_regs ifrao5_cg_regs =3D {
> +=09.set_ofs =3D 0xc0,
> +=09.clr_ofs =3D 0xc4,
> +=09.sta_ofs =3D 0xc8,
> +};
> +
> +#define GATE_IFRAO5(_id, _name, _parent, _shift)=09=09=09\
> +=09GATE_MTK(_id, _name, _parent, &ifrao5_cg_regs, _shift,=09\
> +=09=09 &mtk_clk_gate_ops_setclr)
> +
> +#define GATE_IFRAO5_FLAGS(_id, _name, _parent, _shift, _flags)=09\
> +=09GATE_MTK_FLAGS(_id, _name, _parent, &ifrao5_cg_regs, _shift,=09\
> +=09=09       &mtk_clk_gate_ops_setclr, _flags)
> +
> +static const struct mtk_gate_regs ifrao6_cg_regs =3D {
> +=09.set_ofs =3D 0xe0,
> +=09.clr_ofs =3D 0xe4,
> +=09.sta_ofs =3D 0xe8,
> +};
> +
> +#define GATE_IFRAO6(_id, _name, _parent, _shift)=09=09=09\
> +=09GATE_MTK(_id, _name, _parent, &ifrao6_cg_regs, _shift,=09\
> +=09=09 &mtk_clk_gate_ops_setclr)
> +
> +#define GATE_IFRAO6_FLAGS(_id, _name, _parent, _shift, _flags)=09\
> +=09GATE_MTK_FLAGS(_id, _name, _parent, &ifrao6_cg_regs, _shift,=09\
> +=09=09       &mtk_clk_gate_ops_setclr, _flags)
> +
> +static const struct mtk_gate ifrao_clks[] =3D {
> +=09GATE_IFRAO2(CLK_IFRAO_THERM, "ifrao_therm", "axi_sel", 10),
> +=09GATE_IFRAO2(CLK_IFRAO_DMA, "ifrao_dma", "axi_sel", 28),
> +=09GATE_IFRAO3(CLK_IFRAO_TRNG, "ifrao_trng", "axi_sel", 9),
> +=09GATE_IFRAO3(CLK_IFRAO_CPUM, "ifrao_cpum", "axi_sel", 11),
> +=09GATE_IFRAO3(CLK_IFRAO_CCIF1_AP, "ifrao_ccif1_ap", "axi_sel", 12),
> +=09GATE_IFRAO3(CLK_IFRAO_CCIF1_MD, "ifrao_ccif1_md", "axi_sel", 13),
> +=09GATE_IFRAO3(CLK_IFRAO_CCIF_AP, "ifrao_ccif_ap", "axi_sel", 23),
> +=09GATE_IFRAO3(CLK_IFRAO_DEBUGSYS, "ifrao_debugsys", "axi_sel", 24),
> +=09GATE_IFRAO3(CLK_IFRAO_CCIF_MD, "ifrao_ccif_md", "axi_sel", 26),
> +=09/* crypto engine, used by the secure world */
> +=09GATE_IFRAO3_FLAGS(CLK_IFRAO_SECORE, "ifrao_secore", "dxcc_sel", 27,
> +=09=09=09  CLK_IS_CRITICAL),
> +=09/* crypto engine, used by the secure world */
> +=09GATE_IFRAO3_FLAGS(CLK_IFRAO_DXCC_AO, "ifrao_dxcc_ao", "dxcc_sel", 28,
> +=09=09=09  CLK_IS_CRITICAL),
> +=09GATE_IFRAO3(CLK_IFRAO_DBG_TRACE, "ifrao_dbg_trace", "axi_sel", 29),
> +=09GATE_IFRAO4(CLK_IFRAO_CLDMABCLK, "ifrao_cldmabclk", "axi_sel", 3),
> +=09GATE_IFRAO4(CLK_IFRAO_CQ_DMA, "ifrao_cq_dma", "axi_sel", 27),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF5_AP, "ifrao_ccif5_ap", "axi_sel", 9),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF5_MD, "ifrao_ccif5_md", "axi_sel", 10),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF2_AP, "ifrao_ccif2_ap", "axi_sel", 16),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF2_MD, "ifrao_ccif2_md", "axi_sel", 17),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF3_AP, "ifrao_ccif3_ap", "axi_sel", 18),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF3_MD, "ifrao_ccif3_md", "axi_sel", 19),
> +=09GATE_IFRAO5(CLK_IFRAO_FBIST2FPC, "ifrao_fbist2fpc", "msdc_macro_sel",
> +=09=09    24),
> +=09/* device APC, used by the secure world */
> +=09GATE_IFRAO5_FLAGS(CLK_IFRAO_DAPC_SYNC, "ifrao_dapc_sync", "axi_sel", =
25,
> +=09=09=09  CLK_IS_CRITICAL),
> +=09GATE_IFRAO5(CLK_IFRAO_DPMAIF_MAIN, "ifrao_dpmaif_main",
> +=09=09    "dpmaif_main_sel", 26),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF4_AP, "ifrao_ccif4_ap", "axi_sel", 28),
> +=09GATE_IFRAO5(CLK_IFRAO_CCIF4_MD, "ifrao_ccif4_md", "axi_sel", 29),
> +=09GATE_IFRAO6(CLK_IFRAO_DPMAIF_26M, "ifrao_dpmaif_26m", "clk26m", 17),
> +=09/* memory subsystem */
> +=09GATE_IFRAO6_FLAGS(CLK_IFRAO_RG_HF_FMEM_SUB_CK,
> +=09=09=09  "ifrao_rg_hf_fmem_sub_ck", "mem_sub_sel", 29, CLK_IS_CRITICAL=
),

Remove _ck suffix in both bindings and name. The _ck in their downstream
simply means 'clock'. Same for _rg.

...

> +=09GATE_PERAO1(CLK_PERAO_SPI7_HCLK, "perao_spi7_hclk", "peri_hd_faxi_sel=
",
> +=09=09    0),
> +=09GATE_PERAO1(CLK_PERAO_FSFLASH, "perao_fsflash", "sflash_sel", 1),
> +=09GATE_PERAO1(CLK_PERAO_FSFLASH_FCLK, "perao_fsflash_fclk",
> +=09=09    "peri_hd_faxi_sel", 2),
> +=09GATE_PERAO1(CLK_PERAO_FSFLASH_HCLK, "perao_fsflash_hclk",
> +=09=09    "peri_hd_faxi_sel", 3),
> +=09/* I2C bus clock, not part of the I2C binding */

Should the binding allow this clock instead?

> +=09GATE_PERAO1_FLAGS(CLK_PERAO_IIC, "perao_iic", "peri_hd_faxi_sel", 4,
> +=09=09=09  CLK_IS_CRITICAL),
> +=09GATE_PERAO1(CLK_PERAO_APDMA, "perao_apdma", "peri_hd_faxi_sel", 5),
> +=09/* SSUSB APB clock, not part of the MTU3/xHCI bindings */

Same.

> +=09GATE_PERAO1_FLAGS(CLK_PERAO_SSUSB_PCLK, "perao_ssusb_pclk",
> +=09=09=09  "ssusb_xhci_sel", 6, CLK_IS_CRITICAL),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB_REF, "perao_ssusb_ref", "ssusb_xhci_sel",
> +=09=09    7),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB_FRMCNT, "perao_ssusb_frmcnt",
> +=09=09    "ssusb_xhci_sel", 8),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB_PHY, "perao_ssusb_phy", "ssusb_xhci_sel",
> +=09=09    9),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB_SYS, "perao_ssusb_sys", "usb_top_sel", 10=
),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB_XHCI, "perao_ssusb_xhci", "ssusb_xhci_sel=
",
> +=09=09    11),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB_DMA_BUS, "perao_ssusb_dma_bus",
> +=09=09    "peri_hd_faxi_sel", 12),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB_MCU_BUS, "perao_ssusb_mcu_bus",
> +=09=09    "peri_hd_faxi_sel", 13),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB1_REF, "perao_ssusb1_ref", "usb_top_1p_sel=
",
> +=09=09    14),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB1_FRMCNT, "perao_ssusb1_frmcnt",
> +=09=09    "ssusb_xhci_1p_sel", 15),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB1_PHY, "perao_ssusb1_phy", "usb_top_sel",
> +=09=09    16),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB1_SYS, "perao_ssusb1_sys", "usb_top_1p_sel=
",
> +=09=09    17),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB1_XHCI, "perao_ssusb1_xhci",
> +=09=09    "ssusb_xhci_1p_sel", 18),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB1_DMA_BUS, "perao_ssusb1_dma_bus",
> +=09=09    "peri_hd_faxi_sel", 19),
> +=09GATE_PERAO1(CLK_PERAO_SSUSB1_MCU_BUS, "perao_ssusb1_mcu_bus",
> +=09=09    "peri_hd_faxi_sel", 20),
> +=09GATE_PERAO1(CLK_PERAO_MSDC1_S, "perao_msdc1_s", "msdc30_1_sel", 21),
> +=09GATE_PERAO1(CLK_PERAO_MSDC1_H, "perao_msdc1_h", "peri_hd_faxi_sel", 2=
2),
> +=09GATE_PERAO1(CLK_PERAO_MSDC2_S, "perao_msdc2_s", "msdc30_2_sel", 23),
> +=09GATE_PERAO1(CLK_PERAO_MSDC2_H, "perao_msdc2_h", "peri_hd_faxi_sel", 2=
4),
> +=09GATE_PERAO1(CLK_PERAO_PCIE0_26M, "perao_pcie0_26m", "clk26m", 25),
> +=09GATE_PERAO1(CLK_PERAO_PCIE0_250M, "perao_pcie0_250m", "clk26m", 26),

Is clk26m a correct parent? If it's 250M, then it should be some PLL
divider.

> +=09GATE_PERAO1(CLK_PERAO_PCIE0_GFMUX, "perao_pcie0_gfmux", "tl_sel", 27)=
,
> +=09GATE_PERAO1(CLK_PERAO_PCIE1_26M, "perao_pcie1_26m", "clk26m", 28),
> +=09GATE_PERAO1(CLK_PERAO_PCIE1_250M, "perao_pcie1_250m", "clk26m", 29),
> +=09GATE_PERAO1(CLK_PERAO_PCIE1_GFMUX, "perao_pcie1_gfmux", "tl_sel", 30)=
,
> +=09GATE_PERAO1(CLK_PERAO_PCIE0_MEM, "perao_pcie0_mem", "peri_hf_fmem_sel=
",
> +=09=09    31),
> +=09GATE_PERAO2(CLK_PERAO_PCIE1_MEM, "perao_pcie1_mem", "peri_hf_fmem_sel=
",
> +=09=09    0),
> +=09GATE_PERAO2(CLK_PERAO_PCIE0_PCIE1_HCLK, "perao_pcie0_pcie1_hclk",
> +=09=09    "peri_hd_faxi_sel", 1),
> +};

...

> +=09FACTOR(CLK_TOP_UNIVPLL_D4_D2, "univpll_d4_d2", "univpll", 1, 8),
> +=09FACTOR(CLK_TOP_UNIVPLL_D4_D4, "univpll_d4_d4", "univpll", 1, 16),
> +=09FACTOR(CLK_TOP_UNIVPLL_D4_D8, "univpll_d4_d8", "univpll", 1, 32),
> +=09FACTOR(CLK_TOP_UNIVPLL_D5, "univpll_d5", "univpll", 1, 5),
> +=09FACTOR(CLK_TOP_UNIVPLL_D5_D2, "univpll_d5_d2", "univpll", 1, 10),
> +=09FACTOR(CLK_TOP_UNIVPLL_D5_D4, "univpll_d5_d4", "univpll", 1, 20),
> +=09FACTOR(CLK_TOP_UNIVPLL_D6, "univpll_d6", "univpll", 1, 6),
> +=09FACTOR(CLK_TOP_UNIVPLL_D6_D16, "univpll_d6_d16", "univpll", 1, 96),
> +=09FACTOR(CLK_TOP_UNIVPLL_D6_D2, "univpll_d6_d2", "univpll", 1, 12),
> +=09FACTOR(CLK_TOP_UNIVPLL_D6_D4, "univpll_d6_d4", "univpll", 1, 24),
> +=09FACTOR(CLK_TOP_UNIVPLL_D6_D8, "univpll_d6_d8", "univpll", 1, 48),
> +=09FACTOR(CLK_TOP_UNIVPLL_D7, "univpll_d7", "univpll", 1, 7),
> +=09FACTOR(CLK_TOP_OSC_D10, "osc_d10", "ulposc", 1, 10),

Is the ulposc clock defined anywhere?

> +=09FACTOR(CLK_TOP_OSC_D16, "osc_d16", "ulposc", 1, 16),
> +=09FACTOR(CLK_TOP_OSC_D2, "osc_d2", "ulposc", 1, 2),
> +=09FACTOR(CLK_TOP_OSC_D4, "osc_d4", "ulposc", 1, 4),
> +=09FACTOR(CLK_TOP_OSC_D7, "osc_d7", "ulposc", 1, 7),
> +=09FACTOR(CLK_TOP_OSC_D8, "osc_d8", "ulposc", 1, 8),
> +};

...

> +static const char * const disp0_parents[] =3D {
> +=09"clk26m",
> +=09"univpll_d6_d2",
> +=09"mainpll_d5_d2",
> +=09"mmpll_d6_d2",
> +=09"univpll_d5_d2",
> +=09"univpll_d4_d2",
> +=09"mmpll_d7",
> +=09"univpll_d6",
> +=09"mainpll_d5",
> +=09"mainpll_d4",
> +=09"tvdpll",
> +=09"univpll_d4",
> +=09"mmpll_d4",
> +=09"mmpll_d5_d2",
> +};
> +
> +static const char * const disp1_parents[] =3D {
> +=09"clk26m",
> +=09"univpll_d6_d2",
> +=09"mainpll_d5_d2",
> +=09"mmpll_d6_d2",
> +=09"univpll_d5_d2",
> +=09"univpll_d4_d2",
> +=09"mmpll_d7",
> +=09"univpll_d6",
> +=09"mainpll_d5",
> +=09"mainpll_d4",
> +=09"tvdpll",
> +=09"univpll_d4",
> +=09"mmpll_d4",
> +=09"mmpll_d5_d2",
> +};

These look identical. Consider having single disp_parents and then using
it for disp and disp1 muxes. Same applies to other parents.

...

> +static const struct mtk_mux top_muxes[] =3D {
> +=09/* peripheral bus */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_TOP_PERI_HD_FAXI, "peri_hd_faxi_sel",
> +=09=09=09=09   peri_hd_faxi_parents, CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0=
_CLR,
> +=09=09=09=09   8, 3, 15, CLK_CFG_UPDATE_0, 1,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),
> +=09MUX_GATE_CLR_SET_UPD(CLK_TOP_UFS_HD_HAXI, "ufs_hd_haxi_sel",
> +=09=09=09     ufs_hd_haxi_parents, CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0_C=
LR,
> +=09=09=09     16, 3, 23, CLK_CFG_UPDATE_0, 2),
> +=09/* main bus */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_TOP_BUS_AXIMEM, "bus_aximem_sel",
> +=09=09=09=09   bus_aximem_parents, CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0_C=
LR, 24,
> +=09=09=09=09   3, 31, CLK_CFG_UPDATE_0, 3,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),
> +=09/* main bus */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_TOP_AXI, "axi_sel", axi_parents,
> +=09=09=09=09   CLK_CFG_0, CLK_CFG_0_SET, CLK_CFG_0_CLR, 0, 3, 7,
> +=09=09=09=09   CLK_CFG_UPDATE_0, 0, CLK_IS_CRITICAL | CLK_SET_RATE_PAREN=
T),
> +=09MUX_GATE_CLR_SET_UPD(CLK_TOP_DISP0, "disp0_sel", disp0_parents,
> +=09=09=09     CLK_CFG_1, CLK_CFG_1_SET, CLK_CFG_1_CLR, 0, 4, 7,
> +=09=09=09     CLK_CFG_UPDATE_0, 4),
> +=09MUX_GATE_CLR_SET_UPD(CLK_TOP_DISP1, "disp1_sel", disp1_parents,
> +=09=09=09     CLK_CFG_1, CLK_CFG_1_SET, CLK_CFG_1_CLR, 8, 4, 15,
> +=09=09=09     CLK_CFG_UPDATE_0, 5),
> +=09MUX_GATE_CLR_SET_UPD(CLK_TOP_MDP0, "mdp0_sel", mdp0_parents, CLK_CFG_=
1,
> +=09=09=09     CLK_CFG_1_SET, CLK_CFG_1_CLR, 16, 4, 23, CLK_CFG_UPDATE_0,=
 6),
> +=09MUX_GATE_CLR_SET_UPD(CLK_TOP_MDP1, "mdp1_sel", mdp1_parents, CLK_CFG_=
1,
> +=09=09=09     CLK_CFG_1_SET, CLK_CFG_1_CLR, 24, 4, 31, CLK_CFG_UPDATE_0,=
 7),
> +=09/*
> +=09 * Multimedia infrastructure bus: every display, camera and video
> +=09 * register goes through it. Not modelled as a power domain yet.
> +=09 */

Don't abuse CLK_IS_CRITICAL for this. You can tell users to use
clk_ignore_unused until the DT is mature, or model it as power domain,
since mediatek driver allows to bind clocks for these.

> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_TOP_MMINFRA, "mminfra_sel", mminfra_pa=
rents,
> +=09=09=09=09   CLK_CFG_2, CLK_CFG_2_SET, CLK_CFG_2_CLR, 0, 4, 7,
> +=09=09=09=09   CLK_CFG_UPDATE_0, 8, CLK_IS_CRITICAL),

...

> +#define VLP_CLK_CFG_UPDATE=09=090x0004
> +#define VLP_CLK_CFG_0=09=09=090x0008
> +#define VLP_CLK_CFG_0_SET=09=090x000c
> +#define VLP_CLK_CFG_0_CLR=09=090x0010
> +#define VLP_CLK_CFG_1=09=09=090x0014
> +#define VLP_CLK_CFG_1_SET=09=090x0018
> +#define VLP_CLK_CFG_1_CLR=09=090x001c
> +#define VLP_CLK_CFG_2=09=09=090x0020
> +#define VLP_CLK_CFG_2_SET=09=090x0024
> +#define VLP_CLK_CFG_2_CLR=09=090x0028
> +#define VLP_CLK_CFG_3=09=09=090x002c
> +#define VLP_CLK_CFG_3_SET=09=090x0030
> +#define VLP_CLK_CFG_3_CLR=09=090x0034
> +
> +static const char * const apxgpt66m_bclk_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +};
> +
> +static const char * const dxcc_vlp_parents[] =3D {
> +=09"clk26m",
> +=09"mainpll_d4_d2",
> +=09"mainpll_d4_d4",
> +=09"mainpll_d4_d8",
> +=09"osc_d10",
> +};
> +
> +static const char * const scp_parents[] =3D {
> +=09"clk26m",
> +=09"univpll_d4",
> +=09"univpll_d3",
> +=09"mainpll_d3",
> +=09"univpll_d6",
> +=09"apll1",
> +=09"mainpll_d4",
> +=09"mainpll_d7",
> +=09"osc_d10",
> +};
> +
> +static const char * const vlp_pwrap_ulposc_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +=09"osc_d7",
> +=09"osc_d8",
> +=09"osc_d16",
> +=09"mainpll_d7_d8",
> +};
> +
> +static const char * const vlp_spmi_p_mst_parents[] =3D {
> +=09"clk26m",
> +=09"clk13m",
> +=09"osc_d8",
> +=09"osc_d10",
> +=09"osc_d16",
> +=09"osc_d7",
> +=09"clk32k",
> +=09"mainpll_d7_d8",
> +=09"mainpll_d6_d8",
> +=09"mainpll_d5_d8",
> +};
> +
> +static const char * const vlp_spmi_m_mst_parents[] =3D {
> +=09"clk26m",
> +=09"clk13m",
> +=09"osc_d8",
> +=09"osc_d10",
> +=09"osc_d16",
> +=09"osc_d7",
> +=09"clk32k",
> +=09"mainpll_d7_d8",
> +=09"mainpll_d6_d8",
> +=09"mainpll_d5_d8",
> +};

Use one array for these.

> +static const char * const dvfsrc_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +};
> +
> +static const char * const pwm_vlp_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d4",
> +=09"clk32k",
> +=09"osc_d10",
> +=09"mainpll_d4_d8",
> +};
> +
> +static const char * const axi_vlp_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +=09"osc_d2",
> +=09"mainpll_d7_d4",
> +=09"mainpll_d7_d2",
> +};
> +
> +static const char * const dbgao_26m_parents[] =3D {
> +=09"osc_d10",
> +=09"clk26m",
> +};
> +
> +static const char * const systimer_26m_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +};
> +
> +static const char * const sspm_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +=09"mainpll_d5_d2",
> +=09"mainpll_d9",
> +=09"ulposc",
> +=09"mainpll_d4_d2",
> +=09"mainpll_d7",
> +};
> +
> +static const char * const sspm_f26m_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +};
> +
> +static const char * const apeint_66m_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +=09"osc_d4",
> +};
> +
> +static const char * const srck_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +};
> +
> +static const char * const sramrc_parents[] =3D {
> +=09"clk26m",
> +=09"osc_d10",
> +};
> +
> +static const struct mtk_mux vlp_muxes[] =3D {
> +=09MUX_GATE_CLR_SET_UPD(CLK_VLP_APXGPT66M_BCLK, "apxgpt66m_bclk_sel",
> +=09=09=09     apxgpt66m_bclk_parents, VLP_CLK_CFG_0, VLP_CLK_CFG_0_SET,
> +=09=09=09     VLP_CLK_CFG_0_CLR, 16, 1, 23, VLP_CLK_CFG_UPDATE, 2),
> +=09/* crypto engine, used by the secure world */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_DXCC_VLP, "dxcc_vlp_sel",
> +=09=09=09=09   dxcc_vlp_parents, VLP_CLK_CFG_0, VLP_CLK_CFG_0_SET,
> +=09=09=09=09   VLP_CLK_CFG_0_CLR, 24, 3, 31, VLP_CLK_CFG_UPDATE, 3,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),
> +=09/* SCP co-processor */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_SCP, "scp_sel", scp_parents,
> +=09=09=09=09   VLP_CLK_CFG_0, VLP_CLK_CFG_0_SET, VLP_CLK_CFG_0_CLR, 0, 4=
, 7,
> +=09=09=09=09   VLP_CLK_CFG_UPDATE, 0, CLK_IS_CRITICAL | CLK_SET_RATE_PAR=
ENT),
> +=09/* PMIF, also used by the co-processors */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_PWRAP_ULPOSC, "vlp_pwrap_ulposc_se=
l",
> +=09=09=09=09   vlp_pwrap_ulposc_parents, VLP_CLK_CFG_0, VLP_CLK_CFG_0_SE=
T,
> +=09=09=09=09   VLP_CLK_CFG_0_CLR, 8, 3, 15, VLP_CLK_CFG_UPDATE, 1,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),
> +=09/* SPMI, also used by the co-processors */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_SPMI_P_MST, "vlp_spmi_p_mst_sel",
> +=09=09=09=09   vlp_spmi_p_mst_parents, VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET,
> +=09=09=09=09   VLP_CLK_CFG_1_CLR, 0, 4, 7, VLP_CLK_CFG_UPDATE, 4,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),
> +=09/* SPMI, also used by the co-processors */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_SPMI_M_MST, "vlp_spmi_m_mst_sel",
> +=09=09=09=09   vlp_spmi_m_mst_parents, VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET,
> +=09=09=09=09   VLP_CLK_CFG_1_CLR, 8, 4, 15, VLP_CLK_CFG_UPDATE, 5,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),
> +=09/* DVFS resource controller, not handled by Linux */

Is it? There's dvfsrc driver, unless you mean some coprocessor (SSPM or SPM=
)
controls it.

> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_DVFSRC, "dvfsrc_sel", dvfsrc_paren=
ts,
> +=09=09=09=09   VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET, VLP_CLK_CFG_1_CLR, 16, =
1, 23,
> +=09=09=09=09   VLP_CLK_CFG_UPDATE, 6, CLK_IS_CRITICAL | CLK_SET_RATE_PAR=
ENT),
> +=09MUX_GATE_CLR_SET_UPD(CLK_VLP_PWM_VLP, "pwm_vlp_sel", pwm_vlp_parents,
> +=09=09=09     VLP_CLK_CFG_1, VLP_CLK_CFG_1_SET, VLP_CLK_CFG_1_CLR, 24, 3=
, 31,
> +=09=09=09     VLP_CLK_CFG_UPDATE, 7),
> +=09/* always-on bus */
> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_AXI_VLP, "axi_vlp_sel",
> +=09=09=09=09   axi_vlp_parents, VLP_CLK_CFG_2, VLP_CLK_CFG_2_SET,
> +=09=09=09=09   VLP_CLK_CFG_2_CLR, 0, 3, 7, VLP_CLK_CFG_UPDATE, 8,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),
> +=09MUX_GATE_CLR_SET_UPD(CLK_VLP_DBGAO_26M, "dbgao_26m_sel",
> +=09=09=09     dbgao_26m_parents, VLP_CLK_CFG_2, VLP_CLK_CFG_2_SET,
> +=09=09=09     VLP_CLK_CFG_2_CLR, 8, 1, 15, VLP_CLK_CFG_UPDATE, 9),
> +=09/* system timer (arch timer) */

Are you sure about '(arch timer)' part? I think it's downstream comment,
but systimer doesn't feed arch timer on older SoCs.

> +=09MUX_GATE_CLR_SET_UPD_FLAGS(CLK_VLP_SYSTIMER_26M, "systimer_26m_sel",
> +=09=09=09=09   systimer_26m_parents, VLP_CLK_CFG_2, VLP_CLK_CFG_2_SET,
> +=09=09=09=09   VLP_CLK_CFG_2_CLR, 16, 1, 23, VLP_CLK_CFG_UPDATE, 10,
> +=09=09=09=09   CLK_IS_CRITICAL | CLK_SET_RATE_PARENT),

Best regards,
Roman
