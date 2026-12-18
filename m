Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556940;
	b=oUIzbgEw4fwj095JbnfLucUatPpBS1SGoDo8fAMjYFlVUXtP/Q3WroGfZi+lnL81IohI
	 yGyydRsb3YShQAo0zG5CKUXaQq4JnAgd9c9JgQCv9E8dV+IOKheI6RGMHZtVmClJY/f6m
	 ZKGAKJ4xYA9jkvjbnX1mDcQVph4E00k5AAHadQYbUu6/5f2RhRGR7gtrpUDXUsX33HzwC
	 y+PVtpesVHGXxSzn6R00/uEVYp/mEUneKWWRXyhYRjUpQAi10le60vKivTp85iedWVBZn
	 U7BEixZrFTVgAGlvce0whoq/LUm/L9w2iXV8tkQf3HiWXMNwZlUTJGjAwuTOSQVXXiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556940;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gera0Gi0ZXWDeHPvfuGWXuV7TjnIP72A3DF6qEqw+FA=;
	b=AAbJ+yRHf+kKuLcnupmFtlsIXJG9cTZ4OekLpGD47ZOcfVydhHMFxKnRNXrp7ot3JzRb
	 lp9rTIOYLjUEPWNECaAGthjEkwORkvxi8jixGQCMmET5JDE+Kyq+ktG6Z+oBxk/PLEBz8
	 ZOXZHNIhCgCpVAu06j+Dj+jqtJEncX5aCzedma6NGzuAf/yqOp7/1d8FZtDpJSYDPctjX
	 X7QY7hOX5DW0OazSICh5vXWKZqb0/CHKUhJsnc1ca8Xs0ppC2xBGCGeMmqBt0//0xvl5h
	 sBoB5LCnRje85Hn/uXLq4Nswljdag/FnMpGTAD55mNNy5+V7EdPI+bOwLMN7Jzy+9xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNqrprEX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD46606A331;
	Fri, 18 Dec 2026 01:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNqrprEX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556940;
	b=zZiZicKt+ZPpqnBdJ073ubZL4af6/y1rSgruuIKPN7v4GIxhUsSoST09i3qyvYSlvqC1
	 s4YqovebHDvOvaU251kY4B7UwKdAX1l8HylETay85gZ+zkyhK5+aJ8Z++I7yDJ5e/gNXF
	 BDj+dPwXD88CLrjVJIjgx/leRXd3xaVvV1Aji6X1pk2lfqZlHONVpSN2sjSQMyIDAMlwA
	 OJCbWQCq9Fkgrfyvq4X4Zg2OnWllNqzXYlDOyfJq3xuhJIWgZ4H10iH7Ecvc4LsDiMN4g
	 RjJZpQMproItv80zP6SWpMKq/NVZnL4JygnyAcICFYbefdSVltjXyArRc704DpBA0NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556940;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gera0Gi0ZXWDeHPvfuGWXuV7TjnIP72A3DF6qEqw+FA=;
	b=lWTEPRpbVWhdKIlodIHqrWcch62kLhXPneGKet4c8P15AXRd/n0If8cL4MM+Dd78dZ0V
	 TkcnGPWPZh5iWzD83fa90CCLfVtL6m9LlhqtKIK62QrMB1VHFcBEcv6X+86krFt3NzFvh
	 bPYne0Nr4XUmCE0SqumVD9B92eq44n5wRaw1tsyKbo9FevVSGusjH2rZTekgsXrxq8vc9
	 /mumoVNus3fKYk+62grdk2LfiSIPRePWDT2pKxfh6YddcsjSw+bUuD1uulLun4tn10Cg2
	 vkwlmQU2g/ZVWIMmuaJw9Zj5CvygquPGJvqqbdc5iVKuUFAU2yBPXizDGZnSmrJG7gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D0B71F000D9;
	Fri, 18 Dec 2026 01:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556940;
	bh=gera0Gi0ZXWDeHPvfuGWXuV7TjnIP72A3DF6qEqw+FA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CNqrprEXHizVTrSfoHATzPhVcMxmm1ifdtxWFc7mfM6u+cH8thzO7CkoB1Z1OaNHc
	 BOGC2DkPn6NH9gFLfM0fdFbPjqUus3NfTUTxD79PQCbfMNGdwSDiox8lpDf/8aPbgz
	 P/NNSIobaBvDLPWqu+FJ2vKOeXzu7YdrBQtl+IgLagvdkHNrXanz92gVwLoxn+lTMv
	 IqCfaP2KanLVfUh+ND+XnKvtRgsTi8JOMmI7de2+FeIsbx52Quju+BrDLRnfLSp1i9
	 r/eoTVznOqGD/CUXU4/EJgrhcbiBuX9yOGESF0aV7fJRSJZYQ3gHxUuDx7RhVebqCC
	 xKu4ynqVbqePQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D30C84225D;
	Fri, 18 Dec 2026 01:22:18 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Subject: [PATCH RESEND v2 0/2] Pinephone Pro Connectivity: Adding Modem,
 Bluetooth, and Wi-Fi
Date: Thu, 17 Dec 2026 17:22:17 -0800
Message-Id: <20261217-ppp_connectivity-v2-0-4bcfd79647b2@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Lee Jones <lee@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rudraksha Gupta <guptarud@gmail.com>, linux-clk@vger.kernel.org, 
 mfd@lists.linux.dev, Martijn Braam <martijn@brixit.nl>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797556938; l=3287;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=h9X3ULjORDLfLlKL+ltfKF+Oxc6H+gGKqu4sX13fgSA=;
 b=KQ6bUacCqRyL7NbVN0LNbRKJui5/HS0RGRopJG37yrAN3Ov/qE9GvcbA1Guaxxhc2B2g1qImo
 VmPloMbDJyMAJkq19AeqCoG2i31GttzGkyeVM/ieFItVoHCHw1VAu0N
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Reply-To: guptarud@gmail.com

Continuing the work on upstreaming Pinephone Pro functionality,
this patch series gets the connectivity side of the Pinephone Pro
mainlined. Here are the following sources:

- https://codeberg.org/megi/linux
- https://gitlab.com/pine64-org/linux/-/commit/f9f847c6fd1

All credits to the following folks:
- Martijn Braam: original author for the Pinephone Pro bringup
- Kamil Trzcinski: original author for the Pinephone Pro bringup. No
  longer credited as I can't seem to contact this person
- Ondrej Jirman: maintains https://codeberg.org/megi/linux
- Dang Huynh: for the modem patch above

As far as I can tell, I've credited everyone that I know about, but
may be missing some because of how long its been since the original
implementation till now has been.

I've also included a short guide on how to test these patches. This
generally follows this page:
https://wiki.postmarketos.org/wiki/PINE64_PinePhone_Pro_(pine64-pinephonepro)

To test, please follow the following steps:
    https://wiki.postmarketos.org/wiki/PINE64_PinePhone_Pro_(pine64-pinephonepro)#External_storage_(microSD_card)

To build your own image, you will need to do something like this:
pmbootstrap init    # I typically choose Phosh. Defaults should work
wget https://gitlab.postmarketos.org/postmarketOS/pmaports/-/raw/main/device/community/linux-pine64-pinephonepro/config-pine64-pinephonepro.aarch64 -O arch/arm64/configs/orangepi_defconfig
make LLVM=1 CC="ccache clang" O=.output ARCH=arm64 -j $(nproc) W=1 orangepi_defconfig all
pmbootstrap build --envkernel linux-pine64-pinephonepro
pmbootstrap build --force device-pine64-pinephonepro
pmbootstrap install --sdcard=/dev/sdX    # Change /dev/sdX appropriately
pmbootstrap -y zap -a    # Cleanup everything

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
Changes in v2:
- dropped removing the interrupt GPIO for Wifi as that is now merged into mainline
- reworked clkout2
- dropped all the signed-off-by's. credited in cover letter
- Link to v1: https://lore.kernel.org/r/20260112-ppp_connectivity-v1-0-284d6e83b212@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>
To: Michael Turquette <mturquette@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney@redhat.com>
To: Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-clk@vger.kernel.org
Cc: mfd@lists.linux.dev

---
Martijn Braam (2):
      arm64: dts: rockchip: Enable the EG25-G modem on the Pinephone Pro
      clk: rk808: Select the clock function of CLK32KOUT2 on the RK818

 .../boot/dts/rockchip/rk3399-pinephone-pro.dts     | 69 ++++++++++++++++++++++
 drivers/clk/clk-rk808.c                            | 46 ++++++++++++++-
 include/linux/mfd/rk808.h                          |  1 +
 3 files changed, 115 insertions(+), 1 deletion(-)
---
base-commit: 237a1c39e8dfd3e1c6f1f023eea37a48ec04cc63
change-id: 20260112-ppp_connectivity-5edddd7b4904

Best regards,
--
Rudraksha Gupta <guptarud@gmail.com>
-- 
Rudraksha Gupta <guptarud@gmail.com>


