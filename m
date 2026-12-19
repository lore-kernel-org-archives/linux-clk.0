Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681971;
	b=3oix4riXYbuspb+POqZpPN71YMnI1Q8tZEEGzz2bjoYL/LeyO28IQXZT3Hmb5xk/kYY+
	 tuV13S5UMCUydtr9uHdAFcbhMXgzl9XJvXaHUNKhrPvWaU/Ibv/ovdQsbcAxBxjj4uTZw
	 0CNkCitf51p1CQ8C1JaWiUclpx2C4lN3n1WF7UjRyxOqOqx0NzMrp3zgb4G2IaxhUbU/J
	 DI3rZD3vPNgjtLxw3aluABOMRkbqfLxb90R7SsI5CLdlG65ahqnZLyslz+I9jrJnFvw46
	 9B7luo2cROiV/bWZJQ3HDLa2tFGAH2cn4H3CRIeRNo/2wWqxQdAkkzwAkSMkdOnXNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E6rvkzdT/B1VZrNfYtncYPP9JVHqqmwwqEzIJv1qPK0=;
	b=pMXMouszlV2jMlzhZZR8ibtOlbdA0m+0bbtkrwGLDK1VKdiZWpLNlrbZG+STWkbPCdtt
	 feDJwR4eR8BfQo3iycWAhePNGp5Dp/MlB/IU54iZIGyAFIqZmTRY+JAhD9P4X7iKU4EfZ
	 miDPgbOKMQ8disMsTTqe53HYJstih7TVAbLVHL4eZfdOIDCU5WuhJiciQIf/LRDuYxo3m
	 xvNQH4RoToAfNGDSzWQyx+jI6N5hggHTliSj4TQ+kaIPFW3KYzKVyDv9mcUtskACPKrjy
	 XPrjIRFsi79dxyrMUh/k8B3JK3DJj3gdtTOVp7YhGqj+L9zONyKc1xLtGsyxudSB1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh9r13zZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F58606A33B
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 12:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh9r13zZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210C81F000D9;
	Sat, 19 Dec 2026 12:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681971;
	bh=E6rvkzdT/B1VZrNfYtncYPP9JVHqqmwwqEzIJv1qPK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dh9r13zZgJFV6O6zItcrv6EvEnUhaqfEHqSu7/Qj1sWDqwmbQ2hv/7bNzWBKNU/dx
	 Gdr1HC8wxHW8eYk/+r8zEtpjWd66Jwcu4uMCfiIzjhB0N4vvPcn0pZMWJFYbr6lEet
	 Hziy8sGsN+ykSnLETnb2YNRw44gzAXa7hF0hs8wbu9EYcIl1jrma8IClqkpbOOwrpg
	 KxBIF//fg7V2yAdo7hX9gK1McVr0s+qkCjORlqOZYMr2VvLoICiQ1OtAm1jWCd/IZ3
	 MGdWYSoqTxb9JUgcA8av/NIX5Qk4lrMop+K3Q9qsPxjd0ScEfE9tpxbqj2AgSYFs6y
	 g6LbaQnkdIYhQ==
Message-ID: <sashiko-outbox-279428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: tegra114: Parent mipi-cal to pll_p_out3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261219-tegra114-mipi-cal-parent-v1-1-de4abf356c2f@gmail.com>
References: <20261219-tegra114-mipi-cal-parent-v1-1-de4abf356c2f@gmail.com>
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
Date: Sat, 19 Dec 2026 12:06:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: tegra114: missing Fixes trailer for commit 07314fc108e1
--

commit 0f4ed2987d650dc17087ab5aef7aa7cfedb31dc0
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

> clk: tegra114: Parent mipi-cal to pll_p_out3
>
> The MIPI calibration logic on Tegra114 runs from PLL_P_OUT3. The
> downstream kernel enables it as "mipi-cal-fixed" next to the mipi-cal
> gate. Mainline has the gate under clk_m, so nothing turns PLL_P_OUT3 on
> and the DSI calibration times out unless the bootloader left it running:
>
>   tegra-dsi 54300000.dsi: MIPI calibration failed: -110
>
> Parent the gate to pll_p_out3, the way Tegra124 has it under clk72mhz.
> Drop CLK_SET_RATE_PARENT with it, the gate has no business changing the
> rate of a PLL output that other clocks share.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

[Severity: Low]
This looks like a bug fix for the Tegra114 mipi-cal clock parent.  Should t=
his
include:

  Fixes: 07314fc108e1 ("clk: tegra: Special-case mipi-cal parent on Tegra11=
4")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-tegra114-m=
ipi-cal-parent-v1-1-de4abf356c2f@gmail.com?part=3D1
