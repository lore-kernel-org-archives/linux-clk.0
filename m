Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104957;
	b=WxvCFh6WLCscSL8xydPMxrs75F/xiT8yEOqGxIxAinXCu1u94u5TXtZNVWDCrvD78djT
	 MojY77Dmh5PIk51oCT/Q1z/xF3H3amchvdRYlxUW0JiNdXP+rInOn4cDQ6Q3CMLfzifgF
	 AB445VYGg5lBZp38Y2Dr9eyFl9lZgns8Kwjpw959JAuzLytyNLjdZQuUa/wZG04Pa7w7j
	 vJbqXS5XkF59iqAAcm3Nsr5VwCQlnwG/RY5ZBWFEuHjV86w1QUsCLuL4QYaP7GhEFG9vI
	 JQvvY3PXjoO6ywxi4b2ykGUPDreJpmH2LeRspvzueenLw9qRb0ERYeiLZbITm7hbq6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104957;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fTQFprBArgEL8YVZJjrtj2gMfbtYoR6a5atkXT0+ttA=;
	b=QGNa96euwjHzH0LGsrX3x45aJQ3tBiy+eT6pLIGgGra6M7L5x+jNt9ZhBUOxo5AztGtT
	 WSRt86rB0FcmJwSBh5TDjhZ0l5amG9r2MsVqHI3Z89b3ccRfck2cpqLOm8IzQs46Qsoxs
	 SFheyczDO8Y/DplLQshMafuLZNOZKfBmV5MxE9wSJObXj3YroWo+7RGhc+wXHlXhrNU9X
	 vRxNryxl5UhfRfLutPAbiLrQSyr/OSJqAx8iOlD8QZlNt+42eYRTbFtvm7vHNqR+dxkEn
	 60KBmBn81R8SkOdRJtnIAZUo5vAvaKGigQ1NU0COzqGWDVxh3BeXLGLUwTlY/ESA8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBoSULSn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C1B606A31A;
	Tue,  1 Dec 2026 06:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBoSULSn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5491F00897;
	Tue,  1 Dec 2026 06:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104957;
	bh=fTQFprBArgEL8YVZJjrtj2gMfbtYoR6a5atkXT0+ttA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IBoSULSnhTAPICMfviGX9lkXjbU1zwpCAo3lygx0F+pMvfza7TR/gYL/So1JtvTw1
	 Jh+egs03OO9MkeFTIPw62btcJDpdCttq/uQvuGT1HJBkm4mn7ZPSHi/TgNORyNpzAs
	 ShEPk7Wfo+O+Re21urEyV92SsmnolTNVGq27yoPSKu3LwaDXW1ajFQsmEnkhBH/kRf
	 sLVBHr4vUnhGfFdgDh0kBHge/4Bt+UlqJnMP/AStDNsGlkyV120/cfpP4PXjWSXeCQ
	 rDru1NJmpK70eqOjxns/jP9dyKSnKiPWnoKPYkRq5yZhudL6og1Z/wMZkVxG3GKHN9
	 FhBV4KYQpWXeA==
Date: Tue, 1 Dec 2026 07:02:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: arm: stm32: Add clock inputs to
 STM32MP2 SYSCFG
Message-ID: <20261201-great-chubby-baboon-8cdc9d@quoll>
References: <20261124-ups_mp25_clk_syscfg-v4-0-894d95dffec4@foss.st.com>
 <20261124-ups_mp25_clk_syscfg-v4-1-894d95dffec4@foss.st.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124-ups_mp25_clk_syscfg-v4-1-894d95dffec4@foss.st.com>

On Tue, Nov 24, 2026 at 02:41:07PM +0100, Gabriel Fernandez wrote:
> The SYSCFG of the STM32MP23x and STM32MP25x SoCs is the provider of the
> LTDC pixel clock, which it selects in its DISPLAYCLKCR register among
> the LTDC kernel clock, the LVDS PHY pixel clock and the DSI PHY byte
> lane clock.
> 
> This clock is only used on STM32MP235 and STM32MP255, which have the
> LVDS and the DSI: the LTDC of STM32MP231/233 and STM32MP251/253 takes
> the LTDC kernel clock directly. As the SYSCFG compatibles are shared by
> all the SoCs of a family, add the "st,stm32mp235-syscfg" and
> "st,stm32mp255-syscfg" compatibles, with the family ones as fallback, as
> done for the LVDS of these SoCs.
> 
> Describe the three inputs of the mux with the clocks and clock-names
> properties, required with these compatibles only. The existing
> devicetrees thus remain valid.
> 
> The LTDC kernel clock comes first: the SYSCFG node being a syscon, the
> syscon core takes its first clock as the clock of the SYSCFG registers,
> and the RCC always provides this one, while the LVDS may be disabled,
> which would defer all the SYSCFG users.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
>  .../bindings/arm/stm32/st,stm32-syscon.yaml        | 40 +++++++++++++++++++++-
>  1 file changed, 39 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

