Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680667;
	b=39jbcKBQ3bE0XdU6L1LApEcqltBI5Matq9pAbQZUajIpBiv/a6Y2KpLdiqhwLVvH0X2z
	 S16QG29bPLgH1zh4YmeBIlyC4UCrXC0Bye4JozSsobDBK5NPJZ5AYZEg3L+quh7oL2DK5
	 XzWLoJQoPEfvtoWPcTo3BSNyy2PhAlYmuqP1bjmBpJ+JYhfRCW9FDdIdqchOP4EDDmTqS
	 39+T42WX36SMdguag7Tcnk6Hzm3Hpp9FxkEMhlJRvvjpPkZdbLfCchoDKPUxXMwFibUrq
	 AApX5niMv4XkC2uMELSTWLzcEM8pq251zxq3h2exco4y2XXQr6Vr1brC37t/UYPhhhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680667;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=LMd4XQXn0Kc+VdqXrPWdgkU+nnGWA/A7wlKMFgXGinQ=;
	b=wjCOVe1jic5JLJGtWVOtn9i09lWYvE1ON58G7ECtNDW0A0DShL0PIqNSjAPbWY7mRQaf
	 hNFnBb0Q3RLjTkvCkA9eLfECf9O5E7WP1R2dbdzmYLI6/r0SWv+Ida48+8nS5ZJgcMd+9
	 KpIsoVVGqhnSsLzGMxojtOX65+2ZSBK92ik0HpmM5TlESQ2ulRykrv3KAm5a4X9mYQ5wY
	 ZNJyfLuIdI+/moowlizkifZSqImDm+k7YX/MPM0JOY1Z72DJ70qCIuibnTL+IUbcpdWwG
	 HgRfmVczbzeFXbhg6No/T7eYVEWKswuYAkxfTtvjyfTcu4WAreO6UFig6riCfQsi+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timsurber.de;
	spf=pass smtp.mailfrom=timsurber.de;
	dkim=pass header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=IfNnuvd3;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BCB60A261D;
	Mon,  7 Dec 2026 21:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BCB60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=timsurber.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timsurber.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=IfNnuvd3
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jjwv44hngz8v5n;
	Mon, 07 Dec 2026 22:57:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
	s=MBO0001; t=1796680656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LMd4XQXn0Kc+VdqXrPWdgkU+nnGWA/A7wlKMFgXGinQ=;
	b=IfNnuvd3c5v7uoNDPBmYsL4h/HbM+o6OZ/OdSKI98U+OGhfW/XlT0VG2xmKYKIMLL3X3KK
	YedCJURQY+VBvXN516smw2Ua2bUP5OcgI4hYn9inpDRHD/PQGlbgO9ym4p/5wKdYsJtcZ8
	etAT5j/ZXppVajhWMRf+IDA1/MyXWvMeOi4hbC9BVPHiMhww3hRvkydO3WS3pOokp0n9io
	wT4ggKCKVt31iLvQ4UY03q45S4gwdQ+PT+oHFWBro4nDnuojM37e24xw7/I1tRKRxjxDdM
	TUZN4uEbFSakewlShgczk4pgoJgN3nzz8CN+dUJEyhUKRy7J5wU50BJ8kYIjvA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Tim Surber <me@timsurber.de>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Elaine Zhang <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent rate
Date: Mon,  7 Dec 2026 22:57:17 +0100
Message-ID: <20261207215723.847452-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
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
X-Rspamd-Queue-Id: 4jjwv44hngz8v5n

All RK3588 audio fractional dividers except clk_i2s5_8ch_tx_frac and
clk_i2s6_8ch_rx_frac are registered with CLK_SET_RATE_PARENT. Without
it, the divider cannot raise the rate of its *_src parent again once the
parent has been lowered, so e.g. 176.4 kHz playback on HDMI0 after a
192 kHz stream runs at about 54% speed.

Add CLK_SET_RATE_PARENT to both dividers, as on all other RK3588 I2S
and SPDIF fractional dividers and in the vendor kernel.

Fixes: f1c506d152ff ("clk: rockchip: add clock controller for the RK3588")
Signed-off-by: Tim Surber <me@timsurber.de>
---
Changes in v2:
- Shorten the commit message; move the reproducer, test results and
  vendor kernel links below the cut line
- Link to v1: https://lore.kernel.org/linux-rockchip/20261111220656.3603628-1-me@timsurber.de/

On RK3588, 176.4 kHz playback on HDMI0 runs at about 54% speed if it
follows a 192 kHz stream. The 24.576 MHz MCLK for 192 kHz is an integer
divisor of AUPLL (786.432 MHz / 32), so the mux selects
clk_i2s5_8ch_tx_src directly and sets its divider to 32. For 176.4 kHz
the mux switches to the fractional divider.
rockchip_fractional_approximation() sees that the parent is less than
20 times the requested rate and computes m/n against AUPLL, but without
CLK_SET_RATE_PARENT the parent stays at 24.576 MHz. The divider is
programmed with m/n = 147/160, which it cannot produce.

Reproducer, on any RK3588 board with HDMI0 audio enabled and a sink
that accepts 192 and 176.4 kHz LPCM:

  aplay -q -D hw:HDMI0 -t raw -f S16_LE -c 2 -r 192000 -d 1 /dev/zero
  time aplay -q -D hw:HDMI0 -t raw -f S16_LE -c 2 -r 176400 -d 2 /dev/zero

On linux-rockchip for-next the second command takes 3.7 s instead of
2.0 s, and clk_i2s5_8ch_tx_src stays at 24.576 MHz.

Tested on a FriendlyElec CM3588 NAS with HDMI0 cabled into its HDMI
receiver, the receiver's EDID advertising 192 and 176.4 kHz.

With the patch the 32 to 192 kHz rates still play at their nominal
rate, and a frame counter played at 176.4 kHz after a 192 kHz stream
was captured bit-exact by the HDMI receiver. I2S6 RX is not used on
this board and was not tested.

Vendor kernel, which sets the flag on both dividers:

  https://github.com/rockchip-linux/kernel/blob/470f9dccbdc42e7b8a824d0a5c5640a10e9457d2/drivers/clk/rockchip/clk-rk3588.c#L2037
  https://github.com/rockchip-linux/kernel/blob/470f9dccbdc42e7b8a824d0a5c5640a10e9457d2/drivers/clk/rockchip/clk-rk3588.c#L2055

 drivers/clk/rockchip/clk-rk3588.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/rockchip/clk-rk3588.c b/drivers/clk/rockchip/clk-rk3588.c
index 24baa0ef9..63aeeb501 100644
--- a/drivers/clk/rockchip/clk-rk3588.c
+++ b/drivers/clk/rockchip/clk-rk3588.c
@@ -2024,7 +2024,8 @@ static struct rockchip_clk_branch rk3588_early_clk_branches[] __initdata = {
 	COMPOSITE(CLK_I2S5_8CH_TX_SRC, "clk_i2s5_8ch_tx_src", gpll_aupll_p, 0,
 			RK3588_CLKSEL_CON(140), 10, 1, MFLAGS, 5, 5, DFLAGS,
 			RK3588_CLKGATE_CON(62), 6, GFLAGS),
-	COMPOSITE_FRACMUX(CLK_I2S5_8CH_TX_FRAC, "clk_i2s5_8ch_tx_frac", "clk_i2s5_8ch_tx_src", 0,
+	COMPOSITE_FRACMUX(CLK_I2S5_8CH_TX_FRAC, "clk_i2s5_8ch_tx_frac", "clk_i2s5_8ch_tx_src",
+			CLK_SET_RATE_PARENT,
 			RK3588_CLKSEL_CON(141), 0,
 			RK3588_CLKGATE_CON(62), 7, GFLAGS,
 			&rk3588_i2s5_8ch_tx_fracmux),
@@ -2043,7 +2044,8 @@ static struct rockchip_clk_branch rk3588_early_clk_branches[] __initdata = {
 	COMPOSITE(CLK_I2S6_8CH_RX_SRC, "clk_i2s6_8ch_rx_src", gpll_aupll_p, 0,
 			RK3588_CLKSEL_CON(146), 7, 1, MFLAGS, 2, 5, DFLAGS,
 			RK3588_CLKGATE_CON(63), 0, GFLAGS),
-	COMPOSITE_FRACMUX(CLK_I2S6_8CH_RX_FRAC, "clk_i2s6_8ch_rx_frac", "clk_i2s6_8ch_rx_src", 0,
+	COMPOSITE_FRACMUX(CLK_I2S6_8CH_RX_FRAC, "clk_i2s6_8ch_rx_frac", "clk_i2s6_8ch_rx_src",
+			CLK_SET_RATE_PARENT,
 			RK3588_CLKSEL_CON(147), 0,
 			RK3588_CLKGATE_CON(63), 1, GFLAGS,
 			&rk3588_i2s6_8ch_rx_fracmux),

base-commit: c3baae5f1a15645cddadcb2b9abddef5df291f59
-- 
2.55.0

