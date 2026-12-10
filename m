Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901981;
	b=nGBKZnPl80c5AvVieJ+PLBf0LBPiJLPDWY/4kwqfiHMM5UOmQKYFJEts9KpMjEyypYCw
	 oTQsr6CQgapqdgzd0UeQ+L59jSo6sH3ywKtS+XSl/uT3Xle44zen+UWTFJ89oqNTcn3NV
	 fFsRzQbgrENuLXtz7Fh6U3f+O+V7Oae2JzvnZnVVw0rDgl47FCrd/7VKZaIJH39ZagooI
	 aZCn8HScxfj1LEWUku7U13cn4ovdFJJwFLvGJ/AgZUCIXgzkrH4CXjT0OG3lORjkA8KZb
	 infv5KkXpguDuEsf3rlbrLSmx9pf18essMf9MEgkP9pQSfxx53zzMEnsARh5VsQUmYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901981;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=gVisRwOUfjc6GPnhOD7pBwmEtLiXsN3L13X/R6jUWguiuoQsxAKFpgm0E31dZBeOBUQH
	 H2a0z6LNpFLEazvHzZYF8YWAtyMwecJtBQGyBNchang2aNW69QBxF7PpcUpd86LYK3aQc
	 vtqkPL6uTNgianiAEmX0bt/4zrMcrlKCpoC+BglZngjIXSmmIadWoRaTlc/51jg/9JnaK
	 wHBfc6l+JmZt/MsWRYU+Y+qnCPV9I50Bx6t70atST1T+IVASm3zsUyHFMOL5MsfvDWUSE
	 aJx6gAU6lZriNFfOvydVg2DqmiuRoKlCQNPW4uVFGbqeArjmVWHkoCuzO+WV+Y6iZAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjWDcW5B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D69C606A69E;
	Thu, 10 Dec 2026 11:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjWDcW5B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901980;
	b=loSvgKEQUPQ0cD8fdnfDtM+TQTwLft3MEPnJB7AgAGTdI05W4xsHFfKvTOOuuWJPTYNc
	 BDqgEFhdnffsSVugPCWjB+m+GTGiKLV1SU4SMdQ/l/iwv8vfZGwWp3tEd2qazxXxIJLZW
	 LBiyNi6yp4nMkDjSpytyP4q2R/pxZ8twiX+3Tr4C+u5/mY1U0htBdZFskeFtDGACrW+u7
	 pQaYD5N8X3bTVPUcFMBF+J2A6MdbRYDFaLtpQ/3B1seNUfVrWMBJbbEmyT4AoyeK2KCef
	 L3gpPpQdcFVi9w5rT8a34Iw1B7fzchv6LXc3kCkra2j0cuaHnfsdNFlJKquhmClrgmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=09t0yfR5KhJ5ePuhVKdDf60LHPuzTndIJCe2F109MMvSjf0ks+188SU9BbBZnPEJJ54v
	 o9f507AxPYuHJdDK55HTOiZGKzWG4xNeI9ExkuujUwN8Elv4D7nLYM0Q+IfXfu0ZpZM4x
	 gYm8CxHYKiKa1Fv8LlFjzR25Wzvia0r2AYSh1N/fD/+TJIP9kWswcktdQwqXOC54f5+cm
	 xBBQCZYc0XdE+lwW08d8Dwseje1S43+F5fnHlnGbjjPr6bhiCIRIUq8+h3OvPsESoJ7i4
	 L3/2Eg8iZN2U2DJ8ACfm8UsNY8E94j4abhkPSxNhR87NDfvzNCyCo+3tG7tkCRN0rLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B5161F00A06;
	Thu, 10 Dec 2026 11:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901980;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bjWDcW5BcGLZQ/VlM3Xx6d3TnsXz2hCyTgixmenLRspWpxkeSfNJXWnGNyAiOuWk2
	 HtwALziSWrYe95cxw8AZ3E8TvnwuwoZgAMaQth9LXe3DrjK5eHWjG68jRORpBb8JvW
	 RRnpaDUalRJN3BsfkBochUYVl+mPvymGmcN9vxUxeMQQbpqTUMZPqucAwsfZLDU0HO
	 cdvjDnTadx6+7f8cv5ACZHSngxruMpQdLkHkefewqKIu6f+KbpEU/rI2CdV44yZjXo
	 s6eVQzYv6LqT0L4z/wZ6xGgp+72SJ1BrECjyA07MFucR2h/Mg4B8GPzKk9UeaN0PYn
	 HiIhsK//jxlBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A607D51F7B;
	Thu, 10 Dec 2026 11:26:15 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:38 +0800
Subject: [PATCH RFT v4 03/14] clk: meson: clk-regmap: Widen the divider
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
Message-Id: <20261210-meson_refactor_n-v4-3-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
In-Reply-To: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=717;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=p2fkHRsE0Mt3fdhEGoZf9FmF28YReulbanGT4yW9yo8=;
 b=Cab0STQ4+fywmbkY6ac4OZWq9V1fIeVUd1muTZcA5YylWd2lENkYaCXffcWEA/HqnOeuNXXbT
 D+GGI9bjuriCLNivceu4Bm7+PD4K+pLaG5JgvxbjaOXIeqdrAMja0pf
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


