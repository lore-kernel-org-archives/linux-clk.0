Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491607;
	b=kO7TXIIW0mLm0CpLAG6fiY4jmGQKl81nPXDGIEjDDJS0Z36tBjXbJ/x4f6w15Q7U5IlZ
	 /mGyW5udMZPbdur1Ux/ffNaab0lshhiWtz/ogmB32kJCGw1FRldBU0dPZLt3DTHBjnVsX
	 qt/r5RjaJIfmTwH/NdH2hCqxfb18X1EukGFgiQAxhw9Q6ua3ShCs+U+9TJAAUwLACON6t
	 MDLKKOAQXw0DMx4jYSdj4R+Gmd+mZKlOIGlb1oo1Q7GGSmyobL9gHvsLT6KxaQfhO8Okc
	 c6ri01EvhC4j5ImwYcFb7fnAU7oUo+okSZUlVGSR6jt9XV3VUoMOaP8+n8wDiKNGmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nrdgM0g7atB2eXUDVM0NC8fY+EO9POmRpUvjIn8Ot3A=;
	b=bk1bmhwkHEaBZddveglRsgonYFMzAYwe/AkRKteMTSwnWBjaz4TMqgSK4DENJsGAV1Mf
	 3gsAVqMfhgNrh0Jt1F9LMtWUAlpWbBlDDJXoLKEdmWWSjWlkFW8uZ7EP/itUvh4xD8ihp
	 vNUdZXR1FMYlmy7MUFHyAK6tZbI2YOTcahnbLJABk5lD34nlINt5NsEs4J2+l0VlCyMqv
	 96nn9/7TWCRoErP78OaoN9ti38fZAHE+mTh/EFtnD2o9Z/HBsSwVFr+1gLIrdm+LpNWP7
	 CQpXfnq/vjrXNzK0VTVs01V2+oMO57nCb5LILLbs7TFJ+1qIVg3HPuG3+lCQ6Y/oMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nQNK+45/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C06606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 07:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQNK+45/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C9941F01564;
	Thu, 17 Dec 2026 07:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491607;
	bh=nrdgM0g7atB2eXUDVM0NC8fY+EO9POmRpUvjIn8Ot3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nQNK+45/ouPVnNZH8ajBGmtoAxJ15sVN9azZq9WYf/cc7x+1JfcrhBksZGmPvtLTi
	 nQBwU5ktLf5qbkwETI2Z2lmXYVx3sJFzZSZ2ssQmZSZb/bcFg7YP+dqoenfdLkoUkC
	 GeVA4paN19AmXTBJDDGWzIbljz8TSDPDCQKjzzSX5tkH/567FM6Uj8INZvDZFTFIfx
	 i6XOqXTSeFQf6ETuPAaAnvlUD8uDG0gUvVkTJ+snwQSUGp3kpBnkGj4wKkKxai6xge
	 smmzWJWEQNnINo+7oJrORaf7euLMqtupNEWkfPy1FTL28obNfX0JuOzji1NKq2Lu2r
	 KUZuF7DMEzJWw==
Message-ID: <sashiko-outbox-274665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] clk: samsung: exynos850: keep APM RTC PCLK always on
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261217-clk-exynos850-rtc-pclk-v2-1-07194bd01b80@gmail.com>
References: <20261217-clk-exynos850-rtc-pclk-v2-1-07194bd01b80@gmail.com>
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
Date: Thu, 17 Dec 2026 07:13:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: samsung: exynos850: missing Fixes trailer for
  CLK_GOUT_RTC_PCLK fix
--

commit 68d5291039aa75292dc688de7516be436100276f
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

> clk: samsung: exynos850: keep APM RTC PCLK always on
>
> The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
> CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
> whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
> gout_rtc_pclk after probe, and with the gate off that APB read never
> completes: the APM microcontroller stalls without a fault and the SoC is
> warm-reset about one second later by the APM watchdog. The firmware is a
> consumer the kernel cannot see.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

[Severity: Low]
This fixes a warm-reset bug when gout_rtc_pclk is gated.  Should this
include a Fixes tag for the commit that introduced the clock?

  Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-clk-exynos=
850-rtc-pclk-v2-1-07194bd01b80@gmail.com?part=3D1
