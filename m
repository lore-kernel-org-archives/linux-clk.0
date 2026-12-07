Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670782;
	b=C+tfnQCz7At8ePVoBzZ94ayvAV6MbuqtGcoHjdyc9rxKR8xFfX60L9ooCl18jEoNXH/6
	 4xiaETxryqGopmWEDJnRFQaG2RG1es/iheHUkezHKA3u1DBx/4sAnl9YrZYH86aJ4LT9B
	 HK4hb8Q7X+VTKZQAnoZvj43/gYCL4hJvSc1Ag+KN528Ki9+UlqtY7KScCW/+FuqhrC6m/
	 vHZAizn3H4DiOYuSsBXc1NTtVmKkRd/21chRHGF8unYSYzl9XxPqRvGEdxsoAGyAkxy0S
	 QenmwbrAwhZuUgCSjjLYn0W3bGtrv/aYcJxCWxNXDDGQkUpJe64Om/7IoMOHVqK4FHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=arqsqd+1Yo27wW4TMWAaB16M5AWqqiyTI7o6yzkzbB8=;
	b=0U6rAgG3adU6i/GxbycIWVDLVLdEUwEBD7Sj9xaNMsl/ughiKpZqUp5RPQZmgXlfkCcr
	 m5npEWg1/eBgc6VRSvrXM56hjpCkHsdh0iiQd2AiRjvSDTO3ed/j8cX2Zt8W/XX4nnMVz
	 DoL9BOdRnvTozDH8RRo06wbZbHmG+NCinREbH53R6VFZpUI5gAweprbnLazJIw41GUh08
	 Wd5bv9odG1ZYJBQoG1qnaU0Mjo0Wac/k7DQqBjKO/vD2xuqBz/OwCfEi0W4XgRkuAwBy5
	 cdVyxuL4QxbJU0v094TKAvq8jFa5qgbfr7VlpzbjZ+85p7qfF0xImdXVLAl10nQA75A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GUmaI3s/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2E0606A31D;
	Mon,  7 Dec 2026 19:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUmaI3s/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C3B41F0093B;
	Mon,  7 Dec 2026 19:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670781;
	bh=arqsqd+1Yo27wW4TMWAaB16M5AWqqiyTI7o6yzkzbB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUmaI3s/3pCL2hvQRdOIyJ53BREJT8R6FtW1uEJdFFcs0qgs1etLpP73xNWG+ubuc
	 paECII+ApPHpOmLXW27l2I4QqkDVrKLJ/CFTM1UMTsneM7iVO8plkxIXUO6FfDUSFq
	 vZrN+SyLfuvSKzvqxK0dypyd2rgQ48OoFVjn34wHWT6l5JxTOXUSkRj8yRfom+GBBo
	 LYZeVlKRR19uDLwx5jU+HoHNnSYT9tWaNDGj1CCcobzKCHI6/hcBoZ0vNKw0IclEOA
	 WF4MzZPHc11rQLo4tut4Y3uj+oxKOZcUz+V23Ny97u3OuknZqNhRJzz518Gx4VkQR2
	 Xc3rRB86gOSPA==
Message-ID: <sashiko-outbox-254837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:13:01 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] clk: mediatek: mt6895-topckgen missing GPU mux bypass notifiers
- [High] clk: mediatek: mt6895 mainpll fixed factors allow retuning
  MAINPLL
- [Medium] clk: mediatek: mtk_clk_mux_hwv_enable() omits deferred
  reparent update
- [Medium] clk: mediatek: MT6895 bus muxes omit CLK_IS_CRITICAL allowing
  PLL unprepare
- [Low] clk: mediatek: mt6895-topckgen duplicates identical parent clock
  arrays
--

commit 1b8ee50cdb613128481bbf52daa7f3c8f5e4f09c
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 topckgen clock support

This commit adds the MT6895 topckgen clock driver, registering its fixed
dividers, muxes (including hardware-voter multimedia muxes), and audio
composite clocks.

> diff --git a/drivers/clk/mediatek/clk-mt6895-topckgen.c b/drivers/clk/med=
iatek/clk-mt6895-topckgen.c
> new file mode 100644
> index 0000000000000..76dc4da891413
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-topckgen.c

[ ... ]

> +static const struct mtk_fixed_factor top_divs[] =3D {
> +	FACTOR(CLK_TOP_MAINPLL_D3, "mainpll_d3", "mainpll", 1, 3),
> +	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
> +	FACTOR(CLK_TOP_MAINPLL_D4_D2, "mainpll_d4_d2", "mainpll", 1, 8),

[ ... ]

> +	FACTOR(CLK_TOP_MAINPLL_D9, "mainpll_d9", "mainpll", 1, 9),

[Severity: High]
Can defining the mainpll_d* fixed factors with FACTOR() allow peripheral
drivers to retune mainpll?

FACTOR() sets CLK_SET_RATE_PARENT, and mainpll uses mtk_pll_ops with
set_rate enabled.  When a consumer calls clk_set_rate() on a topckgen mux
with a mainpll_d* parent (such as ufs_sel in ufshcd_scale_clks()),
clk_factor_determine_rate() propagates the rate request to mainpll and
reprograms it.  That changes frequencies on shared system buses like
axi_sel and mem_sub_sel, risking system instability or lockups, and also
prevents dedicated PLLs like msdcpll_d2 or adsppll from being selected.

Defining the mainpll dividers with FACTOR_FLAGS(..., 0) as other MediaTek
topckgen drivers do would prevent rate propagation to mainpll.

[ ... ]

> +static const char * const camtg_parents[] =3D {
> +	"tck_26m_mx9_ck",
> +	"univpll_192m_d8",
> +	"univpll_d6_d8",
> +	"osc_d10",
> +	"univpll_d6_d16",
> +	"clk13m",
> +	"univpll_192m_d16",
> +	"univpll_192m_d32",
> +	"univpll_192m_d10"
> +};
> +
> +static const char * const camtg2_parents[] =3D {
> +	"tck_26m_mx9_ck",
> +	"univpll_192m_d8",
> +	"univpll_d6_d8",
> +	"osc_d10",
> +	"univpll_d6_d16",
> +	"clk13m",
> +	"univpll_192m_d16",
> +	"univpll_192m_d32",
> +	"univpll_192m_d10"
> +};

[Severity: Low]
This isn't a bug, but the driver defines 14 groups of verbatim identical
parent arrays (such as camtg_parents through camtg7_parents,
apll_i2s0_mck_parents through apll_i2s9_mck_parents, and seninf_parents
through seninf4_parents).  Sharing a single array per identical parent
list would trim roughly 280 lines of duplicated static tables.

[ ... ]

> +	/* CLK_CFG_1 */
> +	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_DISP0_SEL, "disp0_sel",
> +				 disp0_parents, 0x020, 0x024, 0x028,
> +				 HWV_CLK_CFG_1_DONE, HWV_CLK_CFG_1_SET,
> +				 HWV_CLK_CFG_1_CLR,
> +				 0, 4, 7, 0x004, 4),

[Severity: Medium]
Does reparenting one of these nine hardware-voter muxes while gated off
leave the hardware stuck on its old parent after enable?

mtk_mux_gate_hwv_clr_set_upd_ops (from commit "clk: mediatek: clk-mux:
Add ops for HWV muxes without FENC") uses mtk_clk_mux_set_parent_setclr_loc=
k(),
which sets mux->reparent =3D true when upd_shift >=3D 0.  Unlike
mtk_clk_mux_enable_setclr(), mtk_clk_mux_hwv_enable() returns right after
polling the pdn bit:

drivers/clk/mediatek/clk-mux.c:mtk_clk_mux_hwv_enable() {
	...
	return regmap_read_poll_timeout_atomic(mux->regmap,
					       mux->data->mux_ofs, val,
					       !(val & BIT(mux->data->gate_shift)),
					       1, MTK_WAIT_PDN_DONE_US);
}

Because it never acquires mux->lock, checks mux->reparent, or re-writes
upd_ofs, a parent change done before clk_prepare_enable() will not be
latched in hardware while the clock framework reports the new parent and
rate.

[ ... ]

> +	/* CLK_CFG_17 */
> +	MUX_CLR_SET_UPD(CLK_TOP_MEM_SUB_SEL, "mem_sub_sel",
> +			mem_sub_parents, 0x120, 0x124, 0x128, 24, 4, 0x00c, 9),
> +	/* CLK_CFG_18 */
> +	MUX_CLR_SET_UPD(CLK_TOP_PERI_MEM_SEL, "peri_mem_sel",
> +			peri_mem_parents, 0x130, 0x134, 0x138, 0, 3, 0x00c, 10),
> +	MUX_CLR_SET_UPD(CLK_TOP_UFS_MEM_SEL, "ufs_mem_sel",
> +			ufs_mem_parents, 0x130, 0x134, 0x138, 8, 3, 0x00c, 11),

[Severity: Medium]
Can omitting CLK_IS_CRITICAL on mem_sub_sel, peri_mem_sel, ufs_mem_sel,
and mcu_acp_sel allow their active parent PLL to be unprepared?

Their parent lists include univpll dividers (and mmpll_d7 for
mem_sub_sel), while univpll and mmpll are registered without PLL_AO.  If
the bootloader leaves any of these always-on interconnect muxes parented
to univpll or mmpll, clk_unprepare_unused_subtree() at late_initcall_sync
(or the last unrelated consumer unpreparing that PLL) calls
mtk_pll_hwv_unprepare() and drops the AP vote, which can power down the
PLL feeding an active bus and hang the SoC if no other master holds a
vote.

Marking always-on bus muxes that can be parented to non-AO PLLs with
CLK_IS_CRITICAL would keep their active parent PLL prepared.

[ ... ]

> +	/* CLK_CFG_30 */
> +	MUX_CLR_SET(CLK_TOP_MFG_SEL_0_SEL, "mfg_sel_0_sel",
> +		    mfg_sel_0_parents, 0x1f0, 0x1f4, 0x1f8, 16, 1),
> +	MUX_CLR_SET(CLK_TOP_MFG_SEL_1_SEL, "mfg_sel_1_sel",
> +		    mfg_sel_1_parents, 0x1f0, 0x1f4, 0x1f8, 17, 1),
> +};

[ ... ]

> +static const struct mtk_clk_desc topck_desc =3D {
> +	.factor_clks =3D top_divs,
> +	.num_factor_clks =3D ARRAY_SIZE(top_divs),
> +	.mux_clks =3D top_muxes,
> +	.num_mux_clks =3D ARRAY_SIZE(top_muxes),
> +	.composite_clks =3D top_composites,
> +	.num_composite_clks =3D ARRAY_SIZE(top_composites),
> +	.clk_lock =3D &mt6895_clk_lock,
> +};

[Severity: High]
Are mux bypass notifiers missing for mfg_sel_0_sel and mfg_sel_1_sel?

Both muxes set CLK_SET_RATE_PARENT to propagate rate changes to mfgpll
and mfgscpll, and mfg_ref_sel/mfgsc_ref_sel are described as their bypass
parents while the GPU PLLs relock, yet topck_desc leaves
clk_notifier_func NULL and nothing calls
devm_mtk_clk_mux_notifier_register().  When GPU DVFS calls clk_set_rate()
on either mux, mtk_pll_set_rate() reprograms the PLL and waits 20 us for
stabilization without switching the mux to its bypass parent, risking GPU
clock glitches or hangs.

Since struct mtk_clk_desc only tracks a single mfg_clk_idx, registering
notifiers for both GPU muxes will need either extending mtk_clk_desc or a
driver-specific probe wrapper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D6
