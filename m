Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935971;
	b=IV4+SG+dfXVe6gjEXQLRBrI5HeTJDMhXYhNrQm70vx8qax7VrdKoHEjNMEDflsUHH69p
	 NEnBud1EzaK01+p+AH3i7z96+2EX0bcrpZIS0L4KiQSxGgdROF2QyHqB5Uc41ew59yipp
	 VdtlorWGvbp6ksd7LarH26JhmsGrDDW2pMynZYey+5z9i3xmvVG6bM8c0eYbJS0zUdiQ2
	 41d3rwHJZXXXkNZXLKN+T4lI6830FWW1Pp0BjVVXy5yJvkFCMFfrFlqg8xnXP2s07mGFn
	 W0C/98M3/U3CPpUpTlUOPi4onJcrComDcyp1Lcmb9oWwo0NPBoKub6m1mxT2npNJAFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935971;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EME3dK1XclSudiQBzKmejO8dUoSPfWsfh1+YficYKT8=;
	b=zmfTFoNFPfIQebgD5X2wGdPQmJVY0vpR4ysgX0xgYgzTlsD26chn+hXUrEO8jw7OxE7p
	 o7gONHhTEPY3QshwZSIjAz6CalVbBsYmCFLqXzOF8+mwJEitHeE+piSd5ZCorxx4BjJhy
	 NOHY1yTjMqiTNtQYpiT/jQY6BIXbHbI2ChdyXNo0kFCch8EESosCOA6f14u0C6t6n/0Mq
	 Kf/vBRyjGZhvIvWtXXV8seqTBjBCNtU41ESLzkJDwgL5bOVGZ8p/aatf9Th+iu1tkp9Lp
	 G8ckpyNGnw54G/KBwxbKLI9IVw1gB07T1EfuxILFxC175X54EVf9dTM4i1h8MDLviug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6+20XCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEA2606A31A;
	Tue, 22 Dec 2026 10:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6+20XCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C5331F000D9;
	Tue, 22 Dec 2026 10:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935970;
	bh=EME3dK1XclSudiQBzKmejO8dUoSPfWsfh1+YficYKT8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l6+20XCVXXTecOO3CyzU4Gen4vdDGa2tvrAzgehSR1B/eANp2ODakBNP63QW6D5HH
	 q8i+Ib1HGX2lQu4KEHd8iX4a1iK9a5wjITbCr0NLvjpvm1rs7hgTHOSycJJfUEtI+M
	 Xo2UCQEhGaL5drnzHydmQ9EP2esHMqejtYRqBbLfsWZdvffm26BtLOsRIpYkn+1iTb
	 iTZXnTJnLd8vNxtEc1BdrLnD9Gd/N8O3NJ5tG1eRJewo/y7KGSEr39XifLRx/xWfjK
	 K+Id8FiHqn/bwrjYMrY1lo90HPT86bGqhFFr3ZsOcM6Cff7a0TkHUzmSsSDHUi4zGW
	 ELXbYC2RwpeZg==
Date: Tue, 22 Dec 2026 11:39:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Ajit Pandey <ajit.pandey@oss.qualcomm.com>, 
	Imran Shaik <imran.shaik@oss.qualcomm.com>, Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/12] dt-bindings: clock: qcom: Add Seca display clock
 controllers
Message-ID: <20261222-natural-funny-stingray-d325d3@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:05AM +0530, Taniya Das wrote:
> The Seca display clock controllers are identical in register layout and
> clock topology to the two display clock controllers already documented for
> Qualcomm Nord. Add the two Seca compatibles so the same binding and
> clock-ID header describe both the Nord and Seca display clock
> controllers.

Confusing, if they are identical, how they can be not compatible?

Best regards,
Krzysztof

