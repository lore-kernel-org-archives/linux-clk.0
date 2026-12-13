Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177061;
	b=pQKAUEVbL0XV4ll03OD/TKOBJnonqHOaISo119qNG7HLu45Wj8gTD//PZzGnnvIf0a+5
	 GvtufY9vFTkZNvJ7etn7RjXq0yjTQ31opZqSDq5Q1cPH/aXmbXG6mawczOrOcPJlKByOk
	 R8/qmAm5mVeKZ9wMiR163jLtYahNQoNRyS8SQjdE44fmLjmdhP5MwdPq+I60+wSZtsK5q
	 J8S0NYwjofjtyNOLzvOWz3K8GjGk1RzmX/ziBnuu7P6+ZKM/B7GFsXmqyKDPQGeIfeBz0
	 dZ697Z5FSijwMw0sVFY4q7E/v7Qcs56DAvXAYNFMtrfI6rzDe4vVVD4T/bSp92WM0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B8MHfg6upL5llmCgLPWChMSUYEzywiZ4MDcmp+0bGCI=;
	b=WYBNWK5wPMaE+34OK+ZT7wpZFylSBGdMD/9pp76tdoAqYZCzxrXREMIlmYSJflbfV4rK
	 gPMBr/ZmDxf5Djs8iv4l2DJ7/3Mbyho181Dw6ocKleadPygGH6CcCEI9BnZPSbKrXIJFy
	 t6K6s7c3WqrgiMfLnghWoJcwQrSOnkpwYPSnTdjHCw5iFnnHq4VpMLK6h7lJKqpRoUywy
	 luVLfCU6jOGQNliFQulEvF9+A0N+uDdTbZ/nfccRyELmOCxpe+4NtuA/pk/TkPmbviYFn
	 hcnC/VANaT3QemkS0TCTjn7nslNKrIWF7h5nK/36yEAy79O8bUGDCPQuGsH9kjjsyQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJNNclkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F3D606A327
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 15:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJNNclkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E651F00936;
	Sun, 13 Dec 2026 15:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177061;
	bh=B8MHfg6upL5llmCgLPWChMSUYEzywiZ4MDcmp+0bGCI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UJNNclkS2RZ07xFhPP7/x6JU1aKPvamoJPU4lO71XsI9ofnm6w8ZBHS1SJakb1gqF
	 zaJpS988EzQog+CB7LVXLsDsmA0eDK8Z97LiuJ0c/H7MRRNJWVyMR7aYafz2mGCeO4
	 hqodsXHL2kqROdfL9VUPsYMiO18po7sZWd0KeQZPQGm9cJdyVIb22HWMyCf7EtvHkm
	 bRoS+BQdeGdDmqTKYj/MmLx+6OnlJUGPB8fXKbaW7Odo5kLNftznACxhR9jT3lUGtz
	 It48woXqz5aOykPaV3FFi4Vd8DCtqAYFs0LBBbcb97o9TUx9qnOq21QJcF3t4NYPQc
	 alVFFZY30OYzg==
Message-ID: <sashiko-outbox-266912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: tegra114: set pll_p_out1 to 9.6 MHz before
 PLL_A
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siddharth Chintamaneni" <sidchintamaneni@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213154414.98684-3-sidchintamaneni@gmail.com>
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
 <20261213154414.98684-3-sidchintamaneni@gmail.com>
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
Date: Sun, 13 Dec 2026 15:51:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: tegra114: duplicate Fixes trailer after blank line below
  Signed-off-by
--

commit 0d18a248c73a5b4a410ec4fc9ea9b4c7c8841474
Author: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

> clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A
>
> PLL_A takes its reference from pll_p_out1, and every pll_a_freq_table
> entry the init table can hit expects a 9.6 MHz input. The Tegra114 clock
> driver never programs pll_p_out1, relying on the bootloader to leave it
> enabled at 9.6 MHz.
>
> Non-NVIDIA firmware does not guarantee that. The UEFI firmware on the
> Microsoft Surface 2 leaves pll_p_out1 disabled or at another rate, so
> PLL_A has no usable reference, fails to lock, and the sound card never
> probes.
>
> Program and enable pll_p_out1 at 9.6 MHz in init_table ahead of PLL_A so
> audio does not depend on bootloader state, matching how Tegra20
> initializes pll_p_out1.
>
> Tested on a Microsoft Surface 2 (Tegra114): PLL_A locks and the WM8962
> sound card probes.
>
> Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
> Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
>
> Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")

[Severity: Low]
The Fixes: tag is duplicated after a blank line below Signed-off-by.  That
blank line splits the trailer block, so tools like git interpret-trailers
and b4 treat the trailing Fixes: line as the only trailer paragraph and
miss Signed-off-by.  Dropping the trailing blank line and duplicate Fixes:
tag would keep the trailer block intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213154414.9868=
4-1-sidchintamaneni@gmail.com?part=3D2
