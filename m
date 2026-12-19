Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712355;
	b=0dQTr6C8oK/GnfHwRyoRCUaTFJiJ7IheN5dYqlTwuNWRza/q6uWdm++341wMY93LcAu3
	 Pcwee7xBiz9XNZCd5WxR1z0vBT5dn6Cx+68gFVZPRnmCcBppTHjQfzqSHciDTuN7Exc7Q
	 PmnAUfeSVPGWELYEIvPuBzEvCQeHaR5oiiuBul/5Q1EF8vFd34+XX8HdH31N6j7COKB9J
	 AGSvbvkpLNwfNxnqG9WinLphKn0eX3tMd3nC7FhugmkrGmthKuELYC+KKlV7nYTja3+ji
	 rzkh5dStfp3RDoxYaOZ66lY9E5pWqGmvZ72sOi5K0+N+qF/W5EMiMI5W8wJvtARehnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
	b=hHtvLXA4EvC7kdYMaB2S6ooI29T/2d/RqYQKDhKWRZj3e6mU6FwjBA8IB+n+jc2di5q3
	 OG4AbCle+Z4LPBfsJtt9gMazXQ3UuarH/yBXl/Lun4cYdrZLnidYwbHLOF5n2yv7DHOxZ
	 zI2TXLQKJdy/vlZEOYnM9HWREQwLNF0HERdUuj6k1cwK3T/Gg0iNzMxQo57IC1aekTU4C
	 nqK4kIb7/P4RzM0LxW0TUxaNuLqaN6ZQSGGOdGsQAC2mRxezsPvhGG+qrtt7mZK9/dCn5
	 tv4BT9ZkJAQ5pfpWKrZQVx3moZ8tG9DJQebdVT/+1oetBpZ1d8GVJrq9sRN/aKfBiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A9A606A333
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 20:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A9A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so30018705e9.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 12:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712353; x=1798317153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=MTNqBWh1MLQGnN6iZFoWYKmcFuhoKgCPYVMidxid6TQuzleqJKEwQtLdXL2ClVL6bD
         rAGbwnPBmMFDE15vVKMfrk0toyXsoModLnYR5RwsOlCkeAZgI0UtPgcF3gbkcr77AxB/
         bvbr73UrZiNgwawZMKj1cCwyj1Szd8wanCyPQ+el5u0ZEPTFdCe1LfGfLt7S0l8d6YB0
         fvZelPsDcnJ/PJg+omgpunQyvyKltUdf6OPhUhCOJp9mxVcy1Lu67kTI9AhiUbHYL2eQ
         9u9UWeZEKJ+1VKC2gqy5XNrgwe8DBsupSbixES/qzWrYCN7HjRFcsWdATvzc/9ZW9Coo
         ewbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712353; x=1798317153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=rM6fktz/Wz/j1z5GTnU58aCoFljglHBTg218Z8SbcmecjXjy8eQ/seQZ+rc8PsxsY2
         7OSrrggDPfxDUSxz64ZwVk9bAmGooOuNx+77RHDiPs+tVGvNsGgxMEWcMPJz+FlQULgg
         /4A8wv/p3/A1Kf+BqsbwjRdQ4xG489qwvyLbdujKJI7uQr7pEQqlRYOknARuZDDT3xNH
         TAfKjX0kszKjO7KLeFVE7y7qccExTwebObTg4TL7eTUv1eqcw6IIfB2s3QpZATU8tjPZ
         8qjuN0E1D7Ka8cZ4bLMGybvBcsKDDulzO9Wo/qyGQKc98alZqgkhSyes05wayfPYbAmH
         FP4Q==
X-Forwarded-Encrypted: i=1; AL+hErFhW+RuNunpn/fVL9WvtUZunFwsrO5LoPnUZNrde46AHlZKZ7veS+T0/cll62vnoVubLC7yPHaIPE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWR6yaHvxIssUDgxPZmUy99jC8Z7vNmU1iFQA/FQWhirzW+ARv
	Av5jNhnjKmz9k7hrmvJzynBF8jgxvraErvWFuvDB0gDuh+cQD7GzrEad
X-Gm-Gg: AZFdTZczdKOwi+FiO8KV48xtKPhyBEiu9mIJ9FK4yoAtN92XJL6NZL/ywRaig9iW+FU
	kNqnfDCAi4UfdP+OFByjz7PcyZ4zVFRvncEDFXCFjI9xhBm3VdTwJj82LB6OJUJuZSo12RINNtb
	HXvhKkt4/pYezkneTGGCU69uWACfdlptp1SBibcO7ALObK61aVEHGypaKvzUJnK/OF4y9aZKtfK
	AcJIWkRB/Lj7WpuuJcsX2vrRZpfrsRMsvMahiNge3nvgrDzGzjzygYe27QJq8RgbcoTvzgyIQsG
	JDz7gpSTFvikpi+uNJw27E+jUh4mnBN2mp0Pt4c6A56wt7w6TPs3vTx9ssp19y0ns2X+Q/IKGao
	S6bLYWfJ6f8N+XEPq+GgHOjxIlgj7IoIVIs3bJfbMBFRHScJ2R1+ixBKtaGPlvtAv+Z76AXU4X0
	5v00IhuAmK6P+CD5xF4wl7rL6RMLxmrjFpCMFe+CJU3ryuCht+tNC86ZylV6JKqXBh2WlcwaQKV
	reAG/R4J9CQt/7g9Y5Akwg22gItZFsi2HKA4eP2L8iE4Q0/ALCjK7FimRz1cdEfF++67KpFuD+D
	tfkhcxhz2gVysLWrWqrwiwazzt0kq+BGuznFtX+pTSX9yOg1HdW77jaPXFas7pD6qLuze7be6RD
	w+zp5MC02atycmXRfSILfXyDs5W0C4bNeNmBFaLGG2IE=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr46497355e9.22.1797712353074;
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:32 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Subject: [PATCH 0/6] Add Allwinner A100/A133 audio codec support
Date: Sat, 19 Dec 2026 21:32:03 +0100
Message-ID: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds support for the audio codec embedded in the Allwinner A100
and A133 SoCs and enables it on the Baijie HelperBoard A133.

The codec contains its own playback and capture FIFOs, so the driver
registers a single component with two DAIs, the FIFO interface and the
analog codec, which a simple-audio-card links together. It supports
playback at 8 kHz to 192 kHz and capture at 8 kHz to 48 kHz, the headphone
output, the line output, both microphone inputs, runtime PM and the DAC/ADC
high-pass filters. Jack detection and the DRC block are not supported yet.

The line output can be wired single-ended or as a differential pair. In
single-ended mode the line out volume and mute controls only act on
LINEOUTLP, while LINEOUTLN keeps carrying the unattenuated, inverted
signal, which matters for boards using both pins. The HelperBoard A133 sums
both pins at its speaker amplifier input, so its speaker volume has to be
set with the DAC volume.

Patches 1 and 3 are for the ASoC tree. Patch 2 is for the sunxi clk tree
and is independent of the other patches. Patches 4-6 are for the sunxi tree
and depend on the binding in patch 1.

Tested on the Baijie HelperBoard A133: playback through the headphones and
the speaker, and capture from both onboard and headset microphones.

Alexander Sverdlin (6):
  ASoC: dt-bindings: Add Allwinner A100 audio codec
  clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
  ASoC: sunxi: Add Allwinner A100 audio codec driver
  arm64: dts: allwinner: a100: Add audio codec node
  arm64: dts: allwinner: a133: helperboard: Enable audio
  arm64: defconfig: Enable Allwinner A100 audio codec as module

 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 +++
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi |  29 +
 .../sun50i-a133-helperboard-core.dtsi         |   5 +
 .../dts/allwinner/sun50i-a133-helperboard.dts |  31 +
 arch/arm64/configs/defconfig                  |   1 +
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c        |   4 +-
 sound/soc/sunxi/Kconfig                       |  12 +
 sound/soc/sunxi/Makefile                      |   1 +
 sound/soc/sunxi/sun50i-a100-codec.c           | 816 ++++++++++++++++++
 9 files changed, 1022 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
 create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c


base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
-- 
2.56.1

