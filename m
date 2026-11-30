Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036036;
	b=DYjrFcDiVto1DCf0GPE4wLVqfmXqJFv/btELEQk+1GT1CQ+qpStpADEBHJJEkj3XR5yt
	 Qq96wBFKR+jtPckO9xddzsASWPL+ljr6rdm8tIOSwtvHq5MksT5X0+SNJpe7AqaHDDzHU
	 a0mWFStTNBYIFv7Z0AxPUe/K5Kz4WlAbKeoweqbWvjVGmngd4r8D583vYWTAmEpERIOUw
	 79kwvhiatmEUZztblgagq2ICtUq9jTKlxFxF3vf1XNOfK/TnZzKlL7uhekGW9FxaixiZK
	 MWbgq3Zmr6x0Ex4YoYgen+9f/Ywyl0sf97NCHg91UqY+8ucRPS6ZSiRB+4yocc5POOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036036;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=2haL8hgI1JzENNCWW2/X4OBgBTE1inWcJ8qEPIOo8Is=;
	b=OEN7B6RyqBpck+2pLR2HWXpZmci1TkV/yGjDoZVgnNHbY+mGaWkBz3Em2j4KCTxCBUzc
	 d0fkN86LBOsstTmy5MhPQX1hRxg0QdcXZaSwKoqHVsJ4IP0KPqTC7gKG/XFKRSkIJsEqf
	 wox91fjYrKLogbGd/IuVmLXvBXEsuqAa6S+/+AHjqs9rzbrP4IWlREGIpOYMevCx10vR8
	 VgBJd+rINEk5FNkNYWekq2rvbRMWBMY0e71G3Rcnwy1MbTr5Q/X5aKP4Rht7yongWnAxX
	 lgYzAAE0JgZOYGFQ1eWf8z/26O78KNRcbz98Rl2Z5FUG4fV7Cu6HT5G3F6+89Xd5i7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuTPNDB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A46C606A325;
	Mon, 30 Nov 2026 10:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuTPNDB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD321F000C1;
	Mon, 30 Nov 2026 10:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036035;
	bh=2haL8hgI1JzENNCWW2/X4OBgBTE1inWcJ8qEPIOo8Is=;
	h=Date:From:To:Cc:Subject;
	b=OuTPNDB6bdDOvDzbAlPH7glH8S9cAfXfxX+w3MyJNlz8tDqBhsflXDAnKMJhKcwNj
	 rj4P6xaJ3xgg9TcCY461qQ5cACa07rPPUdcwGldcpBzStod73f8LyPZoGqRklpmCYa
	 iCLppzeJY1T6MjPiZl5salCyeTxdCMbNHWDvc0ix6okwQ58FUugvKmAPlH/mSLH75s
	 rJ4COV7uqBcqi987fTtM7qCFvEYCLL2ACoUs924alUi/I2FdQKk00LM5eQ54tyXOEL
	 9vxGlSk/ar1B3ac+Ku27E8yXGkUlEMGzqzBt+VDwb/NPF9S36ExnmjMyYCs8u61LK+
	 4XzZpBOxTQzuw==
Date: Mon, 30 Nov 2026 10:53:53 +0000
From: Yixun Lan <dlan@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: linux-clk@vger.kernel.org, spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] clk: spacemit: Updates for v7.5
Message-ID: <20261130105353-GKA66602@kernel.org>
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

Hi Brian,

   Please pull SpacemiT's clock changes for v7.5. It adds support
for registering pmdomain auxiliary driver via spacemit ccu framework.

Yixun Lan

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git/ tags/spacemit-clk-for-7.5-1

for you to fetch changes up to a2aa2b526090cad0199bda2fcf713f25cb15dd18:

  clk: spacemit: register pm domain auxiliary driver (2026-11-18 22:22:01 +0000)

----------------------------------------------------------------
RISC-V SpacemiT clock changes for 7.5

- Support register aux power domain driver

----------------------------------------------------------------
Yixun Lan (2):
      clk: spacemit: rename to generic ccu aux register function
      clk: spacemit: register pm domain auxiliary driver

 drivers/clk/spacemit/ccu-k1.c     |  1 +
 drivers/clk/spacemit/ccu-k3.c     |  1 +
 drivers/clk/spacemit/ccu_common.c | 16 ++++++++++------
 drivers/clk/spacemit/ccu_common.h |  1 +
 4 files changed, 13 insertions(+), 6 deletions(-)

