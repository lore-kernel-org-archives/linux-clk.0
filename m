Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632968;
	b=mw1QFNnegQfk39fAj7CoF7ur3SEFlP7JYWWwkeJEYl4JthPYFTVOobaoB9bJ4ugGUwwK
	 mlEV6ddY7aVmTPCtNOGkFP4J6jJqjGkQJc/0xe8WEC3zyjq0kTD9tOmq4lvwQLS5hprKt
	 Wibqt+sD6j6fX8ep4bnvzMK3pv/RrKA6DI+Ykj7NV5J6/CIki92o5sMuZt6bpmiP5o6+H
	 uPVP1+1Yt/khi3PSkjd/zyeiDDnErHOi77enJQbQOAtpiX0UxHkJaymLovmE2J1cK524+
	 tJS7SgmNrH6tuPjNQgWwt5On7DkF5YiEAUAEBsdMcnSnMZaT6y+Pl8DKPElxnGAJz2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=oJfqDl83Y6e+ecn+XPkB8wwmwMXJnVoFCaRMohR/7gS/3H1U0xIEO144Mk5Ncbfhdb8H
	 gIjhaoTNG10uupQdwwphXXMFQjiNt0Suf9s7jW5wzPsVFmVkeq9SDV9evl02idxwho47V
	 SNNcYL3mQ4gq+5h1MSLmtX3diV1mBC12o5VOA1ppmCB3yVJUm+SCw8HGVnDQddSgaZqMh
	 0t6yaCW2uOiIU+VPINWy/0uoH+C37QG/HCXH2pVZPvqei7d3CYL7hO/eGLcdysKamSvSr
	 Q0oWvhERU75qq9B2pES3g5TtSxrAZeT29bLmXYqkTIhlG1Rk4QALym4fMeC5JJSt4qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJtQPUhn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F74606A684;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJtQPUhn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632968;
	b=XAeLg3AS1NO3Akeox8INhuFdT2d7Jl1CqmUwmL8iNW7ggRdaADTbHAi1S0ir0/WawVnF
	 NvWs5vjwDUY8V0H1xSdDCwx3xhmWKcvIYnW2pkW2Sl5f++dzEpV0f4ghRTcaC6EeltLhd
	 lKL82qowQXT1S7UYedB81CWvbtsQIKhdvRt1Fyk0yaUCFFpPnwuOSLjBUMPrIAJpSvg5Y
	 An0hkc6gvvNMyPrp74Zdc/V7axsdSBEwC7O1M4ksf8XLzJDpNgj4uXvS4RwMzjTCMJ74s
	 WWsROXUE7WDmeQL/vJxeGOzp2xrKtF1Uk0Ponik+VVLVWbCdjFpPJApxbfGGFqGa3aA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=G+cB19sQPH+1MoTOlB3lv0BqDjLIawy2TxixdWgbBcNyFrp9t2mG3fD978Txzp/yjNQl
	 iV4RIiBdj8z1jyrdTmf6xOpvqq6y3CI7aDe8f/YXprkN2Bdy9I1i7oalwy0DDcqcoOGpp
	 EmCtfHCmE0T6+8T07keIUISS/7hYz28BDUZEiuvQXVTzdu+TSmESj2tOwe1m/LsAh6EjX
	 fQIAtJJ/UJpP8Q4P42EiCwoHUdF7gDdg+ZCOTeu+2N8j15Lq2SBNhua983TdnXm9ZMBT0
	 UeLu3yDeLqzBllkp++V+Al1/e1VzJbURBPCWm65VKQOZFOh5U/GVhmJppXjabI4SM9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C8D51F000DE;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632968;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IJtQPUhnJPb6WRQhB3g4iMBoX/YsxAGw70ASzp8ev9sfDi8Kk1HtI0j117th+AqNt
	 hJE9OEno0ZlnjLaZDJXz1qHUwdu87SwAsP6Yry6EncnxNb/s4Ba3dtocdgny4CbzPn
	 fKByjlJjF7+vopW2YlkE3NNKdjZt+YVnXU1v15zWfuubcBQi/4ZRqk6dBbh2MtQQVH
	 50ZkgS1YNqS+u+DsOgsFSe6F69dR1xpsjcvkMR5l7MElYeSxJjwUqoCHwenD5TFqlO
	 P3LQB3kasa27sQ5ziBLBSIX9un/5IwoQR6ZO0FqTzZ06wkp94hYhCFROgL6RigGEHN
	 4EfuYZhWIdDTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1320858AF6;
	Wed, 30 Dec 2026 12:16:07 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:43 +0800
Subject: [PATCH RFT v5 04/16] clk: meson: clk-regmap: Widen the divider
 flags to 16 bits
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
Message-Id: <20261230-meson_refactor_n-v5-4-d2400c9284d9@amlogic.com>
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
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=717;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=p2fkHRsE0Mt3fdhEGoZf9FmF28YReulbanGT4yW9yo8=;
 b=T3Pj+kKmqayldOB8nLJzT3YAmng2rJ0InWbtDwO0z9i3o/A3s4IcEebIdj9jRhFZ/0TeTH3Sv
 jtuxHrwJ/POBfd++GgPhBx1bjRq5fTZywMIq7LsuMWTXZux5lYk+e5/
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

The common clock framework gained CLK_DIVIDER_INVALID_ZERO (BIT(9)),
so the divider flags no longer fit in the u8 field of struct
clk_regmap_div_data.

Widen the divider flags to u16.

Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/clk-regmap.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/meson/clk-regmap.h b/drivers/clk/meson/clk-regmap.h
index 8e5c39b023e1..ee2a4b3408f0 100644
--- a/drivers/clk/meson/clk-regmap.h
+++ b/drivers/clk/meson/clk-regmap.h
@@ -75,7 +75,7 @@ struct clk_regmap_div_data {
 	unsigned int	offset;
 	u8		shift;
 	u8		width;
-	u8		flags;
+	u16		flags;
 	const struct clk_div_table	*table;
 };
 

-- 
2.47.1


