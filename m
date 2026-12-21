Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844814;
	b=veMMMo5ZDN+rNcwVPo+7VYhuTZKXQYEfWLelAXTuXV8RM1dHtacN9P/eleX0VVmpWVBi
	 fbwdKdzCGSMNnhNTO5YVlB0wLETvMHyaBiWypj4GCx+DTjV1kSVrgMd4pbN9tSt/fmpsX
	 v7D6u6cWAiy0iDwmmpOuRQ3W8bULQZXc6aKeYO7WaAhRbKer2t/YXIvsOcTgTafsRwREz
	 zA+aK/yKGM6vyKE2iAq40cBJMHGbe8aT+vFbKlIvuGCqW0z7ORMSav0Wu0c0qeiUQKBOk
	 v9vK7cvecnQp4kRVhu5t6vGQ+JeT+tvYedTedaEtuzC0K/PtoDHNgU1MNmZV8f+p7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=52ulVEd6SDqS9sBZeG99+mx2cPl1T3gpDNWWu8s/nYQ=;
	b=ddguePljlyVaxw7HnDh6pw/FxebGm6y0bISAGVo859WxzGYZAydZ5Y7IXYjMwm0V0ERG
	 DZelfgD8GFZfEznOIr5zohEGTCTH5hniJH1PuM8/WvLsowADADbsVNxbw5vEmKvQBbik1
	 huz3lKsS/RiHElEh9Y0L3f88cy/Sd7sj6rAm/8x/Njq0WB7IcGNRbyb3OifuRmgD2/tRL
	 X+YlNKzvX8hrvss+guFe9VnaVFEYHvNx2uawWCukD4R3hE6BgR7Xcb6Rq3g4UkYkblTlT
	 CFLawoZQh1Qy1T+4xZwLf26idOdxu9j8AWEj1CXnvjDWB3m9tWwgjfeOYRREFYTA2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtMZ9AAR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D822B606A335;
	Mon, 21 Dec 2026 09:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtMZ9AAR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB2B1F000D9;
	Mon, 21 Dec 2026 09:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844814;
	bh=52ulVEd6SDqS9sBZeG99+mx2cPl1T3gpDNWWu8s/nYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KtMZ9AARa0nteMlpIv2V19Bu/rl6SKs9uxqKkh6M4+cifYvND0Xbzg5wGuHUOamiU
	 8WKFAcVEOfAaSGx7vL5sDxXoTOQYpKtOrFpwRh4qDHVBHn2yj+N+d7VIwR279bRdtT
	 5YXGJVqMFO+4c8IemVooPJHQj6MTIwlbgNrqQX8tTcBGLoQbhD98e+lu7yZ2MZJfT+
	 jZv6iK6bplLMTD3+Fg7GW2L1UNEPVYQ/vb9Xcbz51QGtkcIGUhMKHN/2R2HBG6Xv5p
	 Ao651DuZgeF1AsaHBMx7xBFcHRUqs6lQO5r+TR2REBEU/DClJVrKLJhhidmO/9ZSTz
	 wfIP9Vi1A7sYg==
Message-ID: <sashiko-outbox-281328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12] arm64: dts: amlogic: Add Amlogic S4 Audio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiebing Chen" <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261221-audio_drvier-v12-1-edd696305f7f@amlogic.com>
References: <20261221-audio_drvier-v12-1-edd696305f7f@amlogic.com>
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
Date: Mon, 21 Dec 2026 09:20:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: amlogic: unsupported amlogic,s4-toacodec falls back
  to g12a
- [Medium] arm64: dts: amlogic: wrong TDMIN_LB input mux indices in
  aq222 routing
--

commit 5860c6d141b9476344087d5984f7403c772bcdfb
Author: Jiebing Chen <jiebing.chen@amlogic.com>

arm64: dts: amlogic: Add Amlogic S4 Audio

This commit adds the audio device nodes to the Amlogic S4 SoC devicetree
and enables the audio card, analog line output, and coaxial SPDIF output
on the AQ222 board.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts b/arch=
/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts
> index 0a3f81ea0fb0a..882c3a7c5f618 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts

[ ... ]

> @@ -129,6 +140,166 @@ vddcpu: regulator-vddcpu {

[ ... ]

> +				"TDMIN_LB IN 0", "TDM_A Capture",
> +				"TDMIN_LB IN 1", "TDM_B Capture",
> +				"TDMIN_LB IN 2", "TDM_C Capture",
> +				"TDMIN_LB IN 12", "TDM_A Loopback",
> +				"TDMIN_LB IN 13", "TDM_B Loopback",
> +				"TDMIN_LB IN 14", "TDM_C Loopback",

[Severity: Medium]
Are the TDMIN_LB input mux indices swapped here?  The v12 changelog and
other Amlogic boards (such as meson-g12a-u200.dts) route TDM_A/B/C
Loopback to TDMIN_LB IN 0/1/2 and TDM_A/B/C Capture to TDMIN_LB IN 3/4/5.

Because axg_tdmin_sel_enum in sound/soc/meson/axg-tdmin.c maps IN 0..15
directly to the 4-bit mux selector in TDMIN_CTRL, these routes program
the wrong hardware input and break TDMIN_LB capture and loopback streams.

[ ... ]

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/=
dts/amlogic/meson-s4.dtsi
> index dfc0a30a6e61b..252c011a0007b 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi

[ ... ]

> @@ -863,4 +877,385 @@ emmc: mmc@fe08c000 {

[ ... ]

> +	toacodec: audio-controller@330740 {
> +		compatible =3D "amlogic,s4-toacodec",
> +				 "amlogic,g12a-toacodec";
> +		reg =3D <0x0 0x330740 0x0 0x4>;
> +		sound-name-prefix =3D "TOACODEC";
> +		#sound-dai-cells =3D <1>;
> +		resets =3D <&clkc_audio AUD_RESET_TOACODEC>;
> +		status =3D "disabled";
> +	};

[Severity: High]
Does toacodec silently fall back to the incompatible G12A driver data on
S4?

g12a_toacodec_of_match in sound/soc/meson/g12a-toacodec.c has no entry
for amlogic,s4-toacodec, so it binds via amlogic,g12a-toacodec with
g12a_toacodec_match_data.  That writes G12A TOACODEC_CTRL0 bitfields and
omits the S4 clock-enable bits, breaking analog DAC playback on AQ222.

Documentation/devicetree/bindings/sound/amlogic,g12a-toacodec.yaml also
does not allow amlogic,s4-toacodec, causing dtbs_check to fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-audio_drvi=
er-v12-1-edd696305f7f@amlogic.com?part=3D1
