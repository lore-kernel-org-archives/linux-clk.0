Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337070;
	b=DXaECwO3vW/mbnIOrNJMhHV6iYPqweRD3v9G7xmJn08ozGZCkqf19IKG3FLABccRG4sT
	 cc7K8zulaX8sRg4G3w+FSyj0pCCuE4fCNncZAuLusDezaR8s0JRSTyWXXrtMJtnO/W4gK
	 SI6CKaKn14pam5HehUddq7pTNwfbtMD3xKXJQ2NGSGdVp2nVl7FKH5V+EyGm/hmeP33DU
	 KcqkDAGUZuvmQTVyv9Co4pHamuyyaeApZ2tfA0EfaoQSRcGBVXf1ESVDdovkagsVyylH9
	 cFhjyAS9VFbPcb+RW5DNXQVatdRuurFvXv9fN7/dOeY9sSKnRyFZrOQVLNy6BgWFzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337070;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=0VPaOXS4PymSBmWP0pqEQpI4s6z5pqb2pCvodAAhxFM=;
	b=dKOX+7Tosrw0IRDkH8uI1lVRw6I9o35Q6g+mhEHmvP3D08/e7rX2S2OVR7/wPeIzBqC1
	 rTr8w1j956K6tKLnkHUEKdP2nK8WpyUSzUOFzQ0ptdL5JyvKZXKL/kFDKFVQ1sJkI6WE/
	 0ZxYHBG/Vk8VCzuIhZ78MKCWnQoKGHBMq5GzAOFiOw8NQbWtrNRdqYFDdVgRCOCbJff9v
	 RUsGUIZZtROZbbkDxnH7AeLyIIe0JmZXKvs3c4QH+4dW6bJpNa32Wt8E1hVxjVOKWhbpY
	 cehTn9kOm2G44kdP+FrW/RudIPp7yVN3hBx9Srk9CGFi+OKMPHq5G4W27c5BpdEH8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8K3Lcg7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DFC606A31D;
	Tue, 15 Dec 2026 12:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8K3Lcg7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7AA1F01564;
	Tue, 15 Dec 2026 12:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337070;
	bh=0VPaOXS4PymSBmWP0pqEQpI4s6z5pqb2pCvodAAhxFM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j8K3Lcg774EQO/LYPKmFotQ87JVdJnAYfS+P+uCKnNN/Qpp1iF+ohcZ/9xZtvBI/Q
	 GOx9BaBlEAdyR6n+HniBQKlYvNaT2NEL2xnuy30wWdLR7B9H374ofWorm1KT6xTXle
	 xum2ByhKmcIiRI3Fxz6isrQYeAXNV2Uy+XVLZVrKQMgaUUqFowCrclUUeqUDEt92rC
	 W7t5dr9BC3R8tKt9TQTTR+liJNiuSFnHOihh7lGgadiI4Gn9T5uVz/jhGQ4g8CPI+0
	 3GK14cmbm8wIXhyC1QUOMRMYY191f+zp3iHrxt4Pif7cmI8r0aTpDsp3MKAj7pmeU3
	 Xmlm6AIpcZiBg==
Date: Tue, 15 Dec 2026 07:17:48 -0500
From: Brian Masney <masneyb@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Sreeshankar K <sreeshankar0910@gmail.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Yong Zhang <zy349931@163.com>
Subject: Re: [GIT PULL] More Qualcomm clock updates for v7.5
Message-ID: <ayEv7E_1ctkVr9ED@x1g10>
References: <20261214222649.1458224-1-andersson@kernel.org>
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
In-Reply-To: <20261214222649.1458224-1-andersson@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Mon, Dec 14, 2026 at 04:26:48PM -0600, Bjorn Andersson wrote:
> 
> The following changes since commit 75fb3114613c6f05b3662deccd4b34746b958e67:
> 
>   clk: qcom: apss-ipq5424: fix 'ipa' typos (2026-12-09 13:11:01 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-clk-for-7.5-2
> 
> for you to fetch changes up to ed1e900a76e022c96be0cbd9254bec998db1fdd3:
> 
>   clk: qcom: Add Global Clock Controller (GCC) driver for SM7250 (2026-12-13 21:41:42 -0600)
> 
> ----------------------------------------------------------------
> More Qualcomm clock updates for v7.5
> 
> Add the SM7250 Global Clock Controller and fix camera interconnect
> power collapse and display clock probe issues.
> 
> - Add the SM7250 Global Clock Controller driver and Device Tree
>   binding for clocks, resets, and power domains.
> - Keep the multimedia interconnect voted on while the TITAN_TOP
>   camera power domain is active on Eliza and SM8750. Prevent a stuck
>   power collapse from causing subsequent RPMh bandwidth requests to
>   time out.
> - Leave the MDP clock source unparked at probe on SM8550, SM8650,
>   and SAR2130P to avoid a spurious clock enable failure while the
>   display PLL is being reconfigured.
> 
> ----------------------------------------------------------------
> Sreeshankar K (2):
>       dt-bindings: clock: Add SM7250 global clock controller
>       clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> 
> Wenmeng Liu (2):
>       clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
>       clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC
> 
> Yong Zhang (1):
>       clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
> 
>  .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |   13 +-
>  drivers/clk/qcom/Kconfig                           |   10 +
>  drivers/clk/qcom/Makefile                          |    1 +
>  drivers/clk/qcom/camcc-eliza.c                     |    6 +
>  drivers/clk/qcom/camcc-sm8750.c                    |    6 +
>  drivers/clk/qcom/dispcc-sm8550.c                   |    2 +-
>  drivers/clk/qcom/gcc-sm7250.c                      | 2277 ++++++++++++++++++++
>  include/dt-bindings/clock/qcom,sm7250-gcc.h        |  163 ++
>  8 files changed, 2473 insertions(+), 5 deletions(-)
>  create mode 100644 drivers/clk/qcom/gcc-sm7250.c
>  create mode 100644 include/dt-bindings/clock/qcom,sm7250-gcc.h

Merged into clk-next

Brian
