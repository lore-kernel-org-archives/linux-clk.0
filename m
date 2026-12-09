Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804853;
	b=SFNH5VMuRxK94jO+m3Crpwu0UOobjJjwmMIWjdvFEWETtpv5IwbGN0KETcCevWxu5e5b
	 4tnOl7W7tGOBniRFpWEYfyCnkL3qBqdYjHsoVMHajVLOQmAMEFc0UC+4FhwemEcaisnL0
	 SCxFWj0C8VwfT0S7ReB3nVQKug7QoOuw9Sp7VhTtIQaGE23WB2TXA6pTit7KyGU/VrLqb
	 NXRqQ8yIueMexpWaNu7GymmZEbarffhopqIe61mmfc8FRVdoePnOknamkD0LLQy4Pb+oC
	 4jiGOCMeveNHOf2Oy7LcTawVpzcRqPl+/5lzNDahFBzu5b0S+7PEP2tjJufmEi9fPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IwNYrl0l/K5wkaj7EkOZStEmfHmM+usqqhOSx745VP8=;
	b=4NFy7Mbo9tc5z9H+Nsd7G0nforV90pmgQ/Huk130a12PdhkAWwtSJIr77p3T5LNSQEEE
	 Y6RjL2Qx0oiZ4lYkugYAplXnWyteDhZXldof2QApDgOvV2MhDjeQAiR5l4rZTYfLL38Dv
	 ArZ5AWa2l2GElaH2NoryQtU7fkznReRe3GB3gNnZ07ohUuGzR40aYuu22uv4nsoXYF7ik
	 zI6Q+ez1BK2Ez7Hmh+AvJzNMV8KsiBtYbeJBXUMoYfO8PMZEe9uaiMvtWB6XSh/RSE+tv
	 qGRqkOsZXb2zPWrpuHeqgnoYf7serIztHpms9flRr32aQ2G8WjAe6E72H85wQkpCn2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hajpLGn7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBEE606A32D;
	Wed,  9 Dec 2026 08:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hajpLGn7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E021F0092B;
	Wed,  9 Dec 2026 08:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804853;
	bh=IwNYrl0l/K5wkaj7EkOZStEmfHmM+usqqhOSx745VP8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hajpLGn7+8U9Hpd6YKO9cNwiycV+WMR2kCdymg74oSrfMoP1tyDVwEzAGdYyRP9iU
	 mW8LI+XndzvD6CLLt/snwn1EJV/oxzUjCyBWfVIUGd1Iy6v/bRxz295vbZ7msY1OBt
	 bZOA1SJ4MgcNvj3Ad3jjL3RAYQHaFh3oSA3R+LKICekIUabOLX3ZBjDyV0ylJaD0rZ
	 NYIiHTMIiBelJYjs2mSZ+WxXFFsYqLK5qb8+8bow5yQAVAQL5wT1Gv+uE0V6HFpsNl
	 vWFwmSpJEtxfDMu8uXjgg7bwPCjbhJKGGtw0HXwQbb4DxQkBJZOwCGxeSK9ZvNt1CR
	 HCijjAEjHJQvg==
Date: Wed, 9 Dec 2026 09:27:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
Message-ID: <20261209-micro-heron-of-chaos-ef19ca@quoll>
References: <20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org>
 <20261208-topic-sm8650-el2-clks-v3-1-04b203eaaed8@linaro.org>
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
In-Reply-To: <20261208-topic-sm8650-el2-clks-v3-1-04b203eaaed8@linaro.org>

On Tue, Dec 08, 2026 at 12:25:03PM +0100, Neil Armstrong wrote:
> The SM8650 LPASS HM, core, audio and AON clock controllers need to be
> described to drive audio from Linux without the ADSP firmware.
> 
> Document these clock controllers and add their clock & power domain ids.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

You have a few Sashiko comments which should be addressed.

Best regards,
Krzysztof

