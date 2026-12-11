Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977051;
	b=AnqjdxzF2XX/iX6PuSGBbwaG75vcnb3fIOwv5ju92PAki3UWFhUCQlQzhM/nPbScXLxO
	 KMZrbt9e31jCYuWBa/iXGbobELa3bT0IaaFCTYTxyNAP+eGK5aXG6ZPahbTm+LkJzVGEX
	 Wo7MYlSN5cJInkkxEh41KRIspWTsqjUmMfpeLCdXwDS2JTreb5hQBZH+qBIZ3ZTIJXg0W
	 fBwGkptg6fb2R4i6v+IBWii1O6sgw9JMNAhZyMZ3jgmR4nSz7fnB+snwRu9NaSyxAzJOi
	 2BInPNolCIlpUNw1HEkRvELJEx4grJ0GEuaAHg+SSIUejncTizrZ3+pI+jrWp+29AWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7dLWdn8crRNdovTiYoYu9h9yz9EdtwJ26+XrFgaHEHo=;
	b=FPjm1btN0iCJjE0U5MH7IvUOSYRQ3Am6/zvDyfSl7JrEaVOJwMMxnSg4yYMVs09Kc12k
	 a11BBWkPJYBxTtCfzRfV0f5ipg7DVhu/k/BXVWcB4eDxVKp70GRjBmNJ1/IX3/5JfuRPW
	 KMsk9YLh6HXTyUmArn7KruAmLMtMTCCQWv9fzE12HCtny6mX+b1PfmJz2ZTzftxFRXSw0
	 w5WoiCZeBfPRCGfCJ2ueyiVOYnrCT2VXVy614GQezml8Daj+HkYujlDvrHqU+pj5MmZP/
	 rGPKN/kWwdQ9k4RxbZ1e1gDBROmw3tniODtdjf8xn2+O5fzEtgERuYOhy64qCkUdmtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+FNj8km;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8991C606A325;
	Fri, 11 Dec 2026 08:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+FNj8km
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1D61F0092B;
	Fri, 11 Dec 2026 08:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977051;
	bh=7dLWdn8crRNdovTiYoYu9h9yz9EdtwJ26+XrFgaHEHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U+FNj8km3HGvpbS9xxboG5o1TEmQaLKM+By0h2kr1BacMUgCVseQ3kM4zMjBr3Haz
	 tfPqF0i0F0QS9JslL7J2UTrv6ggrECXvGIhzIUBpl/AKBkTQmCXB3XDKHQ2fb4tqG3
	 rJN8cXYB1eiChQ116xTpXaFDTTvZP0HA1jFVmSK6iTAZWMGGX8Dyi1gcxOywXVA0im
	 /EMwwaC+YL0fCP08/Y31vEGKcc0APSVmZ8uVTeDFZOft1wfbVY7r6d9e3CbdVojebZ
	 Z4lBvHGBmHOUd++aHLdW66qawF/vzHkT0NFjnyyk12TJnuOtT37UW9FoXaEnRcEL+e
	 +jU7Q3RYaRTLA==
Message-ID: <sashiko-outbox-262871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11] arm64: dts: amlogic: Add Amlogic S4 Audio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiebing Chen" <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-audio_drvier-v11-1-68ab40a96691@amlogic.com>
References: <20261211-audio_drvier-v11-1-68ab40a96691@amlogic.com>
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
Date: Fri, 11 Dec 2026 08:17:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: possible wrong TDMIN loopback mux
  indices on AQ222
--

commit 482bdceebe5ffaaf76276ec98dcd33988de56958
Author: Jiebing Chen <jiebing.chen@amlogic.com>

arm64: dts: amlogic: Add Amlogic S4 Audio

This commit adds the audio device nodes for the Amlogic S4 SoC and enables
basic audio support on the Amlogic AQ222 board.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts b/arch=
/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts
> index 0a3f81ea0fb0a..9086954d64f5c 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts
[ ... ]
> @@ -129,6 +140,141 @@ vddcpu: regulator-vddcpu {
[ ... ]
> +	sound {
> +		compatible =3D "amlogic,axg-sound-card";
[ ... ]
> +		audio-routing =3D "TDMOUT_A IN 0", "FRDDR_A OUT 0",
[ ... ]
> +				"TDMIN_A IN 0", "TDM_A Capture",
> +				"TDMIN_A IN 1", "TDM_B Capture",
> +				"TDMIN_A IN 3", "TDM_A Loopback",
> +				"TDMIN_A IN 4", "TDM_B Loopback",
> +				"TDMIN_B IN 0", "TDM_A Capture",
> +				"TDMIN_B IN 1", "TDM_B Capture",
> +				"TDMIN_B IN 3", "TDM_A Loopback",
> +				"TDMIN_B IN 4", "TDM_B Loopback",
> +				"TDMIN_C IN 0", "TDM_A Capture",
> +				"TDMIN_C IN 1", "TDM_B Capture",
> +				"TDMIN_C IN 3", "TDM_A Loopback",
> +				"TDMIN_C IN 4", "TDM_B Loopback",

[Severity: Medium]
Should the TDM_A and TDM_B Loopback routes on TDMIN_A, TDMIN_B, and TDMIN_C
use IN 13 and IN 14 instead of IN 3 and IN 4?

In meson-s4.dtsi the TDMIN nodes use compatible =3D "amlogic,sm1-tdmin".  On
SM1, the TDMIN loopback mux inputs moved from IN 3/4 to IN 13/14, as seen in
43ffb52862c6 ("arm64: dts: meson: vim3: enable hdmi audio loopback").

Since axg-tdmin maps IN 0..15 directly to the TDMIN_CTRL selector without
per-SoC remapping, using G12A's IN 3 and IN 4 will select the wrong hardware
input and break internal TDM loopback capture if S4 shares SM1's mux wiring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-audio_drvi=
er-v11-1-68ab40a96691@amlogic.com?part=3D1
