Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757976;
	b=UcrydeO0RA+xafwPAKd6Z26QF+StQE4smGKh3mRPdxAChDIfG5A8gr2JW4Z+T39GkWfT
	 sn8AE3h4odQrq/2OTyQoqIR1VP+Iua2SyGjNEXlLTdmT7n+I8ZgaefQRF75dOCrNW73p+
	 rCEDAbv8tV+oipLmGJGvLNrPUA5LZSij4mps77M/KhMqvdLid+Vmia5qTaPa4Bl8ByTs/
	 Blh4sAIEUCX4m3+ibZNXpX9I0C/JBmon5UGUYNc8nFCTz/v95rFUtBbQYbnMp60XVoi9Y
	 jTDUVdVBG9+6yF3YSCqZmPZaG45elUQd1CW+FKfFxxbb7uM1D8fPmaC/Z5AdoFQH/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FMnnn0tPFkwR2ROCsWDPjnj4jjNU0UZ80mZGwEbr7R8=;
	b=wZYA4nz/1kXfvX99y18Ew5NIXy+ttYbyx7Aakx1bQ2Cvulmjw9AY7AvduuUy/0Yl3UKb
	 wtzSiFrIkSqiiaeyFJ+kxc6q5EXBUPQOqdEylRSmwc7bLtEkxCt9wc6JYoN43PHriBAC/
	 VwcTxFQffSNGxmUA0ocFFE6DemrvYA5J7zRmfmAlPxSqfpLipdoBoFB2wUlXNHuXnvjz2
	 kck74bbcjjZ4diXbV0x+BA6GW7ixYgOPn9WHeePiznMMnWTkVwDrTS3/RA14u8VI7qH2H
	 gHAWbWLuqAm3snTb8WtXKJ1gfN7IDS7D0Qq8akRuWDTsVEUyf7zykGVrLqZloWyHqXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjJREKNX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A618606A31A;
	Sun, 20 Dec 2026 09:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjJREKNX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D947F1F000D9;
	Sun, 20 Dec 2026 09:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757976;
	bh=FMnnn0tPFkwR2ROCsWDPjnj4jjNU0UZ80mZGwEbr7R8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RjJREKNXyuRJSuJbe8lriI9RwR2eRhWLVNTD4Pu6abwwwF/J0NzkFeriyHEjfx56j
	 W6pfSuyZPGcQPcnnJlC1OgKprK1Z4N7CRavcVoV/xgPiV2rXJlvXfjoyO3YM7oKNKJ
	 4yc9u+LtCPdpZXmfSCtuNl1WosoMWbIiN39y1A1tjD7sQ0rcytv0Pjn7ZlSZ0Y9akE
	 iw8Q3qvKjm5s+h9WPt9/Ggx8aO+zDso1tWWVQb7bYPaZR9Q0ewMSEFJZbfax8Kw3EE
	 u0S6vhDcq6MHnLVH2u6FINCdYNHuaty5CqEm+AyjyrwjYNHzHafkyy7Z4B1qGqnYvH
	 qv7Qi2j1Kb+WQ==
Message-ID: <sashiko-outbox-280200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-2-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
 <20261220-clk-exynos7-peric-mct-aud-v1-2-a3b2fd8d6c1c@gmail.com>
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
Date: Sun, 20 Dec 2026 09:12:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dt-bindings: clock: exynos7: PCLK_MCT defined after
  clk-exynos7.c uses it
--

commit 42d995e2c77c3b22f6141f6f669994f49bf937b5
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs

This commit adds the PCLK_MCT clock ID to the PERIS block and the PCLK_UART,
SCLK_UART, and ACLK_SRAMC clock IDs to the AUD block in the Exynos7
dt-bindings header.

> diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-binding=
s/clock/exynos7-clk.h
> index fce33c7050c85..4ebc89973db90 100644
> --- a/include/dt-bindings/clock/exynos7-clk.h
> +++ b/include/dt-bindings/clock/exynos7-clk.h
> @@ -125,7 +125,8 @@
>  #define PCLK_WDT			3
>  #define PCLK_TMU			4
>  #define SCLK_TMU			5
> -#define PERIS_NR_CLK			6
> +#define PCLK_MCT			6
> +#define PERIS_NR_CLK			7

[Severity: High]
Does defining PCLK_MCT in this patch break compilation and git bisect at the
preceding patch?

The earlier commit "clk: samsung: exynos7: Keep the PERIC bus clocks enable=
d"
already uses PCLK_MCT in peris_gate_clks[] in clk-exynos7.c, so building th=
at
commit fails with an undeclared identifier.

Because samsung_clk_add_lookup() indexes ctx->clk_data.hws[id] without boun=
ds
checking, PERIS_NR_CLK must also be bumped before any driver commit registe=
rs
PCLK_MCT.  Moving the PCLK_MCT gate addition after this header update would
keep each commit buildable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-clk-exynos=
7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com?part=3D2
