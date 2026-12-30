Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619913;
	b=A+PAInpLttdN9TD1Y1gNq9WAtXGzePWebpfu4Qjof4dCaU4uYOCxE81AYWy4IY7QXZrH
	 OE2kAeyf2MlKrvAt6UZjQruTnzc2MIL7EWaXapDrrTo2Upvpp7ez1y1NPNGyf+HJIWYgG
	 J4/lnuZq9rn2fNxe5tbgh11las27pdyZ/tA7dkTs8QFapxus4KCYIN4oVnaivagew14Cg
	 L9T3pcl1lK7D14VtqBzWgapdsBWcI9wuJvpbPePNAXq600ahHUQaZtcX6TEqe7ycZONLO
	 wZ2/LWZSl7orWoFDh5p8/sXGweHIg+PXYnAJeEgjktjYgNvXV2muhVllAy1JzF0NQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rU/vKJxAqRNAbQLOknwXyEDUbI1Y4rmIUVKlHrZSVaA=;
	b=guWeueMeDjKtB5PPNAdV7vHIF4NjXDzSCsZZuWKI7/6XO1D4dsszWE9GC3fM4Eqbelln
	 QveUeGCMOVWoJXRpV0rFbjITtfWOPzdxRpv+OEsSRlzOaxRwtsYWhgt5Krlqfid2U4GhT
	 PS5DcoLg2YtHqkf9Rxdt4WyKv9YwDC48/X4SxbFJcfuvoTXE4du+yXMfFMkLEKhjOrURG
	 z3gG2VzTHdwmKLtlTzcHwKXzQGBpOxfImZVdL95nuKdLyza1o0vPw3Bk/wpi+ViB5zRXo
	 ykwd0TDs+5EPR2kFqbenFl954FW0j2Rh080qpu3nkiPk89e/CQyLfFD1Bydp5FCiFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQO5A0dK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98A7606A687;
	Wed, 30 Dec 2026 08:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQO5A0dK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3DC1F000DA;
	Wed, 30 Dec 2026 08:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619912;
	bh=rU/vKJxAqRNAbQLOknwXyEDUbI1Y4rmIUVKlHrZSVaA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dQO5A0dKJ3s29C0Ay92R+venDCdBDsFfm6ooiTYNy4PTZaX5XZ9QNV/lMXQutx3yN
	 NncvLeDjKv7srcdcM3svqZ2DNIzw0Sezf68T+/K5RLe+7mQ3wJ8rumZwqVrf30vG6q
	 +Iub4zbaOLxHwaNdDtqUh8394k0gYfJDxTuh022jzzhcqQhbxRy+M9i7Khfp/Kvpxk
	 mex5sOvfcNfCq357AiAk50C+b2OTYIrQGQGuILsxCL5wL9ROYIDF0QHOb1aCamI8yI
	 1yjCqbBR0LgNAQJdXUa2UH7jiZE6kt3OXh2uhOBLe7GDjQYJC/UCeM4qYDlZ2OBDbe
	 L4D60pYI5wfRw==
Date: Wed, 30 Dec 2026 09:38:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: SignKirigami <prcups@krgm.moe>
Cc: Dra <oss@bydra.dev>, Bjorn Andersson <andersson@kernel.org>, 
	linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, devicetree@vger.kernel.org, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	Brian Masney <bmasney+clk@redhat.com>, Stephen Boyd <sboyd@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v4 1/4] dt-bindings: clock: Add Qualcomm Netrani GCC
Message-ID: <20261230-subtle-muscular-guan-9d98ed@quoll>
References: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
 <20261230-netrani-clock-v3-v4-1-d9c833c70099@krgm.moe>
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
In-Reply-To: <20261230-netrani-clock-v3-v4-1-d9c833c70099@krgm.moe>


On Wed, 30 Dec 2026 13:48:21 +0800, SignKirigami wrote:
> Add the Netrani global clock, reset and power-domain controller.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---
>  .../bindings/clock/qcom,netrani-gcc.yaml           |  84 ++++++++++
>  include/dt-bindings/clock/qcom,netrani-gcc.h       | 185 +++++++++++++++++++++
>  2 files changed, 269 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




