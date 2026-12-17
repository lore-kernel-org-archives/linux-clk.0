Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492154;
	b=tSfmrueYrAlTy0KMpaBkejQbJvwbBBv4qhvvTqOZV2lILe6wj5bfuTn51Zi24TSP2iML
	 9/doL5KKuA6ejylU47fX8/b5DXG/XXGtI2yz0hYVVBrugm9ZzIu5abgAi7ECQM2P7mlEs
	 ESriApQPQFr4k8XCO5eGFNREGvRAAZT9UzYAmH70fdgGleaMlPalbV0xfrUYjtntOdUtP
	 9LdWlP1BEvNwPDyVqQflUCgIU1pCUR7A47KoZZuxHUrqE1iqv+P4NEpfIfIbUXSMYAdut
	 1SOE1PTTkf5r1Pnqo6k+XURmm3nT881YJy1KGSg5dCwio8p8Uu0qb1rvLGG4nRGmExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492154;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WraYqfO02IxMRrHZAS7Tz97grc5qPO7iAD6RyGwVX5s=;
	b=0mzucEkb4VceNVtlu3UNOwY2AeEjUO2BfyT050ce5aeQMCUZV7i6DTj99DbUTO/kWG3p
	 3SPRv98oKMG1S/nrop6EgIjSF34LKKJegYS0geWWRPe0xyegxR2zcxtpAkswiP5ZoC8o6
	 IFoipWaZApWYFM1HR0zk7D3CJRIMX3putbzUgQLVza02QIju6tUDklUgEzRrnjFPnk4uj
	 e9hncejYQX+prOpG+VInz3XFEe9ZSN4urB8jRw7rs5XXkdDd1cAEMfrrrnsvKrbla5UL/
	 ZYv/p1ALfZSlfxfQY2fN5n7j6DVUBz6eIxR6dsN/qNnyq7aEkvvK2o2nEqkZ8GNfJ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCd8sPn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D97606A31D;
	Thu, 17 Dec 2026 07:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCd8sPn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC32B1F00936;
	Thu, 17 Dec 2026 07:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492153;
	bh=WraYqfO02IxMRrHZAS7Tz97grc5qPO7iAD6RyGwVX5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PCd8sPn5wESHAk5DEojGRNYcET5cfWP4g3nh2DIMcqBdaeE5qyylukh/mVD8Ka75t
	 1YpMi2a/mTHyVfzCN6eS4MESsrEkO6+CmWQORBYABx+303ZpAcie9QyIiy89UXDCaT
	 BsS7tgQGxANcuJ/MthRh6SHOCn51umHr1jgh88xqj2UxAHaoAh5D06QjRSi9wzeR4I
	 vUHsk65jJRQ8PYJz6+9UxWMDLN2YQQvIicG9GOImU/YDjZdQ+fpdNhCZhjwxjzPf83
	 MQEXpxIBoz8+Q4FpCfYZQrpuLUdzhTGnB9IftkBlvqXqjGEE453JCZVq+MHKPkgFyK
	 8Iqnekggx9tLg==
Date: Thu, 17 Dec 2026 08:22:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Richard Cochran <richardcochran@gmail.com>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: qcom: document the Seca main
 Global Clock Controller
Message-ID: <20261217-impressive-mutant-sidewinder-cb5b7d@quoll>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
 <20261215-seca-gcc-segcc-v1-1-005852d6ae90@oss.qualcomm.com>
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
In-Reply-To: <20261215-seca-gcc-segcc-v1-1-005852d6ae90@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 04:18:19PM +0100, Bartosz Golaszewski wrote:
> The main Global Clock Controller (GCC) on Qualcomm Seca provides the
> PCIe clocks, power domains and resets. It is similar to the one on Nord,
> but it lacks the QUPv3 wrapper 3, which lives in the North-West module
> on Seca. Describe it in DT bindings.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |  58 +++++++++
>  include/dt-bindings/clock/qcom,seca-gcc.h          | 138 +++++++++++++++++++++
>  2 files changed, 196 insertions(+)
> 

Sashiko comments look valid.

Best regards,
Krzysztof

