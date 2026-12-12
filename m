Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108354;
	b=3BS/3DqYyiAie5QPS7alG9t8lRLxBEqWGOk/VItAK9PhTH/UB4U8il+EkjFmKLmss+Yu
	 yqZPkcjJdSyf9G4obMDSQmEvzvrtTODfygFK7ScnZfEEeNk0UTvvMFDinz8tcR6gu6PaA
	 Abjswk9y193HM47dkNc1lluUCo/ywbaXmln/UtnXEUO8ZDvEmjt1KxtpsyujunZ1piC77
	 v48Pov16ZR2FttdcskCrop0lWvHdK2hR5YcSOKRi5mSUC5+K3nfPxk+pndJYbknVpnOwb
	 /LHms/yN80qkllzE0xNXYUEXWOQVjBroN0IlOvy9axc5C38aepVXDpPclgToM7jCmfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108354;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	b=M1Dzne85aE/U6tEJi0nDo3+Gl/NBsOHNWO7HcsFVUD84cyzIrmyp1tZCWOdRgF0/DB5o
	 hslN2tw8DUcHuwf66tdpzxtM7DoLo0fIj7h5KGOElAC2elK2EQXVfEEhV+vt0bQg4hB/R
	 N4m+8tbU9sltrVICc1nKOZpQOQcRIr6Zf52ePm0gDKsJDyqgeQ5bcqUOVG1GkSEUIg7Sm
	 0UkYBrT6Dgeo+ss8c9Kau9I5MODFHdMAuKBNLJqxBQs6Zip8adtyFg9Nux5qkhncGIGbw
	 KS0YVn2JEt3AtW6WHVvwE2mU+tx8G07dQE6mNJsnVcpag2Gwj8xfmZOa1/nTzSG3Gqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZA/yewvW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90379606A31A;
	Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA/yewvW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108354;
	b=fO67xfJj5qD1XcSYQQtT+3fcw6vZqExJJAOnXGZXCcqBhwHEIpw0Dtkjy4Bc1nYIMcnm
	 SCpU5/ZbMvjHXJ+hyi3uM2Wiph8ORuO/PWbk4r15/5Y2e4G6gufyWHXW8QeqtFDj01gW8
	 UK5U+XLTh53rF7Mat2mKAGKQ1z1x7fO0DgoQvEZDeWL5lUNSXHOtrkwCjp1DTVwElkKte
	 NbXDqqww65+WjlNONOtzJbWcJPhofjPSNv64dJyUSQ5uxygTbHVX6V/n018qLIfv50k3j
	 VGrrRYaoBH2MjiIw0gBOHkRu0/KVL7q3Ka+W9gL0YCmUEvZVdtWGA9jFBjsREv6OPjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108354;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	b=WmfnD3NybMT1xaQmdw2aRloLnojJ934kji6AP4O5/X66kBJviVOKwDI/VnxGVloM2E3Q
	 QAjrkVV7EuqUt6pF0ZOs/FiVit7wLtVpHSKMWWLoeqcvCOwfAOAtOpNTIBGdV61d54VzA
	 zWb56T+Lk+A8oxHI3gaTg+Dflx4fHFlXR5EZJULESOWjghLaGpQyC86QjNoPHM/Xm8QHT
	 iCfvDnWS6CUm9za4xFrSQq7Z/EzfbJ0YkJkito4yEFX27Ajo1aCh/9ZwJTgmbWpS+6NMM
	 kVaXHXdASMPtUnBRNGJOo1JixWAtogaWejI9WPe9ROEFshkHeNclGPN352B80ZgiXzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D02011F01562;
	Sat, 12 Dec 2026 20:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108354;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZA/yewvWKUFgq9QzckU3FD7tBts6lutxHKQjAhDsJHkqj/G0lZqaZZC+6fj4Dh1fc
	 yWiphxwferRmiMN3Qea5Sh7FGQeZRcDAWg1LYwC458On0XT52W+rmc7pY+0kw5Vp/C
	 ZPYyioBLkKJ1HR8hvz8C6iijy46AooCnXeNpSoQwsIna4VRKhmhll50nC/62Y49cjr
	 JK4tP6yyMrPS9xQx84sZk1eZfiEe51l1GBf9tkbPk2WTs0gYYB9/u+DqVKgsl9tJzx
	 N5WKc7rgji7O+eujOP7nX9jhyMrJP0WTGiVkRfcongCmUzEg6EzklevuTf3XwEmS5p
	 KtMTgt8HowmCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57D085306B;
	Sat, 12 Dec 2026 20:45:53 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:44:58 +0100
Subject: [PATCH RFC/RFT v2 01/18] clk: meson: g12a: fix hdmi_pll_dco
 fractional width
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
Message-Id: <20261212-aml_pll_clock-v2-1-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=/298bio2MkNIAcqIjaB76uUw6lNn5vvuaNPWlc4p/3o=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspqzmTU/3ZsW+4fWc2fmr4rvvpBuJb6bKHlSc0pLDY
 9y85QF3RykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRd90M/53Tr61asW7xWseV
 M0rv73wQvmqz4Y1D84uVdf5eLo9lmpzC8L/+0OzrMfnsHDfSD32pdGW6praA/yWD6/RrGwJ9y+b
 +XMUJAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On the G12A SoC family, PLL fractional parameters use 17 useful bits
(with a 2^17 = 131072 denominator, matching HDMI_FRAC_MAX_G12A in
meson_vclk). While fixed_pll_dco, gp0_pll_dco, and hifi_pll_dco all
properly define a fractional width of 17 bits, hdmi_pll_dco was
mistakenly configured with a width of 16 bits.

This causes clk-pll to compute the fractional multiplier with a 2^16
denominator instead of 2^17, and masks out bit 16 when reading or
writing HHI_HDMI_PLL_CNTL1.

Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 10e45e639b20..667ae27dcadc 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -866,7 +866,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		.frac = {
 			.reg_off = HHI_HDMI_PLL_CNTL1,
 			.shift   = 0,
-			.width   = 16,
+			.width   = 17,
 		},
 		.l = {
 			.reg_off = HHI_HDMI_PLL_CNTL0,

-- 
2.56.1


