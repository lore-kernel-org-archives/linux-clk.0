Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028152;
	b=aDRFhK/jMXaPwfcuFS4X4F68n2qnmSEPNAFe/b3vyAY2Pj3CMr0APkDb8jk60JQqCoLs
	 3h0WeigV9JvFFHA8j7mbrMaBGv4aopDNVDeOEgu/As3GEIGszPf8Rth4BJXEIVz1GNPXW
	 JrJI+8EXD9EtnXrGRfS7+j+Y+2Y42TYb0IswcbFlzGkC5m5Qj2Bmkb34G5JdD63wwasC3
	 LyNARiiQtHKgRCeyK/d3JtyoF2ik3JaNyoVi7Tk/89CXhol0/MqOI1k2XJkUmG8CGjxJs
	 SOxU3owV37OUqoDSgBCae0SpxBgSU7xoc9vJMU8IFeYq7O0hdWaCd8U4JvCOblavomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028152;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IP7LsNO++gTsxf9WzVtw2hUiQdhtSuBwQpl2aT7doRA=;
	b=wY9ZXPxIRdlW5PDc0Z2VnFiu8mYNDjQvlzCZlmFaxy/87rbdNVEs41S0jK0vesRGVqwv
	 BFdonnjTq67TmSgAlnB1OTwn58nsVn/T33ZusXloGssZki+LdPDRjjhuhcBVlvDUopVB0
	 Oj42nTC3sGeofrhV5oFm8qsL9cHkvi9Wf66RLS83Pryxl7psbhf4DaFwoK89Hs1WE0oXa
	 0Co//I5YsQFffBZkNe3JCQQ8OUftn+HgYLxArw6LNFJ5Bw/fFcxisSn+m5HKnQgMWCzbv
	 3hm4p6y9Lqo0Q8FrrxONnBs/l6l0wMMOYRHqApXGjvqkIqOFyEHVUB5Pj+pkOd/VCEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fO45OXnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 653EB606A31C;
	Mon, 30 Nov 2026 08:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fO45OXnX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E4D9F1F00896;
	Mon, 30 Nov 2026 08:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028151;
	bh=IP7LsNO++gTsxf9WzVtw2hUiQdhtSuBwQpl2aT7doRA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fO45OXnX5ZfPfvgUWJ/UXDQ7INirdUSkDAk9tKwh8Ohr4dQmzBtEC1Io3xnpypiLI
	 NDPd92xF7xrHnFlo3hAFg+6DR9i0t5+gqyGHKF3EOZx6cCLrWMID8RuKfBT1gFxMze
	 AtlhaL7jc3lWD+h2ZvgOV6uWJ/40YniOTXoWffhGjy3OMIEK+NGSfIHPhJO3ncq9HJ
	 +C0wIYyH+McxTSkm0VljwOZa0yKBXl63J9cF2I2JyRiec9DbNG3Pe5f6ESrA9dBZt5
	 t2l2RzaA4s5ONigtcD3pwSWHsqm26AtEpuYzdWpZChMzOmxmoUODaMUxzywhrqNPPZ
	 rMDCMxCLcWb+Q==
Date: Mon, 30 Nov 2026 09:42:24 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
Message-ID: <3g25pxg3sotrail6bc3te4zhzsafptccke5tqcyy3lhntzmbmk@4jgitmgqqnhb>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
 <363a8b32-6f11-4da4-9f67-c7f34599ba8a@oss.qualcomm.com>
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
In-Reply-To: <363a8b32-6f11-4da4-9f67-c7f34599ba8a@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 11:55:23AM +0530, Jagadeesh Kona wrote:
> 
> 
> On 11/27/2026 5:11 PM, Bartosz Golaszewski wrote:
> > Add the RPMh clocks present on the Qualcomm Seca SoC.
> > 
> > Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> > Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> >  drivers/clk/qcom/clk-rpmh.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
> > index 68640e5904a6484a37d48124f9d253d15c9602e7..178f39ca3aef8bfffcde2b7065884d1408eb24e1 100644
> > --- a/drivers/clk/qcom/clk-rpmh.c
> > +++ b/drivers/clk/qcom/clk-rpmh.c
> > @@ -994,6 +994,21 @@ static const struct clk_rpmh_desc clk_rpmh_nord = {
> >  	.num_clks = ARRAY_SIZE(nord_rpmh_clocks),
> >  };
> >  
> > +static struct clk_hw *seca_rpmh_clocks[] = {
> > +	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div1.hw,
> > +	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div1_ao.hw,
> > +	[RPMH_LN_BB_CLK2]	= &clk_rpmh_ln_bb_clk2_a1.hw,
> > +	[RPMH_LN_BB_CLK2_A]	= &clk_rpmh_ln_bb_clk2_a1_ao.hw,
> > +	[RPMH_LN_BB_CLK3]	= &clk_rpmh_ln_bb_clk3_a1.hw,
> > +	[RPMH_LN_BB_CLK3_A]	= &clk_rpmh_ln_bb_clk3_a1_ao.hw,
> > +	[RPMH_IPA_CLK]		= &clk_rpmh_ipa.hw,
> > +};
> > +
> > +static const struct clk_rpmh_desc clk_rpmh_seca = {
> > +	.clks = seca_rpmh_clocks,
> > +	.num_clks = ARRAY_SIZE(seca_rpmh_clocks),
> > +};
> > +
> 
> I see the clocks list is same as nord, so can we please use nord as the fallback
> compatible for seca, similar to how maili reuses the hawi clocks and this change
> can be dropped.
> 

I think a separate compatible without a fallback is better, if aything
we can reuse nord_rpmh_clocks list for this compatible?

Bart
