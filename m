Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141077;
	b=G11tFytyDwuA5ugDyR8o5IAjRPJscB8J9yQIZtxA6qICEAF8fu5bXKiNRJ8pq1V33eBs
	 dpUl3TpjTSB6N1vA3NMzs0NvNhZYVlFy4JLfIvzwk6GLTGP4ans7hcGB2cxeeys8VmJBM
	 2hYPu7+KnjiWZ5P0Gkqk6ZWiydihP5+mFGcUFBXD3kY/4jvTxFf/6hlv8pQm0tx9BGzZK
	 HhuNl0ptzasOBVOFAEHuVNXFhDFkJnwTG6MS6bTbJb+HZDt8MjbqpBDzcRwpknfdjD+0y
	 eWDeC4MvZt6VjfomxWTbHar3zn/Sou8AHXM07SzAfTsLT3+NHtX3qvEdxkYhn7GVduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141077;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xBpMZao5hhBu365/Q5bdz1rAqtCgHVlDb2uWVfjzNCY=;
	b=Vdvpeu6/1D22ID+hXrSfU42DGEFvCsb+xs+BSSZ51D1mjmNKgIeunynW5CK6eWJ+ZKuK
	 wCvEbHKm+ae9uyJbFm2G32cI5M/3ImzfojWiZ/xmDq7IKVaUugpNiBOSihdZjC9KwxAst
	 BxtSbAk4tcw5z96DkSDBBeISN3HWgj2WaD4oMbT/YLhbZVPBSI8nLYl88bQQ0cWxplYMM
	 1gZnIC4c3m2PRfuswSEGuNDSEg0Rwj3plDUfrhApGuWnc7/EKWS3NH+bVrocSpkNNZ/ci
	 Mo1w6qHwfdbCYt7dJDN+W3Is0yCyrKbtRtze8mkUZM3F9AhGN9Zy1qidy9zVbVxN3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKukFpAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A89606A32E;
	Tue,  1 Dec 2026 16:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKukFpAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B051F00926;
	Tue,  1 Dec 2026 16:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141077;
	bh=xBpMZao5hhBu365/Q5bdz1rAqtCgHVlDb2uWVfjzNCY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=aKukFpAlFyXq34aFK7UXFWx/UiFEMxxAHygCanaGH/H4cnAReSC9wOKVMpMrxOPnC
	 9fQUadpfQEzNmuUGgrDVDrymrdCUJclu5yzOLskeLiiyAVXwo1mSxjPR2WrADnP30z
	 RzeUljLoqt2I79LCYKh+JpnvlBhK0r+WHFeJLDB1Rov4uf0u9HDF/zc/wkWd03KcHl
	 JUseLhPy2Sbec9uyXWS1QBVuMcglJ6PTNP0UlNU7RQ7WlN0DFuChRovtlTz8MtnFvk
	 +TZ0DVot+BstxoEGurzJcP5quUcIIJvtLQSsiKYxx9e8GstS6M3KV28lEn9bXG7hhW
	 P7Coje5XH00kA==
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
Subject: Re: [PATCH v5 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
From: Brian Masney <masneyb@kernel.org>
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Christophe Roullier <christophe.roullier@foss.st.com>, 
 amelie.delaunay@foss.st.com, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
References: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
Date: Tue, 01 Dec 2026 11:04:21 -0500
Message-Id: <179614106114.410917.589914279362224901.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2401; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=JuUOAM0n1YJsM9VCvH7vhn24o3Ejsm8qJz4vIDiL2eA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5PrCdPJOfMaVb7LD+to9t6w9sY3FjZzb6tvqtSVlZw
 P1dhdeed5SyMIhxMciKKbIsyTUqiEhdZXvvjiYLzBxWJpAhDFycAjCR7NWMDM/6E3TnvrFslZxY
 8D+r4mS04BGJTNEz6cvWsnavm3kneBsjw5lv+/JzIy/OuFVXurrf0CjRmJ9NWeSj7+Pas2/Or7W
 uZwEA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
> SYSCFG DISPLAYCLKCR register among the LTDC kernel clock (RGB output),
> the LVDS PHY pixel clock (reset value) and the DSI PHY byte lane clock.
> The SYSCFG node is already described as the provider of this clock, used
> as the LTDC "ref" clock, but no driver registers it, so the RGB output
> can't be used.
> 
> This series adds a clock driver for this mux. It is based on the RFC
> sent by Dario [1] and on the driver delivered in the ST downstream
> kernel.
> 
> The SYSCFG node remains the clock provider ('#clock-cells = <0>'), and
> the inputs of the mux are described by its "clocks" property. They are
> only described on STM32MP235 and STM32MP255, which have the LVDS and the
> DSI and whose LTDC uses this clock, with new SoC specific SYSCFG
> compatibles. As the SYSCFG node is bound to the STM32MP2 SYSCFG driver,
> the clock driver is an auxiliary driver, whose device is created by the
> SYSCFG driver. The LTDC "ref" clock is left unchanged.
> 
> As the SYSCFG node is a syscon, the syscon core attaches its first
> clock to the SYSCFG regmap, i.e. the LTDC kernel clock on STM32MP235 and
> STM32MP255: this clock is kept prepared, with its parents, and enabled
> around each register access. The SYSCFG registers don't need it, but
> this has no functional impact. The LTDC kernel clock is listed first as
> it is always provided by the RCC, while the LVDS may be disabled, which
> would defer all the SYSCFG users.
> 
> v3 avoided this by registering the SYSCFG regmap from the SYSCFG
> driver, but the syscon users could create it before, all the more as
> fw_devlink defers the SYSCFG probe until its clocks are available. As
> doing it reliably would require an early initcall, this patch is
> dropped. Please let me know if you would prefer this approach.
> 
> Changes compared to the RFC [1]:
> - parents described by clocks/clock-names instead of global names
> - auxiliary device created on STM32MP23x too
> - SoC devicetrees updated, Engicam board patches dropped
> 
> [1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacchi@amarulasolutions.com/
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>

What's the merge strategy for this? Does it all need to go in together?

Brian

-- 
Brian Masney <masneyb@kernel.org>
