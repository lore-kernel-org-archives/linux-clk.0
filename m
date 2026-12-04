Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375611;
	b=oBPdU7t+W5p+SvY2Wu33xXDeCuH7OMIi1AD0ydJLapR82ot+H6o0ZbnvfiJS0kryg4yr
	 PvJW3fLg+Lm5byT3IsWr58ojVFQUjNOr9rjKzwhjqjevHmEo3A6rZ0HXFmXbtOI+nTmHw
	 C+7TsWuTkrTqqzFoLpzC0ULlSYulUO6WBH52QrufbNuFXvMegQvJdCDwYtLCdn01YDB22
	 NCnVd5s7G2p0zmjn/CcuD757jH/0ocyeY/p4ICQbUNVA5IvA8EuQTLA2l1wxds7WDTf0d
	 BPAsiYh457THSkC1ajragWdqm4ZdNC4+ylbxupBIUMRqvExe3aaxgnZHtDcq1FXft2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375611;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=cUwCSkzYu8sreBf2d8+zzHScio6WuqygfccWPTC9i7s=;
	b=gn8RLvjjA/yR/ulj7cwA5khoLrxLpIzXXdcb/u54d5n9YhF4njPqtw+2oO9DHrlpKt2a
	 DAiy7HGgj4JMDI0lXm3k5unVYyHfLaBVqIGVNbI5FEZlkCXU4tNOzFhtU+ctnmNM1KGQW
	 mjIoMdEcKuAMD1Nij8fD9uZTJ2aNTQPAj87C7R9orLw3sNVF0hgA1/6zLQz/bMokmUExK
	 XlZLNFs8jvXinmO64b2N1QCe/AmWeULcUVyvwTK1A2A+81/359vhUtOv6JhyILs4Mcyx3
	 wy2JEwrNGGYxvvGWcZZS3SHScXQ0dPv9cUgm42fg2DOyz6clckQLFw8RmRUSEaYV+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrZERStR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5AF606A322;
	Fri,  4 Dec 2026 09:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrZERStR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF661F000CE;
	Fri,  4 Dec 2026 09:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375611;
	bh=cUwCSkzYu8sreBf2d8+zzHScio6WuqygfccWPTC9i7s=;
	h=Date:From:To:Subject;
	b=NrZERStRNpGZQ4CIFbW7zJ17r29XMZ3z8lcSNmPIO788KjHW9H9uab/Z1H2jbMc2o
	 HJN2Y3LOTx15XYMAFY6dnpEawye980rUee11EOXLJJQo9EEfosRpBSvfCLKGy6QZix
	 prGXwzBoFuI5yEpQp07JeeM86n8UEIKbbyAchiiclB5Cf1k3WR3xLE9ER9+a8mvz2P
	 MyYZoWqPB+8hQnPOkgULRFN+i0rAi8O/OcIVvkZSrhw8Fj2nCnCyA81iHXia0QsPSn
	 eWMrbIqcNVGeSZXmKigF9J6EMpiVVrLFKaTQNL7MTpQ6yJnstQOwNhGy+cjGU6qq9A
	 2+coY22rERsgw==
Date: Fri, 4 Dec 2026 01:13:29 -0800
From: Drew Fustini <fustini@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: [GIT PULL] clk: thead: Updates for v7.5
Message-ID: <axKEOQGIKtiFiYW1@thelio>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git tags/thead-clk-for-v7.5

for you to fetch changes up to 4f38d7bdaef4b1e2e0a6c69beab111fd2488b22e:

  clk: thead: th1520-ap: add support for MISC subsys clocks (2026-11-27 13:30:04 -0800)

----------------------------------------------------------------
T-HEAD clock changes for v7.5

Add the MISC subsystem clock controller of the TH1520 SoC:
- Add the thead,th1520-clk-misc compatible and its clock IDs to the
  binding
- Add the USB clocks and the MMC/SD bus clocks to the th1520-ap driver

The binding change is shared with the T-HEAD device tree branch.

----------------------------------------------------------------
Icenowy Zheng (2):
      dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
      clk: thead: th1520-ap: add support for MISC subsys clocks

 .../bindings/clock/thead,th1520-clk-ap.yaml        |  5 +-
 drivers/clk/thead/clk-th1520-ap.c                  | 64 ++++++++++++++++++++++
 include/dt-bindings/clock/thead,th1520-clk-ap.h    | 10 ++++
 3 files changed, 77 insertions(+), 2 deletions(-)
