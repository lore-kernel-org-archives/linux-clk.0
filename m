Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664195;
	b=kvF88kJfN3ldqT6GIk6hVp7LppoYCEvWxRQkUq+R8aSi9N60B6STdeEIh3r1fwx/j8X7
	 L8uD/LJmhIylm5quNgnAU7LZNeVMfujdWGEXJal8IHB7VSUy5IP/r5bpJdVuoH15ZdzNB
	 sNEDWLh9j258SwzyIV/ua7nwswL4oWD/CayGItMBfEVk0GaTOLxetLD9tyB54MlodKwdt
	 RyGJqCs/vNbF4yx8fuRt/0E1op0NMFSu4keMjRqra96UsRgdY9YKACdoU0y2RnZ58ksOi
	 ac61/BQjCPOZwimbINZP2fLSWaetKAPytJWJLWsFTEzshz4XxbAhr64Lb7w6WaEq6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664195;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J4NTpMsNP1XmhhVJZdozzpWGDDct8bbn9IrPzYYvE6Y=;
	b=kHePyOgBBOWwj9y3wgjRU/LqKE+ATo2/E3JJx3cq9wT/ymg7qAUHbtwYt+kBStQHbEQC
	 eYPTQbf8KRphXJL5sAODo4pxjXvqTl9EIfPUgmj5NliShliXWrBjJp7jjhnBXZYbGPgvT
	 G9Yhj2pTNH5znmznUvTgC9faV91oxKIRaM9CrHlZMXB9RlDX9/OUeEmCGU9MlITNN1onq
	 WIP5mnZe2bbzmT2gN2CDo69/WM92pZU+H9R6n6JfCp0GZOtzOC/jaNKP/o2WKXYhrNBDw
	 PPUbS7If8/pyUCLDLSAKGQgzuWWJ1YN9sFTzAJiHgEFm/PtS00f7PBrjaxF5SwYlKvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYQupW77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA71606A31D;
	Mon,  7 Dec 2026 17:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYQupW77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10351F00936;
	Mon,  7 Dec 2026 17:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664194;
	bh=J4NTpMsNP1XmhhVJZdozzpWGDDct8bbn9IrPzYYvE6Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DYQupW77eqgpn+R2rKUu8dg3CgE4J2k4Z1gXM7LYisdJE5QdsCUPQ7KVqJdXVDKtt
	 Yii80FZg0M2CoR6JfIwt/ECvyN8pbTJiLqIXhllNQpVediC9ihT+QQvmFwsnB1sXtw
	 rej0e40caG08+lCK1qz1yuiObiCAADL4/0mrGQLJI69Sy6/sOF0HsKGTvV1YlUyzJs
	 tntjpCONAXWksmcQbesjQP1djaOY8y4TBQkL6MG8kH9w8jhaJS7/pMJCV1c2xhHRQ3
	 n1HD5j+OzNmIGMblAqslj2oOOjTJs/oAEvN9QGJqojVHaGeQIHFYddFlWgAHwGq4kW
	 eofGlLDHVvzrw==
Date: Mon, 7 Dec 2026 11:23:12 -0600
From: Rob Herring <robh@kernel.org>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: qcom,sm8450-camcc: Require
 required-opps on SM8650
Message-ID: <20261207172312.GA1016676-robh@kernel.org>
References: <20261125205417.1437355-1-vladimir.zapolskiy@linaro.org>
 <20261125205417.1437355-2-vladimir.zapolskiy@linaro.org>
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
In-Reply-To: <20261125205417.1437355-2-vladimir.zapolskiy@linaro.org>

On Wed, Nov 25, 2026 at 10:54:16PM +0200, Vladimir Zapolskiy wrote:
> SM8650 camera clock controller PLLs are powered by MXC rail, CAM_CC_PLL0
> runs at 1200MHz and it requires SVS_L1 level of MXC rail. Without
> required-opps property the MXC rail is voted at its lowest level only.
> 
> Commit db30c1160ca5 ("dt-bindings: clock: qcom: Drop required-opps in
> required on SM8650 camcc") dropped the requirement, because the lowest
> MMCX level is sufficient, and at that time the MXC power domain was not
> described. Require required-opps property on SM8650 again.
> 
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> ---
>  .../devicetree/bindings/clock/qcom,sm8450-camcc.yaml          | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)

Please merge this with the .dts patch or make sure the .dts patch is 
applied first, so we don't have transcient warnings.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
