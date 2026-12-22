Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936071;
	b=RosU0SnCg6vuj6Og98+GEf4BNH824+s6XHqeIIyeOIi6sguPZyovl0a3vsLtp40pl+rN
	 PikjTkQozSrBdHgK6QQFGkQjk7JdOFYXb3O9Laza2Etv/0XxV87HUQ+1+GboaaoHN67r4
	 p4Ci2oVQntnNElDiW7uDC4vh319h0+IMtL7ZIhTIJ8qhuLho4m92ncF8yXIsDBubEF4HU
	 h3hFpTV/wHFi0pUuCOZ8eVWVaCmCfyuEKuukoLf/vCFwkwOWfAqGFn/dlofX93QPLfNAl
	 7wV/hcsuAbZa5ZPrBXroPDbhhhLWR119QuAXWUP7oU/7F8KpeuTZzM2jack5WJlbSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eXymvJLkOtKzAu4a/9C/bVLqj4srJytU4A5sW6Vcx2Y=;
	b=5FlZt5E5f0YFO8guKBxwXJ72sY1zNIAx7ryHtN/BXDPVabc0iY72J7G4+OZJJdZVuQok
	 UgDm+pQtVzNnGjCH0vlbaawYmgNUV2SNDXfKxOUWDi+UPkHDTy57Y2VxJd+G5cVCcdO2F
	 Mts1WUlqWdt5zGPkhTSqiysOlg/AUFispI4fGz5nCrM4pzbw5cGMA3iv8wOSXZt2MEWtT
	 mXiUUruvzq2YuvJwghjrFRdr/uBP8WsFtQZiUbFBX8dJyDv9yn+BNh7rZGVlFJEJu2ZQn
	 l3g9L49mwiozMrxeWcn60AEJcT2GfYFiqb748Ij9dbMsLt3VGbnRPpbdhGEOLc1YHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=judSsHK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA32C606A31A;
	Tue, 22 Dec 2026 10:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=judSsHK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46921F000D9;
	Tue, 22 Dec 2026 10:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936071;
	bh=eXymvJLkOtKzAu4a/9C/bVLqj4srJytU4A5sW6Vcx2Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=judSsHK1erpvfkq41JqABwl+HYzH4PUcq9lk5MeT/TjRPh3YGQZfXSLspQF7WLUiy
	 n0q2WKnMVA9Yqk1GtZpIBjCwoqXImCpTOLnlPVeDdzrj2QYjXMXDTusPzXKvLrMYTb
	 57mEShO42te8ziArrf1i4pXyC+qInOSM9EbJ4E9dpo82/+AO7DYIr78r0QibWLy6Dl
	 NQBLHYu+z5BTu60VCkgzR9iOnIHtxevDsYJJlJLYyY75Wgiyk8AEUxxdgSVE05l3wW
	 6sF55zagCWR5k27dovSHV2PP6isbbJ/N3IHhnhzL7pFRMk27fwewazWaTbz5E4KQmT
	 stiFqQNjndHjQ==
Date: Tue, 22 Dec 2026 11:41:08 +0100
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
Subject: Re: [PATCH 06/12] clk: qcom: gpucc-glymur: Add support for Seca
Message-ID: <20261222-sophisticated-hilarious-cassowary-1eebda@quoll>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-6-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-6-9ecfc2684fc9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 09:26:08AM +0530, Taniya Das wrote:
>  static const struct of_device_id gpu_cc_glymur_match_table[] = {
>  	{ .compatible = "qcom,glymur-gpucc" },
> +	{ .compatible = "qcom,seca-gpucc" },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, gpu_cc_glymur_match_table);
>  
>  static int gpu_cc_glymur_probe(struct platform_device *pdev)
>  {
> +	if (of_device_is_compatible(pdev->dev.of_node, "qcom,seca-gpucc")) {

This scales poorly, just use device match data.

Best regards,
Krzysztof

