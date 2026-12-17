Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492187;
	b=sfcENQT9t2z/5WRjyF+sncqqMxLkb/fGfAfyFEmueUoAeCMB5Te2bqQ+1pbqqEAHlAHq
	 IjsiUDnF2J0vOmqKtTMTLGwlw4rR1Ipr1jxE4pjUC1/Kdl3s+ZHzrAwMgAg0b+yWsSrLt
	 qnFJQYc/YdFJEDUh32/qOPOlIdmeIcbywCGhktLxHpJ09yeh056fZAI2so0BsU0vTREom
	 Gqj5sOgWI1F8Fw+uH9aT9pmAcu9p87c4ewxk835QAM0Gcsi3jOK+rGtf3ji6EdFVc+NSs
	 SlTeZ4/e1lLCwrvwmPqBQ15/PCAmcpVULI7JAiekaJysMrOWB8P/q3985OS+ZVuc/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IdxwUi+roDEoNBWtXG95jIctihW161boJ+GCKMDN0FU=;
	b=eN8SWrA4DkPsVtczRtZa7WG7GFdgBoxXqLmlQW+jxoBFwlbejnEAU/nRpLr7EeG+xS5F
	 J+w0qk/i/LrLhQghd8aasjjGhEO5JgYoWPjO9tG7uvrn4Fa8PUKrdcheE8/CcFfI7Z+hJ
	 EECfQ5ApGnwbS+I18AgCSZIyJzh3fd3iZYQI5C4FDLyVWBMNkK5Y0gQn2MhZF2Ij4n9wL
	 VqN2ZHP7+OvaE8nriqBdcA7hfVKiPgRsYjcN1Np5zSw1AILCIGCdgluRnldVmFYJ7x37J
	 XEWcvpRWO0SqnDLfX5J6Pzpv/cS074JPQ0gxiUe2Ns8wGkZZeNr08F7tTKNM4OwTzDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ou+1Y2Ev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BC6606A32C;
	Thu, 17 Dec 2026 07:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ou+1Y2Ev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BBE31F00936;
	Thu, 17 Dec 2026 07:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492187;
	bh=IdxwUi+roDEoNBWtXG95jIctihW161boJ+GCKMDN0FU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ou+1Y2EvPm1+G6waeFVO6J605QOxHQyUBboIpmXjOMHUVwnR9xNxWkOfzQWfG8GbD
	 9mZM8HUcodq8zv7TejtSKsscAtiMT1x+fSyuhIH55tnJEkd145pzp0Rtck6Wp9hJ8P
	 yRrsPBt79EtGDcCJKvF8QxoaIl7NkDTR8EP3V+iJN5cmVs4kvt2H7m1/YVTsPy0Z6q
	 /6ya489zAhaDKwMsCaewGMOajwqEVP+RArL2dsE9bLNnfuYGRi9PxLbPkP18z+aw8e
	 ixZAsTTKR1YQ6ilRW7bZ9Rtn43OTyCahJyWuFTjGElIZPBeNgufe0Y5MCoOIw2BqRf
	 nicbkCAPefKmg==
Date: Thu, 17 Dec 2026 08:23:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Richard Cochran <richardcochran@gmail.com>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH 3/4] dt-bindings: clock: qcom: document the Seca
 South-East Global Clock Controller
Message-ID: <20261217-roaring-porcelain-pug-6dac9c@quoll>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
 <20261215-seca-gcc-segcc-v1-3-005852d6ae90@oss.qualcomm.com>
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
In-Reply-To: <20261215-seca-gcc-segcc-v1-3-005852d6ae90@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 04:18:21PM +0100, Bartosz Golaszewski wrote:
> The South-East module of the Global Clock Controller on Qualcomm Seca
> provides the EMAC, GP and TSCSS clocks, power domains and resets. Add a
> devicetree binding describing it.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/clock/qcom,seca-segcc.yaml | 57 ++++++++++++++++++
>  include/dt-bindings/clock/qcom,seca-segcc.h        | 68 ++++++++++++++++++++++
>  2 files changed, 125 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

