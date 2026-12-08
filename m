Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747763;
	b=V8dmgQVS0B7O6SCrAF0b09cNLYFt4hmZgiYFVIhLnm/4mJEeINHD38sPLTPpbFO2s9Sf
	 6r7tPUwewwzfIvWEGexQwE2GUxkfaVZnSZg5BfHOjTBED16K9/8G434dt4KIQymhn2Gju
	 r5ZV3MA+RSsuSmiw625lhiaGODkbWIu28tL9r/3uuQUxe6GkOSuHeh4+ymwNKmUMLXNkO
	 TcOZ6IqRbd6roo7SfwkGbZiQW+vwMCXYPRZ0/v8dHFoLmpp/LLjGG9jCaQ3hsexNntZ+/
	 GLQmocQqDJe9uDGF+FD2Sy3xqGgRhM+Hoe3kRFx79dc9ytN0xBXGV8S6A5yB8k2Trow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747763;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=UsWFMf8AUGt3CzQO6UPy1dUW2xFwin8G4MXJ9IJ6s5g=;
	b=u82NRIVDAfg/0cmCldHAnfDQzO72R6A2r09fQN9aFIvNhzKbcA0pEn9DHy1ae8WtgWHM
	 VnuCEvdDEO1A1gcQjd4egUhY30MxJB1UBq9h90m6ocZcchjsL7i6sQko8/BZOFedeTyHg
	 N7cJ0hHgEOnpmaIe8BXcERwcAq5NWj5CkD/yxGtKNh1rdZINLjl0/2OR7xQ9YNgzMmF13
	 RgiEt5nzo6xrjSAohxC9r9iozPV6bMlc/F23yaPTSKDumUDquL26hUELAkhS5QoLERjdV
	 +Xx7NEFOBHzp56yYC+ndRX0W3RAICK+5ME0nxra4d1QlewnO0r/za0Mt6zIfOoc3cWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bswQiEQt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AE8606A334;
	Tue,  8 Dec 2026 16:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bswQiEQt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747762;
	b=0h4EahX7epYozZOKm8YVaYYQ4XE1/walM+PTmP2/UcK8FgbYMXQQrNAQ0h05bUjaFilQ
	 lPRj4/VPyB/Gbyi79vxOHmI7k/dYxZj6wW+PVJpnNmRYabfzpNiVjdoTXARwPFxKK8OYk
	 HMkVOZxNWdWoCf754wJIhJtlXsV4gJtfQxJsXj0I/Ixl1RanZVgUuMCgaZUHkEjV2EEDr
	 GQB8KV3HSAtG3CK/tUeOGLYTlxtOLINFXzm70uaSy9RzPqQInS1RkWwo8NuOT9gNtbjcD
	 j0/6DZk3OrmRuIirjHKIguIZ03g6lvUa2e+QS0dyRRU/NUMt3S7oq1qfWWtXH+bapFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747762;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=UsWFMf8AUGt3CzQO6UPy1dUW2xFwin8G4MXJ9IJ6s5g=;
	b=aw5H1cETvZYaDuKE3wwlLtHcuG0xIBd2MR4VKdI/yoNgxrCZ2pgn8ggyjH1E1Fznq6m7
	 uEbjT8YcxI3xu5k9+ZvI20oPcpooxDgUITXYUdcYm6QcNJHnOtm/u4TLJdIq3XoKilq73
	 VVdxGPNR2POItP6ZYUlpwf8CU+9NH/4Hk001ZYB7KAbIK+sWdKe+S85lBWHO3B+2j3Kel
	 jkloEF+9ZpulJCFoqlBap4Xwp1OlANDVqv6pfxadtrxN8eeXXnC3f7WGniDuce2trIJn8
	 qKEmuVLWiXJ8a7W4kFLVAbPUevZCJ5ecF/G2bfa6fhJV/8bQox5j0EpGVI3hKIPJnAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F7D51F00936;
	Tue,  8 Dec 2026 16:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747762;
	bh=UsWFMf8AUGt3CzQO6UPy1dUW2xFwin8G4MXJ9IJ6s5g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bswQiEQtcvQaI8rm7tAuiId6zqtjzha54zXHQwjB+rDuRT18fKOq2+VYAn+e6QwwY
	 TsuxJmHH0pAICHZAmS6Ea3cTil4DQ8Kh8VLc2qsvWgf4mlcI8LivqS2lwpCTWtp5os
	 CCWjBnYT8S95xgCB6DPud9UK2+dmnMffbQbI9j8xofvJAYLeAooIy0GJQeUNk+Xl0k
	 s3HxFQwOVe0qIATx2PD0rE11GdgyXwqX9dLAPpycZ0vf5y/Yy4Z486d5rO+cGPwnmZ
	 NhfhEe+XSwnSEh0nqgUiYp72nT/tSuEs17++rqMlGvHDw2T/q9eGqvgIiT/XOSxnM4
	 IdZkLVy0+O++Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E49955140E;
	Tue,  8 Dec 2026 16:36:01 +0000 (UTC)
From: Kyle Hendry via B4 Relay <devnull+khendry.reliablecontrols.com@kernel.org>
Subject: [PATCH v5 0/3] clk: renesas: r9a06g032: Add reset controller to
 clear resets for mii converter
Date: Tue, 08 Dec 2026 08:35:58 -0800
Message-Id: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTWrDMBCG4asErauiGesvXfUeJQtJHjUCxwqSM
 U2D71453RjqZvl+MM/cWaWSqLK3w50VmlNNeWyhXg4snN34STz1rRkK1CDQ8PI9Ar+kFHihSlP
 lthNWgXIOg2Dt7Foopq8H+XFqfU51yuX2+DDDuv5iAMe/2Axc8EhE6D1a7+V7oSE5P1DI41TyU
 F9DvrDVnXFjodixcLUgRKeN1aD8E6vbWmrH6lYLlZNeK90beGLJraV3LNksGU3nooXemOM/1rI
 sPypnmzKfAQAA
X-Change-ID: 20261027-rzn1-miic-resets-8308515aa2c0
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Kyle Hendry <khendry@reliablecontrols.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796747761; l=2441;
 i=khendry@reliablecontrols.com; s=20260813; h=from:subject:message-id;
 bh=D373Q5JfD/zcjE5TWSolLdx2x6dP4/bFBcDhyKXkBlI=;
 b=xbvx7uGnLwI2ZX3EggG2NLNEOpL8+tEyrGLlO+8VsrEbkO7V5q7iDH2QjNyVKuwDXRm8Av9RP
 gLg2QEU3RnRBIKdUWwKK0NiF5w1U9L13LxuTW51RyiqaBRnL0A1+JIl
X-Developer-Key: i=khendry@reliablecontrols.com; a=ed25519;
 pk=gbK6oghz3qBlBiaGCsEzALLOtj5VklmsuolHQNhDV5M=
X-Endpoint-Received: by B4 Relay for khendry@reliablecontrols.com/20260813
 with auth_id=946
X-Original-From: Kyle Hendry <khendry@reliablecontrols.com>
Reply-To: khendry@reliablecontrols.com

On the rzn1, there are two resets for the mii converter in the system
controller. If they are not cleared by the bootloader then the kernel needs
to do it. 

To handle this, I've added a reset controller interface to the clock
driver so the miic driver can deassert them.

---
Changes in v5:
- Remove reset from required properties in binding
- Make probe give warning instead of failure if reset init fails
- Link to v4: https://lore.kernel.org/r/20261126-rzn1-miic-resets-v4-0-4f73af81d779@reliablecontrols.com

Changes in v4:
- Add 5us delay after asserting/deasserting reset
- Have CONFIG_CLK_R9A06G032 select CONFIG_RESET_CONTROLLER
- Link to v3: https://lore.kernel.org/r/20261125-rzn1-miic-resets-v3-0-f25a4b656d71@reliablecontrols.com

Changes in v3:
- Move reset_controller_dev to end of priv structure
- Index resets from 0
- Link to v2: https://lore.kernel.org/r/20261120-rzn1-miic-resets-v2-0-f1cfa678615b@reliablecontrols.com

Changes in v2:
- Drop patches for pcs-rzn1-miic to be submitted separately to netdev
- Add reset_controller_dev to r9a06g032_priv fix build error
- Use designated initializers for the reset bit definitions
- Change macro for getting priv data to static inline
- Drop unnecessary reset from controller ops
- Remove debugging argument from r9a06g032_reset_set
- Remove configuration of of_reset_n_cells 
- Add #reset-cells to required and example in schema
- Make r9a06g032_reset_status correctly return the active low status
- Move reset controller register earlier in probe to better handle failure
- Link to v1: https://lore.kernel.org/r/20261119-rzn1-miic-resets-v1-0-feee2bb28bb4@reliablecontrols.com

---
Kyle Hendry (3):
      dt-bindings: clock: r9a06g032-sysctrl: Document reset cells
      clk: renesas: r9a06g032: Add reset controller
      ARM: dts: renesas: r9a06g032: Add #reset-cells to system controller node

 .../bindings/clock/renesas,r9a06g032-sysctrl.yaml  |  4 ++
 arch/arm/boot/dts/renesas/r9a06g032.dtsi           |  1 +
 drivers/clk/renesas/Kconfig                        |  1 +
 drivers/clk/renesas/r9a06g032-clocks.c             | 65 ++++++++++++++++++++++
 include/dt-bindings/clock/r9a06g032-sysctrl.h      |  3 +
 5 files changed, 74 insertions(+)
---
base-commit: 1a6b362a61b1c33d0ee0fda0663b627392a01efb
change-id: 20261027-rzn1-miic-resets-8308515aa2c0

Best regards,
-- 
Kyle Hendry <khendry@reliablecontrols.com>


