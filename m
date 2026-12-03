Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316967;
	b=CgR71/IQbeaqT5K/YXMxS/YrhdMUZ901tuFFF0roMrsFbqiFCYgFnr4WMomZi5KdKtp0
	 G8O1UyRalS9ZbLzsHdwClJflMwRJvYXAdALQGFbhiiLWIgSYcjPCaq6uHKp5q5q06/h2B
	 BgXh6SczyBsUGKiFokjp2sjXz5XBLoUJ0NdwrKMAkPdKFZ+qUg0Mm9vcSkrerkvqjXoRK
	 I3bQhwWqc+fXGvbNPJ5sLW6qBp8/7QwmH+nZUw5C5dJduCipaxvmH3aYU/8WRzIoT8KR7
	 0EzxEA54bOkxSbPh38x6IhOteWYHUZX1XtE4BeCIYfC5uRqSR2/LlqOqaFVkxgNFXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316967;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ANONGIZz34v6i67VdC1JlTahMSsxIuswI+CNYjCG5cQ=;
	b=B6h6Kn57Deo3z4ti9qeaFenTAhRP7+Ewkninezpx2KwPCiaTb5js1tQHUdUQc36UDprO
	 El6gh+y/F5aEalKIbjRrNVxjgEO8hmQXZCgk8kZjOGx/3um3w90Z7H8H+Bj8ReXMAW3aP
	 YhQXv5GZaq6DFBBa1/lYIbOS6qli+4/Azu17uo+KjU6Lf1HMv3Pzf9eHbkSqQwNcUWBFu
	 TtsXTi4jDKHuwW5SsBdwCFrW/ugVatK91tJpmA5zjdYzM6d70UuiR5f+cC4NCo+DHqs1i
	 gvuhPmsZGcRI75PABGDXB7pceGUHpH1UOzctFP89DRRQXAKwj9PKI1OpIRtvlIiFijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkDDhQZ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB029606A32D;
	Thu,  3 Dec 2026 16:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkDDhQZ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53F8A1F0089A;
	Thu,  3 Dec 2026 16:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316966;
	bh=ANONGIZz34v6i67VdC1JlTahMSsxIuswI+CNYjCG5cQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WkDDhQZ2jZi5zovu6tuWIKw2IPR3LCNoYJrGF8U0bc30o7RRQBjb2OImjtoq8Dvgw
	 S+6tQG7Nwknn0Dk2bQA1OWvla6orjkxMQgLAsoDK4jPHksBI7lwz/DPijF6TH6hAtg
	 RoUjvKqmBFJnWo8J1xNPzLNlVYTd6Gq5UgZUfGBSZUkfAkME75kg3r0WCG9FHYkKxg
	 38/SgUrmHGBUGeeI0gK+6FyI8LYzCSa581r81ZKBQ6nVuFP22W0EIpUs/y0574Ox1A
	 dzLTiQkzzkAN0C3n54zvIQ1VyW1lbekqThNQn5a/yHnUpNlMnczB/YU0WFme7CZPYW
	 3NGPcxCfleXxg==
Date: Thu, 3 Dec 2026 10:56:04 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-clk@vger.kernel.org,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v6 1/6] dt-bindings: pinctrl: Add Cortina Systems CS7542
 pin mux
Message-ID: <179631696413.3478625.16030668256917630224.robh@kernel.org>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-1-553dc4c01460@gmail.com>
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
In-Reply-To: <20261129-cs7542-syscon-v6-1-553dc4c01460@gmail.com>


On Sun, 29 Nov 2026 15:00:50 +0300, Fil Dunsky wrote:
> Describe the GPIO and UART mux functions of the pin controller inside
> the CS7542 global register block. The parent binding provides the
> complete example.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/pinctrl/cortina,cs7542-pinctrl.yaml   | 61 ++++++++++++++++++++++
>  1 file changed, 61 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

