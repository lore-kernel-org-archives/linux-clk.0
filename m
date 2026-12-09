Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801072;
	b=kFoSWp+arVWnSSr+vtEkLhBZu33h9pkE0b5nyahZbty/HLLSr44mtqE9Dii8JP1BIdLW
	 hqf0bhvlXZ5fJKIFYtSoBjiGeuuu+HF1+aVhvSzx/61NUPZazlWxrvq6LUYqWZz0sI4eh
	 rOdMYiPaXWaRnL/3A5i8/02nYBgEVIuGEGqP4N3EhpqoLbMH99FJbNamGtC1CNXlaPACl
	 klaF8EScrGY0KxNfsUARo3qesJDA0AHfbjMnQ8Bmi/GC41JIs/SRBdnEtkXAEythIUG4O
	 WIy5o/2xMJtmTtHW+40HdIXHMiuWzR7n19ZvOUZdhDSN1Tnc50los/SLfi5aGlasarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4JN2uwdkNpkk4NSo4hFyKHEe3QLHuqAzeKazQkXQM4k=;
	b=zre25723PAbvf6DXbh1CdOOv/eWQMxqB6UXgPLYmQZdq3oSy6RQ1jZo/ednbu6JRPAol
	 MUszkCN1mVlcOULLpr0np0bL73GqZTpP5LVuQ9SC9ew45eQts+Gie6VcZ5quSngExa5v2
	 B6EzCFVdmNA80e6Z4tToGmpi2DxoFQyLy7P1d2K5gFJzS34Bm4ffj74nBG7SBLkaiBirl
	 P0bgn3ukZ8uin6cOF58SNRK0frMbmUAnP+JKLeHj1T49rkqxmsB3YjfBTlh6og8+ZRkWi
	 a3CT2Fb49PJYf44gXEfaxnY85FJQgHB1rex7G9P+b5PzNnQEUV8qk09uz3Bep6T7hTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgFMT2ur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739F3606A31D;
	Wed,  9 Dec 2026 07:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgFMT2ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB7F1F00936;
	Wed,  9 Dec 2026 07:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801072;
	bh=4JN2uwdkNpkk4NSo4hFyKHEe3QLHuqAzeKazQkXQM4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cgFMT2ur+7YxaINDu6vKWr5HvKDjAea/a6imVinPisVq5rHYcuGNboa9wvmihA+in
	 onAbrHxwwnJ9ykG5NR5nwtOa/dIX5fJOGh1ri8PoVcM/1U5yzfjSjRI4xoE5yngmFN
	 feSJB5oT3XsOqH0EE6SpGW5D71h57ODZpiZDKZaB7StS9VCCUU8sgrW1IyeNro0ez4
	 1ZDzvJ/8GMngrxSY/i7ZdXJVDPspp86MwTTULdxATuDSAjlC+pYJk/zhXjRlmkwBCR
	 RL7mXyZ52qJENmjmS9jDFW0Q97Rp5UGU0CLTd77Ja9j7lwIOdC0uYvPZ6AK2qLSwg2
	 ADVMz79252I+w==
Message-ID: <sashiko-outbox-258231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] arm64: dts: amlogic: Add Amlogic S4 Audio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiebing Chen" <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261209-audio_drvier-v10-1-c14909a24e18@amlogic.com>
References: <20261209-audio_drvier-v10-1-c14909a24e18@amlogic.com>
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
Date: Wed, 09 Dec 2026 07:24:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: amlogic: dangling SPDIFIN Capture routes fail AQ222
  sound probe
- [Medium] arm64: dts: amlogic: missing tohdmitx output link breaks
  AQ222 HDMI audio
- [Medium] arm64: dts: amlogic: missing s4-toacodec support and invalid
  g12a fallback
- [Low] arm64: dts: amlogic: non-generic audio-spdif node names in AQ222
  dts
--

commit c8198ac0f732f18d92ef634e36b4103dbac48c63
Author: Jiebing Chen <jiebing.chen@amlogic.com>

arm64: dts: amlogic: Add Amlogic S4 Audio

This commit adds the Amlogic S4 audio subsystem device nodes to
meson-s4.dtsi and enables them with an AXG sound card on the AQ222 board.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts b/arch=
/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts
> index 0a3f81ea0fb0a..18b0614a77475 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4-s805x2-aq222.dts

[ ... ]

> @@ -129,6 +140,198 @@ vddcpu: regulator-vddcpu {
>  				<699000 98>,
>  				<689000 100>;
>  	};
> +
> +	dioo2133: audio-amplifier-0 {
> +		compatible =3D "simple-audio-amplifier";
> +		enable-gpios =3D <&gpio GPIOH_8 GPIO_ACTIVE_HIGH>;
> +		VCC-supply =3D <&vcc5v_reg>;
> +		sound-name-prefix =3D "Analog_PA";
> +	};
> +
> +	spdif_dir: audio-spdif-in {
> +		compatible =3D "linux,spdif-dir";
> +		#sound-dai-cells =3D <0>;
> +		sound-name-prefix =3D "DIR";
> +	};
> +
> +	spdif_dit: audio-spdif-out {
> +		compatible =3D "linux,spdif-dit";
> +		#sound-dai-cells =3D <0>;
> +		sound-name-prefix =3D "DIT";
> +	};

[Severity: Low]
Should these nodes use generic audio-codec names (such as audio-codec-0)
instead of audio-spdif-in and audio-spdif-out?  Devicetree conventions and
the other Amlogic DTS files use generic audio-codec names for
linux,spdif-dir and linux,spdif-dit nodes.

[ ... ]

> +				"TODDR_A IN 3", "SPDIFIN Capture",
> +				"TODDR_B IN 3", "SPDIFIN Capture",
> +				"TODDR_C IN 3", "SPDIFIN Capture",

[Severity: High]
As reported by Jerome Brunet on v8 [1], &spdifin lacked pinctrl because
AQ222 has no SPDIF IN port; after removing dai-link-11, do these remaining
SPDIFIN Capture routes cause the aq222 sound card probe to fail?

Because &spdifin is no longer referenced by any dai-link or audio-aux-devs
entry, its component is never bound to the card and no SPDIFIN Capture
widget exists.  During snd_soc_bind_card(), snd_soc_dapm_add_routes()
returns -ENODEV for the missing source widget and aborts card
registration, breaking all audio output on AQ222.

The leftover spdif_dir node and &spdifin { status =3D "okay"; } block (still
without pinctrl) also remain enabled without a consumer, and dai-link-12
leaves a numbering gap after dai-link-10.

[ ... ]

> +		/* 8ch HDMI interface */
> +		dai-link-8 {
> +			sound-dai =3D <&tdmif_c>;
> +			dai-format =3D "i2s";
> +			dai-tdm-slot-tx-mask-0 =3D <1 1>;
> +			dai-tdm-slot-tx-mask-1 =3D <1 1>;
> +			dai-tdm-slot-tx-mask-2 =3D <1 1>;
> +			dai-tdm-slot-tx-mask-3 =3D <1 1>;
> +			mclk-fs =3D <256>;
> +			codec-0 {
> +				sound-dai =3D <&tohdmitx TOHDMITX_I2S_IN_C>;
> +			};
> +		};
> +
> +		/* spdif hdmi and coax output */
> +		dai-link-9 {
> +			sound-dai =3D <&spdifout_a>;
> +
> +			codec-0 {
> +				sound-dai =3D <&spdif_dit>;
> +			};
> +
> +			codec-1 {
> +				sound-dai =3D <&tohdmitx TOHDMITX_SPDIF_IN_A>;
> +			};
> +		};
> +
> +		/* spdif hdmi interface */
> +		dai-link-10 {
> +			sound-dai =3D <&spdifout_b>;
> +
> +			codec {
> +				sound-dai =3D <&tohdmitx TOHDMITX_SPDIF_IN_B>;
> +			};
> +		};

[Severity: Medium]
Can HDMI audio output work without a downstream DAI link on
TOHDMITX_I2S_OUT or TOHDMITX_SPDIF_OUT?

meson-s4.dtsi defines no hdmi_tx node and the sound card only connects
inputs into &tohdmitx.  In g12a-tohdmitx, those inputs terminate in the
I2S OUT Capture and SPDIF OUT Capture DAI widgets.

Those widgets only become active DAPM sink endpoints when
soc_dapm_dai_stream_event() starts a stream on the output DAI.  Without an
output link, DAPM never powers up the I2S OUT EN or SPDIF OUT EN switches,
leaving HDMI playback non-functional.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/=
dts/amlogic/meson-s4.dtsi
> index dfc0a30a6e61b..5470893a18206 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi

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

[Severity: Medium]
Is amlogic,g12a-toacodec a valid fallback compatible for S4 toacodec?

S4 toacodec uses different TOACODEC_CTRL0 mux bit positions and separate
BCLK/MCLK enable bits, so it is not register compatible with G12A.
Because amlogic,s4-toacodec is absent from g12a-toacodec.c and
amlogic,g12a-toacodec.yaml (failing dtbs_check), it matches the fallback.

That binds g12a_toacodec_match_data, writes G12A bitfields into
TOACODEC_CTRL0, and leaves the S4 BCLK/MCLK gates disabled, breaking
analog output instead of refusing to match.  Dropping the
amlogic,g12a-toacodec fallback avoids this silent misbinding.

[1] https://lore.kernel.org/r/179536111581.2728475.9919460533427781841.b4-r=
eview@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-audio_drvi=
er-v10-1-c14909a24e18@amlogic.com?part=3D1
