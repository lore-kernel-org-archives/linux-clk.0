Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804819;
	b=vSUbyhYQp6VrFdiiOC8aV4LwupJdMRnZ7H6U597XX8TEI/LLbHoCqdo2bCQVoo2FiK+D
	 C4UmHxbovFTA+LF+L6FHlQSrp2S2AYgX8Qq9mKgfXVRyALldC20K5aRdTpYYwMyA2+AM4
	 Zu+Gee/RfG7e+2Ek2OXK/Z8B9bb9TS1qCR7iySHSUEKdaFZxmeXMXi6eKINYFQyQJZy06
	 y6U00J0Dl5z6IAkciyFsisgfh92RGw4T5VEo3jS7+ZvzSq18EMJ+mCL2UTXEqnbYe9zsU
	 0iaY0lqCv3ysVWUqoTLw6avUnRo+8g0ijXvPCX+5ekA8OFgOwPqBwL8KsRMQ35YZ/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HADSWXMbbbKhYxQw1DQadf30MGck8w49lp078AqPRAU=;
	b=vJncCbPgE9pFMDELaUhTGZmcBfWsT6ENb+Zs3/Ud6yMLs2rMs1n2nuKQdVz97S0hhMTR
	 6Um26HqsnRfC8MThq7NZr+H0Z6YP2Dhkms0WwyafVGEiWXCUqBszHGDRlBZZyZ/ul5AEh
	 DxuBEWp32xE0v35Wids2qMJrTqMssR5yWe0/fdIunXMs3mVqSrj1MRRK6mxtCR1fmyMfo
	 9hJkvaVE5r6j32rvgbJsVIlAJu7AvotRmFSUjmgLYj2zZLdS84LRImyiZZVCME9BMwn7H
	 SQbuRcEmE8obK7wCO8rmMye990TkRDL8e9CdY5iqOBKdK818iBal38qjJoj94haw8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mkm4Seq8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A0606A31D;
	Wed,  9 Dec 2026 08:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mkm4Seq8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652A91F0092B;
	Wed,  9 Dec 2026 08:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804819;
	bh=HADSWXMbbbKhYxQw1DQadf30MGck8w49lp078AqPRAU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mkm4Seq8Cm2mOVO8YGO/TjS8qtZchdjnul1o+R4uPuHK9mNKRxDtSTnc7ozpgZwhY
	 dQ0sex8q4MXGyuEE1/oHUseb46n9b4W+Ze/EpNYjgdW4sQb1haC8AkwEDc5cD5CocG
	 PzrKX0axxuIyRRUqQkrLv6PxeE5SqIXGrf8ldT68c0jz0sV6k3BDOJYwDXgadIZ/Kr
	 sa4P+KTVUyIdqXO6Nemktk0rvZPfMXNQfGEeuJMSvPp/F8zA6FF/PomTUb8ipo9Dt2
	 e5FDrhyBlLyj2FflB/xmNItpa0MsZ3PS95pI76YrdUBxaZ02Xpr3gCEdRjnLbkWdXh
	 C7hHllw84ezaQ==
Date: Wed, 9 Dec 2026 09:26:55 +0100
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
Message-ID: <20261209-tidy-icy-mustang-89b2b6@quoll>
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
>  .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
>  .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
>  .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
>  3 files changed, 251 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

