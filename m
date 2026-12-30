Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627222;
	b=L4O6hwnjGKk4yE0BTerZDeSGzJqVRx1LnGUFiXMmKx1Fn2O8NwlJpHBAMDy+n8ORdyCG
	 62Na56tl3CCpRjIo9TXPbWL3b+TtkNtlpm1XP3349LnZ4jLISyTS5x/ziG3yM0NFA/1jD
	 37OoXkSVTPt96Lswh1sK3YPQBZOygPAwOfCzQ5UfSllLQ8VLPn259fkU1YI+n7vSmRr2Z
	 Y8/JhLsJsMnokz6+VV/B4f+B1I8uqVTSihHix4i4h8TfQfyY28OIyQe2vnsAH4K4hU5HO
	 Dh1nZXBt0YWGJVJt59FpW1/SGg+cVhsTeiqWgRcskT+hWeYiocbPHvxIeZIqwPZiuow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627222;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=47gcWjQmb5dxqT0mpmK8rhCjndJr37eP2VPcea5kcGg=;
	b=yRFuf9gQVt3P7OvCsNUo6tv1sr59NolgRk+M66eGQQf50yZg7EdUmVHSCJ5FfucGPagD
	 eFrANngQZShkyuDT57balBi9J9rJuhfbB2bjJyOS2WbDVUXIS+MA+OwhTC6XgEW9jXgES
	 HehJPoKcQW7GIP7nbKBVuv9CSjH0uvv2OY3j9GFWRn9D+vA9Xvj0ld096aOeJ9HYtdwV5
	 kph8qaXoWJQVXKShkcXXVgOOy9IHpU1yyHKdJplZY1APex6p1b8/PUivV5jozC9Xz6kAM
	 Jl7EEttAqWLWhOBhpowy8rQrLDJa2rlebyGFEtEbiDY42OeoPi0gWmv4llrX8FVHddA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aT6vushM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B75F606A31F;
	Wed, 30 Dec 2026 10:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aT6vushM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DA931F000D9;
	Wed, 30 Dec 2026 10:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627222;
	bh=47gcWjQmb5dxqT0mpmK8rhCjndJr37eP2VPcea5kcGg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aT6vushM6WAp+0d7eYqxEXuRHZgXpozEvBiuXJTFlqz4syaBP2A9rEDYLJvaZM5Je
	 d+uwS0tF/w+XMgpGwtu7d14eB7PGzQ14/ylOGNJAQ4cWBAtIp/BvU8mcU3qgCBYofO
	 0AOQRyt5oDm8Hur24fC2N+R9BdgSsvA1XfmktQXNJZJUtu7UYHomBEamQCz6Ijzkxg
	 pq2LCSDPyUHaIyNfBCIos2bIDXdRmW38cuzZ6vtJy6vLhMyoT+N5yJFeRQqFRHYycv
	 m/y8rWbiMMPovepAJaGb3DYUR/4kdI90Ug7Jjj5x1gzks13lwRHO+dVuOFzV21AY7E
	 wYtQ6xrzu6OVg==
Date: Wed, 30 Dec 2026 11:40:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: devicetree@vger.kernel.org, Jiebing Chen <jiebing.chen@amlogic.com>, 
	Stephen Boyd <sboyd@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jian Hu <jian.hu@amlogic.com>, linux-arm-kernel@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Chuan Liu <chuan.liu@amlogic.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-clk@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: meson: Add S7 audio clock
 controller
Message-ID: <20261230-wandering-proud-scorpion-be5a79@quoll>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
 <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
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
In-Reply-To: <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>


On Tue, 29 Dec 2026 12:44:04 +0100, Carlo Caione wrote:
> The S7 audio clock controller derives from the S4 one, but it has no
> PDM, eARC RX or audio top clock selection, so it can't use the S4
> compatible.
> 
> Add a compatible for it. Like on S4, the controller sits in a power
> domain and provides resets.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>  Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




