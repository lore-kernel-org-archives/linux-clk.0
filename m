Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533712;
	b=Rtkw1tiH31yZKw33Xn72lB7pCRqftj5Ia9gG4eaMIQEGnyBDD9m9PcM61mDYsaYQ9CV7
	 TISQ7RtDZ7tRakbD4sQSmp5dO3sD2XDINoNWpaZFp14dkUtVne2DppQ44oN26YaVR4h70
	 3Cc++0s7MHqBDatTfwrQNjzpL7SUDsyK5SvSxhIpd3lO7Tpha1RjwbxZeM3DmZdAv01LR
	 qK0iMUWyqYT/kp3LJedviEqy0Q8S91IROWE5EhHvp+zM/R4HdyC0hTBqr7y4HKmR5yr9T
	 2MXBy59GccbD8X7VAZhpgVQkGZpKJDKUg9O+2ewSfaitHuD5cbDIE93CK619wI45sYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oY/Qc55ODFs3WldkYeqfO8yhMMtw9bpiBqazCGWZzms=;
	b=YbaY6seTg3vv2enRowVm3sJhfH57QE31VVSRR0Adjwpn94lCWQ+I6vKPYSr13SjCO+2z
	 JdY2CpHD7y4iw4KDuWcPMLG5vgXpM1vku9iw33KIgfnFKn2zKCCylXktQkV64JpVYFS6w
	 hbx99vCaC1SZSPVT//EPI1QQY2ygzEzaMZ4exXhHNX5bgdWz8cGznr7wSLe4mfPCi/LWb
	 aD4qBFSQyAAgJPxgtx5bpRFWk5vtt6QvQhBQbExaKfqXTcgGS6cs0g3VwkmJsg15tBjR/
	 b3vwnIkbhwaoO7C1k69VZ1GEda70343snUBOID4zf8Gyur/oB5+0anQaoXvSr0ZbEuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecv7YYPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55E8606A31F;
	Tue, 29 Dec 2026 08:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecv7YYPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92AE11F000D9;
	Tue, 29 Dec 2026 08:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533711;
	bh=oY/Qc55ODFs3WldkYeqfO8yhMMtw9bpiBqazCGWZzms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ecv7YYPh0KHCNXXspqHiOhR20G6QJoXqUuwI2FgxBaLHVlnm/TK+oUsC5JHeaEMYH
	 mJ2AztrcV/5kWkLyExXvOEkGqAcS/+Hnz3xUHuUFbLM/ZRMA6LJJdgss2KPlhNrAlM
	 HFRAhugA+Z58/bO1T6YU6+fc8kZMDkkpU7CSxxHa8y57fAwzYtkchtRE4FdE3j9cch
	 OTm+kxsarsVF6IVF2UUxb5z8M0vQU5qTHaRWuxXfvMKtNWM4DFyl+mn0F5KxhRmZJA
	 3UTGLpzf4Wj/L2voAysVtPddHD/Tjta0EFrbuTSEjrbJUHxCy73Pzkqv/RQpez2YcD
	 PLHNzvBp/y4EA==
Date: Tue, 29 Dec 2026 09:41:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: SignKirigami <prcups@krgm.moe>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>, Dra <oss@bydra.dev>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] Add Qualcomm Netrani clock support
Message-ID: <20261229-married-chihuahua-of-intensity-b0e00b@quoll>
References: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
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
In-Reply-To: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>

On Mon, Dec 28, 2026 at 01:44:54PM +0800, SignKirigami wrote:
> Netrani (SM7435) needs RPMh clocks before its GCC and peripherals can
> be brought up. This series adds the Netrani RPMh binding and resource
> table, the GCC binding and the GCC driver.
> 
> The RPMh resource table follows the Motorola Parrot downstream mapping,
> and tested on Motorola portov.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---
> SignKirigami (4):
>       dt-bindings: clock: Add Qualcomm Netrani GCC
>       clk: qcom: Add the Netrani global clock controller
>       dt-bindings: clock: Add Netrani RPMh clocks
>       clk: qcom: rpmh: Add Netrani clock resources
> 
>  .../bindings/clock/qcom,netrani-gcc.yaml           |   85 +
>  .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
>  drivers/clk/qcom/Kconfig                           |   11 +
>  drivers/clk/qcom/Makefile                          |    1 +
>  drivers/clk/qcom/clk-rpmh.c                        |   22 +
>  drivers/clk/qcom/gcc-netrani.c                     | 2785 ++++++++++++++++++++
>  include/dt-bindings/clock/qcom,netrani-gcc.h       |  185 ++
>  7 files changed, 3090 insertions(+)
> ---
> base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
> change-id: 20261222-netrani-clock-45f5351c3f31

Do you read emails sent to you?

https://lore.kernel.org/all/982cbcc4-f71f-4d0e-a77c-e9d741ae60d0@kernel.org/

NAK

Best regards,
Krzysztof

