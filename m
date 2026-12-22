Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972672;
	b=ULN0fbKClp7yhVyiRJkS9el2hz28EZJ17zoCnVcivAzM+h0NhYa5d7B/ssXDO5pe+vst
	 jrIQNMtVzvEiZvFBE9nLPyuso9vkbaCwB+j39yaXRG/IVjKcNLkCzao/JEyL2MuKU0YOh
	 bAGFh+rCrHM6FYTm+55VdWV1Qbf7Zg2A1q9PqFJWNOdR/X3Ne4c6upqc1RFL7QY/pOA1n
	 2lzQ7CYLi3hrf7WmINFy0LeXVA5nNSLPLSXTEU60m/FrAkJvi8nF8LfBZComc/agb4KtW
	 pryDa75LTR89ysvAGhrLfA9pGl5anoqlkqW8S9zz9kJZdsHcjq6w8ca8APQBT3IZpuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972672;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OqT1Ad/XY/6c+WrSPEbgee2jT6Fsw0cHXsV1D/F0zoc=;
	b=x4simtmfo6CfTYf45q6/85AnNjL2cY5HRZzC8xwgrpZk1CpG7CEYIE5NRmO7Tkok83d3
	 f7Xd0q9oFim4r/XyXSRPlwf/Jd+2zRmbqeqzi2WnODaowX3sTW2V4qTimRuY7dKl2bWuY
	 yfWw+ff0CgUfQgFTEOjfpmjH/p1IqjVHruKyOWHuz7dprrUKoy6AnFow9K0PZH08UBYEw
	 Me2yqv3STGrVRBUn//hjih4wXinTZBw4BMxJBi4RI4k3o9Yi7HjE1Ml2cypuwJj6t5WW+
	 UBGo4ozjPLVDfTUG/enTPq5IujDUNStXYhgdLLOQWPSnnbjg441enUONppJZNdOtKBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDo690Qb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F23606A333;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDo690Qb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972671;
	b=wxjiuUcLKDuABpFUqJIVRIIh/bm287fVrcnoG10kzqx6UIcx3xTdl88L6XJtQ6Qg6km9
	 Unad4rNFfiEt8VZhyMU1QDpYdzkwTTVubybOsPP5WZF+2QPF+vGZJN32od5XTu3+MGpfa
	 8zb2vOPpHClFnwBoz/NsGSMFKb//q+ZROXmaeJb6SfUEVGEGFEcHOiFozmc/NP9xW9wjC
	 STsEOZD5mlk6uFfjMMPQ/pBiohTa4w90HPBRoGiACXEn8ToKj7/WVOEN8viRF1Egs2u4X
	 XuFvxRBfdUV8MkyIzJaI28LUMao50kRkMXRV2uJcJ+XzpBhrU+2++uvGR4moOUfElnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972671;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OqT1Ad/XY/6c+WrSPEbgee2jT6Fsw0cHXsV1D/F0zoc=;
	b=17EWnbJvQ1id/Fg9IuNl+nzyZhPfgz7svb8nurjIQcjZj97NpVoCDMIVlCr+q7GHIV3z
	 TQGHrHkQ1uU/bNrVglBiqWknfdPiYED/E+McFjJAAtaws+jpOyNgWi8AUqBdIAWEWRLdV
	 f3v1vFNvrzXTe8UjHzWNT380YldbLZdOAhOK2HH2+s2w32D5ArAUMGGZSHs3rS4mm/Py3
	 BPFWFt4ooyN4BYb4PQwbp4tI7HQZmKoE1OzLh07PBDU4RcT71itiJ5Mg0Td8RpJEkOXQP
	 V7PTF1exresz9em8MRetiVqN500zryeKlySoIDkc0aAQngBjUXJ8Kk30OJ7eByJRONA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0664E1F000D9;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972671;
	bh=OqT1Ad/XY/6c+WrSPEbgee2jT6Fsw0cHXsV1D/F0zoc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aDo690Qbt53SXIwRR5K60/lCCuouJepZTWXMUuEonngz+j5TC5ynb7/9K6KTFlSAw
	 42gqxqCbdPp2wCPKJRTxSiKEjg4Gks7uos0BhduRTO2CVNpy9LpI8IjOo8DZZY/YtW
	 CMotWqvfD3JyV8gPPcRJ9z7bfJu36O0X8TDkSsi2CnPsBEZ53tA/Wm+7dMq5se82GD
	 fM6b5t8MUUNqY/0QyQpLj360EXHKwdAWH+GuxIiVJYhuVkMlRP8IsORsIF2sUEoonU
	 JHB7Gky9H12BBkB5WQseYBxjDVDSXo1SyyIz/oxEdzaSEYE8KIsbhULRrMa43sUwA3
	 aRZdvI5Zu//gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 599C256ACE;
	Tue, 22 Dec 2026 20:51:10 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Subject: [PATCH RFT v4 00/13] clk: meson: gxbb: let CCF drive the HDMI PLL
 and the VPU VCLK tree
Date: Tue, 22 Dec 2026 21:50:12 +0100
Message-Id: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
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
X-B4-Tracking: v=1; b=H4sIAITiKmsC/12QzWrDMBCEX8XoXAX9OJZsSsmpD1B6K8WspFWi1
 D+p5ZiWkHevouYQfJxlv5nZvZCIU8BImuJCJlxCDOOQRPlUEHuAYY80uKSJYKLinEsKfdeeuq6
 13Wi/qNNgFNPAhPIkMacJffjJfh/k7fWdfP4P49kc0c43p/vahN/nlDbfd3uMEXJaUzznMMEZT
 dNxaJMn2Hmc2oEuJWXU1lYzbUpQ4Hapz7gPdmPH/uVmbSAiTaIPc1NAaWqvlJDW1ZVBpmum0Xh
 ZC40et1aClluty1zzEGIK+c2vWHhudS/CV1cvPLUQtxLKV4Z5voMuYLfxUzZaxCMs1rBIMAppK
 oYapNMrWD7Cag3LBEO6XLotaFfDA3y9Xv8AThOhSc8BAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6864;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=ZGZqDZ39dhqdJJkUXUqOBbxEqLC7ObOl1CIxWrHWo14=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWozU6E/PufevLUphgHOfu+nfjTJY7Xy7U86196HDQK
 lbqd0xBRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRl34M/5Qcuh4ZT3i+ckvR
 1UTbH06zxVRlIzcEXwtZdUPsy8zNqlsZGZbOn+7i3XNzQV/Q1hSH78svNL/+cLCbd6fOx+XX7uf
 9T2EAAA==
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
 12: gxbb: drop CLK_SET_RATE_NO_REPARENT flag for encp and hdmi tx
     muxes.
 13: g12a: same for g12a encp and hdmi muxes.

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
Changes in v4:
- Patch 3: Improve cyclic shifter comment.
- Patch 4,5,10: set CLK_DIVIDER_ROUND_CLOSEST for pll dividers.
- Patch 6,11: Remove CLK_OPS_PARENT_ENABLE.
- Add Patch 12 and 13 to allow reparenting on enc and hdmi_tx.
- Link to v3: https://patch.msgid.link/20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr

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
Ronald Claveau (13):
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
      clk: meson: gxbb: allow reparenting of the CTS and HDMI TX muxes
      clk: meson: g12a: allow reparenting of the CTS and HDMI TX muxes

 drivers/clk/meson/clk-pll.c     |  52 ++++++++++++------
 drivers/clk/meson/clk-pll.h     |   5 ++
 drivers/clk/meson/g12a.c        |  75 +++++++++++++++++++++-----
 drivers/clk/meson/gxbb.c        | 115 +++++++++++++++++++++++++++++++---------
 drivers/clk/meson/vid-pll-div.c | 102 ++++++++++++++++++++++++++++++++++-
 drivers/clk/meson/vid-pll-div.h |   2 +
 6 files changed, 295 insertions(+), 56 deletions(-)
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


