Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680089;
	b=QdOfmNmrmfQBc9Zqxju02vIuoiZFOb40AyUKSNNwaedfJ2cj6RKO2KV0D68pP4QNpO4t
	 FKngaUDIX2G5YQs9CW89ND4YFyS0QoUGrv1PYAmUljR/I/R0DHsIc2h0GmcigrAo2MjX2
	 mZXIYyKJ8t378mkWGhLf8eDkVfNSLWLI1ULFvL05kxHpFD9nkdSs+WrxhtRXG0RShijLT
	 p/BCx8BSPWgtjgFAkWTD1h2fva+/Q1MHmkPBzumiJnvbv8lEy1xadGi9BgMCs7FCezFQ8
	 efrJPzBCpMYX9pWz+jw+f9As8QiQNDSwRO3TSWk/1Je8ApDmBN6UPF9nlwkVU/XOGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hUbU882ggqXqTu/a0TxiQqkoBBxBvosoiFaJ8jO7au0=;
	b=AkAN3TXtj/vPpcoMjGUJC3oJZIgIoOZOlfw23o2hrpq3DOl6Nx1ij0y7Pv92mhwEyajG
	 JtjvYWx10eMkm8GVQ5nJ0Nfxa027puM4tXc7AMjGzoHTm+TkCPN9iu5lBT9UQldqqP/ke
	 JJYlg8/7Nwgg95svIhjsJkB4CL64v0kGQaQapZ8zflOx7qelM5vViCJEbmDLdPy3iRZy3
	 mr7PPngbHI5NIp8F0dbRNpASg5BkdClJ4KugVJbAl+ECximqiS2NhoVWHGD7TASbTdHDF
	 v4NxSdRx/AhhFCus4uKL3YCIIzKHNP7EdL97oUYj17wryRTlFF2wAuEBa7s2Tr+lX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSSX5riY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84981606A333;
	Mon,  7 Dec 2026 21:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSSX5riY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21A21F0093B;
	Mon,  7 Dec 2026 21:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680089;
	bh=hUbU882ggqXqTu/a0TxiQqkoBBxBvosoiFaJ8jO7au0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NSSX5riYW8dMgv0ljtRT3yXsbVbFUkxQfwakkuFVuG1uUOmGso1RugUuYOWys3BUn
	 ZFX2TdGj+c07ceVNaDsS6PwwPKvnK/ffPSxMUva9h8S6uAlcITEcbMsVZRr6bKOYx+
	 hEgZ9xWnoAPbS/DYj5FzlSeC5amEj3zh0aJ52G/8R7opCkqPFL9/BTDoYzaDXsemy0
	 kervrDwXGRC6GR3FtteDPhKTtLzApJzCYC17nCNogCDtFkcqUmp3SwijeltRhfqG9q
	 QL8xRE4nBMjJ053qFxfPiMv3izdOkDXUy1RvslFQwjicPixJBMkXkiAQxfRufYSNqI
	 czGT957Q5GaMQ==
Message-ID: <sashiko-outbox-255203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/19] clk: mediatek: Add MT6895 ccusys clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-17-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-17-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:48:08 +0000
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
- [High] clk: mediatek: mt6895-ccu accesses powered-off MMIO in
  clk_disable_unused()
--

commit cb34df8695b11ee4961525ac3b4ca39a67a51e6e
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 ccusys clock support

This commit adds a platform clock driver for the MediaTek MT6895 ccusys
clock gates without runtime PM support.

> diff --git a/drivers/clk/mediatek/clk-mt6895-ccu.c b/drivers/clk/mediatek=
/clk-mt6895-ccu.c
> new file mode 100644
> index 0000000000000..21c83c7afb79e
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-ccu.c
> @@ -0,0 +1,59 @@
[ ... ]
> +#define GATE_CCU(_id, _name, _parent, _shift)				\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &ccu_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
> +
> +static const struct mtk_gate ccu_clks[] =3D {
> +	GATE_CCU(CLK_CCU_LARB19, "ccu_larb19", "ccusys_sel", 0),
> +	GATE_CCU(CLK_CCU_AHB, "ccu_ahb", "ccusys_sel", 1),
> +	GATE_CCU(CLK_CCUSYS_CCU0, "ccusys_ccu0", "ccusys_sel", 2),
> +	GATE_CCU(CLK_CCUSYS_CCU1, "ccusys_ccu1", "ccusys_sel", 3),
> +};
> +
> +/*
> + * SCPSYS needs the ccu larb gate to switch the CAM_MAIN domain, so this
> + * controller must not depend on that domain.
> + */
> +static const struct mtk_clk_desc ccu_desc =3D {
> +	.clks =3D ccu_clks,
> +	.num_clks =3D ARRAY_SIZE(ccu_clks),
> +};

[Severity: High]
Can clk_disable_unused() access powered-off ccusys registers on boot?

Because ccu_desc omits need_runtime_pm, clk_pm_runtime_get_all() does not
power on CAM_MAIN.  With CLK_OPS_PARENT_ENABLE and no CLK_IGNORE_UNUSED,
clk_disable_unused_subtree() enables ccusys_sel and calls
clk_core_is_enabled() -> mtk_cg_bit_is_cleared() while CAM_MAIN is off.

Reading an unpowered block can hang the bus or trigger an external abort.
If the read returns 0 instead, active-low mtk_cg_bit_is_cleared() treats
the gate as enabled and mtk_cg_disable() also writes set_ofs.

After boot, clk_core_is_enabled() callers such as debugfs clk_summary can
similarly read sta_ofs while CAM_MAIN is off whenever ccusys_sel is
enabled, such as during scpsys_power_on() or when another processor votes
ccusys_sel on.

Adding CLK_IGNORE_UNUSED prevents the boot-time access in
clk_disable_unused(), and avoiding register reads in is_enabled while
CAM_MAIN is off would close the post-boot window as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D17
