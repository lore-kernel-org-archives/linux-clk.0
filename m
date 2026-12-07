Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679314;
	b=uqYUH4NJEiX6FLhBtLCtwCwo0fyJg24VHfqLPfkNoqTK8hAX9BFA1erzU18rxEb5M580
	 A2t3Jk63xvcsKHTQrQKK460NNkyx59kliodDwbsDronJcssB44tUK6Tdb1N+/ir49vKUk
	 uK8eIA9Z1QHdqTWulKJCCrqHqeEbeaWkg7B02Csc8xebN/yhGYd9ZqbRqgm/ed/aAQT43
	 5smYcxJypgA9N4gzTjD+Vpis58Ju5ljgiA2cifuDWuArGJ9pKzrdQMIgkNNb+i+bx/s5p
	 aDe0HPSi37O8CTAvn7pVcGsPc6HyBuzhF3/XvnB/OTVi/Y0khMVW6pfLPBvJXqy0o6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1mHwdu1foY3C3i6ElvsX0viZwK3+A524WiE+Otnh5Ho=;
	b=LSkll5tmLZ8j6HTmGaUmA8soFl/HD/oZ9Ly7ug8Pmr/lAGQD25XBNawx84GMfffAqIk5
	 sYhJr1lnmkwoYm4RMVI9l1uPvpLGzLP4x8HzvG6Md1zNdpWy18SsDFXxHmqWVt5hJ/1PP
	 7Dk8pAY6UDflK42NSNphq95j/QLgzAraI/J478oUlz4uxFVtT+G0vyHRbyIIT8gflrDnV
	 O+vf9rnhl0kqCSgKbDzA/hIhSpvrVNI/YLkG8TFV0Kb7NsVVAHI99GKgZXl0UQlg3c48y
	 5D2a18Dl+VvUsB/J6/DQzjooLw1laZu1YsTy4pE1lThSnF5cmNoP9IjT6IctvuFhwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkp5MEWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB4F606A31C;
	Mon,  7 Dec 2026 21:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkp5MEWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F981F00936;
	Mon,  7 Dec 2026 21:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679314;
	bh=1mHwdu1foY3C3i6ElvsX0viZwK3+A524WiE+Otnh5Ho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jkp5MEWuqwr7V0U2tJelcEXhbO1s/9YDH2vdFicH116g429a02g8xubm1EaScymDp
	 pUxFDjMDrDF0Z0MC4dqcNDHHpBaW3wjFyI1bXFCqG6DjlTLQQoB2eqTOL76KIRj58Z
	 sEWdbtkLFUi7WN5dWUzG79AevlsuUF4jjzQedL9MB+FHQPKdPeYNIAmk1ZF36ITYWw
	 0tBf31H6jGo4v+1bJzXonUnJliCV3/o6Td+7uyFXqnB0rSnQxIakLe0f5Yzsx3bAfs
	 CAJSOcx4gE4ifkTI/mVkbW4Cz6B36SHUQJDXlauV19sqY6S4nyd+aAHVZ9mzHHEvph
	 CC729ZWYUTQEg==
Message-ID: <sashiko-outbox-255179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/19] clk: mediatek: Add MT6895 camsys clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-16-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-16-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:35:13 +0000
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
- [High] clk: mediatek: mt6895 camsys gates access powered-off MMIO
  registers
--

commit 8b02d5c693575bbaa2bd51d755fac4fce12f017f
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 camsys clock support

This commit adds the clock gate driver for the MediaTek MT6895 camsys
blocks, using CLK_OPS_PARENT_ENABLE without runtime PM.

> diff --git a/drivers/clk/mediatek/clk-mt6895-cam.c b/drivers/clk/mediatek=
/clk-mt6895-cam.c
> new file mode 100644
> index 0000000000000..b4548b1aaa260
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-cam.c
> @@ -0,0 +1,192 @@

[ ... ]

> +static const struct mtk_gate_regs cam_cg_regs =3D {
> +	.set_ofs =3D 0x4,
> +	.clr_ofs =3D 0x8,
> +	.sta_ofs =3D 0x0,
> +};
> +
> +#define GATE_CAM(_id, _name, _parent, _shift)				\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &cam_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)

[Severity: High]
Can clk_disable_unused() and clk_summary access powered-off camsys MMIO
registers through these gates?

None of the eight camsys descriptors set need_runtime_pm, so runtime PM
never powers on the camera domains or guards clk_core_is_enabled().  On
boot, clk_disable_unused_subtree() sees CLK_OPS_PARENT_ENABLE and
enables cam_sel or camtm_sel right before calling clk_core_is_enabled().

With the parent mux enabled and CLK_IGNORE_UNUSED unset,
clk_core_is_enabled() calls mtk_cg_bit_is_cleared(), reading sta_ofs
(0x0) across all eight powered-off camera blocks and risking a bus hang
or SError.

If a powered-off read returns 0 instead of faulting, the active-low
check reports the gate as enabled and writes set_ofs (0x4) on every
gate, while also cycling the HWV-voted cam_sel mux 50 times.

At runtime, because all eight camera blocks share cam_sel and camtm_sel
across separate power domains, reading /sys/kernel/debug/clk/clk_summary
while any single camera domain is active (or during scpsys_power_on()
before the domain powers up) also reads powered-off sibling blocks.

Since these controllers cannot use runtime PM, omitting .is_enabled so
clk_core_is_enabled() falls back to software enable_count would avoid
unpowered MMIO accesses in both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D16
