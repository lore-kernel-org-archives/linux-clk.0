Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681057;
	b=F/yUwAYrwrtzhEulxcTdVopw9frnON5tE+cLry2ntYdt+1n4Mk9jUv6JaWVykbu5NBp6
	 9zrqeoKvEMSxY0pqGgB3JU5i1KIOB/HwxOk73Fk8svr/Gty2ObT0GQdG+6n0wVv/UnB1+
	 b4JZz26kgZgUny9QZ6ce/WCvtrVNF/zWP5akQqJEUxnPTI4c7BuWYUiT2pNRkK/7WV3me
	 vuaOT4mTcHG541mdq0VFhznKhwnebCeNsuE1uOZ9FCAvqdBvAPDmjurLKVAOe3olLBmLq
	 GPhVjyGZYD8dsgEVdBMf9V2ogh608ZeG8r9WA12rW6Z0iLvj+Cn0fZ23wFf03GyX4ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KlaGNTJxjArSPySGuJBA6QXW30ls484Is5a+dEZI130=;
	b=xSJ2gn3ehAqd+wKijC/twGUU6ZEMUAVOOrTpGQN5EvXNpjSEE+fnsVpqlt6L9dbzH12e
	 6EGE1sM/aqnYOOG90WR8oTtT2bvSPuI/A9B+anX6ZB8dvpnV8w+xD7ig8ytOZgIkrQA8r
	 PADy6oX2s/SfP12iROVX9DBXBVuKUWa3lL+m2ycNH9scoFsEtINRLsGYpaQslqLD9d2LN
	 fkLhkAPzlU5ZuZkCjhY+AV7vk6HPnqP6ZsaS4BdfJloYPYVgqL0KXyUsDpekTGg+BXm8e
	 IuCge0zCcPJN9iJQuJMnhEVVNFt/EnXg/k5l7b4sIA681iNVqKBu3R3Fhsp9PwMmUaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm8HDjVZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BAA606A31D;
	Mon,  7 Dec 2026 22:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm8HDjVZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562731F00936;
	Mon,  7 Dec 2026 22:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681056;
	bh=KlaGNTJxjArSPySGuJBA6QXW30ls484Is5a+dEZI130=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gm8HDjVZIyE3repP1h7iGw3leJN6HUT0hL4vsPmAciCzwR+zbAA+FOJqS48UIiN2J
	 e+4CWSgtVDu8EPgRpqulV5zb/vxuiTmWPRtRlEYgIrybIwj5kJVwegAQir1eYFxjRV
	 MOVH/qUTfisNpHxJQqvqzEKd5jX6a0SaLwm1m4VlxQqZzuYDJoZtla5PoaZmJNSlRl
	 hb7o47Bh4PZykrg+V82tCgNvllbancffVL3CwUFsR7ZNDxc05ygEb433oyz/cuaUx7
	 wQml1L/b2sno2Sv3AHqb8mFrNiS59IASeKHn2iKn/vZsl6FScDLK0geGpYfH0x6VVC
	 DBFOpn29hFfUQ==
Message-ID: <sashiko-outbox-255233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/19] clk: mediatek: Add MT6895 vdecsys clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-18-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-18-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:04:15 +0000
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
- [High] clk: mediatek: unpowered MMIO access to MT6895 vdecsys gate
  registers
--

commit 1aaf9c7722159798e48def586f163a76a7888e99
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 vdecsys clock support

This commit adds a MediaTek clock driver for the MT6895 vdecsys_soc and
vdecsys video decoder clock gates, without runtime PM support.

> diff --git a/drivers/clk/mediatek/clk-mt6895-vdec.c b/drivers/clk/mediate=
k/clk-mt6895-vdec.c
> new file mode 100644
> index 0000000000000..3cb47249ed775
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-vdec.c
> @@ -0,0 +1,110 @@

[ ... ]

> +#define GATE_VDEC0(_id, _name, _parent, _shift)				\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &vdec0_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
> +
> +#define GATE_VDEC1(_id, _name, _parent, _shift)				\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &vdec1_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_no_setclr_inv, CLK_OPS_PARENT_ENABLE)
> +
> +#define GATE_VDEC2(_id, _name, _parent, _shift)				\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &vdec2_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
> +
> +#define GATE_VDEC3(_id, _name, _parent, _shift)				\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &vdec3_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)

[ ... ]

> +/*
> + * SCPSYS needs the larb gate of each block to power VDE0 and VDE1 off, =
so
> + * these controllers must not depend on those domains.
> + */
> +static const struct mtk_clk_desc vdec_soc_desc =3D {
> +	.clks =3D vdec_soc_clks,
> +	.num_clks =3D ARRAY_SIZE(vdec_soc_clks),
> +};
> +
> +static const struct mtk_clk_desc vdec_desc =3D {
> +	.clks =3D vdec_clks,
> +	.num_clks =3D ARRAY_SIZE(vdec_clks),
> +};

[Severity: High]
Can clk_disable_unused() access unpowered VDE0 and VDE1 gate registers at
boot?

Because vdec_soc_desc and vdec_desc leave need_runtime_pm false,
core->rpm_enabled is false and clk_core_is_enabled() skips
pm_runtime_active().  With CLK_OPS_PARENT_ENABLE and no CLK_IGNORE_UNUSED,
clk_disable_unused_subtree() enables vdec_sel and calls mtk_cg_bit_is_set().

When VDE0 or VDE1 is off (without an MT6895 SCPSYS driver or with
MTK_SCPD_KEEP_DEFAULT_OFF), that read hits an unpowered block.  Since the
inverted ops treat non-zero reads like 0xffffffff as enabled, it can also
issue disable writes, causing a bus hang or SError abort.

At runtime, since vdec_soc_clks and vdec_clks share vdec_sel, reading
/sys/kernel/debug/clk/clk_summary while one VDE domain is on and the other =
is
off similarly causes clk_core_is_enabled() to read the powered-off block's
registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D18
