Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108114;
	b=awtJBPPJO5RSkCYbAzsjMYbt0dDa+NbXWQgNGCFm0DIZIk1dxI2EBkzjOen8WM1Bz4Xv
	 WNO7t7VquViYejBuFyqohPAqEK3WmuOPMfiKQv/93j+WP65/Knt6/rxR89mQhwPxVMCXp
	 tZqeNMwXHwXsdrU0nqf1EEqmEwGxnxfg93G3o63yCq1er3SHNNwPQe7oUBlwIMCwtsHrW
	 sHCiDFsDL1q4EyJTjW9+xxnFh1LrHAezD0k1JaVkkodQaUQXRXTtrVn5l8BvkJI8JY0ob
	 eOfvjWd/y+7WNU3+XzYxRLGsdOMDw9dv5xMMOmACh9xUHz+LHuBF3bWSUiPwSaMKrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108114;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=einj3F09gjEWIYxIduJGsW88jTYKZs5Clxu01DYKyRs=;
	b=5B52juuXd3n4ipyVK6EdPwGkL8N4WH/04XzANPq0Jxvhy9m/zp/rxYVevx0e8OZSSs65
	 b+uaXYpsMnxyeBl/pFdK0jPewajtpJwPDD7Bw3vi+lBlwU3hqN0/Yz/67P8k9cv2jbeZA
	 PGWu1Ps2bOdaSa0GdsDjTLfUqDMBxn4PLUBT+/aedpg+/ynLPeZkkOIe4oeXclBnfMunP
	 /J4sn7jSuQsg7uDyLvn7LrscmmiMzD5457oyAaKwOvubif7hH29U+xSrSEZpEy43b2V7N
	 ZE+xPbpW4O0h7ryinCpZhD+/8urF6VBVKqEJPzX4m4uSztnanYPsTg8+A+3BNKG9X9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4o4PipK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFF5606A31A;
	Thu, 24 Dec 2026 10:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4o4PipK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D911F000D9;
	Thu, 24 Dec 2026 10:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108114;
	bh=einj3F09gjEWIYxIduJGsW88jTYKZs5Clxu01DYKyRs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E4o4PipK+nwjyvWKhLDbvsxPGtiovR99AfDqC4LChsRXSTykkNG4XgAd7GpjRf9ys
	 /GAOi5M122eKqqzX4ShEG4v8h01PXgsmNphRdlr1jk2/B8eOdCW3JXqpLT+nXgojps
	 s8lT3n25WLSFDaRCvVd9+YH5wjTDxowX6sjr5OtcSf8Uy5RkS1N38umaZQlhm0HddT
	 JlqRgdybcBFgnWBVQpcWOYdnIZ4Cr3psAH8USqlr4e1CBq0OhB3GavF9dcy+7S+jSk
	 qwOAeuUfel2W5Kl+Uo4FAXk1d/DO1w7xMJ+/Fc892kCSMtyIR50suR9zCZHcX9sjbf
	 MCCMr3/+C3jAg==
Date: Thu, 24 Dec 2026 11:28:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	linux-arm-msm@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-clk@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE
 clocks to GCC
Message-ID: <20261224-translucent-spider-of-imagination-fed5a0@quoll>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
 <20261222213001.1600696-4-julius@bairaktaris.de>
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
In-Reply-To: <20261222213001.1600696-4-julius@bairaktaris.de>


On Tue, 22 Dec 2026 22:30:01 +0100, Julius Bairaktaris wrote:
> GCC finds the PIPE clocks of the two USB3 PHYs by their global names.
> Pass them as inputs instead, like those of the PCIe PHYs.
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  arch/arm64/boot/dts/qcom/ipq8074.dtsi | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




