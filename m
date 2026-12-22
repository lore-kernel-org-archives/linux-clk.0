Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928438;
	b=DcBE7klRwREW4KYlI1WSFq37KCzBPSK6DhT94bKGLFC2ZpvP0aYBgKv8H/O/lvBI8Tu6
	 2oMSzwBVMRKUUxOJ5QtMeNeG9IgutVmSXzuhG0cTBxmsJWVzyQLzjdLV/XpCtKw+JhBnW
	 2NKPVnpXZl20Mg6EXozyfy/ZgD6ipbrrAxDAmxlCNL+M8BIvNd4Nvy6u02HSVwD7EFdWi
	 j/6nfAcjuNCw4E9RIlgK2oplEajZ9YW5sITJ8hlvphAB5BEisfN4m7PI3/LFrXqptKs6u
	 5mh6FvKv9OEmkVytsKGBu0Y8CL8MWWdmDccLK0xSuFrhC01gnAHPxaR1peqF2G20uhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928438;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aEaAJdRVwfKhAlxH4kOvvQtrcVwW/3pYkglR61jYk/8=;
	b=qvpU1JfIzFtdfggpCONdwq/a4x8rpE4OVx8sLIzHDrmXreFGgd93OQwqdCm2mIXUnqhS
	 MYFRF+A3x+aXMKxzxeh2K4EwzruuLmwSg4cUZw0GNT8Hjlap3HBaO1Mj9exRwO+IpULUd
	 5xksLY+dQiJLXL4+NafuZL+jHnLvmMB/6i9NL+fB1ShGzU59zrMUVRjGjazxRilyFeGt3
	 60+JzFi408SdnWmXUDzzGFF0Zua9F83VvAbH2E3nOPDBX+LVlYaKUuanxURHKlLhJv8DC
	 DcpPHyb6WDC29lX6k6zd6B2t6PjeCYZWaLLlLhngZZAnIu5gIkqlyjh68KInAAOM3rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kq1s5RHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4067606A31A;
	Tue, 22 Dec 2026 08:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kq1s5RHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968561F000D9;
	Tue, 22 Dec 2026 08:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928438;
	bh=aEaAJdRVwfKhAlxH4kOvvQtrcVwW/3pYkglR61jYk/8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kq1s5RHFq7iJIHmk//EvjHJ4BggxqmTW+s4taWiudInwOhu4G5iNXT7NihEQ0NSvK
	 fuLa+cY34uewWFDL9iN/wahHCMQG4sk52secj90CcUc4NWt+YZOIYXN8QVbPE7JB2P
	 HHXWiH9dzwOw0xE+qrFkXwHmAKZjSriSgldyTDH17n6n/jvURH5VNXjuIZaWnghQOa
	 xZn3HsffGaaCqPjfwmGwZ3pEgENiwXE9hn45K+xuzRez4N63w3diLvmf7gHKwRTBGV
	 bXQwiFYrDzVjWQP/A5UoMoTy0fcGickRJAIuOylYY7RNDy5u7FlCtEehawJxcbRk8H
	 C637k9k1i9Law==
Date: Tue, 22 Dec 2026 09:33:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Stephen Boyd <sboyd@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 5/5] dt-bindings: clock: qcom: document the Camano
 TCSR Clock Controller
Message-ID: <20261222-savvy-kagu-of-serendipity-30e3db@quoll>
References: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
 <20261222-camano-clk-v3-5-da92da0af85d@inferno0230.in>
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
In-Reply-To: <20261222-camano-clk-v3-5-da92da0af85d@inferno0230.in>


On Tue, 22 Dec 2026 03:41:08 +0000, Aditya Choudhury wrote:
> Add bindings documentation for the Camano (e.g. SM7550) TCSR Clock
> Controller. It is fully compatible with the one found on SM8550, so use
> that as fallback.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




