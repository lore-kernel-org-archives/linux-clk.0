Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935900;
	b=QxiqYOD1xRdAERk2Y/jNvq0dAT9f90/F/AbgLoIs/LVzNOHzPFsSv36KwznhNrdXuCYI
	 G+y0eaAfrAz0Vftr3VSCRToJsfA7rUKwjsCylAVyssxSk3Lr4uR2hrxokcR7awxPvSVIn
	 hY3oNu3i3bg81hr66LLtlEqDyClgmyiqhNMg2P22ecny6URbqkILWbc8cjrYBFiXCZ94t
	 BVz7QVGaEttLnmBeC4wbX77Oema7O/jEYIz+tkp9gYO0A21xrzZoMB93LkoTTWwApjRkz
	 ABZBf6ZfDVoVTyRS+Qqn2bECLxcXsR82cpgHjAUiAXA0BxBFUjkFZvb+2frKMlmwU0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4rq3KfSdDHXOuwxjvcswBiAJRxiPs1yGqlgvIP5RpJk=;
	b=png6vQy661yzbvpBrVvPmKzTDRjFCWuzknLUFdm1CS1jymLeXK0vYVOcI0u3XymcFfD8
	 jHkhbduMFcIeAzTx14Kj5XJUC/ex1GZv6DPSbjZUZNnQcEF1qwWjBYT5vX7bgzKOiTkpS
	 GbPBBgGh+cKRvGpjwF8C7/NpJE0CH79CtaB+R7F7fJMnYyYMkiloug37Lk6sT6D3Cu89l
	 +mmPH9BoVz4YiLLAdieasliMfa0PG5AALJjFOXoFnIHaBJbqFUgD563fluLiz196qwcK3
	 vdCuv88fOWl5CKTvYjMlcZozP8QQOWvOlP2QJX2ySRaBAxuIucqVTDQbjXM4L8tuegA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k32iXlM+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497FC606A31A;
	Tue, 22 Dec 2026 10:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k32iXlM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FAB1F000D9;
	Tue, 22 Dec 2026 10:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935900;
	bh=4rq3KfSdDHXOuwxjvcswBiAJRxiPs1yGqlgvIP5RpJk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k32iXlM+GkyzOE2V0laDxawGdE+4VcMsjHNgJXEvzE3Wdkg+iqL7vg//q198PFdW5
	 IiQs9Fj5uzXfQin6AYh2vxe5UpsO8RZSUWtpR01YTaR+10I42O7RaxEPrMPplXZ35Z
	 e41LrOr9rY7HutE+gU/cFeCMzvVDp8fU5zPMiNaa38Eu3bK9dv6D931bbnxR+Q3LI7
	 VG42SyKhoqmipckkSWY54bpsATa+WIKaniXOuNUQ/IRWqbiuRCwoY9pnJoc8FxEpOA
	 PQcYYvFqUkquO8ZTYAakeYQFFhM3y9emWCMJSSfG5FdXwVsATSH4zv8eBrp3sggNX4
	 gbLUyQMayIU8w==
Date: Tue, 22 Dec 2026 11:38:16 +0100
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
Subject: Re: [PATCH 01/12] dt-bindings: clock: qcom: nord: Add Seca DPRX
 support
Message-ID: <20261222-coucal-of-regular-joviality-b1925b@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:03AM +0530, Taniya Das wrote:
> Seca's Display Port Receiver (DPRX) clock controller is the same IP
> block as the Qualcomm Nord DPRX: it shares the same register layout, the
> same input clocks and power domain, and reuses the Nord DPRX
> clock/reset identifier space. Rather than add a separate binding that
> duplicates all of this, extend the Nord DPRX binding to also document the
> "qcom,seca-dprxcc0" compatible.

So devices are compatible, on? Entire commit msg is clear about that.

Best regards,
Krzysztof

