Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796094867;
	b=1W1y2v95A3Uf4KItnk5KvuF10uj0pDkkmMaJEW2yTBky/rQTIKIGZ+XlFCOBNmbgkjQj
	 BAsgGHJiDhL9IAqoXzXjn1CuVHH09drBejRfqvIDamxs3DgQClGB65BnILwmYj0l3sckV
	 NmGgqOFd9V88SJ42QIwnsdrvNfV/oDQW/M5uH+2dakYewnAoKAfuCP3FS0ZmKQXY0l6Je
	 JFtF/4Z9gUTcJdLA2I3HzGhWc2qK6qJyz/sxL10vXWsN3s43wuDld7vahzqs19rc2oV/n
	 Oy3mwHJMs05pnuymvvZqUfMptLDm+/xXsjpotwyTGTzvPCE5vejwmmeADICYyZobKqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094867;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yyjDUuPLuBDzgGOHrZqEgDHSs+yeO0TzHKhlot/UzEk=;
	b=Xdkpi83IiayplE0zGVIjsjvg98zsore8cuEjifFbzQUutfiNwW2fx2HwHHHKUILXeSo6
	 tRYLJ5VeMQmdh2yqVm/F7N51sDbOtqu/MliPGd0fF+Y5o4ukqt616SAhRQ6YxEEFlODl4
	 dxoYBuGPu4zTRBjNHjg3PU9NnMGOdpUD18w4leJ/xKRAX4VThKYLDQ6m+eUrh0G9Pe3ff
	 EFsGlri9DiQtMHvbZ97Yh39/UPlVHYo6pe/KQeQ5pH2wOtb8eXJCXKJ98FO/LBzcq7fs2
	 XpoKysD6ENZ3RAyeNVReY240yMqj02kQJWdLDfLLEc7rsWrAVcptwhxyzubKMI6pf7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/1546k9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83BF606A325;
	Tue,  1 Dec 2026 03:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/1546k9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796094866;
	b=mGrFtAFj4pk3NKymbw8oFh+UEP423kvup5pUPfox/iI4E6XO/ouUGpi5gDYw1aifT3bR
	 BVvRzCAN4o7Jtw5uU38MVvyHGqzc1+o6xY93IFWx6jBzI53TyeyrNL3U1osr7x2BzRh6B
	 bSqleuH3/mai+n/smqx8TOKBiAxljtbrw140lFq3QkHdItsyuMSSPz3P1rYXRkc0dbm5k
	 dNno2pHjg6EGwwaRMv556RCmktr/fSBtqTkJHk43La9iMpGaMqOBo3Q7z/t638vDVh3y/
	 yH5e2ep0B5dwz7pBZlc2rQURqE2jVEOzBnoRHM7q+VERkp/xONPs7Hp1wraeC8rUupg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796094866;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yyjDUuPLuBDzgGOHrZqEgDHSs+yeO0TzHKhlot/UzEk=;
	b=sqFy8cOGS9oc8qE9zAulIO7RcYWufEqR0AcISDk7l4tQhWi3UDmRWd4kAGFh+u9Sj8m/
	 PnnqI54xDK+anjeEdaxkSg31iqxep1I43ceZW6W0ZXSj9c2b+U9cnjIJa732TU9BHvkBg
	 vL7a2byv0upbieUyki1aQB2w3SGWgiZqE7qKSuoCw16ulJvA5K6nJiczaPglNlz16Dr6B
	 bWldZfc7DHDxBlvQSbYFQYRiro/zPK01lVSswrU6Fg23Y47LwWD9xl6e9eZ4ZNn9KwS93
	 NJliD475lPi5cUzjpY0crh+QoL5pUb+BpF+g+IYa5EAWRuDbAPg3QOC23pR+PgfTozw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D91A71F0089B;
	Tue,  1 Dec 2026 03:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094866;
	bh=yyjDUuPLuBDzgGOHrZqEgDHSs+yeO0TzHKhlot/UzEk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=H/1546k9vIuytUn2RJFLgZ+Xw15x1xgjZ3LClVnEVOh8yTvMBgPXzHvblKsGS+Edi
	 CR93RMZTG2gZda8tTQDwSwrEt/3BVXZt0bNH+Yh6Q2UbT+uACUtogOB6qUMQ1WZFRp
	 uMrhnaHa++kHL9dBiUDNv6M+i+d3VmEa35QRh3B1Mm5qHAO4JjWdvtnr9fqS8bEn/M
	 DGYPLTPPjiazBSRoA09TN95cOTrKaCRc5hhw4oopDdugv0tqY2h9vvYFDNvXTRKxr+
	 u8CsvnPw5Cnp83o2IQQ816mUKCbA4x+BR+g3M7/h+C4rc8cIe9B8w+lhO3aFYGaTXH
	 s/1H7/OADNQ9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 396504EB74;
	Tue,  1 Dec 2026 03:14:14 +0000 (UTC)
From: Jiebing Chen via B4 Relay <devnull+jiebing.chen.amlogic.com@kernel.org>
Subject: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
Date: Tue, 01 Dec 2026 11:14:02 +0800
Message-Id: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHo7DmsC/2XS20oDMRQF0F8peXYkJ9cTn/wPEcnk0gZsRzIal
 DL/7mmhjp2Qpx1YO7DJmc2pljSzp92Z1dTKXKYTBfewY+HgT/s0lEiZCS40B+CD/4pleou1lVQ
 Hbr2WCEE5NTIiHzXl8n2te3mlfCjz51R/ru0NLre3Inlf1GDgAwZQ1vIs0fNnf3yf9iU8hunIL
 lVNrFyA2nBBXFpEyF7a4FLP5T8ucMMl8TjmKLnmNqnQc7VyCW7DFXGDdGz20YLruV653Y7Y9OV
 1BVpnSFYZ1XNz44aDMBtuiDuXpOao9RhEz+0fB9puwy1xMTqffHJhRN9zXHn3AxoSB4VOKKDhU
 N7zZVl+AZli22pjAgAA
X-Change-ID: 20250110-audio_drvier-07a5381c494b
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 jiebing chen <jiebing.chen@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796094853; l=5582;
 i=jiebing.chen@amlogic.com; s=20250110; h=from:subject:message-id;
 bh=VnTTprHRlIfPs+Nulu1eQvC+OroL60LMqKOBVlXUObw=;
 b=2NtN75rreseef7IH1B1lV2EUuwG8+tcvJXzS37M8Xw4BnH2DIqS+KVaP7JRBNwPe2TJEolUho
 KLoBoM4Tnh4Cdzm8usDp5uax/HoCfVqBqBAmJ0lz9o4JH0yRqx8MZq9
X-Developer-Key: i=jiebing.chen@amlogic.com; a=ed25519;
 pk=6rFvvF45A84pLNRy03hfUHeROxHCnZ+1KAGw/DoqKic=
X-Endpoint-Received: by B4 Relay for jiebing.chen@amlogic.com/20250110 with
 auth_id=316
X-Original-From: Jiebing Chen <jiebing.chen@amlogic.com>
Reply-To: jiebing.chen@amlogic.com

S4 uses the existing AXG audio clock driver and reuses the SM1 and
G12A clock hardware. Pad clock and data selection is done by pinmux,
so those pad clocks are not registered. The controller has an internal
reset line, like G12A and SM1, and an audio power domain that must be
enabled before use. The new compatible is amlogic,s4-audio-clkc;
power-domains is required for S4 and forbidden for the other
compatibles. 

Signed-off-by: jiebing chen <jiebing.chen@amlogic.com>
---
Changes in v9:
- Separate out the clk-related patches for independent submission. .
- Link to v8: https://patch.msgid.link/20261110-audio_drvier-v8-0-1489241e4c83@amlogic.com

Changes in v8: 
- The S4 clock-enable macros now have an _S4 suffix, and S4 uses its own source mux at the correct bit instead of the SM1 one.
- Align the new CTRL0_BCLK_ENABLE_SHIFT and CTRL0_MCLK_ENABLE_SHIFT macros with the existing style: two spaces after #define, 
  and the values lined up with the other CTRL0_* macros.
- Rename the DAPM supplies from I2S BCLK Gate and I2S MCLK Gate to I2S BCLK EN and I2S MCLK EN.
- Connect both clock supplies directly to OUT EN. They are no longer chained, so the audio path does not pass through them. 
  OUT EN enables BCLK and MCLK when it is powered on. The audio path remains IN -> SRC -> OUT EN -> OUT Capture.
- 5 V regulator. Drop regulator-boot-on and regulator-always-on from vcc5v_reg. It stays the amplifier VCC-supply and is enabled only when the amplifier is in use.
- Unused codec. Remove the dmics node. Nothing referenced it.
- Amplifier name. Change sound-name-prefix from 10U2 to Analog_PA, and update the audio-routing entries to Analog_PA INL, 
  Analog_PA INR, Analog_PA OUTL, and Analog_PA OUTR.
- 64 kHz clocks. Keep CLKID_HIFI_PLL at 1179648000 for the 48 kHz family and CLKID_MPLL0 at 270950400 for the 44.1 kHz family. Add CLKID_MPLL1 at 393216000 for the 64 kHz family.
- Coaxial SPDIF output. Add spdif_out_h_pins in meson-s4.dtsi. GPIOH_4 is muxed as spdif_out_h / spdif_out, with a 3 mA drive and the bias disabled. 
  &spdifout_a uses that pinctrl so the coaxial output can be enabled.
- Disabled by default. Mark the audio controllers, the audio clock controller, and the audio arbiter as status = "disabled" in meson-s4.dtsi. AQ222 enables only the instances it uses.
- Codec supply. Move AVDD-supply = <&vddio_ao1v8> out of the SoC dtsi and onto the board-level &acodec node.
- Add the missing blank lines after the new power-domains property and after the new allOf conditional block.
- Link to v7: https://patch.msgid.link/20261021-audio_drvier-v7-0-2b9aeae9cb8a@amlogic.com

Changes in v7:
- Use the supply widget to manage the tocodec clock enable signal.
- Remove redundant MPLL frequencies.
- Fixed dt_binding warning
- Link to v6: https://lore.kernel.org/r/20260126-audio_drvier-v6-0-99e350855bc2@amlogic.com

Changes in v6:
- Fix the problem of string for Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
- Remove clock pad register, and it will be submitted as an independent patch.
- Redescribe sound/soc/meson/g12a-toacodec.c
- Link to v5: https://lore.kernel.org/r/20250710-audio_drvier-v5-0-d4155f1e7464@amlogic.com

Changes in v5:
- Fix warning Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yam when make dt_binding_check
- The audio reg is mounted below the APB bus in dts file.
- Deal with pad clock in a distinct controller.
- Fix warning for sound/soc/meson/g12a-toacodec.c
- Link to v4: https://lore.kernel.org/r/20250319-audio_drvier-v4-0-686867fad719@amlogic.com

Changes in v4:
- fix dtb check warning 
- add maxItems of power domain for dt-bindings
- fixed audio clock pads regmap base and reg offset 
- use dapm widget to control tocodec bclk and mclk enable
- Link to v3: https://lore.kernel.org/r/20250228-audio_drvier-v3-0-dbfd30507e4c@amlogic.com

Changes in v3:
- remove g12a tocodec switch event
- Modify the incorrect title for dt-bindings
- Link to v2: https://lore.kernel.org/r/20250214-audio_drvier-v2-0-37881fa37c9e@amlogic.com

Changes in v2:
- remove tdm pad control and change tocodec base on g12a
- change hifipll rate to support 24bit
- add s4 audio clock
- Link to v1: https://lore.kernel.org/r/20250113-audio_drvier-v1-0-8c14770f38a0@amlogic.com

To: Neil Armstrong <neil.armstrong@linaro.org>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Michael Turquette <mturquette@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Kevin Hilman <khilman@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org

---
Jiebing Chen (2):
      clk: meson: axg_audio: add S4 support
      dt-bindings: clock: meson: Add audio power domain for S4 soc

 .../bindings/clock/amlogic,axg-audio-clkc.yaml     |  17 +++
 drivers/clk/meson/axg-audio.c                      | 165 +++++++++++++++++++++
 2 files changed, 182 insertions(+)
---
base-commit: a0c666c25aeefd16f4b088c6549a6fb6b65a8a1d
change-id: 20250110-audio_drvier-07a5381c494b

Best regards,
--  
Jiebing Chen <jiebing.chen@amlogic.com>


