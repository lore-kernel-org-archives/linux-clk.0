Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417189;
	b=OMsUeRV8ciHV6+q694im/bpJhTsjBdbEsv4MsgMEtmgq5ZXOvxexFDxymgc1Nm8LgC+f
	 0r3nzEAi8lmuJ5fsnmIaGwDahftPZsfjt0mcLb8NtnSLgDAbmjTTtAn7oCc/1MpI1he8t
	 kM6P9sfmVycihBYO6QumUxyRopnuS0NuFyO0XAvwDHUOBtco5BZNCGDLYQt6IiBes9xBt
	 d97Tn37K9fLkuUdbUcHjh3KMuJ+AQrGhAy/jnD9iyen3XsHlE9SNupjKbJKLGuzG2Jk9U
	 DjRSQWHMtu5Alw4bBaIEB6CDwoiVxXRELaup7qc6qVPb03cxMJXAlLi6szIVMltb/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417189;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=0CtDqPf4WWGiuHoq3DfCdI6tCzB7V+4hWn1x+6VOLGs=;
	b=foGuLp4/c5CzIBtk+9Gr+h4QIjq4DGIjxtgBB0zZfdP/NUyCtZw7n4OR/CSOBiAxo8l9
	 zXImR+JuFsBkYPuRiu1djQBTj5BI2nlnGKBJdjTnznwYAuX51WJ24zpzRvRDW8EMxWmP+
	 tr4c2GBSpLvRCnxWHbGScQYZUmrc7j7Ch7i0peQUIV5KyUTGKWiAOGoq8B0L7LZtWRZw2
	 /2V5hs26eLrS21isywIHSOH3GSU4MXV6SpUm5SQ0V90kjLrYaikqOmxJe6VQB9K5QWWxF
	 SbQLh9i61DD9BAmTN4t34J+4Cue3qzgz+0lFTP+iWC8WXqYJKHOCijtIqxgPij1RRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dQHiyK6U;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6F9606A327
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dQHiyK6U
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0240CC0728F;
	Wed, 16 Dec 2026 10:33:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CCCCE60887;
	Wed, 16 Dec 2026 10:33:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9F763103C1E93;
	Wed, 16 Dec 2026 11:32:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417185; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=0CtDqPf4WWGiuHoq3DfCdI6tCzB7V+4hWn1x+6VOLGs=;
	b=dQHiyK6UfMZyiDXSKAHOwTrCpjpy2+J0s+s0cklzGOW/fjjs7viNfrbQ2gE3trSq9/A9A+
	AebNOmCAtMe3GH7HZapN+Z8A8xT5coUzjw5v14CeS7NMzJKaZRv1vbPuwwM4tk7OzTDao7
	XCCr+3ZFVNs22KCqLd2Pk0sxH91dM+reI0c0U1gukj4uBno25Beu5e0wEwJPXMV1/qEaIF
	G6IR9RBtZEPNdHm6u8mXbYQpNPnEVUoIawRi0kt26ksPZ0ApsnHZ7IBjrq6BAs1rxjQlAK
	GaIuDktNikK4OZLZG5AQvOsDg53MMnB0PGxnwbzzYm8PCQ2Wo7XTBVaCha0+8w==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Subject: [PATCH v3 0/4] clk: metanoia: add MT2824 clock support
Date: Wed, 16 Dec 2026 11:32:40 +0100
Message-Id: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAMhoImsC/1WN0Q6CIBhGX8VxHQ1+QbGr3qN1kQhJpTQgVnO+e
 6A3enm275xvQl45ozw6FRNyKhpv7JigPBRI9rfxrrDpEiMgUFEKFR4CCGBYvp6YSMHLmlWgqUJ
 JeDulzXeJXa4r+0/7UDLkQl70xgfrfstbpHm3hoGSbThSTHDZNoKLhtVUNOfW2vAy41HaAeV0h
 K3MdjIkWWkuOk6hJlrv5Xme/80yvrX1AAAA
X-Change-ID: 20261126-mt2824-clk-0c8537462f1e
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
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
      dt-bindings: clock: add Metanoia MT2824 CFG system controller
      clk: metanoia: add MT2824 PLL driver
      clk: metanoia: add MT2824 CFG gate driver

 .../bindings/clock/metanoia,mt2824-cfg.yaml        |  62 ++++++
 .../bindings/clock/metanoia,mt2824-pll.yaml        |  51 +++++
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

