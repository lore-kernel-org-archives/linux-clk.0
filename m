Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531858;
	b=zn0NyBLOz+Lf2YnS0rHws+DcJWR81cpOkGnwfaMPZ+zbPJn51M0EW1OYQ34spuDrh7WF
	 etNWbX7DCJAGZbyuz8W5d1oeWlZmTKx6eQRBTTHL7LyZbbWMzYLc8rDkEZqiEMCbvVFHH
	 r5UeJzTkPXaLLfzDdniEKzOOsppUCmsjq2qZMYm3DV7hXa4y+Qs8d3qRdrEvD3LrDDCbQ
	 IW7UI34fHIgJaQeaVrZShdCT5JMN8TZkSdCdl9vIyC6E8Si1OFMxlroECi+Qhn/M7MZP0
	 ddu5L+KX19ywT7sb35xvlXEpItV8HSbrn5kB/LVWTJVGEpFGE48hV2VZwQhk9DbHBoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531858;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kFz/ANa9kff/xQO79snq6W0Hn8ZrtH4mrbyBAo1RbAA=;
	b=LGsjuKfyiG0Ik2pda38XAqxN0tM6UXYl6MKFtvcMl4O3QMVDHPHuB3BLK6jBlpjPGEvj
	 5ljEC1MZA+gsWTh0uPnN4K1Ajz+sZArTPreRVWgqO9c4QxEstTmRnOKhYAyBkVuH+Na2W
	 S4iuXi+7t2TXunqXVtywJq9YERYJqckCXrWT3ijQc4uzK4pxeAGNoJWJJhW8MZudA5+e0
	 NHoSTBVdhiLBVijMSPKc2OLYJyJd0vyHSqgFw50RSahhqTduVdGWIBir+kH7OXd+6yft/
	 fIS1S2gF3TiwILRbVsRRaMWd9w91AfZrgAHI7RITWVuxN6yp1Ta1Av1Xq0uuoUp2z0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JJeN/m0U";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF76606A33A;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJeN/m0U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531858;
	b=g7Ud0gvZD1KnEC97xhutWTJESCEUXICQ/YT1bs+2awz9k71qqVHHNPEpzEugp0GTqsLC
	 7SaRBwuqU0rbiokq+F5nXfnmOemm9vaebqCgWkWA+qdJseHsCi87EFluZlwELY73H0Gjn
	 lBveWivsMfmtJZGXR/Y5Lod8npUSezabuxVlbfLNKNTIsJQUddEf9FvbrdzruqB06jb8n
	 EgJDch8RTl3G+ETEPpWi25Owc0oWK+lhkUkHzLftAuHXUfOYxAYAqHWskTirGbm9eJ5DT
	 2fCUsqi2DV77+uAD7U8Lb87EEoYmWvXyBujY9q/s3J1LeFpujlNPTV2oOl99LbDbn4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531858;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kFz/ANa9kff/xQO79snq6W0Hn8ZrtH4mrbyBAo1RbAA=;
	b=AAkZUHN/4gsEOUPOhoDMBySXc3CHvs1+PkqyhjWQG9DueU/soHCG7Lw/SDViBXynQAWG
	 tIFl0i7mA1GJvJGKahXOIEg24IK2KlcIShl7QlJ+l2ViEaDuTN3xEcyd20khS94r0OPi/
	 hEFCT7ahILZRb8r3tU5qBydsah8avyCrRHMlYiPPAbL/DHwLj+JfRePYMtzzZPnGERVTV
	 mWOvtpXzlta5cq9rIuWl1T++bNET+5NwC/o8L6KbjYvcJua9WOq8KFj2RlZTXEaT6kmXL
	 /CelucCG9eCWB62/EYMkUDBmA/WovXp9xkg3Px3RormWzGLJs6TTdle7ebJ0CflISpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CC841F000D9;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531858;
	bh=kFz/ANa9kff/xQO79snq6W0Hn8ZrtH4mrbyBAo1RbAA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JJeN/m0U+VK8QLMqroTFwDvURtL8QRCLHW1h9TaokyaYPSfDc40CJkw1vKmyxmu4o
	 WEyawpnxATIcmqngM/AbOhvLPrj+l51Pf4TgbVb6fBksQcmvdTxnviMN1vH3nf4R7p
	 Pnw6auBhhE+W9q3SX3ioXbAjVOxe3Hqu0frIp5i5M9VGmVCeRVjXz6jezUzi6ucIQm
	 IakXaK3hV4zEXuJ5ZyVXYADgYH/FVOIDyX8JUWeLtYKh6TQWswW4KfFaDNas6beZHU
	 JVgAGIi08oeQHHoUsZ/NMVka2FrGqGsorUmsnsDi8KGyaS4c8oxgU6trrkVOXl80Fr
	 h1UD10lviZSbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C44BB411D3;
	Thu, 17 Dec 2026 18:24:15 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Subject: [PATCH RFT v3 00/11] clk: meson: gxbb: let CCF drive the HDMI PLL
 and the VPU VCLK tree
Date: Thu, 17 Dec 2026 19:23:49 +0100
Message-Id: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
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
X-B4-Tracking: v=1; b=H4sIALUoJGsC/12QzW6DMBCEXwX5XEf+IWBQVeXUB6h6qyq0NuvEq
 YEUE9Qq4t1rXA5RjrPamfl2byTg6DCQOruREWcX3NBHIZ8yYk7QH5G6NmoimCg455JC55uL943
 xg/mirQJdMgVMlJZEz2VE635S3gd5e30nn//DcNVnNNOatK2N+H2NbdO222EIkNrq7DmVCc5on
 A59EzPBTMPY9HTOKaOmMoopnUMJ7SHyDEdndmboXtZoDQFpFJ2b6gxyXdmyFNK0VaGRqYop1FZ
 WQqHFvZGg5F6pPGGeXIglv+kVM09UGwh/uHrmkUKsEKUtNLP8AN6h39kxBc3i3iwezSKaUUhdM
 FQgW3VnXpblD/bzbwSSAQAA
X-Change-ID: 20261113-aml_pll_clock-d8ab708a027f
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6273;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=k6gtrN6E4zDrYhD26VL2uf5TsQG1aLMMo1PvdFnMnW0=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxu4vJSGsujc3VorN0D2/8rH8E/00Lq08abWU2uCqS
 zMtla52lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABO5tImRoa005G+mlnqT2vw6
 zRz/14pX2u5O0qxMf2SySvL7QTEFW4Z/JvwZ57blcO6aZMPcej64clbM44OMmvkM1hXTnycltlx
 gBQA=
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

This series makes those clocks writable in the GX clock controller, so the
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
 11: g12a: make vid_pll_div rate-settable.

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

Tested on GXL Khadas VIM1 HDMI.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
Changes in v3:
- Patch 2: Ignore frac in recalc_rate() when frac_mode is cleared.
  (Sashiko)
- Patch 3: Use a shared helper, vid_pll_div_calc_rate(), for the rate
  computation. (Sashiko)
- Patch 3: Honour req->min_rate and req->max_rate in determine_rate()
  (Sashiko)
- Patch 3: Select the first valid candidate in determine_rate().
  (Sashiko)
- Patch 3: - Rework the vid_pll_div programming sequence: keep the output low while
  reconfiguring and add 10us delays so the cyclic shifter loads each
  configuration. Thanks to Chuan's feedback.
- Patch 4-5,10: Add CLK_MESON_PLL_NOINIT_ENABLED flag on hdmi_pll_dco. (Sashiko)
- Patch 6,11: Add CLK_OPS_PARENT_ENABLE on vid_pll_div as Chuan suggested.
- Link to v2: https://patch.msgid.link/20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr

Changes in v2:
- This series has been rebased on clk-amlogic branch.
- Patch 11-18: Cut the meson DRM code into small logical pieces and add
  the clocks in the DT. Neil's feedback.
- Link to v1: https://patch.msgid.link/20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr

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
      clk: meson: g12a: enable rate setting for vid_pll_div

 drivers/clk/meson/clk-pll.c     | 52 +++++++++++++++-------
 drivers/clk/meson/clk-pll.h     |  5 +++
 drivers/clk/meson/g12a.c        | 68 +++++++++++++++++++++++-----
 drivers/clk/meson/gxbb.c        | 98 ++++++++++++++++++++++++++++++++---------
 drivers/clk/meson/vid-pll-div.c | 97 +++++++++++++++++++++++++++++++++++++++-
 drivers/clk/meson/vid-pll-div.h |  2 +
 6 files changed, 275 insertions(+), 47 deletions(-)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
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


