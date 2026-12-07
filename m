Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678681;
	b=Wwo061D5NO8enFnLbQS8MJL/Jkuyg0549akJaiJc3FKMM0mkd0wWxECeD8JGxM/ODtm/
	 u9UpfjZ9g1wz+CV67VvD2OmtPipxvT23QsNyKUNBQx/osQuDgzEzNhZ9d/r2DlcmQjvyR
	 dpHZIRYgAUl/ECqlEqBOMW8VPR7qzci0Uc9/yh3iOhGru63ldG9g+UfzOVeDKkMMBHAF+
	 Bx23/SuVupyD+8e0IGRVWdqAmdMb9sp0n5WvUVQdUGL/aXzrneIgcoKh/XiU1mFdBzCIi
	 3Ue9+nq00rozz4ok9EHush56k2sY8BkzO53vPXP3wAw0rQTa2yAZdU2Zq9wCvrOBqAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6xiZChEhgwacvkhSFbZtZ5hFEdGNo0vhQZNIGHs8ENk=;
	b=IccZd4y2zjMzgbx0L9XOGiBthumJdFZVZvSNgKUh/3++lS7BJ1iuar+1mt8AErytOV12
	 G5TFpHvcxD0/49HBiY/Uj7UeTWkTEVNq538N2D+aShNJK63cKFUSxDc+vyQ/oMfDuPZml
	 fArQSdVkU1cni5Gqkqi0LJR/mUGmQ7n+wzfkoW099eK1YMmvWNBsQCJn/Y6Z6ywT0q2mr
	 xB/D/O7zG6gTm1f1zZGQXQJG4OyiHu6rXSsot22e3Wd0a7ExaHefDYemf/CJmpmSn5snr
	 qqGK/b0Hugwgty7ARg9li/fP2HDLEqe68yiH/V8L9qgFIj1+nGrHksE6LMUzt2iIerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsIXMev+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045EF606A31C;
	Mon,  7 Dec 2026 21:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsIXMev+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3B51F00936;
	Mon,  7 Dec 2026 21:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678680;
	bh=6xiZChEhgwacvkhSFbZtZ5hFEdGNo0vhQZNIGHs8ENk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XsIXMev+3UxMpF37sXu57Aph4byUqkEeXHKrscEH2/5dgimIK1UVqAZQKlUxDpM79
	 +glEZaUC9FktNmCT2D+zctU1Xy9zndc0v8leoyBJf70ipk/MCxJJ03Q+wzWPCEZbuU
	 qTelVX5SQZPYkvgvLJOwsGtfYBaF9pKylulpniyHxNkIq3YtFEFtZCTfciPdGw/pOQ
	 7L7crdF5M4fEJ9SqekKNH9g8jDHSuMtVJ36mGaMH0nVMzXdgoMsxiXdyeub7o/poFl
	 OA+IJPWdNw3aeLbLSpBVFd2on9MWNPmx0CJBOCqze4GpBaagKGY4BCRuru/A9ClrIu
	 mnhW4E+2FgVyA==
Message-ID: <sashiko-outbox-255154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/19] clk: mediatek: Add MT6895 imgsys clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: linux-clk@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-15-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-15-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:24:39 +0000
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
- [High] clk: mediatek: mt6895-img: unpowered imgsys_main MMIO in
  clk_disable_unused()
--

commit d2d92759924d219ac790d19ec7db244eee99878c
Author: Alexander Letuchiy <asalde.le1@gmail.com>

clk: mediatek: Add MT6895 imgsys clock support

This commit adds the clock gate driver for the MediaTek MT6895 imgsys
blocks (imgsys_main, dip_top_dip1, dip_nr_dip1, wpe1_dip1, wpe2_dip1,
wpe3_dip1, and ipesys).

> diff --git a/drivers/clk/mediatek/clk-mt6895-img.c b/drivers/clk/mediatek=
/clk-mt6895-img.c
> new file mode 100644
> index 0000000000000..02593dfb44569
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6895-img.c
> @@ -0,0 +1,147 @@

[ ... ]

> +#define GATE_IMG(_id, _name, _parent, _shift)				\
> +	GATE_MTK_FLAGS(_id, _name, _parent, &img_cg_regs, _shift,	\
> +		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
> +
> +static const struct mtk_gate imgsys_main_clks[] =3D {
> +	GATE_IMG(CLK_IMG_LARB9, "img_larb9", "img1_sel", 0),

[ ... ]

> +static const struct mtk_clk_desc imgsys_main_desc =3D {
> +	.clks =3D imgsys_main_clks,
> +	.num_clks =3D ARRAY_SIZE(imgsys_main_clks),
> +};

[Severity: High]
Can clk_disable_unused() access unpowered imgsys_main registers during
boot?

Because imgsys_main_desc leaves need_runtime_pm false, ISP_MAIN is not
powered on by clk_pm_runtime_get_all().  In clk_disable_unused_subtree(),
CLK_OPS_PARENT_ENABLE enables img1_sel first, and without
CLK_IGNORE_UNUSED it then calls clk_core_is_enabled().

That reaches mtk_cg_bit_is_cleared() and reads offset 0x0 while ISP_MAIN
can be off, for example when no dip, wpe, or ipe controller has probed.
If the unpowered register reads back 0, mtk_cg_disable() also writes
offset 0x4, which can trigger an SError or bus hang during boot.

Outside clk_disable_unused(), clk_core_is_enabled() (e.g. via debugfs
clk_summary) can also read offset 0x0 while ISP_MAIN is off if the
bootloader or another processor keeps the hardware-voted img1_sel enabled.

Adding CLK_IGNORE_UNUSED to imgsys_main_clks (or guarding imgsys_main
register accesses when ISP_MAIN is off) would prevent clk_disable_unused()
from touching the unpowered block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com?part=3D15
