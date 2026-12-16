Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411770;
	b=hBAUoDF11HyrirDDXXeJS0rHbLAsVYrqONCG6azeD79mvZ6RLxHHBjOoDSwNfmwd8zTC
	 AOhGgiaIuFUVhbttmbk3qYOFcCouGuay46Dw9FDFsevWRAglz0IeK5pAp4QKL6dosBEwX
	 y+72h9vkd3v/Lw71z8ZXf9Ms3AXEXqqnnSOyN00PI/5ZBuJRO7w7QzLQvXEjpH4Q0OtEx
	 PRnMP7IdtQ3iTFwAvFDdntUW+Z6z669T6YCEi6HoGKje/t1whelkXn2CUEBh+3hYMCVcb
	 P2NxK14YaeAh+QQ4p0Hsd2y+d7xyrU/Q/smPGLcPFWLxy7SFiWQPtcxhINa5C468CQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411770;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DG3xFOdhd82S2BZNWGonekUvaeoPkETb3Aam40s0j44=;
	b=NZm6pJiLD7zm4E6/v5d6QCtAls/QHmvFtU2DS0BzDqzl6WRWsQA0Nnn+abc+i4f5Lto0
	 TqwuUN6tc0Fn0cF+oxObuK09o6/Ce8Hzt5Oll82TI3T3PmbCwblvAKlUN0Wcn6+VAonnd
	 urYJ9iwz6WasQ7UgX3iIM31NurNva+fPscjrb3VKCY1anJ7d1lSd6bIMJnMvrMIefjX0R
	 U23UG+Qx2ctYjQ8luOHEMk71KBT02PNp1EQsRmccBND1ZzGwhy9lWFS44KtCak2vUAnIS
	 SE6JzET7hl1AuUIDjcGM3dmAoDnh3h19mWk5WNAxWG0zqiUT/gyDIBIe6mvJQP9HuTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L784gXB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E58606A31F;
	Wed, 16 Dec 2026 09:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L784gXB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1B81F00936;
	Wed, 16 Dec 2026 09:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411769;
	bh=DG3xFOdhd82S2BZNWGonekUvaeoPkETb3Aam40s0j44=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L784gXB2GtH4iHlgKwFL2lYKRYDPa2WxrkNZarXN+oHGSAqWgHH8ePV0KwOdV0vMn
	 G2lv3A06QopjGsVt7fGEGUueOaOcPoWPi9dV/EU8rzz+DC06Y76mRrQjd1vKlW61pU
	 244iNo+ALKki94daCpx0+fex++7eKiKL4XOcKW0Cnqdvcl6CLmpbLRQEL21reHRCfk
	 Wm+lHxY+DUIrQ3/b15nAKlmyOe07gkqfS2fQ3LoCMqkjKO7Rs1WoD2pMsTbN5mv33v
	 1xZYGP8Gq0rE+3k24qp4gpMbjuc9tfbDJpCeNVhHWXLrLUg0RBE8GHtD2ZMisjPtVV
	 IJJAgnOwvOz8A==
Date: Wed, 16 Dec 2026 10:02:46 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jordan Crouse <jordan@cosmicpenguin.net>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
Message-ID: <20261216-enchanted-taupe-finch-ba0ea1@quoll>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 07:00:26PM +0530, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>

Subject - everything is update, be specific.

> 
> Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
> use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
> compatible as standalone and add its GX Malu power-domain ID.
> 
> Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

...

>    power-domains:
> diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
> index f32dade67cf2..1d7de06fa0c5 100644
> --- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
> +++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
> @@ -9,5 +9,6 @@
>  /* GX_CLKCTL power domains */
>  #define GX_CLKCTL_GX_GDSC				0
>  #define GX_CLKCTL_GX_SLICE_GDSC				1
> +#define GX_CLKCTL_GX_MALU_GDSC				2

So you should have a new header for hawi.

Best regards,
Krzysztof

