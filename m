Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779009;
	b=ILLgQb8Gs4Ex0zULxjMHVL2PLG5tBWEHjZ2JL3g2lXcmb9ursN2bsrRrn3OeHnyM0JVH
	 7DXfjhuzYNkj9BJfMXoYD5Z/vxS1JW3Jq448NkIsTOkMrRLopwug/n/lKIXtaf+l/AQYM
	 ABGkqTQ6hLT0x085NdRI577wd5Fccmp8H9ltf1k81Bqg6SV8Uo/IMS/QTVZriBVD43Wpi
	 rrep4rJqqFdsrA61qvw9zTEuMObnvs1jbGYkabsgiFRvPeDs2LSBH9n97lT4P0+yILEEF
	 /C9ouWgSrRvLjzQ9ez+A9u8G5P0RszEYDAY2KL60udwX7iW9av1kX0xdgR1VD6uAXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LO/bNmZVZZGIVKSLnvgDu4zLjv5oaS4lXwr+L3IsAj4=;
	b=OJGB2rD/qnBH8ey2yMNZPRGoG8V7t5UcwQ7gCvw1t7bsuUeQ8moNJ6KYcJV+YsTrZPEu
	 gFcTqNIYZcwgQuly4kv206NoEYAYXQEADtcbGrkhyemkYPQRLF37ICpmkhHVhiE8kkMIW
	 s3wxgOnf/DpCsDL4K1KWhv22Yl1Emn87N1Qha2stDjvHFIHy+5ayhNl+sg+MuunklDcK9
	 JQKXZZogbNF4v7tJUuLSqnnxCeH9CCyRli8SRH/Ivfj+8b5Wk0FyHb6W+OAkT8qj41glm
	 UapTTARl2f9VQC3Fuyj0ua/Bym9JIaeIVqsvZT/C6IAF43EA8ys9EIScamx1dQxDy+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9JvSrdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FE9606A325;
	Sun, 20 Dec 2026 15:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9JvSrdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86F311F000D9;
	Sun, 20 Dec 2026 15:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779009;
	bh=LO/bNmZVZZGIVKSLnvgDu4zLjv5oaS4lXwr+L3IsAj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C9JvSrdVWVuX/u8dmKiGqD2U0lkR/rEMiQaSOY3Dm+Xv523YbOJ54wCRsSzb72uEb
	 +MCP4s8ova7Qu18xXUFA+KVRPX92b58k97nYaFS3xFIvzkF6/12n6u+7N8K+YEQH60
	 AUTjAJCGmhTpJriZkReh+gsJsVp7uI62PLUWVMATddXiSlZmaeHM6WsYh7aVodGpuP
	 sMZC9WHLrx4DZ3D+gn3CA4qlPTNQyNNclzchFAB6m6i4CeVIna5wcO3kOE7VKw127T
	 WLjfoDReJjfhG76zJUTA3iXaypf8uy0YEQnIhKJw0bL1PDsTWHj+p9qYN9s3+OQL4o
	 kedeU3j43xH0g==
Message-ID: <sashiko-outbox-280473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] clk: samsung: exynos7: Keep PERIS accessible and
 expose MCT and AUD clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v2-3-391eae0b2f32@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
 <20261220-clk-exynos7-peric-mct-aud-v2-3-391eae0b2f32@gmail.com>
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
Date: Sun, 20 Dec 2026 15:03:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: samsung: exynos7: missing Fixes trailers for PERIS bus
  clock hang fix
--

commit 3eed71e572c9a9461d5b573e8987470c6ec673de
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> clk: samsung: exynos7: Keep PERIS accessible and expose MCT and AUD clocks
>
> Export the existing AUD UART gates and add the audio SRAM gate next to
> the DMA controller on the AUD bus. The two bus clocks supply the
> Exynos7420 LPASS reset sequence.
>
> When the PERIS user mux selects the bus clock, disabling the last
> peripheral can cut off access to the CMU itself. Mark the TOPC bus
> gate critical and save its enable register across suspend. Ignoring
> unused clocks on a leaf would not hold a reference to the parent.
>
> Register the MCT APB clock at PERIS bit 5. Older device trees use the
> architected timer without requesting an MCT clock, so leave the firmware
> gate state alone during unused clock cleanup.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes a pre-existing CMU_PERIS bus-clock hang by marking ACLK_PERIS_66
with CLK_IS_CRITICAL and saving ENABLE_ACLK_TOPC1 across suspend.  Should
this include:

  Fixes: 2cbb51574557 ("clk: samsung: exynos7: Adds missing clocks gates of=
 CMU_TOPC")
  Fixes: 6ce0f5cf11a1 ("clk: samsung: exynos7: Correct CMU_PERIS clocks nam=
es")

It might also be cleaner to split the PERIS bus-clock fix from the new MCT
and AUD clock exports that depend on the new DT binding IDs, so the fix can
be backported on its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-clk-exynos=
7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com?part=3D3
