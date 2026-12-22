Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972675;
	b=N39NfVqvl3Wifra3Qz0RzGUXomRkbfEoh65PyQvNDEZzeY1JOBNcNY9ADjQYkue5DWtt
	 kLydT4fJjM1IyClUTpYetHTJyiuxJKX1sFI5JVs3W31tmfBlajQNT6gvIpaeQ98H0ASVB
	 lRaFcSwUdXXXJT+aV17sqCZjMF4yWd0x5yz4nuove/qD/lrRf6R9VotAAPsgVuaiJ+TVB
	 HOjbm8aN6oEcelDR0PFXsyaUzWBm0z9thIivKvT0pdIzQ4pPJwddRK3LLIEuZMfijjyjd
	 X90egK1j1BqO1L6FnVa7GeqdLf1+Bapf6UjR4jXxHY7ZcIGYNJ71tUNC+w/RqYVE26w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7DMkATg1W/b1xgsh7peRVT1iXsIEfpo9NJc3tGwsIIQ=;
	b=m+V/P47dTorm2SymS+dkLX7/73AqTR44Yb3Ck7IYDvbzM1xg6N+82VlEcJEcGtWuyYs/
	 PHHp+kCitmvWMi4akUiyfteGzGJaR14/BD1e796GcLDf4H5xiUAQqMreSFK7Uf8lZs+9d
	 nbGAH/gOfKbfNEKaPb4dZ4wbYdvj343R1n7U32iTyqgwEetYUxplh3ciDIKAnwvUiAwAf
	 Cxh9vpl+pzxprHWiT8p7d1EM4s6KIJxZKhMbU3tZqzLSPrXSIO3KneMNqDGUUnyJ2BIc/
	 1pIolvH95T/Vx12EVJkYY+5L1qcE8OszBQbza/E5Fg7kSy6FBSUBZx0Y3q2dEOarUPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCsHVU8Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A901760A2610;
	Tue, 22 Dec 2026 20:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCsHVU8Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972675;
	b=qsBh6OBgf365orDLLkjYzxgAkxH+LFy/NGw3y8WiELkCAfSwu6gOJLMUjAmZddR9BglC
	 orAFnpaFv5p9wwXP46ZV/QBv10H/YqjaPclxEHP5azxrmAeOFhmX+a4vTBx1WQueni4DX
	 Y14Fd3CXqnujVn/OCHbqyxuogxp2EsUMdNDBdLP4q+GAoyP7Y7lQPfS3RrJPfV+TwAsNw
	 zaExq8lW8M4hyxaE8u4yuaeF9H8h63b6cTQ1U2mYN+WR8nKQVB+SL2ojrrymXJTzPuRMU
	 ykNzyQGqtywYVf5+pcV3U0HlwcIOLpFyq164bvXkjtmDKQ4u7mcRo+dhOaw4pvJEHVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7DMkATg1W/b1xgsh7peRVT1iXsIEfpo9NJc3tGwsIIQ=;
	b=CCqOOLWzcbs86WxSAEgP/YvgoNEyovZC2WSWvLvJI373lIfjo7SpzCQ7cbk+J7VWeV2j
	 8fRGbpILXhfzeufCxij8rW/Kc2qJWCLDQSrMJzPjW6D6eYzouBNhbtQEaOVkL0T3eTHsT
	 KvblleOJl1M3H+/Kvj/uK9SLczY1Ab5YOyPV97tZ6EYGKHWKDGDTxi0PpvwEoGoOZDfqS
	 HoEAUoEkh7heU4LzXlqM6tvvISs5tWg+V6wFlh6aRUVMG5Pk1pWcEf8JpGO1o7dfyBXqa
	 BbK5vRZIvrk0S08WFIgS6w1fUOxAsJ3p30Odec3C7I4uFKPje+wd4zhTNnEguUPLNvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 636051F00AEB;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972675;
	bh=7DMkATg1W/b1xgsh7peRVT1iXsIEfpo9NJc3tGwsIIQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FCsHVU8YdoKqvdaw0HwTvxxdIp9Rr/LlhpeRIFkPFmyjQp6xdFzYFfs9Y+fD2uAlv
	 +I2mkaIk8tf9HUOcQBiJjFKn1qb0eobzp+v/wS63PhGza/8/u6WKkZmEYoVWaBlc0g
	 4dhfjVHeSkovDM4TtF6nW/XYy2STjBsjNO9nP7458weDTzjzg5MacG96PSJ8C0hII8
	 v5DDeXuzyAXNc9ljjkomfefcbVA4MfQObaIb1NZ/RXF/QLZVP39OJQBlw9NUGopdXe
	 ZEeTHV/HB0DtLzA9ziASJQfQD1zSbUF7uX4rtilYpQ1QRyy3koAlKiCiy97s7Zvkel
	 lYaP5g0XkRMqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7FD456AF4;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:24 +0100
Subject: [PATCH RFT v4 12/13] clk: meson: gxbb: allow reparenting of the
 CTS and HDMI TX muxes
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
Message-Id: <20261222-aml_pll_clock-v4-12-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=J4444Y/q1PQ1JZCbx7TZj8RATeVp6sakQVnVk4Je2TY=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo92xjuIH55V4Xavs8TopuDWvZ49tBteLZdM1dnwWL
 it+V5XeUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEyE2ZyRYfPtXyWnXi3ffKrj
 wde3ksGNt+J2KX0R/qakf6hpz+elP9sYGfo/p21Qnl6c4NEeMi+CfzWPJOuxX4vCX7GGBM6ZbKa
 axQwA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

CLK_SET_RATE_NO_REPARENT prevents the CTS and HDMI TX muxes from
selecting another parent on a rate request, so the display driver
cannot get the divider it needs through clk_set_rate().

Drop the flag to let the clock framework select the parent whose rate
best matches the request.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 09850160d7a5..4301c2a23365 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -2491,7 +2491,7 @@ static struct clk_regmap gxbb_cts_encp_sel = {
 		.ops = &clk_regmap_mux_ops,
 		.parent_hws = gxbb_cts_parents,
 		.num_parents = ARRAY_SIZE(gxbb_cts_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -2592,7 +2592,7 @@ static struct clk_regmap gxbb_hdmi_tx_sel = {
 		 */
 		.parent_hws = gxbb_hdmi_tx_parents,
 		.num_parents = ARRAY_SIZE(gxbb_hdmi_tx_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1


