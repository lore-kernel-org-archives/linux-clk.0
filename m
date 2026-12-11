Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797021768;
	b=yjSIk6ZxYSBTCoAaPv8psfEc/y4eDDwAypW6AyVxkFU4OdOQfEjnB1kmiZldFnnnD3sT
	 2Z0BbtSnxCRItF4Tyis801vPa3gg9D5k8G1HiU/wsTceEi9VpgOCVJHpgxFJg5OhdT54Q
	 RECN5B1BIvv5XZolGqC5cJ1YYBakCA+dG6WcJS+NCZ0LE2b/tBBJva9LX5KESx+ll52M+
	 RzA85uOYVnBw5lVduuqHTplQDQoPC0wcwvlFOdMBfZev6o9cGmT+cNa5i9cHaOVMaZuP8
	 Vgs0CBgsf46GG5IsYe4IBIdxFa+6ZrsQUFqTDWQH5uP7izbJWYmYWjAEQBjFFyzqNOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021768;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hW72maaCjNb5detnbMT7NS0ouYkVya5r3e/EE9gB7VY=;
	b=UJRov2eSF2bB/SWcf+4PlipnHpQrd/Yp5aMVhzZ+P1lAOuDCyXScVTjArC9yuDCi01v3
	 uUnd0ejtnr662dxyNqbkhqI+VhwBk0DW/4Zr+Tv6DPjgsDRktKnA20iFkNJKP0PnX0LS9
	 GYP6KyTdGiATVclW8yHJ1/HPLjal4w8pMRhzV8xt+51OrR4G+j28D8mx3XoItultwhc+3
	 kWXrfItnYhoxtoimnBuzm/f8lVcq/ZxbtaXKZnfboi3ZPnP8hW879XstOBTkFZSfafzEE
	 hFFRl91o4ea/N5DY4u9rG+4Q07CjAzpS22pambqefZeTiLKNRlOixWZQookrRddb1nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAh2kt0I;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A1D606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAh2kt0I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021768;
	b=TGJ3veyzS5Z/oaeETaKeGlDyRnz+UYmHm14pYsj2J2JTmAMgGboaEOdOKei7N3JXPyL8
	 /V1Jpc+mOeTCa5sgJ869Lbp2FJKdy4IBFTltDuw3n6RAH5PWlANf0I7YA9zs4xLypDtah
	 qig9UJEyi6B+ypd3o/b2Aepxe5eVLiJLmTTZHw+7lZ3HvdoMEsAGs5i6utUmTF+aZhV07
	 EixAvW8Nhc4k6W0rl0I2DJeUJyTm6LsfOZuZSUGsIVGNM1KdkJGoGm/nv6JdOZx8b9A+E
	 D0RXYFXDfCOtwbgl/cSgp49WsrpYJFVq4OQqsW0bi7O3LG+gFa0es23c7cQ2uR/roeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021768;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hW72maaCjNb5detnbMT7NS0ouYkVya5r3e/EE9gB7VY=;
	b=GBFb98lQvTJu56YRJ4SugbBfkpUzIeZLnr4etmMCz/2XOJGJ6DlTQHpu6+pQNdlrcJ5E
	 /t47YRzccX03UXLrY/2/Dj9LzmnDjl0s8/CbOO6dbqCUEqEzW2Z87J4ld6e1jfKwrAOFC
	 JlfeD82wER6PcSfzWu2WQtv7dsBww2XDNhRWHNfsTo0g6ainYZCy56Ck2QkFg2tG5LWsa
	 YUgKafFflrszN0pt/5cohaIqUGJU/flltBIVtxexFD5GzlEK0TCGqSo9yEqNiuGkLctq3
	 xQfutOmQf4M7RVaMEtKJJyIN0nBd4kELfOo/ll78+vbPmAfH+rmmvHQ0ATu8olbP3qQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 750831F01562;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021768;
	bh=hW72maaCjNb5detnbMT7NS0ouYkVya5r3e/EE9gB7VY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OAh2kt0I94AwvUDUurbNjsQk4JOU3PnvPx57cj1hgAuXJ9HW0LmZ9133jdmEBvJmx
	 ZEQ5wMKGhO0QUatfyWJkQrJ3pYrnesBjHC+AbmMJRKuQouEVZjAPKdjNLKSnfVLmv/
	 IZh1YjGOMd8lXW2OL2Cr82B2xzvC0fOj3uE+wTxodh50iQf2ykZ8N2jLO5n9oh/3m8
	 sNDbJpF/q26MDKQddO3o/MzGtonq3OVBlYbGJihlPoyaijU2W2imMEEHNOra/SEFXR
	 7A9ddQnnTGLxAodoRNuV7DEYBTd75QolbA40ZYvGm2jmzKOXayIXV7FD+ZgOz0YOgo
	 Tazahqivu5FBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB9EF52A72;
	Fri, 11 Dec 2026 20:42:46 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Subject: [PATCH RFC/RFT 00/11] clk: meson: gxbb: let CCF drive the HDMI PLL
 and the VPU VCLK tree
Date: Fri, 11 Dec 2026 21:41:43 +0100
Message-Id: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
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
X-B4-Tracking: v=1; b=H4sIAAdgHGsC/y2O0W7CMAxFf6Xy87wlBdGuQmjSpH5AtTeEKtc1E
 GgTSAJCQvz7QuHx2tfn+A5BvJEAVXYHL1cTjLMp6I8MeE92J2j6lCFX+UJrPUMah/Y0DC0Pjo/
 Yl9QVqiSVF1tINycvW3ObeGto6t+vpv6DzWsRLt1BOD5p76qX8yUZ47s/Sgg0GatsOQlzrTBNn
 W0Tlzg631q8zlEhf3Opym5OBfU/6Se3M/zJblw90R0FwRRGE6vMyi3ii6Y0bB6Pf92pGH70AAA
 A
X-Change-ID: 20261113-aml_pll_clock-d8ab708a027f
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6252;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=OheR4YQiF6x0IJH91+mh+c8wLTA8n7m7F3X/YFuRqsg=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgtla/pePD71aZqN9bs0SxtOH1j9pkFRSenui9VK+m
 BWf+X77jlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiKRsY/icVaoVrXI8N5th3
 y2H6Ws0lx6YvttX2PnJBeEmUAkemWzMjw5p/KqlSR1bzMauacpSxr3mdpZk8a8b3Q/eSlm9dJLk
 shR0A
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr

Hi,

The meson DRM driver currently programs the HDMI PLL, the vid_pll
divider and most of the VCLK muxes/dividers/gates through direct HHI
regmap writes, with per-SoC (GXBB/GXL/GXM/G12A) m/frac/od tables and
PLL "magic" register sequences. The clock controller drivers already
describe most of these clocks, but the HDMI PLL chain and vid_pll_div
are registered read-only, so the CCF view of the tree is incomplete
and the DRM driver bypass it.

This RFC makes those clocks writable in the GX clock controller, so the
VPU driver can ask CCF for rates instead of open-coding register
sequences. The goal is to simplify meson_vclk.c and to make it cheaper
to add new SoCs to the VCLK code: describing the clocks is enough, no
new register sequence is needed.

Patches:

 01: g12a: fix hdmi_pll_dco fractional width (17 bits, not 16).
 02: pll: optional "fractional mode enable" bit, needed by the GXBB HDMI
     PLL.
 03: vid-pll-div: add set_rate()/determine_rate(), reusing the existing
     divider table, with the preset sequence of the DRM driver.
 04: gxbb: make the GXBB HDMI PLL rate-settable (mult range, init regs,
     frac_mode, RW ops for DCO and OD dividers).
 05: gxbb: same for the GXL/GXM HDMI PLL.
 06: gxbb: make vid_pll_div rate-settable.
 07: pll: avoid infinite recursion when rolling back to the old rate
     after a lock failure. Setting the rate is now reachable from the
     display driver, so a lock failure is a realistic path.
 08: gxbb: only expose vid_pll input 4 for vclk2. vclk2_sel can only
     select input 4 for vid_pll.
 09: pll: add a prepare_lock() callback invoked in set_rate.
 10: g12a: make the G12A rate-settable like GXs, and add a
     prepare_lock() callback to adjust magic numbers according to mult
     and frac values.
 11: [NOT FOR MERGE] drm/meson: VCLK to CCF, for illustration only.

The OD dividers drop CLK_SET_RATE_PARENT: the OD1/OD2/OD3 split is
chosen by the VPU driver (as the legacy code does), so each stage is
set explicitly instead of propagating rates up to the DCO.

Dependencies: the GXL HDMI PLL only locks reliably with n = 1. I rely
on https://lore.kernel.org/r/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com for that.

Question for reviewers:

PLL init registers shared by CVBS and HDMI

The legacy CVBS and HDMI paths use different tuning values for the same
PLL. Comparing them: on GXBB only the fields owned by CCF (m, n, frac,
frac_mode, od) differ; on GXL/GXM HHI_HDMI_PLL_CNTL3/4 differ beyond
the od fields; on G12A the values also depend on the DCO rate. Since
init_regs are applied once at clock init, they cannot be per-use.
This series uses one set (the HDMI one) for init and CVBS. Do you know a
clean way to manage this situation ?

Patch 11 (not for merge)

It converts the VCLK/ENCI/ENCP/HDMI-TX programming to clk_set_rate() /
clk_set_parent() / clk_prepare_enable(). It is here to show how the
clocks are consumed, not to be merged as is.

The clocks are currently fetched from the clock controller node by
compatible and clock ID, which is a LEGACY path: the VPU node has no
clocks property today. The intended end state is a clocks/clock-names
description in the VPU binding, with the compatible lookup kept only as
a fallback until updated DTs reach distributions and U-Boot. Debug
dumps will be cleaned up for a non-RFC.

Tested on GXL Khadas VIM1 HDMI.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
Ronald Claveau (11):
      clk: meson: g12a: fix hdmi_pll_dco fractional width
      clk: meson: pll: add support for fractional mode enable bit
      clk: meson: vid-pll-div: add set_rate and determine_rate support
      clk: meson: gxbb: enable rate setting for HDMI PLL
      clk: meson: gxbb: enable rate setting for GXL HDMI PLL
      clk: meson: gxbb: enable rate setting for vid_pll_div
      clk: meson: pll: avoid infinite recursion when rolling back rate
      clk: meson: gxbb: only expose vid_pll input 4 for vclk2_sel
      clk: meson: pll: add optional prepare_lock callback
      clk: meson: g12a: enable rate setting for HDMI PLL
      [NOT FOR MERGE] VCLK to CCF

 drivers/clk/meson/clk-pll.c                |  40 +-
 drivers/clk/meson/clk-pll.h                |   5 +
 drivers/clk/meson/g12a.c                   |  57 ++-
 drivers/clk/meson/gxbb.c                   |  95 +++-
 drivers/clk/meson/vid-pll-div.c            |  79 ++++
 drivers/clk/meson/vid-pll-div.h            |   2 +
 drivers/gpu/drm/meson/Makefile             |   1 +
 drivers/gpu/drm/meson/meson_drm_g12a.c     |  34 ++
 drivers/gpu/drm/meson/meson_drm_gx.c       |  34 ++
 drivers/gpu/drm/meson/meson_drv.c          |  58 +++
 drivers/gpu/drm/meson/meson_drv.h          |  43 ++
 drivers/gpu/drm/meson/meson_encoder_cvbs.c |   2 +
 drivers/gpu/drm/meson/meson_encoder_hdmi.c |   2 +
 drivers/gpu/drm/meson/meson_vclk.c         | 675 +++++++++--------------------
 drivers/gpu/drm/meson/meson_vclk.h         |   2 +
 15 files changed, 608 insertions(+), 521 deletions(-)
---
base-commit: 7de7fb8ebb0c9ebc7ad6677974d715ee630496ea
change-id: 20261113-aml_pll_clock-d8ab708a027f
prerequisite-message-id: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
prerequisite-patch-id: e57efd47f102c875c1352d2ab7f4bd41abaf5dc9
prerequisite-patch-id: 4c7b6eda67e0586be7749f290843130a569470ce
prerequisite-patch-id: 10457a93fc1d0697698a612e70c9b07e8e41abb8
prerequisite-patch-id: ae0b6b910f2a9b4adbabbd557f1e4c5fb8cedcae
prerequisite-patch-id: 0b9b30d61296fd0a1047374e5b66ce6ba96138e6
prerequisite-patch-id: 124aa654c0709a75b6fc50a1f9eb90a7c1354b73
prerequisite-patch-id: 7f372817cbf0f5d102cd9a82403bb05dbd8e5c6e
prerequisite-patch-id: ea484ab10644ba2dd2f16399e844450b0719117a
prerequisite-patch-id: feae7bf27ca4812891f3a182989a9f8213aa77d5
prerequisite-patch-id: 056fa6c49de3d5c912458601951cb358ce3a02f4
prerequisite-patch-id: e5d0dae078c94167be3811886c67293376fc7a1b
prerequisite-patch-id: 0f7331fe5205cdb163dc20cdaccff4a027648139
prerequisite-patch-id: 338a6cfcd47632de0c7e41fdf2df90527be36ad5
prerequisite-patch-id: 1c25b6602fce7aa5e8ccaa4ca57510551ca775c6

Best regards,
--  
Ronald Claveau <linux-kernel-dev@aliel.fr>


