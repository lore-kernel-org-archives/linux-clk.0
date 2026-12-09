Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840284;
	b=p9J+zpdAEIBUycQhohB6UhE693oaDhod9bXXdEboZIrG1UmEDbvxgL1wppC/uiAfVrBW
	 +9noxPd4yQRLezPVtAgV2UTi6tCcLaPFQ5Q4dRXDkzKZf3K0fQRTjaNjjcIMtcer9yjnP
	 IQ1qZqZW5w4OURncjKk0vNpB+a26AP02q7XQOK7TTTMRLh7sn+7O4OKs6bowlM5xVva8A
	 4IveIEpjbseO+TYMoljtpt3urWVdALcfMG59DjtrvWuwXqcrdEIEVnWR7UCjiIUuxB1b+
	 YXe9BgHWDfh7n03vcpFWNn5LVug4243ZqHk7JParxvb4iE1XLmk4US537XM6X+h7LuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840284;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=NYM7ORQTwiKd+U8Gbb7tD4JqDFu7blp6gHEJJZBeNj4=;
	b=nOYMQ8muhPK0LzY2K3IPFSThWS8VltlqRWJdckvZTnt2HNuVsirzfEBnAhusQZ5I6Shl
	 clizbvNT89FR2YfXDkZeya766TYGYfKWpmKQL5UOtSVwn8UHyMhaT6A93/P/8w9xBZrYl
	 92LALDSiFFS6s++P/d2qmu4X8Tw/HAEJW4S8G9evDudpkGbwqkWiwdShZDrcDark8Vh1E
	 irgIzVyWmy+zm9StonKnE/JTNV/k8Qov70ApDdfthRwH13g485gZeBsc7daeHDFmWo6Wc
	 1AwIvAF5WOWBNBXAyYRuL4CDO/6TvQRThUUZr+vh1VVOVnlvwkKQuMyGKgmkqsm7RBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=2X1JIHvX;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF40B606A31A
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 18:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF40B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=2X1JIHvX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=NYM7ORQTwiKd+U8Gbb7tD4JqDFu7blp6gHEJJZBeNj4=; b=2X1JIHvX2DjD2EZKafdttHQOlp
	L8FHV7iTPWZgW5lnM6ioDO8jF9jNrvsKScCixQSSvEfe9H94ZrO9Polqn4I6NdgcXRvM3Z7Nu/9Hx
	7G2kuGIT9ZQirdSGIHCGLQvDAF5IOx2yODdyTS8JuecS54CzpHzLa7RxjkfcfF/S9u1Tlo18XdCMT
	L1W6ltpuZlBkCwxiUNtufHrSX8qrUaxUpMipytTuL17qbfBzecf6/dQlw+q3o8qZnt5HhcsEDU85i
	/tz2+SMelFYeGVxToU77Xc9zPcZZ8/8YM8Kjui4LmEH5mVtQB3WQ3oKIaTmJ1QKUmOXJqF8EmzmMh
	7mT8TKwQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: [GIT PULL] Rockchip clock changes for 7.5
Date: Wed, 09 Dec 2026 19:17:55 +0100
Message-ID: <FfVl1wLOQkGTZ9SHW9E6Zw@sntech.de>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi old and new clock maintainers,

please find below a pull-request with Rockchip clock changes for 7.5
so for the next merge window.

Please pull.

Thanks
Heiko


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git =
tags/v7.5-rockchip-clk1

for you to fetch changes up to d8f34c2d5a2df7f5237f76060dd93df1d0395be2:

  clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing (20=
26-12-08 23:59:24 +0100)

=2D---------------------------------------------------------------
New clock controller for RK3572 and a fractional divider type spread
over multiple registers.

Clocks for the DDR monitor on RK3576, RK3588.

A bunch of fixes for wrong bits/clock relations/driver setup for
rk3066 PLLs, rk3188, rv1103b, rk3562, rk3576, rk3588 and removal of some
left over dead code.

=2D---------------------------------------------------------------
Dustin Lundquist (1):
      clk: rockchip: pass the mux mask, not its width, for table muxes

Elaine Zhang (4):
      dt-bindings: clock: rockchip: Add RK3572 CRU
      clk: rockchip: Add 24-bit fractional divider support
      clk: rockchip: Add composite clock macro with mux table
      clk: rockchip: Add RK3572 clock and reset support

Heiko Stuebner (1):
      Merge branch 'v7.5-shared/clkids' into v7.5-clk/next

Nicolas Frattaroli (6):
      clk: rockchip: Remove dead code from softrst driver
      clk: rockchip: softrst: Remove unused num_regs member
      dt-bindings: clock: rk3588: add PCLK_DDR_MON_CH clocks
      dt-bindings: clock: rk3576: add more DFI clocks
      clk: rockchip: rk3588: add PCLK_DDR_MON_CH gate branches
      clk: rockchip: rk3576: add missing DFI clock branch

Praneeth Balasubramanian (1):
      clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing

Sebastian Reichel (1):
      clk: rockchip: rk3576: create proper platform device

Shawn Lin (2):
      clk: rockchip: rk3562: fix wrong gate register for clk_gpll_mux_to_ddr
      clk: rockchip: rv1103b: fix wrong PMU CLKSEL register on

Tim Surber (1):
      clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent r=
ate

Yal=C3=A7=C4=B1n Can (1):
      clk: rockchip: rk3188: uart0/1 pclk on rk3066 comes from hclk_ahb2apb

Yibo Tan (1):
      clk: rockchip: Unregister notifier on multi-PLL registration failure

 .../bindings/clock/rockchip,rk3572-cru.yaml        |   57 +
 drivers/clk/rockchip/Kconfig                       |    7 +
 drivers/clk/rockchip/Makefile                      |    2 +
 drivers/clk/rockchip/clk-cpu.c                     |    4 +-
 drivers/clk/rockchip/clk-fractional-divider-v2.c   |  354 ++++
 drivers/clk/rockchip/clk-pll.c                     |   13 +-
 drivers/clk/rockchip/clk-px30.c                    |    3 +-
 drivers/clk/rockchip/clk-rk3036.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3128.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3188.c                  |    8 +-
 drivers/clk/rockchip/clk-rk3228.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3288.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3308.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3328.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3368.c                  |    3 +-
 drivers/clk/rockchip/clk-rk3399.c                  |    6 +-
 drivers/clk/rockchip/clk-rk3562.c                  |    2 +-
 drivers/clk/rockchip/clk-rk3568.c                  |    6 +-
 drivers/clk/rockchip/clk-rk3572.c                  | 2022 ++++++++++++++++=
++++
 drivers/clk/rockchip/clk-rk3576.c                  |   43 +-
 drivers/clk/rockchip/clk-rk3588.c                  |   14 +-
 drivers/clk/rockchip/clk-rv1103b.c                 |    4 +-
 drivers/clk/rockchip/clk-rv1108.c                  |    3 +-
 drivers/clk/rockchip/clk-rv1126.c                  |    6 +-
 drivers/clk/rockchip/clk.c                         |   12 +-
 drivers/clk/rockchip/clk.h                         |   93 +-
 drivers/clk/rockchip/rst-rk3506.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3528.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3562.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3572.c                  |  738 +++++++
 drivers/clk/rockchip/rst-rk3576.c                  |    3 +-
 drivers/clk/rockchip/rst-rk3588.c                  |    3 +-
 drivers/clk/rockchip/rst-rv1126b.c                 |    4 +-
 drivers/clk/rockchip/softrst.c                     |   54 +-
 include/dt-bindings/clock/rockchip,rk3572-cru.h    |  561 ++++++
 include/dt-bindings/clock/rockchip,rk3576-cru.h    |    6 +
 include/dt-bindings/clock/rockchip,rk3588-cru.h    |    4 +
 include/dt-bindings/reset/rockchip,rk3572-cru.h    |  713 +++++++
 38 files changed, 4647 insertions(+), 128 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/clock/rockchip,rk3572=
=2Dcru.yaml
 create mode 100644 drivers/clk/rockchip/clk-fractional-divider-v2.c
 create mode 100644 drivers/clk/rockchip/clk-rk3572.c
 create mode 100644 drivers/clk/rockchip/rst-rk3572.c
 create mode 100644 include/dt-bindings/clock/rockchip,rk3572-cru.h
 create mode 100644 include/dt-bindings/reset/rockchip,rk3572-cru.h



