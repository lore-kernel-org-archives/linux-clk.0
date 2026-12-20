Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757925;
	b=tdNe6bloxKdSG2RYsEA1jweiuKknwbs2weS7AuRb0QxsHvLXaU/yIoFUPOXEmpZDK43D
	 GtsNgbMGg++gIs0NxQo+qgaoT2YQRGCes8vDoYScXXANWtPeSP6kdGIdckzUqitTyhAI+
	 /8dDMKJANPdzmZBdVq53FiEHr0KUNuWo0Yb8uO4SIFAPJ2zXKsjj4rMbbINKoIAwFtn52
	 URM7dTtJY1FXi1z9vzBMw0Y1Jxaqxqv4koRhiIw99WQ28Lm50U7qiWTinrnuC979qzs0y
	 OeMOZqb1m+kWUlgCCNt9La0Vuh2k+ehpB+ZHNySAeCh/fQsVtsi4IjBAkMc0d1AwuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n2AoN5PFk4ZY+a2zCmgzm/mFC3TqlXl3V5U3nVJJeg8=;
	b=5drnYwEIk4fXFAIzgsJX3fTBJHLVfAuy9o6RmJB93hyW5W/doJUw545BaeVE/d/YtPq3
	 BRNeli2fCYMffZNlTmEVpsHlss6H0DPhQbQzQWhEpLJUWPDl8Ew0B7ifB7U3DpSdxdgzQ
	 wwtXq//BoUHbRadIasAAMD9EMPtnhP0suU+XFNHTP1cSjeW5GQVffp5AYfppAZ2vOkiEP
	 jS9A46r3BIkkQusqBKIzKkDJYJKNm89kZcyTO/2uF/7EkY4vaO1uPAr+i4KVVEqlo3E0P
	 STJEKU7Kpf8H0g9SOJe41GB9QtH2lyDatduk+Ei0NgARENEK7IICNNyk9vL1nddRB6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlWipJ4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D17E606A31A;
	Sun, 20 Dec 2026 09:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlWipJ4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29581F000D9;
	Sun, 20 Dec 2026 09:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757924;
	bh=n2AoN5PFk4ZY+a2zCmgzm/mFC3TqlXl3V5U3nVJJeg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jlWipJ4CgiSiLHQcw/BdMdoEEzDXvU9WJxiUI0QajmXLNIVYx0HjpoKn2nsBbQXtw
	 I6FJOen800MrViXtwBqQZaT6kcvqkcpxpr8cFFCg+YVmUlEZJo46wrIaR9pdw9C4NT
	 WsIplJG/k7EZ3EyaQbJEPVFgoUBZ6fxnFkbG0DK0TuuONHFJGOogKQwNxLmqIx/1XA
	 Cz5Oyr+sUeYw0KWwICGd6a38aqoKMeJOMMoIw91B3XcIizBW4bCTewzwYDCRtP82CX
	 4J2a4YDHZd/IJ9DBBORiWiIJoevNgrMCwKIqIgpD4230OKp+GNnWtnF0kL6TrmMK80
	 cYJ6AGv9aoHJg==
Message-ID: <sashiko-outbox-280199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] clk: samsung: exynos7: Expose MCT, AUD UART and
 SRAM clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-3-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
 <20261220-clk-exynos7-peric-mct-aud-v1-3-a3b2fd8d6c1c@gmail.com>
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
Date: Sun, 20 Dec 2026 09:12:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: samsung: exynos7: PCLK_MCT gate misplaced in earlier
  commit
--

commit 8928cd1291e40e2d82ade373c0c8f13bd168fb27
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

clk: samsung: exynos7: Expose MCT, AUD UART and SRAM clocks

This commit exports the existing sclk_uart and pclk_uart gates and adds
the aclk_sramc gate in aud_gate_clks[] for Exynos7.

> Register the MCT APB clock at PERIS bit 5. Older device trees use the
> architected timer without requesting an MCT clock, so leave the firmware
> gate state alone during unused clock cleanup.

[Severity: Medium]
Was the PCLK_MCT gate in peris_gate_clks[] meant to be part of this commit?

That hunk was instead placed in commit "clk: samsung: exynos7: Keep the
PERIC bus clocks enabled", before PCLK_MCT is defined in commit
"dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs".

Building drivers/clk/samsung/clk-exynos7.c at that earlier commit fails
with an undeclared PCLK_MCT, breaking git bisect across the series and
standalone backports of the PERIC fix.  Moving the PCLK_MCT entry into
this commit would keep each patch buildable and match both descriptions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-clk-exynos=
7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com?part=3D3
