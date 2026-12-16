Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450443;
	b=yHBm+YS1aPQh7UGbGmsPprDbRcIF5/2IdgHonEtGq/KVUBL9z2S3HYrpXkbUw/punXpE
	 9JLUkryCXzdohnysHSCagP6UwKoVHmxuAL6D3OOiXYDx5XpFbOrUN1EWFuFgY4xDf3pMU
	 rRlW6Db29KjOaAhgK6mywzG/kCkAVA6VB8Q2Uvp0LzH2pPbRULrycY8dVWVhmnmSAVTig
	 wJLaFEGE1eySw6eewCtv5JOlsiZzDgnwg/CzF54OZrKUV1fW+L13IOukewFYEUODFoNTn
	 SCtV6Cw4+dKIxbEJnvgKr5ePB8Vo3pzfyNH7qO90Gy+4oOnmaEW6+7Mkp60irwlT9QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NRBjpPBzGXclCJy58tY44bhm+p6HEp0xDW/txIKrfig=;
	b=N4ST3ZjTQUpcVTiPpbMFnoTDZIwEsj7R65lAmBKcFIhzN5W/8MxUhRA7NmiUOG/zqmiC
	 R3stENfmQ5jjpQDeIzB/zUcE7ezd8DpJEt2RjjnNEhS86DoIp7eS5Hjt2Hy+j+Iq0iv5M
	 Tn29StUkTPGSypInkhAZf2bln3Dew98/t9g4N7V79Pa8dvUf8Gkk74khTbhupSsP+GM5V
	 49pRmdF9bbZhwIJ9IU8wYpzCQiCXOwJoeOm7avInAcxkk7ouFCOxmlSmhAEfzSTPf8MYo
	 G4Sfs0xr7J3mlrmwc6HEkW4hgN2ykuwO9eZ5Wf2k+W63sWX7YxbTmzS7u8lLAbdLh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze4wzi8Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A814606A321;
	Wed, 16 Dec 2026 19:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze4wzi8Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1FB1F00936;
	Wed, 16 Dec 2026 19:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450443;
	bh=NRBjpPBzGXclCJy58tY44bhm+p6HEp0xDW/txIKrfig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ze4wzi8Z0XHh22VOrj7+OyDqrlVrQaA6uOm7HoRMHzBnGD7OcjORUS5oHQUoBoVR4
	 Q1S3neYXqfS6mMW5ZX4tBwYZz5eTUww/0/Q5fz+T2I1By2ZEM4F2ajjWH+OGCiXHwa
	 p9RcCC/bCIqm0scQyUMuT/eyCjDeMACbSsxz+xnFzHgl/wP6AbpBuWHQyj6y3lsT39
	 mXusCv6rw2BzDPFAINoQtisc+U7s+jTypFFJE7O1c3gnEQNNEG1XoR8SGcfzX3KpLc
	 ypXbSRRiiXAW1sQ1cMdMf3NypbkRlVpzExceHoPvNyh28waO/iqFCe6PavNzzkMvc7
	 io6ikkh2m89jg==
Message-ID: <sashiko-outbox-273766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] clk: mediatek: Add MT6983 basic clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-aries-clk-v2-2-812507bed2a1@yahoo.com>
References: <20261217-aries-clk-v2-0-812507bed2a1@yahoo.com>
 <20261217-aries-clk-v2-2-812507bed2a1@yahoo.com>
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
Date: Wed, 16 Dec 2026 19:47:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: mediatek: wrong parent for CLK_PERAO_SSUSB1_PHY in
  mt6983 peri_ao
--

commit 7ba486a349d3ac0dcb87a60b334db90ad5a2451f
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

clk: mediatek: Add MT6983 basic clock support

This commit adds basic clock drivers for the MediaTek MT6983 SoC, covering
apmixedsys PLLs, topckgen and vlpckgen muxes and dividers, and infracfg_ao
and pericfg_ao gates.

Link: https://github.com/OnePlusOSS/android_kernel_5.10_oneplus_mt6983/blob=
/oneplus/mt6983_v_15.0.0_oneplus_pad/drivers/clk/mediatek/clk-mt6983.c

> diff --git a/drivers/clk/mediatek/clk-mt6983-peri_ao.c b/drivers/clk/medi=
atek/clk-mt6983-peri_ao.c
> new file mode 100644
> index 0000000000000..a0b66fe16a793
> --- /dev/null
> +++ b/drivers/clk/mediatek/clk-mt6983-peri_ao.c
> @@ -0,0 +1,136 @@

[ ... ]

> +	GATE_PERAO1(CLK_PERAO_SSUSB_REF, "perao_ssusb_ref", "ssusb_xhci_sel",
> +		    7),
> +	GATE_PERAO1(CLK_PERAO_SSUSB_FRMCNT, "perao_ssusb_frmcnt",
> +		    "ssusb_xhci_sel", 8),
> +	GATE_PERAO1(CLK_PERAO_SSUSB_PHY, "perao_ssusb_phy", "ssusb_xhci_sel",
> +		    9),
> +	GATE_PERAO1(CLK_PERAO_SSUSB_SYS, "perao_ssusb_sys", "usb_top_sel", 10),
> +	GATE_PERAO1(CLK_PERAO_SSUSB_XHCI, "perao_ssusb_xhci", "ssusb_xhci_sel",
> +		    11),
> +	GATE_PERAO1(CLK_PERAO_SSUSB_DMA_BUS, "perao_ssusb_dma_bus",
> +		    "peri_hd_faxi_sel", 12),
> +	GATE_PERAO1(CLK_PERAO_SSUSB_MCU_BUS, "perao_ssusb_mcu_bus",
> +		    "peri_hd_faxi_sel", 13),
> +	GATE_PERAO1(CLK_PERAO_SSUSB1_REF, "perao_ssusb1_ref", "usb_top_1p_sel",
> +		    14),
> +	GATE_PERAO1(CLK_PERAO_SSUSB1_FRMCNT, "perao_ssusb1_frmcnt",
> +		    "ssusb_xhci_1p_sel", 15),
> +	GATE_PERAO1(CLK_PERAO_SSUSB1_PHY, "perao_ssusb1_phy", "usb_top_sel",
> +		    16),

[Severity: Medium]
Should CLK_PERAO_SSUSB1_PHY be parented to a port-1 mux instead of
usb_top_sel?

In clk-mt6983-topckgen.c, usb_top_sel, ssusb_xhci_sel, usb_top_1p_sel, and
ssusb_xhci_1p_sel are separately gated muxes.  Enabling CLK_PERAO_SSUSB1_PHY
as written ungates port 0's usb_top_sel instead of port 1's upstream mux,
leaving port 1's real parent gated when the PHY clock is enabled on its own.

Port 0's CLK_PERAO_SSUSB_REF and CLK_PERAO_SSUSB_PHY also both use
ssusb_xhci_sel, whereas port 1's CLK_PERAO_SSUSB1_REF uses usb_top_1p_sel
and CLK_PERAO_SSUSB1_PHY uses usb_top_sel; it may be worth double-checking
the intended port-1 parent against the MT6983 clock tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aries-clk-=
v2-0-812507bed2a1@yahoo.com?part=3D2
