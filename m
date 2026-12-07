Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626880;
	b=NRCbysxohATlAFqJ7k84vGNa+7FK46KVE2oTdEXChsEVXGH2zgXblPEuY29ekcOrzlZm
	 2pvNpw56G28JyKtFHHhjhaLkmIPGdZAtMSVgUcYC6K1ofeJGKp4SD2DZI7uqObbLEdPFT
	 3WoBFYbVWtFnslQK3di22JRHtWJFx3Qjq7Oyutv7E7rbt7MyVSSe21fFqav+gQQCkYOys
	 tmfO8h9S7vyGlJabef+epa+4PdrYhgEYjiPWKcSUNIMNYlpV3PWBl/qIGletTSz8Pt9a3
	 qlGlrjWoBzX2CSoyF6HqxPSCL7XcQn3OEZNAAGHtkX5afLJkekfDOru/KqjcALzrU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626880;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4m4/zDrN+3OfjjgixOAlqrG9fzOzjys9RX7KnS23Sb8=;
	b=stdMc7rVeRBGg/2UFjNgquZGLm0YAF+bOQNQb7i95LeNUnptQsjNZOo35o/5dPQKi9E8
	 r1djv6iHiTwARz48Pl9rWeSwQJW1zbpu9/zVLX+qKi1R2NldSwJ95zhjx3TQwv49qr1ud
	 yLHjGx4PkkDmCP1ckwRWoxPf59yhmLXkifyhaUQl3W0jTPcvaPgZ26ZiUjbMfi7v/TybY
	 poV7s+8TgocmpX8C1eSA+iZEOM+5MDBehWGW+HbJArJOchdr3QLSUzrfE18jfaO3FkO84
	 IcPvwF28rpkE9Ig+0p5qTEAdo72MRLPSGUg6GabyYK7WkVwBLL9oV52oFbtMbVgjT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grimler.se;
	spf=pass smtp.mailfrom=grimler.se;
	dkim=pass header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=RqKa48ws;
	arc=none smtp.remote-ip=91.218.175.9
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57821606A31D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 07:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57821606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=grimler.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grimler.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=RqKa48ws
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6UftrOGE5qMkDabUZURl/8YvssUMKC1B1Tore5pQlxc=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796626875; v=1; x=1797231675;
 b=RqKa48wsUD/ixRM1R4bs4on8poGm82dPvm0LHQaUCLm+oKvjbaRL2VitPaNKkLIc0cCGH/p/
 RSjL4ccDpgIkpxboHDwsLFw20pO70nzCWtF6kX9ZeQZPmG3mlN20UewBXa2qXAfNHSV6s4u5Ub0
 1aH1zGYC2D5mtVq0wRh7z74Y=
X-Envelope-To: linux-clk@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 0ce2c4235d41bcb1;
	Mon, 07 Dec 2026 07:01:15 +0000
X-Mizu-Trace-ID: 0ce2c4235d41bcb1
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 08:01:12 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] clk: samsung: exynos5250: Ignore trustzone clocks
Message-ID: <20261207070112.GA19324@localhost>
References: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>

Hi Lukas,

On Sat, Nov 28, 2026 at 04:00:14PM +0100, Lukas Timmermann wrote:
> Add flags to keep the trustzone related clocks enabled on exynos5250
> devices during suspend. This fixes a crash for manta boards when trying
> to suspend to ram.

Could you please add information about the crash to the commit
message? Did the error(s) happen occasionally on suspend, or every
time?

Have you investigated whether all 10 clocks are necessary to fix your
errors?

Best regards,
Henrik Grimler

> This fix is based on the exynos5433 clock driver.
> 
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
>  drivers/clk/samsung/clk-exynos5250.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/clk/samsung/clk-exynos5250.c b/drivers/clk/samsung/clk-exynos5250.c
> index 802300c945a9..3bf0876bbb2d 100644
> --- a/drivers/clk/samsung/clk-exynos5250.c
> +++ b/drivers/clk/samsung/clk-exynos5250.c
> @@ -614,16 +614,26 @@ static const struct samsung_gate_clock exynos5250_gate_clks[] __initconst = {
>  			GATE_IP_PERIS, 4, CLK_IGNORE_UNUSED, 0),
>  	GATE(CLK_CMU_MEM, "cmu_mem", "div_aclk66",
>  			GATE_IP_PERIS, 5, CLK_IGNORE_UNUSED, 0),
> -	GATE(CLK_TZPC0, "tzpc0", "div_aclk66", GATE_IP_PERIS, 6, 0, 0),
> -	GATE(CLK_TZPC1, "tzpc1", "div_aclk66", GATE_IP_PERIS, 7, 0, 0),
> -	GATE(CLK_TZPC2, "tzpc2", "div_aclk66", GATE_IP_PERIS, 8, 0, 0),
> -	GATE(CLK_TZPC3, "tzpc3", "div_aclk66", GATE_IP_PERIS, 9, 0, 0),
> -	GATE(CLK_TZPC4, "tzpc4", "div_aclk66", GATE_IP_PERIS, 10, 0, 0),
> -	GATE(CLK_TZPC5, "tzpc5", "div_aclk66", GATE_IP_PERIS, 11, 0, 0),
> -	GATE(CLK_TZPC6, "tzpc6", "div_aclk66", GATE_IP_PERIS, 12, 0, 0),
> -	GATE(CLK_TZPC7, "tzpc7", "div_aclk66", GATE_IP_PERIS, 13, 0, 0),
> -	GATE(CLK_TZPC8, "tzpc8", "div_aclk66", GATE_IP_PERIS, 14, 0, 0),
> -	GATE(CLK_TZPC9, "tzpc9", "div_aclk66", GATE_IP_PERIS, 15, 0, 0),
> +	GATE(CLK_TZPC0, "tzpc0", "div_aclk66", GATE_IP_PERIS, 6,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC1, "tzpc1", "div_aclk66", GATE_IP_PERIS, 7,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC2, "tzpc2", "div_aclk66", GATE_IP_PERIS, 8,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC3, "tzpc3", "div_aclk66", GATE_IP_PERIS, 9,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC4, "tzpc4", "div_aclk66", GATE_IP_PERIS, 10,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC5, "tzpc5", "div_aclk66", GATE_IP_PERIS, 11,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC6, "tzpc6", "div_aclk66", GATE_IP_PERIS, 12,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC7, "tzpc7", "div_aclk66", GATE_IP_PERIS, 13,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC8, "tzpc8", "div_aclk66", GATE_IP_PERIS, 14,
> +			CLK_IGNORE_UNUSED, 0),
> +	GATE(CLK_TZPC9, "tzpc9", "div_aclk66", GATE_IP_PERIS, 15,
> +			CLK_IGNORE_UNUSED, 0),
>  	GATE(CLK_HDMI_CEC, "hdmi_cec", "div_aclk66", GATE_IP_PERIS, 16, 0, 0),
>  	GATE(CLK_MCT, "mct", "div_aclk66", GATE_IP_PERIS, 18, 0, 0),
>  	GATE(CLK_WDT, "wdt", "div_aclk66", GATE_IP_PERIS, 19, 0, 0),
> 
> ---
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> change-id: 20261128-exynos5250-clk-tzpc-fix-b55da723eee7
> 
> Best regards,
> --  
> Lukas Timmermann <foss@timmermann.space>
> 
> 
