Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274805;
	b=Uf1YiFvxXZPz1hwKJk0RE5hcqOPbPnWfgFx579oQuIdCUGQXsjhYtyaPuEL+2XirogZB
	 HqzfeWDvs9bMJgao6fFcStVl9WgaQH0pQ211zAlUY0I4GSzPjNyIWtqkGfYrI0p6iIYYI
	 O92E7LbkZ/BT1D3MieRA8bFLAbzqMEJU+lyxYqQHF23+qYKqhWvlJ6J3JRzmN3X1EzplY
	 ik3t3WcoO5Y83A9tB5tWgDasdFC/CqP2mjNmX/PyQc8CHC1DmE5p3eU75+XBf4BL96aJd
	 3nmBypmPe3p+NaMEVqONHV2Wc+N1GSKcs9lNZ2tb5dRnDVUBytBOgtY5M3gkecM4iWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
	b=5BE0kKXA4E7P9amvkpjqBv5xdj5Clt9dRsRB4QItFLwCF6lut43ANWE/mXOcDPMqqBRf
	 IgabCUGgb+KjNuzxLzcpqfVozbid0NRvtfeOlEUY/YpsmTk9Ev/MljA7jYpJvko9jLPhu
	 zHJp+IlU6uBqnLHVwczQX7PudQb3Y5Fuw2jzCXxLwrr+dLq7HmR/DpYsR9geUUX8Otoat
	 1m/9fuhHXRJfRpQAda4tZplKyOPmdhk0De2NLRGRgDWR4hKSnTCZ3560FpOku5+ipOnhC
	 ieY9Dkv2HmlmSJIerYH2K4bPBuwxGLb4Kg+Su1hXGUuWoBt+CI2UX3ee/Yj/G9Zs6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZCH+OHy;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC900606A31A
	for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 08:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC900606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZCH+OHy
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1154400f8f.1
        for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 00:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274803; x=1798879603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=fZCH+OHyWIjlia1N0KhXRTqDPoNYgOFZqW7QyfTcD7EPsRyl3JMRpSC7B4ILnNri0G
         ohRsCQje8aSO1ioaoXq9R+PKz73RnP43+yKZ0lTil0pviB7eW5zyFBjUBR81RYqCDHwa
         Nnu10W+JE+S9p6hYgczNGeZP5JWsdsybMQHejyAXNOyAC8kXSo9bWcABp1mfFVbIZxo5
         JZCG2RoedHvIXyC2gKN7Tx0VcF6CDgIhh6o8HUwJM3bvoRtmzsJR9dTZ6GhMWq4TtHyV
         EouBTWS1Hcf4/tW2jOHUrRu9d3fwFD677EgF98nC04HtnCsUFYdWj36fsFJg/Tmhbo8N
         RVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274803; x=1798879603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=u8QoIRPhxzotiqpTCKNX6y4seFueL7yj549U0ps4l3kpfGI8EBjd7JnybvF9l0dVtX
         RVzCVjh2AOskE0c0EVKrzay9nzzimiNskZDnyDB5bpVXG1rPzzCaeMLbur9zjm8+Zgxo
         XffTHKQoDf0pYOi1PJZFYISA8j2J1hpLdtqcEAe6U4aRoECWjO49pBvM7tL3JkcWJrgZ
         /BPpx8cMK5UTZkqv9EiuM3y9ZekURP6oX2OZZm6FgTxUCWXqffnsJJl8ImSN8E6SBFmE
         mYecSHK8tUoruPXum5HeE/CMDXRhJymMq9xO7GXeY9Ncf093Zt54YX9k5+tF9mlWKeKQ
         0Xfg==
X-Forwarded-Encrypted: i=1; AL+hErFv4ZkBWNuK5Zlkp+nbqbQDdS4oUznR7Gv8GIyer1QjPKkkUSkvTAw4JlcSRQziEzMXK9npBYHB/10=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7nbq6t4WiTZ2CteCSBcZSD7VT6xUSHSK9vrkvEnMeo/Dm6dbq
	eH9IjymxgCDuoRwKdcoVOYrMNxRRPnNIscBSmuj640/VspOb0MdVmPDF
X-Gm-Gg: AZFdTZduqDA2gD3rwwYDsRxHgf3hSMWmSwHKvhmdJ55mV3Vh4De9Nntp+jJ+4ZHST2j
	pNFGx7C96iEPHNWxYVBVM5nuQ5AYSHOhKFGurTs3AKCK12ySjKvo3+nNaMGvqS/UNB2YMMiPOtT
	ojyyxO/n5mIC8Pz8E1zMAcrHnTWUbAIpk6eVQn6BSE+JzJOUkbt7MPCC+O/P/UTOadn/FjSgcui
	vKagCmoKepznBHdlHzasgyg33/23DuBqoy1PRFPrewKyrWjgM63RQGEXPKbVa0sdMaqzcTctzBn
	PJfqndktfz6l6+TnGOyF1UbAEETzkdfRMFknMsy2n4OYkFRKdL2oobF/naSEvZ5wIqsVMn1vAvr
	D5SwSH4n/wzAhWH6masADxh9OXgOIF+1MkGA/eWaOVKMY4ElCvVjI5DV53fglmeyede8agJuHX4
	XS9/IbuSuTgB/iu171GgDAdX2lHsgUSeDf3qY52KoBABMtkpB+NNksMzt77oJ8RGVd2ayoFJRG2
	vGTfaAEfa9fedWlk1gG9PCUlB263CLFPo3BE6u0TaaC0ZETliRn/2Kad39WxOm+pIMem7KcNmXo
	6peVmcZ3qdkvO9YQqj+kqAZQfqPhu3kGiqdE4BdqmJR9hNoPJgzByFdYiw6Xe0p0+7Fesf9t
X-Received: by 2002:a05:6000:3104:b0:4f1:44bf:fa8e with SMTP id ffacd0b85a97d-4f144bffce3mr15470451f8f.18.1798274803073;
        Sat, 26 Dec 2026 00:46:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 26 Dec 2026 09:46:37 +0100
Message-ID: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch prepares the clock driver. It has no notifiers for the
Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the CPUs run
from it. The patch moves cpux to PLL_PERI(1X) during the change and
locks the PLL again, as the T113 user manual asks. The OPP table must
not be applied without it.

Changes in v3:
- clk: the D1 and D1s already change PLL_CPUX today. Fix the commit
  message and add the Fixes tag [Sashiko]
- dts: the T113-S3 boards in mainline all use 0.88 V, fix the commit
  message
- No code changes.

The Sashiko review of v2 had two more remarks on the first patch. I
left both as they are, because all the sunxi-ng drivers with these
notifiers work the same way:
- the return value of the notifier registration is not checked.
- the clocks are available before the notifiers are registered.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors. Not tested on a D1.

Link to v2: https://lore.kernel.org/all/20261219171015.1332043-1-angelo.compagnucci@gmail.com/
Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

