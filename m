Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676612;
	b=Ou9CpTkvsgnoLUeSRkM/0D4JB+LpgY7VxDPMXKEKhZsIiLk+jqgfhdT8mZtMFhzG/PXK
	 aYtFKgMnhjObHd6Abg4posIbkeFs4y+tiFeuAd+sUP1jIaWo0FYRJr3eOy5qHfY53wP5m
	 iJ1OFGh4yhXTF5BU+Q5QmYSNIPKT7jrRRKr4YfCSxirCX9rkbmd6+0Wlc0kEnFtLLCVvp
	 PWWzTRuDcavynDAPK/VDR4ok/0qZsGHZqvjesq83OtMW3t6fWW+5aexCcJWAMhz8QTsBd
	 pBBOP78g+uliGO/ihaI/+2Waw6xyJ4tsc6gr1lQoLUKDv1WashqLivqwfoORn3rtBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tYLH3wDNRqqf0RoTU5sbL09e+elVMuzud62JTGkcmE4=;
	b=Yg5UvGTq1m1azIy0PXnb8bMhcV2OLQfHERnpOtIfedN57yCtGFPB0ZJVUQLbCGPjw9pt
	 P8gEFfE3wSaDTRIbIA7QPWjrBIyNDr3pkLppQQ1XzMD1J9gdTA02wf1SSr/PItQj2RZrh
	 txfVKmsZGa9nOBubbbZeQUFPA/nG85fO23hE9aCHBGi7IuGoIqBAnPRfVt7GhGVg/1s+w
	 BsTEFC4beKHFP+xRUIDnUIDmnWGdIRh5UE21sBvFylUU5Lxa5lpQ5pmpchzlYqV3QdcFK
	 Ia+BFV7HiUZe6MaJdmRJ9I+ycve9szsxEt77eFiq71Qz+4L/vjpAXGbAXcVmdGbq4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ng6LapAa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2C1606A31C;
	Mon,  7 Dec 2026 20:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ng6LapAa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813D41F00936;
	Mon,  7 Dec 2026 20:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676611;
	bh=tYLH3wDNRqqf0RoTU5sbL09e+elVMuzud62JTGkcmE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ng6LapAakJmwHIMFZTWFOe0SbaXvJEjZwVvPs4rBHgr16SKWFySOA7ey1VGoM0AHe
	 +EPU6CUlnEPZt4maX5WcvmrDUYcpWReDic1XBEvH5r+XKbpey4H8THQVs07ZUvmWQl
	 E8r3l/Hk5SuJ2jLTHlOnDxxccgsHu7HsXy8g3xWd+7YPhIhlbQH84wyTK8A975mdso
	 pWmFpxBs107mY/eR+KcAscHZYPWL7fYV3hsRZIBzDr3P7m2N8UtdAl/DczjgaJmoLr
	 UrWG372UKmVUd9T5M34hYALZtaLdrcvFEY5360jnlEeYUAYTuyLf1QuYHC7EktiHjt
	 i2cN94dYfpWsQ==
Message-ID: <sashiko-outbox-255065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/19] clk: mediatek: Add MT6895 mmsys clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-13-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-13-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:50:11 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] clk: mediatek: mt6895: wrong clk26m parent on mminfra_smi
  gate
- [Medium] clk: mediatek: wrong parent for MT6895 mmsys DP_INTF0 pixel
  clock gates
--

commit a21502329c6dc47f8b6eccd1aedc1827570b01c7
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 mmsys clock support

This commit adds clock gate drivers for the MT6895 mminfra_config block
and the mmsys0 and mmsys1 display blocks.

> diff --git a/drivers/clk/mediatek/clk-mt6895-mminfra.c b/drivers/clk/medi=
atek/clk-mt6895-mminfra.c
> new file mode 100644
> index 0000000000000..62ed1440a5cca
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-mminfra.c
> @@ -0,0 +1,67 @@

[ ... ]

> +#define GATE_MMINFRA0(_id, _name, _parent, _shift)			\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &mminfra0_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
> +
> +#define GATE_MMINFRA1(_id, _name, _parent, _shift)			\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &mminfra1_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
> +
> +static const struct mtk_gate mminfra_config_clks[] =3D {
> +	GATE_MMINFRA0(CLK_MMINFRA_GCE_D, "mminfra_gce_d", "mminfra_sel", 0),
> +	GATE_MMINFRA0(CLK_MMINFRA_GCE_M, "mminfra_gce_m", "mminfra_sel", 1),
> +	GATE_MMINFRA0(CLK_MMINFRA_SMI, "mminfra_smi", "clk26m", 2),
> +	GATE_MMINFRA1(CLK_MMINFRA_GCE_26M, "mminfra_gce_26m",
> +		      "mminfra_sel", 17),
> +};

[Severity: Medium]
Should mminfra_smi be parented to mminfra_sel instead of clk26m?

Because clk26m is always on, CLK_OPS_PARENT_ENABLE no longer guards
mminfra0_cg_regs: once scpsys powers down the mminfra domain and disables
mminfra_sel, clk_core_is_enabled() still sees the parent enabled and reads
offset 0x100 while the block mux is off, risking a bus hang or invalid
status.  Enabling mminfra_smi also will not enable mminfra_sel.

The adjacent mminfra_gce_26m is parented to mminfra_sel, so the two
parents look swapped.  If mminfra_gce_26m is changed to clk26m, note that
mminfra1_cg_regs would need the same protection while mminfra_sel is off.

[ ... ]

> diff --git a/drivers/clk/mediatek/clk-mt6895-mmsys.c b/drivers/clk/mediat=
ek/clk-mt6895-mmsys.c
> new file mode 100644
> index 0000000000000..2198bb70f34f1
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-mmsys.c
> @@ -0,0 +1,200 @@

[ ... ]

> +static const struct mtk_gate mmsys0_clks[] =3D {

[ ... ]

> +	GATE_MM1(CLK_MM0_FMM_DISP_DP_INTF0, "mm0_fmm_dp_clk", "disp0_sel", 0),

[ ... ]

> +	GATE_MM2(CLK_MM0_DISP_DP_INTF0, "mm0_dp_clk", "disp0_sel", 1),
> +	GATE_MM2(CLK_MM0_SIG_EMI, "mm0_sig_emi", "disp0_sel", 11),
> +};
> +
> +static const struct mtk_gate mmsys1_clks[] =3D {

[ ... ]

> +	GATE_MM1(CLK_MM1_FMM_DISP_DP_INTF0, "mm1_fmm_dp_clk", "disp1_sel", 0),

[ ... ]

> +	GATE_MM2(CLK_MM1_DISP_DP_INTF0, "mm1_dp_clk", "disp1_sel", 1),
> +	GATE_MM2(CLK_MM1_SIG_EMI, "mm1_sig_emi", "disp1_sel", 11),
> +};

[Severity: Medium]
Should mm0_dp_clk and mm1_dp_clk be parented to dp_sel instead of
disp0_sel and disp1_sel?

Each mmsys block already has a separate engine gate (mm0_fmm_dp_clk and
mm1_fmm_dp_clk) on disp0_sel and disp1_sel, while clk-mt6895-topckgen.c
defines a dedicated tvdpll-derived dp_sel mux with no child clocks.

Because mtk_clk_register_gate() unconditionally adds CLK_SET_RATE_PARENT,
mtk_dpi_set_pixel_clk() calling clk_set_rate() on these gates would retune
the shared disp0_sel or disp1_sel mux instead of dp_sel, while dp_sel
stays unused and gets disabled by clk_disable_unused().

If they are reparented to dp_sel, the CLK_OPS_PARENT_ENABLE interaction
when reading mm2_cg_regs during clk_disable_unused() should also be
checked against hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D13
