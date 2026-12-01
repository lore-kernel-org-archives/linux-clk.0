Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115403;
	b=HTXf3Crk8Erdkp/5vuOhXl4izMpOrtZGUNARm0J1AZD3WvZdrTWb+WzGFKtKZ95fO7ju
	 YhyA+Lns8CBTfweRjVbK4ItKcfw4Noa6Q641ofMuVPuxTyN8V0bt9XGLLfRLZvhExVH3o
	 0s05VORX/l8sRp1JJlrTBz6bCePkz86s7MjvO1vwNiQQkqsi5tJUHj0qQfQbkzgPnf6y9
	 lfUejMjHtAFBiaBaGg9jdQR9k3XRh6hy/Kd1t2tZRFxzHRurDlRfdZpYXnnOhp98jCCQX
	 /4X1wDMtvzAd8keVNEJhrOvWM+tm4gTtON1zujzt5iw5xu4cu65ZqlulKWK6rGbp6RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115403;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=z+clfZujgDSzwVz7N9HQdWqIxTWHxqNoilcTuYNPkf9VTgUDOUAHRu+aowJsQRosOKgR
	 U5tS22T/xJS+fq4XD3AO5iKvPeNwd2Y4Bbnc0LbA0ynaDk1NfLmnDZo8uS8LB7lj3SXcu
	 WNB6psUmFP9rVHIvv9wrF2I3UqtaF+FyjmT9E3aRD1OnRicQdccl+Euob8Le7lkVUHU7v
	 7XfS8nnES56Yy0DXZOpt7ONJb9RzstncB30pMGuA0N0zAyD12TE6ItLkAyVDkgboyDgnb
	 Q94Jon0Lm81zyfmcBYe/FjZOghVPnRZUQXqorwCfZzPgGkBeJfYTbSJrdCTb3pujr5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmvvTQtA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498CB606A32E;
	Tue,  1 Dec 2026 08:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmvvTQtA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796115403;
	b=Sw+3r3BFuZBmRfEy6y8Cqx36HE5HIhohGGYFSgIXSAgud4GdvKFRilWNU+Eby5Q8q6Rl
	 GLQFfMIY04chDfz7L8ha3twTr3HxcK2HsIi1u2vuFC8O3IbvYEZC8ZlozbiZcw6xXJV9x
	 /z2URZt1Sl9xThMk/TrjkoGif0BUafWn5Sou5b7V4rBElxdPaj/Jx44LhrztWqR41nCtD
	 XZEaFFPyvDRFW/qt12k6/fW6XeAu+JSL5MKkXvGO0RJGJs54ekJs8Ip4qyYd14r0FQ527
	 PoOG8YAkcWTq/d52GpRGHd7tJQHJD7cyAXdpzxXqM1pNRmF2C1DlWjGNI1W05kFt5Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115403;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	b=0rzz3DDrEc1wNmgmObOF0H9+LtInQOgo0Ld09zwVPKE+L/WfGa02HJXhJDtUTIkNu6ef
	 p82CGUUIKM8E0z+06Lr2IGgumBZFPc6LALh2Ffl8f0QMdDUiJEPAoJGaFq3qTJTJBgxVi
	 mRLLYhYTzFJ/ApdaUOm96oiqOhSg684X+LsOM7gAcqmQP5MpDwXm9mbLjaY6E5YbL/iUC
	 TSQsye436JHuk24c4KtyhTOp8VJjIOtD69lYAuyC1zQ/h3+n3p15+ocFYOhmDJQgYlrqs
	 wbKXpSE/UAB+dYLrW1NvHYeIh+LiAOSr0jharlFupYpruW4SUOLzDHTlAdpQ1HtDkqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D79121F0089B;
	Tue,  1 Dec 2026 08:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115403;
	bh=d5DpdoJSrS3ePQeGNxGFQkiX+IUN/ZINyrTBC5ZdnEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CmvvTQtAyy/zG0g4CJ24SC+5LJoTODtPuQ75LLyhrFi6Yfl+mpJxGNSuhUKM0feDA
	 5siDsxGWDnAT1xVAUK8Clsu87stGkknVEW9OGmUAEY39rXRhJxsyoNGbk4eUf4w4Oj
	 hsAtD/Fh+Bmp3heBXMxiWc4vkncXFbbkHHnOjmZ5yOb4ZE2Kg0s+BFPFH/loXuZ4LU
	 Rj5fSdQskHTX5Mzlhvv0V+11SolV8n7HjQBvsdWqhhj+OUYDJQeV5ms+/cZ3m4m0X+
	 EkrpztgVh87GcEhV1hpGC0Acbx1xM/CqOJsR5zwRWefxc4aCPzPjmbmfax4B+Fj4nX
	 SCwAuEeLDGN6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6297E4EC86;
	Tue,  1 Dec 2026 08:56:41 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 16:56:15 +0800
Subject: [PATCH RFC RFT v3 02/13] clk: meson: clk-regmap: Widen the divider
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
Message-Id: <20261201-meson_refactor_n-v3-2-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
In-Reply-To: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796115398; l=717;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=p2fkHRsE0Mt3fdhEGoZf9FmF28YReulbanGT4yW9yo8=;
 b=sH1HCBqCItf7g5k08CkCD3rJKurphAssHIwBrGHEM0SduFROoBW037peZvH5a294+KmopoeYg
 86Y7VmEnOtQCmxdEy+lKrM6ztwRTjx5x1CJ+WTI8MXkYenu5cTigQUY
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


