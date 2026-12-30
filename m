Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632967;
	b=caEj/pI1KKqVYqw0I9461ujPOQqS8dDPc3lTmS76e1S9uFhp9V8ZKSpfzQFdtN7GVedx
	 IX6DBRvcehIY4tUVwDe9o+n064hJtTi/navcwgwDJ68gDX4sVtdv3+op3LH26jbqyzkZH
	 P4Lw8gjdhZBN5VpXmRLG7lCRc0U/3VipEbhC+1Qzh4+QfyvOoqj2ZyOPOY7iJCQCT8+BX
	 mz6N5IA4bn5ho+Aj+z9U2WMeLvWLvAN+QzuR7MP4LlnxDxa4Gm/6881vV1jtN7IDofoaP
	 rW4/bG0qY7YsfJ4YQp507aHQwuQdE2mQPk/LLS1bjAP15Ok5TIc24bC9fOyXlPTTMQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632967;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ROvsR4UH2NK97TKuu7TubXyX+NmM4HTcvBq2s5YbbZE=;
	b=as0NYSTzWaOKVab9eeDyblRymbGzepUA7dRDb/mGZSyZmTch0l+7E3xvGmK/RyQMCdPp
	 d2wmPlnDUkJ6gnitFwGZye829sRrYD/7WfscgUm2eXQhwX43R35+PVU5s91rD0dytGDuU
	 ayWXOs3Bi4TuJUxQDyWwtlc40zAi33bZ8pYU0aTYK0z7FuVNJ9l034hJDFIpel5NDWILY
	 OQsFo2pLHg94beZEf7UPNfejlg/pPnf0w/ihkpQtj2OjFAYksasiBPH7pM4uoVosV92Yj
	 4ZFTcwKnS+oyw9jUrCCLF3rH+fE8Iw6P1t2rrzy74HKMm5tsUI0nYWYWfhur4C1NcyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuBn3D8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA4E606A68B;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuBn3D8y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632967;
	b=cAw48o/aiKBJ+VZOOhf97hDlPQGTvQLb63Bdi2kc2hA6stTssUVAp2KxBa+zMNnFTd94
	 rL93qO5WevozlVScKsBzQ6Yd4YyADhswJohd/aUY5IdRqtr5U5injldgnEzcLMbqGDbfL
	 L1dYMLZJ6ebG7RzHHKjFQrkw83BP5LsDAsVn8UVcUTL6RiLPLYTGr1a1knFLjjcC/Orsj
	 KoEd9Unmfpw4xx2inwJ4yTnZ840rfuGDvm4w+cUhkFoKbnqo4L44Q36Sbyc1he9OVbxnz
	 6RLl4rVBtZdZpm6A2pDxn9Gq9p/eTKpF0EJj14NIJTPPzu2hWnj/L4E2lu2mocbJuWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632967;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ROvsR4UH2NK97TKuu7TubXyX+NmM4HTcvBq2s5YbbZE=;
	b=LkAUUmaTgm+Bvx02IxNxcs8FX2sSKrnbrpv98CZxkZ7/+YzcrqFpXP1f/i2lI1VFPdHb
	 5S7XGfFUgCM44oou6j1OlSnfstQOTGjU3tR9j9D+KbuyRp0xYbuPluC/81ILRSWbtgZW0
	 CnvhcC/LNPsyNjfFGr56TxyaMxRItjaJVQ1xIcZ4l/IQQk7QiR42AT8I3lTgZDXTxLCCQ
	 XwOCZJsjAGffA4mM2VUg5GPl9fJnrcIBmEZh6aHrS9RJFfGMDTLVGuj5X3jWfOTOKXGuk
	 qqny64FtaSPJwe3XdIWFb82Ejt4xVAdX7dXyfOn9+HQiumeV0hWTugSgAeDkRay8gKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 777A01F000DC;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632967;
	bh=ROvsR4UH2NK97TKuu7TubXyX+NmM4HTcvBq2s5YbbZE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XuBn3D8y3f3wEJ/A39OJqx5o68q+x4/t3RFpvWCDmNBoYdh3bA+9RTir3hXICc+Im
	 ECZFKDDAzxQQHSi9jEinEdzofoxWVa0hAapAMpeDKBmS17PG58rafHLRptsp/4IYmT
	 8Y47WmYWBho8G2BaL3zXjZywqTLDVXQMNRyIjbM9//iUB4Lcw6FoJW1bPnSAovaGSr
	 Y6ILILYE8AIjj8kq0pzBfFXB87MvwiwgCvzmqsiUQvRjaljV9r0Wu5AChBn6yWbKgj
	 AltwN+cMAxnvB5GB00YsNV8h0Ikf0cxbUGf0Kb07c+Dd9iz0XEIqBnC7ItbpCSOZnX
	 bop5hIEmO3d/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C687858AEA;
	Wed, 30 Dec 2026 12:16:05 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Subject: [PATCH RFT v5 00/16] clk: meson: Refactor PLL pre-divider as a
 divider clock
Date: Wed, 30 Dec 2026 20:15:39 +0800
Message-Id: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAOz1NGsC/23NQQ7CIBAF0KuYWYsZWkrRlSsPYNwZ0yCFlsSCA
 UM0Te8uYaXR5Z8/82aGqIPVEXarGYJONlrvcmjWK1CjdIMmts8ZKqw4pRUnk47edUEbqR4+dI4
 Yji1XmlLZ1JDP7rmzz0Ke4Xg4wSUPRxvz9qu8SXWpilgh/RVTTZAY0UjGOJpe4F5ONz9YtVF+K
 lxiHwTFPwTLhNoqgeLKZCv7b2JZljfN/uEK+gAAAA==
X-Change-ID: 20261126-meson_refactor_n-f6076ce11a53
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 James Hogan <jhogan@kernel.org>, Michael Turquette <mturquette@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <rob.herring@calxeda.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=9708;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=fVKR4Sudu8at4L7ZxBA5FukFyKABYYoZDKkbL164Q8A=;
 b=mx5yrB6as5v5eFgqT6Zmc1xfG475wOE/DYiiB/BozgmzQlKJBQLOlSMSAzMR5gOb6RTTt2Xw2
 bnNKxszARv9BY3wpDhQ3WRBAj5fVi4Xo02jYGwwO6qZ0WsjDDPJEf54
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com

This series refactors the Meson PLL driver to remove the dedicated
PLL pre-divider (N) parameter from the PLL implementation and model it
as a separate divider clock.

Currently, the Meson PLL driver models the PLL pre-divider using a
dedicated n field in struct meson_clk_pll_data. This makes the
pre-divider part of the PLL-specific implementation, although the
Common Clock Framework already provides a generic divider clock.

The pre-divider is not intended to be dynamically adjusted. The bootloader
and the kernel use the same fixed N value (0 is the reset state, 1 the
operational one). Each PLL has a fixed N value as part of its configuration.
Most PLLs use N = 1, while a few special cases use N = 3 to satisfy their
PLL input frequency constraints. Modeling the pre-divider as a separate
divider clock removes PLL-specific handling and simplifies the PLL driver.

The series updates the Amlogic SoC clock drivers to use standalone
pre-divider clocks, with the PLL DCO taking the pre-divider clock as
its parent instead of the input clock directly. It also adds the
required clock IDs.

Some Amlogic PLL pre-dividers read as zero after reset, which
does not produce a usable clock. The existing divider implementation
reports the parent rate for a zero divisor, potentially hiding this
invalid state. In addition, when the requested pre-divider rate equals
the parent rate, the divider must be configured with a divisor of 1.
The zero value read from the register after reset must not prevent the
divider from being configured correctly.

To address these issues, the series introduces
CLK_DIVIDER_INVALID_ZERO, allowing dividers with an invalid zero
value to report a rate of zero instead of incorrectly reporting the
parent rate.

The series is organized as follows:

 Patch 1 fixes a division by zero in divider_ro_determine_rate(), reported
 by sashiko-bot: the register value decoded by _get_div() can be zero when
 the divider table does not describe it, or when CLK_DIVIDER_ONE_BASED is
 used. The function then either asks the parent to round a rate of zero
 (with CLK_SET_RATE_PARENT) or divides by zero. A zero divisor is now
 treated as a bypass when CLK_DIVIDER_ALLOW_ZERO is set, and as a divisor
 of one with a warning otherwise.

 Patch 2 rejects a zero rate in divider_get_val(), so a zero
 divisor reported by CLK_DIVIDER_INVALID_ZERO can not divide by zero in
 the rate propagation.

 Patch 3 adds CLK_DIVIDER_INVALID_ZERO, so a divider whose zero value is
 not usable reports 0 Hz instead of the parent rate.

 Patch 4 widens the clk-regmap divider flags to 16 bits, to make room for
 the new flag.

 Patch 5 adds the clock IDs of the PLL pre-divider clocks.

 Patch 6 adds parent rate negotiation to the PLL driver. The new path is
 taken by the PLLs which do not have an n parameter, so the parent rate is
 negotiated before the pre-divider is used as the DCO parent.

 Patches 7-15 model the PLL pre-divider as a divider clock for each SoC.

 Patch 16 removes the dedicated n parameter and turns the PLL tables into
 plain multiplier arrays, as the multipliers are the only thing left in
 them.

Tested on: T7, C3, S4, S7, AXG, GXL, SM1 and A1.

Compile-tested only:
 - GXBB (gxbb.c, shares driver with tested GXL)
 - G12A/G12B (g12a.c, shares driver with tested SM1)
 - Meson8/Meson8b/Meson8m2 and Meson8-ddr (meson8b.c, meson8-ddr.c)

Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
Changes in v5:
- Update Patch 1 fixes tag.
- Add a patch rejecting a zero rate in divider_get_val(), so a zero
  divisor reported by CLK_DIVIDER_INVALID_ZERO can not divide by zero in
  the rate propagation. (sashiko)
- Add a preparation patch which negotiates the parent rate in
  determine_rate(); the new path is used by the PLLs without an n
  parameter, so the parent rate is negotiated before the pre-divider
  becomes the DCO parent and every commit stays bisectable. (sashiko)
- Drop the -EINVAL for a multiplier below the minimum and let
  meson_clk_get_pll_range()/meson_clk_get_pll_table() resolve the rate, as
  determine_rate() is best effort.
- Fix the 64-bit overflow and the multiplier truncation in the parent rate
  negotiation: compute the parent rate ceiling with a division and a remainder,
  and clamp the multiplier to UINT_MAX. (sashiko)
- Drop the "the same applies below" comments for all prediv.
- Use CLK_DIVIDER_INVALID_ZERO for all read-only pre-dividers
  (replacing CLK_DIVIDER_ALLOW_ZERO on the HDMI ones).
- Drop CLK_SET_RATE_PARENT for G12A and T7 pcie_pll_dco.
- Add CLK_GET_RATE_NOCACHE for G12A and T7 pcie prediv.
- Drop gxl_gp0_prediv and use gxbb_gp0_prediv instead.
- Link to v4: https://lore.kernel.org/r/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com

Changes in v4:
- Rebase to clk-amlogic.
- Drop RFC and keep RFT.
- Add a fix for the division by zero in divider_ro_determine_rate()
  reported by sashiko-bot, and handle CLK_DIVIDER_ALLOW_ZERO in _get_div().
- Update comments for CLK_DIVIDER_ONE_BASED.
- Drop comments for CLK_DIVIDER_INVALID_ZERO.
- Drop CLK_GET_RATE_NOCACHE for pcie pre-divider.
- Restore gxbb_cts_encp_sel shift.
- Change the PLL table n to 1 for AXG and Meson8b, so the pre-divider is not
  applied twice.
- Clamp to the min/max multiplier and return 0 instead of -ENODATA in
  meson_clk_get_pll_range.
- Make the upper clamp effective again in determine_rate(): the final multiplier
  check now only rejects a multiplier below the minimum, so a request above the
  range is clamped to the highest multiplier. This brings back the S7 GP0 VCO
  behaviour where a 4 GHz VCO request returns 3.19 GHz instead of -EINVAL. (Carlo)
- Link to v3: https://lore.kernel.org/r/20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com

Changes in v3:
- Rebase to clk-amlogic.
- return -EINVAL when divisor equals 0 in divider_ro_determine_rate().
- Separate patch for widen the divider flags.
- Split the SoC changes for prediv clock.
- Add CLK_DIVIDER_ONE_BASED for RO prediv.
- Drop CLK_SET_RATE_PARENT for hdmi clock.
- Update the comment for prediv table.
- Add CLK_GET_RATE_NOCACHE for pcie prediv clock.
- Rework meson_clk_pll_determine_rate().
- Described with a pll_mult_range for contiguous table.
- Convert the table to a const unsigned int array.
- Link to v2: https://lore.kernel.org/r/20261029-meson_refactor_n-v2-0-ff4ac74e527b@amlogic.com

Changes in v2:
- Add CLK_DIVIDER_INVALID_ZERO.
- Add all SoCs prediv clock index.
- Support table for pll m.
- Fix the `determine` logic: when `best_parent_rate` equals 0,
  recalculate a new `parent_rate`.
- Add all SoCs pll prediv clocks.
- Link to v1: https://lore.kernel.org/r/20260923-meson_refactor_n-v1-0-3a8ce27121a2@amlogic.com

---
Jian Hu (16):
      clk: divider: Fix a division by zero in divider_ro_determine_rate()
      clk: divider: Reject a zero rate in divider_get_val()
      clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
      clk: meson: clk-regmap: Widen the divider flags to 16 bits
      dt-bindings: clock: amlogic: Add PLL pre-divider clock IDs
      clk: meson: pll: Add parent rate negotiation
      clk: meson: axg: Model the PLL pre-divider as a divider clock
      clk: meson: a1: Model the PLL pre-divider as a divider clock
      clk: meson: c3: Model the PLL pre-divider as a divider clock
      clk: meson: gxbb: Model the PLL pre-divider as a divider clock
      clk: meson: g12a: Model the PLL pre-divider as a divider clock
      clk: meson: meson8: Model the PLL pre-divider as a divider clock
      clk: meson: s4: Model the PLL pre-divider as a divider clock
      clk: meson: s7: Model the PLL pre-divider as a divider clock
      clk: meson: t7: Model the PLL pre-divider as a divider clock
      clk: meson: pll: Remove the dedicated n parameter

 drivers/clk/clk-divider.c                       |  48 +++--
 drivers/clk/meson/a1-pll.c                      |  62 ++++--
 drivers/clk/meson/axg.c                         | 199 +++++++++++-------
 drivers/clk/meson/c3-pll.c                      |  93 +++++++--
 drivers/clk/meson/clk-pll.c                     | 267 +++++++++++++++---------
 drivers/clk/meson/clk-pll.h                     |  14 +-
 drivers/clk/meson/clk-regmap.h                  |   2 +-
 drivers/clk/meson/g12a.c                        | 261 +++++++++++++++++------
 drivers/clk/meson/gxbb.c                        | 226 +++++++++++---------
 drivers/clk/meson/meson8-ddr.c                  |  27 ++-
 drivers/clk/meson/meson8b.c                     | 205 ++++++++++--------
 drivers/clk/meson/s4-pll.c                      | 120 ++++++++---
 drivers/clk/meson/s7-pll.c                      |  27 ++-
 drivers/clk/meson/t7-pll.c                      | 187 +++++++++++++----
 include/dt-bindings/clock/amlogic,a1-pll-clkc.h |   2 +
 include/dt-bindings/clock/amlogic,c3-pll-clkc.h |   3 +
 include/dt-bindings/clock/amlogic,s4-pll-clkc.h |   4 +
 include/dt-bindings/clock/amlogic,s7-pll-clkc.h |   1 +
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h |   6 +
 include/dt-bindings/clock/axg-clkc.h            |   5 +
 include/dt-bindings/clock/g12a-clkc.h           |   8 +
 include/dt-bindings/clock/gxbb-clkc.h           |   4 +
 include/dt-bindings/clock/meson8-ddr-clkc.h     |   1 +
 include/dt-bindings/clock/meson8b-clkc.h        |   4 +
 include/linux/clk-provider.h                    |   3 +
 25 files changed, 1210 insertions(+), 569 deletions(-)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261126-meson_refactor_n-f6076ce11a53

Best regards,
-- 
Jian Hu <jian.hu@amlogic.com>


