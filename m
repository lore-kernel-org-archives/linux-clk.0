Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059650;
	b=Kak5Y5d1YoNflLT2qSGvsA3S1xFmzOCff90sgA+nnUaSpnIGKPnLs7xXLZqphv48CgmQ
	 atvzH0386+KXdVSHGXcnVs7fmdmZeAClM0pZjSpRa/2UZ0iQX/L9r/0kTk7rNpwF3i5En
	 nvCWPlt806b+/TNzz2lzEEB4r7kv8UVADig9Z2Jcn2V+/jdsQOzNYfM46WzU888GMzUqK
	 1wAsUYcUuVz/zt7JdULuLSY2nleV7XEF0Qh0Yamtc/st6AzU5jy9lgW+fuCBi8j5KA0Mu
	 +wRoBLOZbcffaiX71JIlVQXJIm1j7VmjJNI2LZUOBbCcqDF4g/72vp7dZsczlGBwG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059650;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4UOcZpkIrbsEZeEF6n4giL74i+KCTe/GgTo7PWMq74A=;
	b=UYhbvIJxV2a57Y+D0fviQwi4NhuFIQ9e0hldLLvoza/z5rIk2CmUV0H28K3mXR8sm2jm
	 nb9npjGlr4gP+5fF2FEPuIr20pA3vPGDq/akb6zHekjYn7r58vPPEa+sbQhSr0Sa2UhwU
	 yhvftJ1odtKZlVvOg2Ae3g1cC+q78pcOTVFUGFwn5htQP1Z0gtVdyT2IeJviltIaCRxp2
	 LsRSMcvM0/CfM8VepeT9UJYDqvRCXOZZiyeVuJ64GAhqBCl2fgNU6qLfzozoDiW/dQOA4
	 sJMUex5QHqNv38SwdIy/JyPPYczU53Ow+ieVcAZOVHXXr5MdflN2j9D/rORe3UIXxbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c4PAa/MK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB97606A331
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 17:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4PAa/MK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2FC1F000C1;
	Mon, 30 Nov 2026 17:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059650;
	bh=4UOcZpkIrbsEZeEF6n4giL74i+KCTe/GgTo7PWMq74A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=c4PAa/MKmb/zVIecyjiONU2BAkyE51o1bFOF4+mpzO4uN3zF2uMT0GqRruHGtn4SZ
	 n2FmcTWKcHwaDLoLXfVKc3wbD6iom/rqN2808rPDquQZsh37kzNRkdI4G2wAtvBx1Z
	 X67DLVehXVf0IgacLRuP3MS8C45eIwf5WJxNXLNiGpjT4ceShv4Ol5rmSoF8vNRpXz
	 X6iBcUWnMiG5dxyoZ/eOA92jTa8Q8jGSZ7UytbZ1/XJ0Cu4mX778piDVoAtoAvHOxy
	 JwCkLpI8BeRmG5ABdge9hEdv0wAUvmhlm/Kag+xjt8HNMUo8Tufmu4UoRo/zz9wiBT
	 04Yq9lYRTdWUA==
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
Subject: Re: [PATCH 1/2] clk: bcm2835: aux: Fix potential use-after-free on
 unbind
From: Brian Masney <masneyb@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 florian.fainelli@broadcom.com, rjui@broadcom.com, sbranden@broadcom.com, 
 mturquette@baylibre.com, eric@anholt.net, swarren@wwwdotorg.org, 
 bcm-kernel-feedback-list@broadcom.com, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-f81b700d6c-u05-1@mail.sdu.edu.cn>
References: <20261128-f81b700d6c-u05-0@mail.sdu.edu.cn>
 <20261128-f81b700d6c-u05-1@mail.sdu.edu.cn>
Date: Mon, 30 Nov 2026 12:27:24 -0500
Message-Id: <179605964441.299249.16951058560089097644.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1286; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=hkUUwAqX1ntROxYdOTIcpNQyDH0ti/SH1Ac2vyNyPRI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5N/7VO97hMXnLJceC+6HZ/O9tZPJm1t0XnbWzc6O4w
 uxNSv4CHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExk8nNGhomKx81vZ/e3XRB7
 r3Na6cnSRbZZPEcTb7B4p1feuqWwRJ6RobXbYze70uSPfRUuR9k5O0z37F/XP/mO7PZc5iVnbpo
 4cgMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Guangshuo,

> The OF clock provider remains registered when the driver is unbound,
> although its onecell data is released by devres. A later clock lookup
> can access that freed data.
> 
> Manage the provider so it is removed before its data is released.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 5e63dcc74b30 ("clk: bcm2835: Add a driver for the auxiliary peripheral clock gates.")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/bcm/clk-bcm2835-aux.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/clk/bcm/clk-bcm2835-aux.c b/drivers/clk/bcm/clk-bcm2835-aux.c
> index 0fafa5cba442..8cba5cbff1d2 100644
> --- a/drivers/clk/bcm/clk-bcm2835-aux.c
> +++ b/drivers/clk/bcm/clk-bcm2835-aux.c
> @@ -48,8 +48,7 @@ static int bcm2835_aux_clk_probe(struct platform_device *pdev)
>  	onecell->hws[BCM2835_AUX_CLOCK_SPI2] =
>  		clk_hw_register_gate(dev, "aux_spi2", parent, 0, gate, 2, 0, NULL);

This just happens to be another spot that's not freed. Either, convert
this (plus the other callers) to use the devm_ variant, or set
'suppress_bind_attrs = true' since this is a builtin_platform_driver.

Brian

-- 
Brian Masney <masneyb@kernel.org>
