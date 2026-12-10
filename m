Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931155;
	b=HXscbiX8rDA6cepy75LZJLArfDzymkSUFRr+BAGpcI6Li1ldJeILxrCQXC3XJbj2U+IC
	 qhyxGmER5F9YadLJX8J+pV1WVTJBLzVbMIdceSD6hbdC7z2CUwN61jsZqR7mOe1XBpm5j
	 pKfThzuNgrtyFNl8jWnSivvEvYSoI+gfrUIgO0ap6RtqPTEqLgTp8/OwUh8Hg15zzunpB
	 BUt8TPbwnisdNPAbKXtOGFfEm4DZ3HQGc7MdcaGJhMPhv19uphkvmEjQiyxBs7Klm/fR+
	 AP2BcAfkDvPVXLaRaP4iS4+jWY61nTNJ6yydYMOUfpfR9DdvHiK+LY1fLicr/6Ui9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=6+2hKqrDTmk/4j1HtyRBS+M03/C5uMEG4lSipl26YHA=;
	b=32lcUxwyI9vM3BndpTFyQGWbV5WEzT8yIIlWWa0A7W1Nwq1P0ia6oLvbiCrURwWOt2JO
	 9NtT0ZS7wY3l5ieYNHYwXXHVSxLNIJe39LO8QtHkVS5hMKEGM9W5/bxoeODa5xlYQN0gy
	 O8TPx2k3mr7+Pg7wugHXV9SE94+cppPaX/3D/XcTbnxDEEs6POqCoeEKGnhFn8N4NAS/T
	 MhXQRzvL4wR69dbIGz9/1QUTZKHmp4J7jYviAqdZcA7gV4oAzZugLSz2KIIUqukC3usJi
	 ffYVe5S1K6xRm93AZxd7dkpv+4bOLdkctbQSdFa8r0BLi/ZrQZqzQcruDVvN75zE1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dO/yGvYo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4501B606A31A;
	Thu, 10 Dec 2026 19:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO/yGvYo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FABF1F0092B;
	Thu, 10 Dec 2026 19:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931154;
	bh=6+2hKqrDTmk/4j1HtyRBS+M03/C5uMEG4lSipl26YHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dO/yGvYoCJEfmh5PcYWtbPFI3LbLy1naZZf0ONlLTsci+I4Y8S6UelU0C+/fyiYnw
	 Un4bR/KEkDpzklXc4PvcuvciTGYk4oCfzgY36pmhyVc4bCFlXSNvQm//WY3VJLyTZt
	 Lqgb5eGhGGDSQnTfXjLrG4Hx+69tAXYptm20sqFVzxjwUhepQFdDtzT67TSNvNrHnj
	 KrHJFa9XxuCuo+mfm6aJjbXb0AFNG5JE+4nF2cFNcI6wVReXCImWrjhHQxkcfSjPSE
	 laS0bHHLi+9/uW9X7kcbk03dVYStrg5xkbOs8GZ4JAj5ogJxds0B3MrRcieQO53Glf
	 CNE1I2afq79Ug==
Date: Thu, 10 Dec 2026 14:32:32 -0500
From: Brian Masney <masneyb@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [GIT PULL] Allwinner clk changes for 7.5
Message-ID: <axr-UNRHaPS2UOEV@x1g10>
References: <axrtS-g701UJumBb@home.wens.tw>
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
In-Reply-To: <axrtS-g701UJumBb@home.wens.tw>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Fri, Dec 11, 2026 at 02:19:55AM +0800, Chen-Yu Tsai wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-clk-for-7.5
> 
> for you to fetch changes up to b5bf2acdefc53631921a0877243bc2c9bf18143e:
> 
>   clk: sunxi-ng: a523: export the main CCU OF module alias (2026-12-03 21:37:29 +0800)
> 
> ----------------------------------------------------------------
> Allwinner Clock Changes for 7.5
> 
> The main addition this cycle is support for the Allwinner A733 main CCU
> and PRCM (R-CCU) clock and reset controllers, along with dual-pattern
> SDM support in the sunxi-ng library. The A733 DT bindings and header
> IDs are shared with the A733 DTS changes, if we do end up landing them
> this cycle.
> 
> For Display Engine 3.3, the clock and reset definitions were fixed, and
> the plane-mapping registers are now exported via a regmap for the DRM
> driver rather than being preset by the clock driver.
> 
> Several bugs across existing drivers and helpers were also fixed:
> - Avoid 32-bit overflow in N-K-M rate calculations on 32-bit ARM
> - A31: fix LCD CH0 and IEP clock mux bit widths
> - R40: select REGMAP_MMIO in Kconfig
> - H6: allow the S/PDIF clock to set the audio PLL rate, and keep both
>   parents enabled while switching the VP9 clock
> - H616: gate PLLs via their output enable bit instead of powering them
>   down, register CPU and GPU PLL notifiers before their mux notifiers,
>   fix the EMAC 25 MHz clock parent/divider, and allow S/PDIF to set the
>   audio PLL rate
> - A523: export OF module aliases for the main and MCU CCU drivers
> 
> ----------------------------------------------------------------
> Arun Iyengar (4):
>       clk: sunxi-ng: h616: Fix the EMAC 25 MHz clock parent and divider
>       clk: sunxi-ng: h616: Let the S/PDIF clock set the audio PLL rate
>       clk: sunxi-ng: h616: Gate the PLLs with their output enable bit
>       clk: sunxi-ng: h616: Register GPU PLL notifier before mux notifier
> 
> Chen-Yu Tsai (1):
>       Merge branch 'sunxi/shared-dt-ids-for-7.5' into sunxi/clk-for-7.5
> 
> Herman verschooten (1):
>       clk: sunxi-ng: sun6i-a31: Fix LCD CH0 and IEP clock mux widths
> 
> Ilya Titov (1):
>       clk: sunxi-ng: h616: register CPU PLL notifier before mux notifier
> 
> Jernej Skrabec (4):
>       clk: sunxi-ng: h6: Let the SPDIF clock set the audio PLL rate
>       clk: sunxi-ng: h6: Keep both parents running while switching VP9 clock
>       clk: sunxi-ng: de2: Fix Display Engine 3.3 definitions
>       clk: sunxi-ng: de2: Export register regmap for DE33
> 
> Junhui Liu (8):
>       dt-bindings: clk: sun60i-a733-ccu: Add Allwinner A733 support
>       clk: sunxi-ng: sdm: Add dual patterns support
>       clk: sunxi-ng: a733: Add PRCM CCU
>       clk: sunxi-ng: a733: Add PLL clocks support
>       clk: sunxi-ng: a733: Add bus clocks support
>       clk: sunxi-ng: a733: Add mod clocks support
>       clk: sunxi-ng: a733: Add bus clock gates
>       clk: sunxi-ng: a733: Add reset lines
> 
> Pengpeng Hou (3):
>       clk: sunxi-ng: r40: select REGMAP_MMIO
>       clk: sunxi-ng: a523: export the MCU CCU OF module alias
>       clk: sunxi-ng: a523: export the main CCU OF module alias
> 
> Romain TISSERAND (1):
>       clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations
> 
>  .../bindings/clock/allwinner,sun60i-a733-ccu.yaml  |  107 +
>  drivers/clk/sunxi-ng/Kconfig                       |   12 +
>  drivers/clk/sunxi-ng/Makefile                      |    4 +
>  drivers/clk/sunxi-ng/ccu-sun50i-h6.c               |    9 +-
>  drivers/clk/sunxi-ng/ccu-sun50i-h616.c             |   59 +-
>  drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c         |    1 +
>  drivers/clk/sunxi-ng/ccu-sun55i-a523.c             |    1 +
>  drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c           |  277 +++
>  drivers/clk/sunxi-ng/ccu-sun60i-a733.c             | 2402 ++++++++++++++++++++
>  drivers/clk/sunxi-ng/ccu-sun6i-a31.c               |   12 +-
>  drivers/clk/sunxi-ng/ccu-sun8i-de2.c               |   82 +-
>  drivers/clk/sunxi-ng/ccu_nkm.c                     |   30 +-
>  drivers/clk/sunxi-ng/ccu_sdm.c                     |   52 +-
>  drivers/clk/sunxi-ng/ccu_sdm.h                     |   29 +-
>  .../dt-bindings/clock/allwinner,sun60i-a733-ccu.h  |  291 +++
>  .../clock/allwinner,sun60i-a733-r-ccu.h            |   38 +
>  .../dt-bindings/reset/allwinner,sun60i-a733-ccu.h  |  129 ++
>  .../reset/allwinner,sun60i-a733-r-ccu.h            |   23 +
>  18 files changed, 3492 insertions(+), 66 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/clock/allwinner,sun60i-a733-ccu.yaml
>  create mode 100644 drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c
>  create mode 100644 drivers/clk/sunxi-ng/ccu-sun60i-a733.c
>  create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
>  create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-r-ccu.h
>  create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-ccu.h
>  create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-r-ccu.h

Pulled into clk-next

Brian
