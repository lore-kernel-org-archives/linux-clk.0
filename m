Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619912;
	b=VDidJs76d3mcxGZf1hlzH4O2uwaAAiitERijHBixtadnfj3SoAt3Gm7EklqVssIOfaeA
	 tXbIIETVne8AFn0hSoueyuKF5AKgmWJarePsMsjOkIaBJHwwmmrJ1DsUvFSwbDvOf2Oco
	 UWMqdKhQNs/Or8VyhiCuLHjwoNYbKDugRNLlJT/PpfRDODIDj4Fk8EAYGqOsSQgy/c/tU
	 eU3niy3Yq5Bf36X+q3cxBESB2e7gUgMylFzr6no66AEp4W7rIZj5lxTT0sgEqWNLWpo/W
	 ZQ3/SIbvA4sQNbxnVUAUUVQnud/jLffO4wXzy6FbNPScjkR7SKHQyKjV49WhbO8Gndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6JtDTPjDSPm7T087sR+g9Xzn/bh1sy90I7zRNJ64J6g=;
	b=ekjm1Qzy6MRWU4iZ8/2Z+wCsqqZuzIhmdDjlsxCK7RkNZK7UZ0YyNCVc+Hj4oCj3WCZE
	 QKWk8rEeG5kHFXj/Jsa+q/Xh7pmy64BKxcRnpn5vWOA/x+HLDmkecOK9Tk8A/rwOmZurb
	 hZUhAzDfP0ka5zIOIXsp6DV1wqeo8xihIa1OXNaInGCKafFxFaxeVSn/gRhUhiAdzL928
	 Vjcnu4DlWBAT9kpeKqPp6m3/Qd/qJNeEDhglHxVphzDK4e42rxSSz7bQ8H6sN/8fl8TEf
	 qJIfX69rTO0umxvB9pE/qvMWwTp7PsROLpDcnE3To+tIniaqU0Szvr2/alWRZ/l0yJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOUHvgtx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF77606A31F;
	Wed, 30 Dec 2026 08:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOUHvgtx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3091F000D9;
	Wed, 30 Dec 2026 08:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619912;
	bh=6JtDTPjDSPm7T087sR+g9Xzn/bh1sy90I7zRNJ64J6g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fOUHvgtxJKZvj2WLVE8HdQmnje+BJaBa6i32WJW+t27DwfB1+A6POpRVVgluD7hNS
	 7ol9sbf9X6SmAfv1ZcI5GVuhX2uJrMMmM8TKYuufLAZom7C7H2dz7AFnWkwaRXaglt
	 Fcm0seRbod1qm711QU9bezrc11qvKL7QuSdBsSdwnflcj1OWmEHP/gTc56hg3zbjH2
	 GZb04StJetPY1/InA76vjm0COQLdgHNKpW8De7F+ZXDsRkHJdVXeQ1a0J6e7X1kUaD
	 7/Hl04RviMfdgpUh+PqTtfo56evaLRjxK4o8ftdMoorIEef3hGTyTFUAjUjeTW8jR5
	 6HI7vtTKiMhVQ==
Date: Wed, 30 Dec 2026 09:38:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: SignKirigami <prcups@krgm.moe>
Cc: Rob Herring <robh@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Dra <oss@bydra.dev>, Taniya Das <taniya.das@oss.qualcomm.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Stephen Boyd <sboyd@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v4 3/4] dt-bindings: clock: Add Netrani RPMh clocks
Message-ID: <20261230-funny-macho-bullfrog-cefc9f@quoll>
References: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
 <20261230-netrani-clock-v3-v4-3-d9c833c70099@krgm.moe>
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
In-Reply-To: <20261230-netrani-clock-v3-v4-3-d9c833c70099@krgm.moe>


On Wed, 30 Dec 2026 13:48:23 +0800, SignKirigami wrote:
> Document the Netrani RPMh clock controller.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---
>  Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




