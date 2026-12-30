Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632968;
	b=da9SjMsmZNTJbh3jYPpofMwn+5bF/kK0LJXlrfSMyalS6D3CSGatJN8RIQHkl5Tfpdo6
	 GLYJzPuosNLfCgi8XbfLIhvya7XY02FpMHwbOTn1itLlQxMrQQYWRGv3uGrjpY12hDSuv
	 memG4n1Jh0Q/zJr5a5nRsJj2f2PkQYRQryQTHBMkX71dULgXoploiGikP/oaaf1XLosI7
	 2LuTtAEM/78JPLukr1SJ06xcRIunJrxJDma2Cm+fCv2rsymTg8GIPZceFQKn3dY1Prwcl
	 5vW581ydI3ZQjhfSnDYrkMIQmL2YyUGz4qdL+PdjXV5u3/j5XH8igxnhQaegtHU2fXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F4/ZFa6ud+gj0okKoUIb85RYDVDf+sEQ4twlMsy2ZGU=;
	b=ROfsNLpczMEdXpgwCuIvGR1QZ6QPoeYhYNtY3P2NNzidMTctv5FHzMoSDTFbIXa6dHF0
	 B9oXIT/6wDkUniVdB/sHpnRE+ntONuKujjqHYcPLVA/snKPh8lB2vLiW+NC5V+XQ8rlsf
	 Sa35fP+r+KnEWDo2nvVagbSb8FMosLJdjQvcn5DKrQeDwtkNG6xm2n0N5G3IHYWxxr/2m
	 WIEas5B4wLdxqj4+n3NSWCt+zcSERGQeq/6X0EeEFA11Vk2k+UtBeWzStTRjuRDDuChK1
	 L0zNJwgyfvTVIAu6L+OniJVXHx6SZrSGiIBRZ1evsebum/h6v05kMssUfwRWfcWrmJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOuWDAJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B721606A696;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOuWDAJW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632968;
	b=IixqBmkLSsnSDZ5Grs/Bp2aoZP889BbdzcWrL5VYH2Vh6LkumGp80jJLWp5XVcL2L/J5
	 ScPHIMeNg+dkl1AmrZCmxfRHrRQ7i/wS6whOjlV7wz7y/sXlWtW5dbfQfzxL7PN4aTRnW
	 HWcRZhcRVk7sm5lAm1+4dRhhFXcbhOqO+99hIC6ATHZJ7flsC7vmBBySxaFftVtHHRUtF
	 1EXhAEC308kBqA+er4JrZxmRTv5O+87M6dTiZ49ywnX4QmauTrIEB/J7jGVSkBxydeANp
	 MwpLkanawblJia88kpmSL0ZzG5x9ivNJq3HpB1aVsxLIRCp3b2F7Xxic/kaL/5zZY3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F4/ZFa6ud+gj0okKoUIb85RYDVDf+sEQ4twlMsy2ZGU=;
	b=i6kl/aGfJDdXejQBxP9wlw4xPWQ+I0cSopGBukdnwtzAumhq4lYIe4VM79fxBPXBbjkX
	 dWDlE6fmvWFnD12RT/f9BP/7x/7gVIJrN+Kkevl5QVcfqO8Fnst6yn9FjJTbYe7hrqazq
	 ryTxD2N8DTP8lIxEhkHjNA3dZ9/G7tN5sFAv5g/N8eJjdhqqAvEOs12Iw1MoPn4d/OBvG
	 YSLLHMer0btzGPq5PaRs69hcmrj7ROv9A9J4MrZcictB6a3uOy7gmZOvsyGjUDAG+rslY
	 vd61NowiTGTkS/r3HTMjUYvq8sljunSOIs8iz6sJ6GiSOrFWyk3Y6BApwp4XypWaGQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03F851F000E4;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632968;
	bh=F4/ZFa6ud+gj0okKoUIb85RYDVDf+sEQ4twlMsy2ZGU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cOuWDAJWU6JpdiuI9nFsQZlwFLzhs8Sx+DV7DHMD6SHIuMFavd5E7dmP2qMlF/MT8
	 DmqGpxxBcfAqLHPesQWdTOEgK4WwD1dOz1o65Z9+1bLX+BzqZKjW81Komk+PPjDl1z
	 3J7JAhgDdYZHLI0XR1TQqc+/RhTY+eYJYk9Xyz/8UopaHdV85ou/Axbqn1yw+NJW4q
	 pGUn4vquIiKXaZYR1BctMaUq9+cu5qUcAoEEhXbC9ruIK1o2RjkQgW5AQT08iJFZvj
	 lrY0NLLbpEpyEL4wty5il1QZf0BvJxbYWSiJi8WmJtCOSWd0i97Rq7NfQpDjtC6PMB
	 oE8Jd0WOZM+7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8188A58AEE;
	Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:41 +0800
Subject: [PATCH RFT v5 02/16] clk: divider: Reject a zero rate in
 divider_get_val()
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
Message-Id: <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
In-Reply-To: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=1461;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=dAyM87bMWo4tfL/+dd4rEto82y3wpqNGn8LS4wEMG0k=;
 b=GsRY/llc0awHOgkIHgWnX8/UWa2R4PFyG+vnPee7Z2C7XOWqbauCr6v+p6pE63MhnLSDcjhVf
 HsZjWlmyggIBcBcnv8vEZ5EwN2r3Op02cK/0KjLE1K1YsGAGOEfwfsO
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() computes the divisor with
DIV_ROUND_UP_ULL(parent_rate, rate) without checking rate. A zero rate
divides by zero: on architectures where the division traps this is an
oops, and where it returns zero, _is_valid_div() accepts the value when
the clock has no table and is not CLK_DIVIDER_POWER_OF_TWO, so a bogus
divisor is programmed.

A zero rate can reach the set_rate() callback through the rate
propagation: clk_calc_subtree() stores the recalc_rate() result of every
child in child->new_rate, and clk_change_rate() calls set_rate() with
that value, even when it is zero.

This is also needed by the next patch, which makes a divider report 0 Hz.

Return -EINVAL when rate is zero.

Fixes: 9d9f78ed9af0 ("clk: basic clock hardware types")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-260948@kernel.org/
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/clk-divider.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
index 731eb00f7bed..a7b752934935 100644
--- a/drivers/clk/clk-divider.c
+++ b/drivers/clk/clk-divider.c
@@ -436,6 +436,9 @@ int divider_get_val(unsigned long rate, unsigned long parent_rate,
 {
 	unsigned int div, value;
 
+	if (!rate)
+		return -EINVAL;
+
 	div = DIV_ROUND_UP_ULL((u64)parent_rate, rate);
 
 	if (!_is_valid_div(table, div, flags))

-- 
2.47.1


