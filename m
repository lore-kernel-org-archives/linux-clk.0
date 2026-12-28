Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432721;
	b=qWq/0TyGhU5yDO1l66cTtb5fncQb49fosV3bDynEx+qo3EUGi8lsLaJMYjDLQMjNd7nR
	 VMBn8DX+TnkAgGNirKVNe8/nulbYvd2oYNhetVeirbmgE9aIjIPEqcVaegTYyJfLXE4Kd
	 5la9HZK3tTTfQtjH0IEilPWPBuEe61LYXNi9AS6M/3w0OjV6SdUFnjAh66/O1IiimMfUf
	 cnWAsviiHqMAf0bBr4g5a132KqLERKpVEU5O3VXoHXUfExT5CqJ4yX6+GOvbM+5SYByiY
	 zOtObE+IjkXvEWs2gRlby0dLymY0jBhSlYLr4jL6CxlRTNWguTmM9xGv0CU8M4AErdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432721;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9KMwmU5lUJ95KicrdXBQtu0tbJqGagh0UR0N8Q5EXVg=;
	b=aRRoIbO3zLFiASxpBZXVE6c6rTKR/NHN3DEw8o8DBX90chZiB9c1zX2hGYalOd9+sDn0
	 PtJJvN7nNQs8WCCtvgsunfqu28AF0fEYxNAx8JwIJdfOw+EWyX1gXthi84ghRydrxSrVy
	 r+SnM/2Ifa0inz45SbrcR/txTqYGwUHiU/zEXszMW0rTYFvGJZovSBtEIR2jx6LTT9GZH
	 Bn1273XoUPIf1ijyVN3QFAsvCatUmzP+f9T0ehKXIe9rnhPXUt2XlWs7ClqDjtqpcpuuk
	 Gq+4g0LC/AXIfHAWEsrmC386Ct9eMAx64U7z5CSoPq0hZX6mr+4gcHLQ5cffNR0R3Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRTk2DTV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563EC606A689;
	Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRTk2DTV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432721;
	b=FD40J++elhGDJLK7hA9fAjQbA/+Hgh8/LvlWnMYk10tAFGPC4Snj2ctTtZyeRL4FL2aV
	 F0ioWB/sSr/Ehst3LhKTO2bjjKwgHwI6tR4YoBXc1fMHU7wd/fCLKCTqheSXx6ZFjTTb8
	 dHdcT2Zjr7srhRDEhI+c1Nyk2nSi+1K7QuqT6Kxpu5G9XOmQybsDZy0ZEuiRmCIc7PTMC
	 TWq6Mz6gfNGzKrhs0nCDk6NYeG4hITiEriqLyoOQLZFUQ0iyfBgn7pDiq53nxyG9WQRUP
	 wSTDoHSBUr3ZWASDaFpIXA3xl6KTBXCyuSUIrY3DwWk7PkdbzEZfSD1h1EG9Qn9Dg3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432721;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9KMwmU5lUJ95KicrdXBQtu0tbJqGagh0UR0N8Q5EXVg=;
	b=LkiNLelRZT/8LcFJXSjMILI6ZgZO9XxdH8TD92tVniIZ1N8j2bz97//CCjO9Vqwaw3r2
	 zAWVN8C0vdIleuvdILu11nDFvWPRrvGMqS7Yz67FWR+AIIztq7ZiMnpzWydYNB3qzH9uk
	 fYvsQjQgq4F1l0S0yr15PtahwQSD7KyhgTofhuJzJ1Qu3VlNWIJldsGL+x7Bfw+UhQ/di
	 Y3wRhV1Qf23wbWHLPsWerX7ndy4k4sccJeydEHWyLWtJXDALINC+h/9TrM1QXbJu5S98q
	 rfAaZF2LwXF5tqFrJsE7MfGNEL7upE7WfVyfFqcy4OIE8JNeO3IFvOlcFGjBDkyfZhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1BE51F000D9;
	Mon, 28 Dec 2026 04:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432721;
	bh=9KMwmU5lUJ95KicrdXBQtu0tbJqGagh0UR0N8Q5EXVg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SRTk2DTV5u6+tA2scRioODe3x5SpdY0PmL9DVAZJP/iogKhSf6sJskG1EMMUjejFw
	 615iYGuYwsKpSvnP5aCqRgIL74wVQmvmn3EZahKNznsfPNyvOtIsIkWYY+v1qk3QOc
	 tm6nGMcZP3VWdHoM+lh8ZKvlqtuzrVP+VqIiFXCPaCBmNeuXmSq3Gq3EYHYNZoK4H7
	 eFmhaOvMB7KvwO3W3/l+ZUZCCbg3EpmMyC7LMyJDxucfaqGvb3P1WwEWrLw556LWoq
	 cx8xT++dMx2NiOrbvw7i0MskueXEoj0TRrzmv0e7YALd2QUG5Pr7QjFc7bpA3zuoDo
	 8BUJQaXEOsHIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 470E75828D;
	Mon, 28 Dec 2026 04:38:39 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Subject: [PATCH 0/6] ARM: pxa27x: Device Tree boot and DVFS fixes
Date: Sun, 27 Dec 2026 23:38:38 -0500
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAM7nMWsC/yXMQQqDQAyF4atI1g2YWBS9SunC0YzGhcpMlQHx7
 qa6/Hj874AoQSVCkx0QZNeoy2ygVwbd2M6DoPZm4JxLYq7QvfFJkHBNLVcJvSZj7XrvfF54IgH
 L1yD3YPXn+zhubpLu9/+D87wAIMS8L3wAAAA=
X-Change-ID: 20261227-b4-series-1-pxa27x-fixes-9bdfbf03f11e
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=3405;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=/tePAW/XQE86vyc5Y/QzPgkQ7eXt1FumDuUbzBTsm4g=;
 b=TgCN7yXyRLhXzIYc0XvPNpmYyRHsFdNA6M6fd7T+RDGIq4r5ERg4dGPcaf4LcUSl3JcalTvpy
 LxicEsHO3OTA7iNdUX7fMhMGdRsrjzgSoDPiDQo4OXpKtfwsrueTqfa
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com

Now that the legacy PXA27x board files have been removed in v7.5, PXA27x
devices such as the Sharp Zaurus SL-C3200 boot solely from Device Tree.
While bringing up a Device Tree port for the SL-C3200, I ran into six
standalone bugs in the core PXA27x clock, GPIO, pinctrl, PCMCIA, and
power-I2C code that prevent a clean DT boot or break peripherals and CPU
frequency scaling.

All six patches are self-contained and apply directly on top of
mainline:

- Patch 1 fixes a clock registration failure: the read-only mux macro
  (MUX_RO_RATE_RO_OPS) provides .set_parent without .determine_rate,
  which the common clock core rejects with -EINVAL, preventing the
  system bus, memory, and LCD clocks from registering.
- Patch 2 fixes the clock parent used to compute PCMCIA/CF card timings:
  pxa27x_membus was parented to lcd_base instead of memory, making card
  wait states up to half as long as required whenever CCCR[A] is set.
- Patch 3 fixes gpio-pxa failing to probe with -EBUSY on DT boots: its
  MMIO range overlaps the direction registers already claimed by
  pinctrl-pxa27x, so it should map its registers without an exclusive
  region request.
- Patch 4 fixes pinctrl-pxa27x leaving LCD data lines (LDD<0..15>) and
  I2S_BITCLK stuck as inputs: the input and output pin functions shared
  the same name and lookup always stopped at the input entry first.
  Giving the output variants distinct *_OUT names makes them selectable
  from DT.
- Patch 5 fixes PCMCIA/CF timing updates during CPU frequency scaling:
  the notifier previously recalculated wait states on CPUFREQ_PRECHANGE
  before speeding up, when clk_get_rate() still returned the old slower
  clock. Moving the update to CPUFREQ_POSTCHANGE ensures timings match
  the new clock rate.
- Patch 6 enables the PXA27x Power I2C controller (PCFR_PI2CEN) during
  pxa27x_init() when /pxabus/i2c@40f00180 is enabled in DT, replacing
  what legacy board files did so the core voltage PMIC is reachable even
  if the bootloader left the bit clear.

Testing:
All patches were cross-compiled for ARMv5 with W=1 (zero new warnings)
and boot-tested in QEMU's terrier (Sharp Zaurus SL-C3200) machine with a
Device Tree kernel, covering LCD output, SD/CF access, power I2C, and
cpufreq-dt transitions. Physical SL-C3200 hardware testing is still
pending.

---
Xingjian Du (6):
      clk: pxa: add determine_rate to muxes that have set_parent
      clk: pxa27x: use the memory clock for the card timing
      gpio: pxa: do not claim the registers shared with the pin controller
      pinctrl: pxa27x: make the LCD and I2S clock output functions selectable
      pcmcia: pxa2xx: update socket timing after every CPU frequency change
      ARM: pxa27x: enable PCFR_PI2CEN when power I2C is enabled in DT

 arch/arm/mach-pxa/pxa27x.c           | 13 +++++++++++++
 drivers/clk/pxa/clk-pxa.h            |  1 +
 drivers/clk/pxa/clk-pxa27x.c         |  2 +-
 drivers/gpio/gpio-pxa.c              | 14 +++++++++++---
 drivers/pcmcia/pxa2xx_base.c         | 29 +++++++++--------------------
 drivers/pinctrl/pxa/pinctrl-pxa27x.c | 34 +++++++++++++++++-----------------
 6 files changed, 52 insertions(+), 41 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-b4-series-1-pxa27x-fixes-9bdfbf03f11e

Best regards,
--  
Xingjian Du <xingjian.du97@gmail.com>


