Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305173;
	b=aWoIgCDwvMEa/9EMKGcxZwKFe+XBva9WZCOJAFOcImKjX0kRctsYoZC9IhP6LG5QNgZY
	 IcKbWJpNCfKhwAg4kpPxqHbBsfOdiv3/ZG2W8HW7XW52R9umTTWmuqchrLSyTkGmcmrER
	 59lxJ/yLPaqdFeYtqgR1LGjItL5fBcU/jewNjmxIpPFaVJ2lr49xGWSoApJ5zjbG5V/UR
	 ReaFxnVWdMx/4ZgOxws7zUo9FpTQqK0NqTs9zwfkggFMgrFtFjLEQlQtBs+muYGrsNWHD
	 MV77Mukk8qSNsDoxoND/IFK0T+dem5wADy0TUpGsGbffE57zf3/wBhxes2h3X8/du+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305173;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=lewZRhBQuvy7h3ZaZqBkx/aps3/hYM+oT71cGdMMu0c=;
	b=GgzMKOQ/NV1dsJ07DEX3AJNfK5SDRXXhh06AXsJkyVLAchGBQil+7sOeI9mTJ/ksept6
	 QaRbys/jux4dQ3YKm+ea6INkLtlDOo5AXK/o71ybcnTopqxNI6g61tBnTa2tin960pMlu
	 0ZNYr9uuJ+0ZKfpo2zZn0w8KFuggIXZDuPS0FpH4HAwVXfaD1uwrmXnYr+QILmI00CNTM
	 Lm0yStoNXT4ic9Va4h/ULLRxPPrgFlMYnqoVV0jsYXuVRdLarkHXZflnPBzpXkd7ANIEl
	 hg2utpXgGYNBHU/urZ3uV01WopR4r5c3E9qaCFMgF0OHt9sDip3dnlKlYDvkBRoqMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USMjV0Mh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F407D606A322;
	Thu,  3 Dec 2026 13:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USMjV0Mh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A461F0089F;
	Thu,  3 Dec 2026 13:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305172;
	bh=lewZRhBQuvy7h3ZaZqBkx/aps3/hYM+oT71cGdMMu0c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=USMjV0MhhmrXsdKVwqu4ngz8VTy3c+GX4ZMATsXplAzbx13b3P6h4kRNVVja4GM7Q
	 yxaABvoAxCn3XfSr4DEOjN9/qUHquXaXkrCbQObUt+/ew7PkdZxXAiRW2ww0e/YNPo
	 8sYZCLrV2WnMl6luzviQysV9eejQqi6lpv7PCOJ+ZtetKXZdD8tyiNi6+yM2wOICgf
	 slAjHgS65CO5YWv6dMC55BT0+xmuXsI/8WLVr5IGtTk2LgrwgnUgnsJFG5guT0WJ15
	 4qdggjF/gozg7t5azi5pfzBvwdzMRLG0q5EZwHD243mlHaAfRCSMSuqhGKDPlNgAjX
	 YDiaqH2bNmnKw==
From: Chen-Yu Tsai <wens@kernel.org>
To: sboyd@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130132638.83998-1-hppiscas@163.com>
References: <20261130132638.83998-1-hppiscas@163.com>
Subject: Re: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Message-Id: <179630517089.293011.6161361219781610073.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:30 +0800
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
X-Mailer: b4 0.14.2

On Mon, 30 Nov 2026 21:26:38 +0800, Pengpeng Hou wrote:
> ccu-sun8i-r40.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: r40: select REGMAP_MMIO
      https://git.kernel.org/sunxi/linux/c/aa3df0c1a1c5

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

