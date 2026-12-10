Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930999;
	b=jt6OM3dTBlr9bwxKuu1OPZ8U0Dl7cq+oz1P3frIkh1sw1HaRjWxq3y9n9ycV0+FrZoni
	 cPtWGkudC3vJ60zJqA443tSvHFuwI8Io1mla+uPRJM+VAxcgLWZA8RxOU62X79YGZRu9b
	 24fkdxj0oWJEsXYOU3Z59wxK7HX+wlYdzDF2xAmFGvP9Jh4SvVIfIffelraFVIABmbbHD
	 wKkfCkb0ixfMCj4lHEHyIBqjyqhJYGrkwV5DdnzyvWrPW/ZylrUm57C44zZzsZ58ZMj3R
	 /iUXa72bmrIcdZ+My8cKYJEVUV27V31QYFREHJp50eNrgDyTzqp/mxQm/mY5r116PeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930999;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=+kETmVLAaSQZqKaHhlu+WyHBf96SLEnt/Nyf6UtY3vs=;
	b=tn7PSp+9WDAWsR3CZZiQFBmcj5oOq/mxCtpfF/x7CUDrg8GlT8HSWUPFvM1mMlo0V2DA
	 Iz7bs/88wwwZTzrk2jYRPRcf3w6sDShE2RZIMJjY31VASzyVBHS1Cdd1XXHKHORHs/N/8
	 jX3Oc2KV4IKyEUukY4PUueeScgBeg/eff1BzqjKm+j4k18iO4Zk3CLo3SOFXKLmyOXHxr
	 fSQUguJEIYLgKQUOJkL3rbaYa0aA5V0K2VIz5XoagsGerf5+mBD6yRoBNZ1NAer4EdZTs
	 IjFqigxXM9NneMnoyLzytNC8x4uU46SJ5GXwdWXCEiOabudOXF7lFX0hcRfTLgIlkew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cx5Edcgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455C3606A325
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 19:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cx5Edcgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E031F00936;
	Thu, 10 Dec 2026 19:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930998;
	bh=+kETmVLAaSQZqKaHhlu+WyHBf96SLEnt/Nyf6UtY3vs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cx5EdcguBm+4Jw/rR0XdrGavj7wLxSgK9mvXOlD+6RbZXAVsaE1Exn16gNki8y1y6
	 elkxLNF2wiUp4r4jkKDmHmTRxgndpa7jiFun+Bl3VkopbBJvxQWQhiwUj2h4ajwi0i
	 5SPp5ds7Kuly6XIslY0MfiOG6Mj39pwFS5GX8nwIGU9+20wSZpypPyorI/CaamQ7Y1
	 +1JcTL1yEIn8RBLp/xIiSbA6Zws9KZY6Kwb5hpqpDLhCFnlYBXV3iQfz4I34bq/pcv
	 fDRkv3HwNzfB9cjAQRTgQw0nhhrpKbxOLBaiGQz/vef7K8KGUS9ojqJrS6Vu74foM9
	 JO51KKhIzBH5w==
Date: Thu, 10 Dec 2026 14:29:56 -0500
From: Brian Masney <masneyb@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [GIT PULL] Rockchip clock changes for 7.5
Message-ID: <axr9tHakGK-f7ZKt@x1g10>
References: <FfVl1wLOQkGTZ9SHW9E6Zw@sntech.de>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <FfVl1wLOQkGTZ9SHW9E6Zw@sntech.de>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Wed, Dec 09, 2026 at 07:17:55PM +0100, Heiko Stuebner wrote:
> Hi old and new clock maintainers,
> 
> please find below a pull-request with Rockchip clock changes for 7.5
> so for the next merge window.
> 
> Please pull.
> 
> Thanks
> Heiko
> 
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git tags/v7.5-rockchip-clk1
> 
> for you to fetch changes up to d8f34c2d5a2df7f5237f76060dd93df1d0395be2:
> 
>   clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing (2026-12-08 23:59:24 +0100)
> 
> ----------------------------------------------------------------
> New clock controller for RK3572 and a fractional divider type spread
> over multiple registers.
> 
> Clocks for the DDR monitor on RK3576, RK3588.
> 
> A bunch of fixes for wrong bits/clock relations/driver setup for
> rk3066 PLLs, rk3188, rv1103b, rk3562, rk3576, rk3588 and removal of some
> left over dead code.
> 
> ----------------------------------------------------------------
> Dustin Lundquist (1):
>       clk: rockchip: pass the mux mask, not its width, for table muxes
> 
> Elaine Zhang (4):
>       dt-bindings: clock: rockchip: Add RK3572 CRU
>       clk: rockchip: Add 24-bit fractional divider support
>       clk: rockchip: Add composite clock macro with mux table
>       clk: rockchip: Add RK3572 clock and reset support
> 
> Heiko Stuebner (1):
>       Merge branch 'v7.5-shared/clkids' into v7.5-clk/next
> 
> Nicolas Frattaroli (6):
>       clk: rockchip: Remove dead code from softrst driver
>       clk: rockchip: softrst: Remove unused num_regs member
>       dt-bindings: clock: rk3588: add PCLK_DDR_MON_CH clocks
>       dt-bindings: clock: rk3576: add more DFI clocks
>       clk: rockchip: rk3588: add PCLK_DDR_MON_CH gate branches
>       clk: rockchip: rk3576: add missing DFI clock branch
> 
> Praneeth Balasubramanian (1):
>       clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing
> 
> Sebastian Reichel (1):
>       clk: rockchip: rk3576: create proper platform device
> 
> Shawn Lin (2):
>       clk: rockchip: rk3562: fix wrong gate register for clk_gpll_mux_to_ddr
>       clk: rockchip: rv1103b: fix wrong PMU CLKSEL register on
> 
> Tim Surber (1):
>       clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent rate
> 
> Yalçın Can (1):
>       clk: rockchip: rk3188: uart0/1 pclk on rk3066 comes from hclk_ahb2apb
> 
> Yibo Tan (1):
>       clk: rockchip: Unregister notifier on multi-PLL registration failure
> 
>  .../bindings/clock/rockchip,rk3572-cru.yaml        |   57 +
>  drivers/clk/rockchip/Kconfig                       |    7 +
>  drivers/clk/rockchip/Makefile                      |    2 +
>  drivers/clk/rockchip/clk-cpu.c                     |    4 +-
>  drivers/clk/rockchip/clk-fractional-divider-v2.c   |  354 ++++
>  drivers/clk/rockchip/clk-pll.c                     |   13 +-
>  drivers/clk/rockchip/clk-px30.c                    |    3 +-
>  drivers/clk/rockchip/clk-rk3036.c                  |    3 +-
>  drivers/clk/rockchip/clk-rk3128.c                  |    3 +-
>  drivers/clk/rockchip/clk-rk3188.c                  |    8 +-
>  drivers/clk/rockchip/clk-rk3228.c                  |    3 +-
>  drivers/clk/rockchip/clk-rk3288.c                  |    3 +-
>  drivers/clk/rockchip/clk-rk3308.c                  |    3 +-
>  drivers/clk/rockchip/clk-rk3328.c                  |    3 +-
>  drivers/clk/rockchip/clk-rk3368.c                  |    3 +-
>  drivers/clk/rockchip/clk-rk3399.c                  |    6 +-
>  drivers/clk/rockchip/clk-rk3562.c                  |    2 +-
>  drivers/clk/rockchip/clk-rk3568.c                  |    6 +-
>  drivers/clk/rockchip/clk-rk3572.c                  | 2022 ++++++++++++++++++++
>  drivers/clk/rockchip/clk-rk3576.c                  |   43 +-
>  drivers/clk/rockchip/clk-rk3588.c                  |   14 +-
>  drivers/clk/rockchip/clk-rv1103b.c                 |    4 +-
>  drivers/clk/rockchip/clk-rv1108.c                  |    3 +-
>  drivers/clk/rockchip/clk-rv1126.c                  |    6 +-
>  drivers/clk/rockchip/clk.c                         |   12 +-
>  drivers/clk/rockchip/clk.h                         |   93 +-
>  drivers/clk/rockchip/rst-rk3506.c                  |    3 +-
>  drivers/clk/rockchip/rst-rk3528.c                  |    3 +-
>  drivers/clk/rockchip/rst-rk3562.c                  |    3 +-
>  drivers/clk/rockchip/rst-rk3572.c                  |  738 +++++++
>  drivers/clk/rockchip/rst-rk3576.c                  |    3 +-
>  drivers/clk/rockchip/rst-rk3588.c                  |    3 +-
>  drivers/clk/rockchip/rst-rv1126b.c                 |    4 +-
>  drivers/clk/rockchip/softrst.c                     |   54 +-
>  include/dt-bindings/clock/rockchip,rk3572-cru.h    |  561 ++++++
>  include/dt-bindings/clock/rockchip,rk3576-cru.h    |    6 +
>  include/dt-bindings/clock/rockchip,rk3588-cru.h    |    4 +
>  include/dt-bindings/reset/rockchip,rk3572-cru.h    |  713 +++++++
>  38 files changed, 4647 insertions(+), 128 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/clock/rockchip,rk3572-cru.yaml
>  create mode 100644 drivers/clk/rockchip/clk-fractional-divider-v2.c
>  create mode 100644 drivers/clk/rockchip/clk-rk3572.c
>  create mode 100644 drivers/clk/rockchip/rst-rk3572.c
>  create mode 100644 include/dt-bindings/clock/rockchip,rk3572-cru.h
>  create mode 100644 include/dt-bindings/reset/rockchip,rk3572-cru.h

Pulled into clk-next

Brian
