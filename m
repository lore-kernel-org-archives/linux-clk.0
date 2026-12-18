Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587279;
	b=KIeKN5X09V9xPgRl6jM2/khUGiyM8cnO+9K5FaA8uJSlZEuAZfI5kR22iadFIG+qLTg0
	 vJUzLsuP4HRQFSFku57MPguraulj6gsAGyfXgOozP4h/+hPzsdD7zhjCFoIVZsnXzJvzN
	 rO5zKM6Pyj9CI0oHZRPNNx/1WUVGawjuROMS++jpuDS6xhb3u8Hf7fy8gK72Iq18h29z2
	 Y78NI8pXHpByryuv3gG+HKLqDqMpia1KSTZsf71Oe6y/0Tw4fCEfaI7stTr1LMyjgxXUq
	 q7HQivrkQ65hhZbXS6Seo8utZUK6/BHuJqXdFe7uSSHesFqMIUDC3sZmAOpuM1ALsCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587279;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=2vSlJkCCPPKtC760krbDS+lQTdBJobBw7PKQuymOqXc=;
	b=WFcHuJWqEcYaP8WgfXiUUjxK/vXChVzK58viKCgFycIOHqyoKUQrXSydYE42Bo9//KOD
	 jcM9cnCrbCmDm7p11Ji4DL18sB4cATZ/vvjlXe6vinflW0bKI7DyztOhUjNCBudEdEx8y
	 VgUALCKf3BVEUT3ohCH6+eectZDlZ5qz8HnUq8O8NXbj2f6f8lKA+RFisqaRF8+ZxGEEX
	 FyXruroId2TCQs8mAJAfAkWcAj7Ps81yZr0Cp4JNcllW94Yii8VfVz2L38P4QQCBROC5t
	 krI5WUj+6xgrSTdwMxyyt7YQcPKdn67hR5evmFG52LHgicBSdOkQbiprmx37YRilVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrj+npRg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DE7606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrj+npRg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BA7FE1A1B1B;
	Fri, 18 Dec 2026 09:47:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8E4296054E;
	Fri, 18 Dec 2026 09:47:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 24DF2103C11C5;
	Fri, 18 Dec 2026 10:47:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797587275; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=2vSlJkCCPPKtC760krbDS+lQTdBJobBw7PKQuymOqXc=;
	b=Jrj+npRgo9cb6GdyHFM6oiO7hbzXbcNFXADXZF6yNvqHZH0OOJTK4rWhY7jblnz7ub+PXi
	+3ngmQPnBPYsz77ePxueFN+wPQt1jahUuH1mV+gMv01yHPNooB7e8vK2iO0yq6pYv1xLXT
	DHLDMsn78yeWHpSrg9HS7udCljAN3eZKQnyXoXZfnQR3adLW0KXKMe18JRIANaMgvrYPiE
	1l3cAztW0YGwGh/QMFi35o3/X8ntNU2FkOaD+197eoyhlwu5vjl7bwnSddPHkmSLcTVXum
	z574ok0F3Ky7xJd85E32UPqLcR+t/eU5CbPICOEBISmkEqklQ3ZozpyVJwWRCw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Subject: [PATCH v4 0/4] clk: metanoia: add MT2824 clock support
Date: Fri, 18 Dec 2026 10:47:07 +0100
Message-Id: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIABsBJWsC/2XP0Q6CIBiG4VtxHEeDHwTsqPtoHSRCUipNjNWc9
 x7qia7Db/uflzGiYHpnAjplI+pNdMH5Lg1+yJCub93dYFeljYCAoBQEbgdQwLFunpholTPJBVh
 qUAKv3lj3WWKX67rDu3wYPcyF+aJ2YfD9d3kt0vluDQMl23CkmGBWFipXBZdUFefS+6Fx3VH7F
 s3pCFvMdxgSNjZXVU5BEmv/Mdvi3ZciS1hIwSWrrLBE7/E0TT/cX+rtMgEAAA==
X-Change-ID: 20261126-mt2824-clk-0c8537462f1e
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>, 
 Lee Jones <lee@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the clock controller support for the Metanoia MT2824 SoC as two
providers:

 - PLL: decodes the platform clock rates from the live PLL
   registers. It provides pclk, pclk/2, pclk/4 and the PLL out3 clock. The
   boot firmware programs the PLL and the driver only decodes the rates.

 - CFG gates: the clock gates are provided directly by the shared CFG
   system controller ("metanoia,mt2824-cfg", a syscon). They consume
   pclk/2 and pclk/4 and are controlled by the DEVPWDN0 register.

The rates and gate behaviour were verified on the MT5824 EVB, with pclk
at 900 MHz and PLL out3 at 180 MHz, from an external reference clock at
20 MHz.

In the initial series introducing support for the MT2824 [1], the clocks
were defined as "fixed-clock" and this series sets out to address that,
by providing a proper clock tree based on the hardware.

The bindings use the "metanoia" vendor prefix and the Kconfig uses
ARCH_METANOIA, both added by the upcoming SoC DTS series. The drivers
can be built with COMPILE_TEST until then. A branch holding the vendor
prefix and Kconfig entry is available at [2].

A branch with the series is available at [3].

This series is based on v7.4-rc1.

[1]: https://lore.kernel.org/all/20261106-mt2824-v1-0-86087eaf5af4@bootlin.com/
[2]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-prereq
[3]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-clk

Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
Changes in v4:
- move the CFG binding to mfd instead of clock (Conor)
- Link to v3: https://patch.msgid.link/20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com

Changes in v3:
- merge the CFG clock gates into the parent metanoia,mt2824-cfg syscon node
  and replace the separate CFG gate binding with the combined parent binding
  (Conor, Sashiko)
- move the clk/metanoia Makefile entry after meson/ (Sashiko)
- keep the FBDIV remainder before adding the DSM fractional part in
  mt2824_pll_recalc_rate() (Sashiko)
- minor wording cleanup in the PLL binding
- Link to v2: https://patch.msgid.link/20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com

Changes in v2:
- use devm_clk_hw_register_gate_parent_data() and drop the regmap from the
  gate driver, which also removes the missing REGMAP_MMIO dependency
  (Sashiko)
- drop the unneeded <linux/mod_devicetable.h> includes (Uwe)
- move the clock count macros out of the DT binding headers (Conor,
  Sashiko)
- drop the fixed-clock node from the PLL binding example (Conor, Sashiko)
- reword the PLL binding description to not claim the rates are read-only
  (Conor)
- allow building the gate driver under COMPILE_TEST without the PLL driver
- Link to v1: https://patch.msgid.link/20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com

---
Benoît Monin (4):
      dt-bindings: clock: add Metanoia MT2824 PLL
      dt-bindings: mfd: add Metanoia MT2824 CFG system controller
      clk: metanoia: add MT2824 PLL driver
      clk: metanoia: add MT2824 CFG gate driver

 .../bindings/clock/metanoia,mt2824-pll.yaml        |  51 +++++
 .../bindings/mfd/metanoia,mt2824-cfg.yaml          |  62 ++++++
 drivers/clk/Kconfig                                |   1 +
 drivers/clk/Makefile                               |   1 +
 drivers/clk/metanoia/Kconfig                       |  22 +++
 drivers/clk/metanoia/Makefile                      |   3 +
 drivers/clk/metanoia/clk-mt2824-gate.c             | 137 ++++++++++++++
 drivers/clk/metanoia/clk-mt2824-pll.c              | 210 +++++++++++++++++++++
 .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    |  35 ++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    |  14 ++
 10 files changed, 536 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261126-mt2824-clk-0c8537462f1e

Best regards,
--  
Benoît Monin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

