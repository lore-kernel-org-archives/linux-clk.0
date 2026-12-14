Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287213;
	b=JAeSxA4WxH8tmEI8Mrw2HdW3t+8Ju6OZgGRVgIsrLNfEZISOUMgKKfURx4WVCOwnFo8D
	 0zTyOMdKLV63Nehx4tWWbGc1yxnPXXyDqpMSOPtVlFCqhyw2dWY5LfhAPYFGZpVg18vL/
	 D/+ZKpmTZspvNnGhxfCSFouFqIP7xqmXeX8yylsb9Z+JT1Fn+DYidbng/AeY/PuWSaI0E
	 Ej6y+CATd6sgVLz7NteWkD9xZDEtM5myn1EIfSNjxDzSZ2UqXMP8dSWRNio5CZzmxZ9yH
	 cPl5h+OmOIN4jF53cIEsLvX8BpjeUfe6qJ6cUv+6k2QtVaXEqQk02Kd7XyT6nHOTvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZxYKvgKWQiM+Jrl6TONA17pkzwTiIOiWf4PZT5up5qs=;
	b=hRFFJTraFxrPEaL128vPvMssYCnc8d0PDZ+2cVtgifb/se6iCutPIdui4WZ8gGXL3KrD
	 6qH8thb9uhliuKMpvAOyEc0tJtrO5oUJhJ5rf9z9YViLZZZvbIfvJV8Rg1xCTAJc2k4SF
	 GoaPY5nqiBoQprNURCiDBSz1ijjsCW9djzsb+5RlVL81Skbd+CZt6mqJIJAD6r58s9x3c
	 DQ6h3pNZpoZRPdGntoUViMyrA1ve7AWdFp8U7sRHgcQIc4WfyIg1yn3mH1Ai1xEC00KYW
	 HzPCjdxhQVQHE5DNADEI8tVCzUVO2ioSsOFzqTPhGsEz2HuM34SMzuXq9RVAhafWH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixeaBJoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10507606A31F;
	Mon, 14 Dec 2026 22:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixeaBJoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A6B1F00936;
	Mon, 14 Dec 2026 22:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287212;
	bh=ZxYKvgKWQiM+Jrl6TONA17pkzwTiIOiWf4PZT5up5qs=;
	h=From:To:Cc:Subject:Date;
	b=ixeaBJoznwqP5DqxATC2yZdyo/fuevY9p3xnE2hYqM97iiQR6T7G1Zl1bhD+fZ0Pv
	 HZz0bVQ1YPacMIZnhIhf3SKhMEzp+sYs1+pZ80AO95rP4vgdq+QDJpQktfbQFwq4mF
	 j/n4pVj1xP62qX24iiQLzdfe9d2YqFwi3SI4lsxsyMP3HtmERl1H2MGKSlkC8Q6t39
	 PqVB7QsiaHE+uhV0rG4yTHHrpbkdT3h4XBHdwZdFb1bhXsPPZtcs/bCuYsCBj2d0I/
	 lgL/mksvt77J/vhdP8zFvFmfKKVsKm9cp/BcmAZ02jzyy4g2E0740nYv0zjdNl7Jgk
	 Gv1cB5FkkIsjA==
From: Bjorn Andersson <andersson@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sreeshankar K <sreeshankar0910@gmail.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Yong Zhang <zy349931@163.com>
Subject: [GIT PULL] More Qualcomm clock updates for v7.5
Date: Mon, 14 Dec 2026 16:26:48 -0600
Message-ID: <20261214222649.1458224-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit


The following changes since commit 75fb3114613c6f05b3662deccd4b34746b958e67:

  clk: qcom: apss-ipq5424: fix 'ipa' typos (2026-12-09 13:11:01 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-clk-for-7.5-2

for you to fetch changes up to ed1e900a76e022c96be0cbd9254bec998db1fdd3:

  clk: qcom: Add Global Clock Controller (GCC) driver for SM7250 (2026-12-13 21:41:42 -0600)

----------------------------------------------------------------
More Qualcomm clock updates for v7.5

Add the SM7250 Global Clock Controller and fix camera interconnect
power collapse and display clock probe issues.

- Add the SM7250 Global Clock Controller driver and Device Tree
  binding for clocks, resets, and power domains.
- Keep the multimedia interconnect voted on while the TITAN_TOP
  camera power domain is active on Eliza and SM8750. Prevent a stuck
  power collapse from causing subsequent RPMh bandwidth requests to
  time out.
- Leave the MDP clock source unparked at probe on SM8550, SM8650,
  and SAR2130P to avoid a spurious clock enable failure while the
  display PLL is being reconfigured.

----------------------------------------------------------------
Sreeshankar K (2):
      dt-bindings: clock: Add SM7250 global clock controller
      clk: qcom: Add Global Clock Controller (GCC) driver for SM7250

Wenmeng Liu (2):
      clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
      clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC

Yong Zhang (1):
      clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe

 .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |   13 +-
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/camcc-eliza.c                     |    6 +
 drivers/clk/qcom/camcc-sm8750.c                    |    6 +
 drivers/clk/qcom/dispcc-sm8550.c                   |    2 +-
 drivers/clk/qcom/gcc-sm7250.c                      | 2277 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,sm7250-gcc.h        |  163 ++
 8 files changed, 2473 insertions(+), 5 deletions(-)
 create mode 100644 drivers/clk/qcom/gcc-sm7250.c
 create mode 100644 include/dt-bindings/clock/qcom,sm7250-gcc.h
