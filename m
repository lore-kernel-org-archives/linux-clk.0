Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655545;
	b=JtufG2rbh5lT8DF9BbVRWmKXz4lNaO5aLuUCr0KWQeOfvMnnArZVkTRChFPo4A68eFcK
	 6snKdzn9rwIhkZhyI28Hxmk0yXzBjD5r8Fln5JXJ+aciQ1IHRPzev2XoWxSpBZp5+gamT
	 zjVqnU6kIWJferT78Eijp5tbwnDK2Yzf0ud4uVLq/uZ6fUZgCX1pxHU9iK0zJvLVRUKm8
	 b0cuveyNJak2tc1swUmrsu9A2X3EdNfS0TBIqFY+nxybKLmw8FCgWGcO7vXoW/mkznNxi
	 St8z1WamURTTz2d04j9lF+jpRBVAg9WRFNwaIp5Tm4t/zJAnw1bqrv76D+/KoJl0DgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4lHxSuJgW2g88ynDnjL8KYOpCvJRjX6CCv2Zg6o2MPM=;
	b=3yhy4Quqfp09PQk52kVzIJxMTE4H6GabnZIrITQbjY5P5k5eX5IP85DYcZic21Qmx+qv
	 IyDh3Bu3QF1mNLAmNRAJ+uEebBwo1GpY0s5of1/m1GxuXpRDRSMWyi8pRPpy26HeatfSB
	 2Yg2vVni3uIa0VKGKP4CRBSPlOB+gqIhfxXbiIHrPxDu4aPI59p2j2U74yVS1Mj6WfH5q
	 aIlJu0Ss9xZOaiMqIB38ziK8uYO75oh1q382SSb61EnPC3yYcoOOHYQDmksxkwscHb+ph
	 1B1n7ESl/QJ4/K98O5/yDv3lSAfRI9Jav6gAWpLaIJfKTAh1hLrgr2LUmzUBG/SF2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfGbR7HT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F00606A687;
	Mon,  7 Dec 2026 14:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfGbR7HT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17FA1F00A13;
	Mon,  7 Dec 2026 14:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655545;
	bh=4lHxSuJgW2g88ynDnjL8KYOpCvJRjX6CCv2Zg6o2MPM=;
	h=From:To:Cc:Subject:Date;
	b=LfGbR7HTR0EstJ0rK2wF3FH9WqAdPNzn5gKulICfs/0u6IXirpe4ttyvGsQNBBopc
	 d21mu2D0zRZmkZwjCCn80EUTzSUH+41qNsLfU8c5aQsG2UBhkz2zZ2Ww0+UCWieIxN
	 FeYEy5gjGWDpVrgt3zdInW/Cvd5yDIZ6UL4daA69BtaLhlgQKcGO4PFqLy4FQg2P8L
	 zPrX+AijqQzpi9SCXtcWKVkulN2GQSnSuDnsFhjWWOLV8qTEZADvS7i4JBqqKZ3jaY
	 UFRvvb/m5nM52D0WT+yr+yuOQAcWb23Dgm3pMSUCXYNGaQ3W26lHQPqfMRh853y4oZ
	 rPPtUZ74lBu3w==
From: Geert Uytterhoeven <geert@kernel.org>
To: Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [GIT PULL] clk: renesas: Updates for v7.5 (take two)
Date: Mon,  7 Dec 2026 15:59:00 +0100
Message-ID: <cover.1796654143.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

	Hi Stephen, Brian, Jérome,

The following changes since commit 63d68515ade81cf78d67206da7b4c906155b62b8:

  Merge tag 'v7.4-rc2' into renesas-clk-for-v7.5 (2026-12-03 16:41:07 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git tags/renesas-clk-for-v7.5-tag2

for you to fetch changes up to 10ce7c0efb1374a7f6b0cf13c0375ed353ca3d60:

  clk: renesas: Convert to of_dev_clk_get_from_provider() (2026-12-03 17:09:01 +0100)

----------------------------------------------------------------
clk: renesas: Updates for v7.5 (take two)

  - Add SCMI remapping support to the R-Car X5H Clock Pulse Generator
    (CPG) driver,
  - Remove unused clk.dev,
  - Add and use of_dev_clk_get_from_provider() in the Renesas clock
    drivers,
  - Miscellaneous fixes and improvements.

Thanks for pulling!

----------------------------------------------------------------
Geert Uytterhoeven (8):
      clk: renesas: r8a78000: Merge debug prints in r8a78000_clk_get()
      clk: renesas: r8a78000: Replace sentinel by explicit ID map size
      clk: renesas: r8a78000: Shrink IDs to 16 bits
      clk: renesas: r8a78000: Add clk_hw to clk_map
      clk: renesas: r8a78000: Add SCMI remapping support
      clk: Remove unused clk.dev
      clk: Add of_dev_clk_get_from_provider()
      clk: renesas: Convert to of_dev_clk_get_from_provider()

 drivers/clk/clk.c                      |  23 ++-
 drivers/clk/clk.h                      |  11 +-
 drivers/clk/clkdev.c                   |  14 +-
 drivers/clk/renesas/clk-mstp.c         |   2 +-
 drivers/clk/renesas/r8a78000-cpg.c     | 255 ++++++++++++++++++++++++++-------
 drivers/clk/renesas/r9a06g032-clocks.c |   2 +-
 drivers/clk/renesas/renesas-cpg-mssr.c |   2 +-
 drivers/clk/renesas/rzg2l-cpg.c        |   2 +-
 drivers/clk/renesas/rzv2h-cpg.c        |   2 +-
 include/linux/clk.h                    |  10 +-
 10 files changed, 235 insertions(+), 88 deletions(-)

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
