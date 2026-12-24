Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108960;
	b=L6TB1B7t8X9v9gAEIiV5p1qQzLI8NQe0RW9ihZsATQzsvuEq2PNIxea/tzkeGqk6C+s+
	 qhjWUD+JxnkmiwzmWe+bh8Fg1kzJG5lTTrz9oKUThbDj3ugRtWslv1pIrTK5sA644yXQU
	 dcIpjOqAwY0QxebmnF/GhKhHZ+suLO26VgTacBvJoFAdYpatp1Kq0bNYzLGAu7OwyNQu5
	 4HXVSm25M38Vz8/3FpllSVAy+nEfBg1kAHXBqg7kH8FnlUQ3VyPymybKlALMF3UIQqM1L
	 GaK+LGxfuK/aHwNICN0WxRPkdsJXbUHN7sjEuzwRAC5huq+Yk7N/dJr/pL4zJ8rpQfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pzJB5wVoyW+8nXGm0BsF166hs9HkN9BStgbTJKum7w8=;
	b=XLjjwv/CER2giBL2VNl5nS2V40jx/X3K9pAduZn2CdwWLTErazB/iQsrN2yeVyNjHcyF
	 8U4WP6G7tjmz2bbZLMhF2/IDz8r8SGCasXT5ktwfGH2ftBcz1HVktxmKsFKf9Rbh8tvhu
	 5+luUmbXUmr2F1ObzBVfDjflPA4bUx7/z8Kn0xt13AEiK8PANvv0HDoO8BX0vP1MMkPKB
	 74+X6EUGPrss6T0Q2rOIUEpQKfPBtde1UYleV0PPJom5m6hrU6eN4TM4sJ9DGWl/bLmX7
	 jIAhnx9KaDF7qVy3NHm9NX0rGPNgSP1SxXgeYWchvtvUDR8Vc40paq+BI6JotB+ovhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDwgTgyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BCA606A31A;
	Thu, 24 Dec 2026 10:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDwgTgyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394CE1F000D9;
	Thu, 24 Dec 2026 10:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108960;
	bh=pzJB5wVoyW+8nXGm0BsF166hs9HkN9BStgbTJKum7w8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YDwgTgypXxAxl45RVORDDkU+n1Tm2GJKx/T7Bk02S0M/0ou0Judq0hymHtgAH6v5R
	 6xKJHLlzOkEU8xXHf9LhMwUZQLTEDyouxeaDzC60yHKtFLFvHvIvRKQ6FgsT9w1UNX
	 gFG70DAQTb5eMz+1eIlrezgafO9hr7N8on/jV5tFImX8dXc+WHoaOCjMs3ROseDCKm
	 3fQdUqexnK1l4Lriu+MY/S2WWQr7CYkVo3g/0OSGtCKb5p9szD4PGFMm3gkGwyczyZ
	 cNG5DhZwa4HzDaU/9eepdePZQIhKw6bV/KuUShoWzH4DsPlwP3g4Opwnbr76r/Nb1g
	 w5QwZ+B3jNxBA==
Date: Thu, 24 Dec 2026 11:42:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Jacky Chou <jacky_chou@aspeedtech.com>, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Message-ID: <20261224-memorable-numbat-of-drama-f90683@quoll>
References: <20261222205600.1-1-william@wkennington.com>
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
In-Reply-To: <20261222205600.1-1-william@wkennington.com>

On Wed, Dec 23, 2026 at 05:02:12AM +0000, William A. Kennington III wrote:
> According to the AST2600 datasheet (SCU040 Reset Control Set Register #1),
> the PCIe reset output and output-enable bit assignments are:
>   - bit 21: PCIe device PERST# output enable (active-high OE)
>   - bit 20: PCIe device PERST# output control
>   - bit 19: PCIe RC SSPRST# output enable (active-high OE)
>   - bit 18: PCIe RC SSPRST# output control
> 
> Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
> output-control (*_O) and output-enable (*_OEN) bit numbers and named the
> active-high output-enable bits *_OEN.
> drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already programs SCU040 bit 19
> as the PCIERC1 output-enable bit, while
> Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml uses
> ASPEED_RESET_PCIE_RC_O for PERST# reset control. With the swapped values,
> any DTS referencing ASPEED_RESET_PCIE_RC_O (19) toggles the pinmux
> output-enable bit instead of the reset output bit (18), breaking PCIe RC
> reset on hardware.
> 
> Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and

These are not bit numbers but ABI. You need to fix your drivers.

> ASPEED_RESET_PCIE_RC_O (18), and replace the misnamed *_OEN macros with
> active-high ASPEED_RESET_PCIE_DEV_OE (21) and ASPEED_RESET_PCIE_RC_OE
> (19).
> 
> ABI impact rationale:
> - Pre-compiled binary DTBs are unaffected because
>   drivers/clk/aspeed/clk-ast2600.c maps numeric reset IDs directly 1:1
>   to SCU040 bits without referencing these macros.
> - No in-tree DTS or C driver currently references these four macros.
> - External or out-of-tree DTS files rebuilding against this header that
>   referenced *_O for PERST# previously compiled the wrong hardware bit
>   (OE instead of reset output) and are fixed by the corrected numbering.
> - The *_OEN names are intentionally removed rather than retained as
>   aliases for bits 21/19: aliasing *_OEN to flipped numeric values would
>   silently break any out-of-tree DTS that worked around the swapped 2019
>   header via *_OEN (20/18), whereas removal forces a loud compile-time
>   error so affected consumers are audited.
> 
> Tested on real Aspeed AST2600 hardware with PCIe root complex enabled:
> verified live DT reset cells (18/20), PCIe RC link up, and downstream
> NIC traffic passing with 0 errors.
> 
> Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  include/dt-bindings/clock/ast2600-clock.h | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/include/dt-bindings/clock/ast2600-clock.h b/include/dt-bindings/clock/ast2600-clock.h
> index f60fff261130e..262b98a5a869e 100644
> --- a/include/dt-bindings/clock/ast2600-clock.h
> +++ b/include/dt-bindings/clock/ast2600-clock.h
> @@ -118,10 +118,10 @@
>  #define ASPEED_RESET_DEV_MCTP		24
>  #define ASPEED_RESET_RC_MCTP		23
>  #define ASPEED_RESET_JTAG_MASTER	22
> -#define ASPEED_RESET_PCIE_DEV_O		21
> -#define ASPEED_RESET_PCIE_DEV_OEN	20
> -#define ASPEED_RESET_PCIE_RC_O		19
> -#define ASPEED_RESET_PCIE_RC_OEN	18
> +#define ASPEED_RESET_PCIE_DEV_OE	21

And where do you update any users of this? If there are no users, that's
not even a binding.

Best regards,
Krzysztof

