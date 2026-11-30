Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057448;
	b=GnUJ2rKKsfrQAc1Cjw4qdACfZYED45epm7iTRiSeeZKtPCyE8cBovWbKyOKm/LklSTBG
	 UakEy4Jb6Qe8QOaepnQawVIslbdF7qKJIMijcNv2xMbv+u4vScCk81SLCNk/CsS4qcRC7
	 Tt0juWa4dDLGwg+rQOF7zFsMVAk+ghSdCH46KUTi/AxgxTftYTNdRv1HM4D0amLOI0aKG
	 t0X+NxdhL2G16QbEgem9xZxuDbL0t/spHiiOEC/b5U/E2mNSOxfvnhe3t8pHySqKTlmpr
	 b8qHRdZfDQW/ubbyrXgCAgZIrDQmXySHC8JuSgBT0WDG8fv++TovytlIDglG19VMUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057448;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UtJYQwbpH95XzL90QxcQ0Jss0618vrDumjRIW6z+izw=;
	b=udjtWRkICfVMzUr7Nul/sK6RA36wry9IHKot9GFy+dHFkzO+bqnvDxwrjx5Onbnmwba4
	 Eebaa3zFhxQCL5toLgXpVLyTijo3lZ4Sxa6ULAuR3FVAU+i2HesMW+cFVNXI+jo4kyCMO
	 qwwdc4XDbmOlo/SyyMN1ldfU22BOmMCVWKF8b7rVpVdgn2v0Ut07VMKPIzrZ1KBCTqPjg
	 QVv1nS5xe2AFKWdtcOslHS9bTHzeRoCrM+BvOXBvM8+4eOMDFilhoh4C3iOqmDLH0YtAE
	 7rBviIwU3vE+mJBFuimnyP0VjRShzD3b/4qGz7TXtNRK+nAIQyGSLgxJkIFG/9U4GGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOn9lgL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C591606A330;
	Mon, 30 Nov 2026 16:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOn9lgL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646E21F00919;
	Mon, 30 Nov 2026 16:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057448;
	bh=UtJYQwbpH95XzL90QxcQ0Jss0618vrDumjRIW6z+izw=;
	h=Date:From:To:Cc:Subject;
	b=eOn9lgL1eGs2x8lmeg2icRjNtvF9ZaCzhEYKSdpg+00eUirh4clQprcImCE4SnNFJ
	 I5W++qnHPJj2n7wC5EUFeyMhuLd9m+Y1NezfUR0hc31bnw3MrUIXkkl4nLzIqdricJ
	 hWqed+NZA8wTbxpacbzo0dODBcYsQbRKP/IqxZNtuhvjAF3NqXa5A0+Lhz2luBd4/I
	 7HWGCamREYZWtP/98QhJ0ypbUQQj7s1JKdG9CLMv75rZ9qJQ/RpP07bPAFHLtZzUwI
	 PHc+nU22JixLQenan7pGcEhJn1ySFs2+KOczpZ7UEH8eTKG16CSKi9sYF0fl+/l0OR
	 xnkjcOsQt5kzg==
Date: Mon, 30 Nov 2026 11:50:46 -0500
From: Brian Masney <masneyb@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [GIT PULL] clk fixes for v7.4-rc6
Message-ID: <aw2pZtCi8SnV37Tc@x1g10>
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
User-Agent: Mutt/2.4.3 (2026-10-09)

Hi Linus,

Here's five small fixes for v7.4 that have been in linux-next for a few
weeks with no reported issues. Details are in the signed tag. Please
pull.

Thanks,
Brian


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git tags/clk-fixes-for-linus-v7.4

for you to fetch changes up to 65cf6d500df204cd5bb487773b26c9221d73a247:

  Merge tag 'qcom-clk-fixes-for-7.4' into clk-fixes (2026-11-30 11:06:12 -0500)

----------------------------------------------------------------
clk fixes for v7.4-rc6

Qualcomm Glymur GCC
  - Use collapse voting for PCIe and PCIe PHY power domains shared with
    other masters, including domains enabled by boot firmware.
  - Retain USB and USB PHY power domains to preserve configuration and
    fix USB host controller resume from suspend.

Samsung Exynos
  - Properly handle deferred probe of the AudioSubsystem clock
    controller.
  - Fix integration of clock controller and power domains on Exynos5250
    and Exynos5420: be sure device runtime resumed before proceeding
    with probe and defer probe till the power domain is available.

----------------------------------------------------------------
Brian Masney (2):
      Merge tag 'samsung-clk-fixes-7.4' into clk-fixes
      Merge tag 'qcom-clk-fixes-for-7.4' into clk-fixes

Jagadeesh Kona (1):
      clk: qcom: gcc-glymur: Use PWRSTS_RET_ON flag for USB GDSCs

Marek Szyprowski (3):
      clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks
      clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe
      clk: samsung: exynos5-subcmu: Defer probe until power domains are available

Taniya Das (1):
      clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs

 drivers/clk/qcom/gcc-glymur.c            | 46 +++++++++++++++++++++++++-------
 drivers/clk/samsung/clk-exynos-audss.c   | 33 ++++++++++++++++-------
 drivers/clk/samsung/clk-exynos5-subcmu.c | 27 ++++++++++++++++---
 3 files changed, 83 insertions(+), 23 deletions(-)
