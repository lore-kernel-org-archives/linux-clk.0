Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178419;
	b=MNc4rUpDmPl72XqLpneqrcd4zEk04vimK/ovfYf6X0VTHIVg4Uc5AdoQ5IBkh38gvWvN
	 /p+yRJanfaRvNLDlemv0upPl9O7fLxmnFVqqdub2q+qMcxy1W8xWLV1rUt6RjH+307R2j
	 NwXF+xnkRE8mLVdFVKV/RU67gKVTh3QJk6096LMkEhsKICvtaMyfcTizdpll7kLgszPps
	 0KQB5OzbcKIOq9uQnYkeoMCs4Q71XhZjS+j6Fko7kqZb2/vi8g7ywPASb72Klkz1XQX7z
	 E+g6+mUHOGjkUzpDBqeH3OkAm18B42GVenGaGxCCwu/jYxY7TdDUPRFzZn+eldnDpbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178419;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pi/ZAZkUA/bqgDwP9smiesNSr6ILjk/mzWJ+aeak3+4=;
	b=X90CCnYvCTEPu5tgwUGM4+pLYg7ll50nBE86epBN5Eibe83zaBVeU3/wyy4e6PHUfA88
	 jhQd6PM3uZjw4YspSYGDuD21NNS/ZI1jB8sCCuoD0sS93Wh0aEUthKDV/anzqKg0qhPqe
	 DQyUJH4GE2FXIJ1fOjhOfrBeqEzNCtye0jr2KfxarXe1jG77VNyKBiUdY+g0LkmmcD2rZ
	 6ND7c8qWAl7xfJyG5qHTyKeTCO62TAYtbDQVo8Hvr57qLRqVRZ6hLKC+rih/3f3NOCV8j
	 xRgP4EHgRo1YrtRlSZn3iKOT5O0hjijPN7+GmnMrOeP1POLc+vgsjsGi+6BFNMceZ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1V0bZnq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DBC606A31D;
	Sun, 13 Dec 2026 16:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1V0bZnq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006181F00936;
	Sun, 13 Dec 2026 16:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178418;
	bh=Pi/ZAZkUA/bqgDwP9smiesNSr6ILjk/mzWJ+aeak3+4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P1V0bZnqn/ht/7bziCeDWoa7uAkfggMcf4prBweIBGGeuZhpzM+irRa6HXX67BK21
	 ///3+aZTNDLJhnz4u1shwLu9J3RYdgGzMngNLo1oSItAoq8gugOU2a+gofqJvM5ck0
	 +4IkAmLwjjLvgHK4kFnnnv7pCKEB09VIOQ6LztQjcHzxULpN3yRiEmd7uAmWY10tuE
	 IWN30LfNd1OZUvw/Qj4ZD2rk2pS6pEtVJLxP39beimvC8cp2lCPuOJbU9MLT2SxAdH
	 GVo7M/bBQknD/EFUiHoPXRKDk+F+3XPoGRrAHkimU1K5lgDkaj+Fpjxx1EiNT8yrlz
	 AjxRdxVC1vF/w==
Date: Sun, 13 Dec 2026 10:13:35 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Yong Zhang <zy349931@163.com>
Cc: sboyd@kernel.org, abelvesa@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: dispcc-sm8550: do not park the MDP RCG at
 probe
Message-ID: <ax7DZpKs9Ty2_1LO@zenbook>
References: <20261213140626.10553-1-zy349931@163.com>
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
In-Reply-To: <20261213140626.10553-1-zy349931@163.com>

On Sun, Dec 13, 2026 at 10:06:26PM +0800, Yong Zhang wrote:
> disp_cc_mdss_mdp_clk_src is registered while disp_cc_sm8550_probe() is
> reconfiguring DISP_CC PLL0, so the force-enable in
> clk_rcg2_shared_init() cannot see the RCG turn on and logs:
> 
>   disp_cc_mdss_mdp_clk_src: RCG did not turn on
> 
> The RCG is enabled later by the display controller and works fine.  Use
> clk_rcg2_shared_no_init_park_ops so registration only caches the current
> configuration instead of parking the clock.
> 
> This clock is shared by the sm8550, sm8650 and sar2130p compatibles.  The
> sm8450 driver already uses the same ops for its MDP RCG, where parking
> at probe caused a display glitch (commit 8464e2284fec
> ("clk: qcom: dispcc-sm8450: Fix disp_cc_mdss_mdp_clk_src ops")).
> 
> Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and the
> display works.
> 
> This change was developed with AI assistance: the analysis, initial patch
> text and the device testing were done with an AI coding assistant, and the
> submitter reviewed the result and takes responsibility for it.

Thank you for your patch, Yong.

Please instruct your agent to omit this last paragraph - you might
absolutely use AI, but you're still the responsible human. (Which also
means that you should manually add your signed-off-by when you have
determined that the patch meets the requirements of the certificate of
origin)

I'm dropping the paragraph as I merge the change, this time.

Thank you,
Bjorn

> 
> Signed-off-by: Yong Zhang <zy349931@163.com>
> ---
>  drivers/clk/qcom/dispcc-sm8550.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
> index 030fc7ef1..cae4643ad 100644
> --- a/drivers/clk/qcom/dispcc-sm8550.c
> +++ b/drivers/clk/qcom/dispcc-sm8550.c
> @@ -622,7 +622,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
>  		.parent_data = disp_cc_parent_data_8,
>  		.num_parents = ARRAY_SIZE(disp_cc_parent_data_8),
>  		.flags = CLK_SET_RATE_PARENT,
> -		.ops = &clk_rcg2_shared_ops,
> +		.ops = &clk_rcg2_shared_no_init_park_ops,
>  	},
>  };
>  
> -- 
> 2.56.1
> 
