Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286150;
	b=CkScXsdONlvtfJrPv21oSkNMEbG6KQxBrVQDsBJztNHm9Ex9HQ0BzRWrxzFw8c4i6ze2
	 Q8vO6yLNTs86UDjXp3VlpXRHfqGdNb6/qYcw7TX42OXCfGInfP7UbNPknd45RwEghlTdl
	 wgkvfuyQghiwzWGHuKLeoqQYDYWLlRclVHPGi7FsybbYs3WbAk71UudGFzESwyn+qb+Ta
	 nrZUpJ5RRJOAAFHRPOpRo+BlETulL43AXAwsBU9zJ6pmeXweW+fazEuEE3SyJLZwo1qde
	 sDRESwN9cu/jI/0R1u4bLuNfS0kOsmWl5XgxrkqJUpfLsuGx/E9I9RnM0hWo8BuiFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wAtKDSz6uH1aGFwhRS3pUzynMnIdxBs38Bqnqym4ioA=;
	b=I1u3yufFmMJ6JWLY9fn5mw0Se71YRTbbdrNXY9rPWcOY0lyw9gHmZmZqf5rR+QUkEqHf
	 Eockbo9tP9138d168G28jGoZmYg6Q2w3nq10NvItrvW02DHdI5zdcDz2lAs9oZkIK3aP0
	 nd+Mw9Xmhm2UAm8D4hHB+RIAF0SbyH9UbMho5N6eiCHmGcLwTS8Fk9UjNmvDgQa2Ts//L
	 j/KLhwXAo4pPCtHABRHlkcF1b89AhSn2lQeZQqYLyWBeSPeeC1LJV+pGZNTiPVv9nElrO
	 D47CwvKNiuR9Xi0kDqkTXSVNawKOZx/5grW7WATkNaB4CeJ8/TnkJhPjn6ZfA+c1KVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNAFGaP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9B7606A321
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 11:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNAFGaP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADAA1F000DB;
	Sat, 26 Dec 2026 11:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286150;
	bh=wAtKDSz6uH1aGFwhRS3pUzynMnIdxBs38Bqnqym4ioA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mNAFGaP326btLdlxKFxU+UtWNy8t9Dhd2xnIoSd66MTkr8mfSs6jTkW6qLKthjTXr
	 XG5i+mL6dJbZoZhl4k/a90Vs9ofOA3uPvwa24++MfqRu3c4JMFx6L5+kgdHtFU56Zc
	 atseYgMc3OQhmZDoF5uvXlaT3Is6Vpn0PcTGwOqguZuq408W2fyM1SK0CJzl/zP8u9
	 Mk/2rFZyEajcF5hcS/+mUq/Axh3o24M0dPKlwpwp4L87xorEArTkxEldKHA6RajHTv
	 he2RjZFHJsz24uQEMyPn9sbVknGwU0bjvUVJHgQ/cM7spumNruk7cv/19hNiDD6BSj
	 3Xd9C/9eW6/FA==
Message-ID: <sashiko-outbox-288873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: samsung: exynos7: Save AUD_PLL_CON1 across
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261226-clk-samsung-pll1460x-v1-2-b337082de12b@gmail.com>
References: <20261226-clk-samsung-pll1460x-v1-0-b337082de12b@gmail.com>
 <20261226-clk-samsung-pll1460x-v1-2-b337082de12b@gmail.com>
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
Date: Sat, 26 Dec 2026 11:55:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: samsung: missing Fixes trailer for commit 532abc3a4a45
--

commit 8cedf356fee46202dc24ce58eaaa684100ef37a1
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> clk: samsung: exynos7: Save AUD_PLL_CON1 across suspend
>
> Exynos7 AUD_PLL uses the pll_1460x fractional PLL type, storing its
> 16-bit fractional K divider in AUD_PLL_CON1 (0x0144). topc_clk_regs[]
> saves AUD_PLL_LOCK and AUD_PLL_CON0 across suspend, but omits
> AUD_PLL_CON1.
>
> Add AUD_PLL_CON1 immediately before AUD_PLL_CON0 in topc_clk_regs[],
> so samsung_clk_restore() writes the fractional KDIV value before
> AUD_PLL_CON0 re-enables the PLL. Register coverage matches
> clk-exynos5433.c and Samsung's universal7420 vendor driver
> (drivers/clk/samsung/clk-exynos7420.c:579-580).
>
> Compile-tested only; suspend/resume of AUD_PLL_CON1 has not been tested
> on hardware.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This looks like a suspend/resume bug fix for Exynos7 clock support.
Should this include:

  Fixes: 532abc3a4a45 ("clk: samsung: add initial clock support for Exynos7=
 SoC")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-clk-samsun=
g-pll1460x-v1-0-b337082de12b@gmail.com?part=3D2
