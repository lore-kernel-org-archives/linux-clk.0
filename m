Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223337;
	b=zHLE/0w8RQkWSoi4tg9TaIhYQLDddGSIZVdzrT7UZCQ/piIvKjmwewhI8OR75ymV7Tn2
	 lYABSEbhy3iqc5zBtX1rOHKYtfy9Or0PHcl6cT3QKfCmH8kAhTFveeRW++n3UBnoeSnub
	 BDieIRp1CGUAQofMRMS7ckKv+C2018Rvxw7VzD2/GVvG7cZqaONmD+pq4L1Gx3HXI3tDB
	 PcbeBqt2dQe+JJCe8FGwzy4kH/q66GOsyrgfJkgQpZrgQcpvmoYeXjkHMCTPJwKaROZOS
	 tOw4Y0GkQ+jwCDeHPlg15DBK1EhkrL45UsQ/v1XbxHo9xu/CKUSPc86SGNfVhZV+tsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+Jij/uEpS9RcPdBMnWUremo4BYXDYn5jWhtULbYYNBo=;
	b=b+LBwutc9mQxI0rKgHwGLYrT9p3uZr5uuXNOY96AmMu3w3dWfkbqkhwQi9V7Q5mZYQIa
	 L9FAaTFdKi63HC4tNVfhdkOCTzTpVonR42k6r8YDmFFPMoZh6MoaLEipQpCVfCE9IeSFI
	 Mp6IySbSBy0BncYOjMVJPVQShoG8klIuFLvULBu3VuLy02UUe60TgmCug4uIyTLxUdtP3
	 8e4rT88u+OnDp8rJU30mqAtHlcBduW6MFJgS3N2P7k4eyJ3SAvbdIHoArcVoHCkKp8EGr
	 m2mVv+lWLc9qBP0Lr6Pvdq/3Hqvq/7D5MARufNJ68eZXmT3KaOXWj2da3nRjrR+IUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5F4pang;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35846606A322;
	Wed,  2 Dec 2026 14:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5F4pang
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4131F00919;
	Wed,  2 Dec 2026 14:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223336;
	bh=+Jij/uEpS9RcPdBMnWUremo4BYXDYn5jWhtULbYYNBo=;
	h=From:To:Cc:Subject:Date;
	b=J5F4pangM4Zu/FZGO1sCTP7CwFI6Y8QSkEmCRv1w9EZVB7nvFRkK2zLYoFxpwFKzZ
	 zhOnbOhL4rKRZcI8BVnjbGiUcD2Tix43uxgFhQYPBKMOiZnKh36g1qg7IfboWvZcog
	 Mr7th/SCVQOt7bN2D2VGLbP7Urf9oySuvgnhxmkuP0CWZRnQKd/Uh8joQI4h7frj5U
	 V4EizVlV2leqnQyeKkUIux4gcg4XHa3vL43jG9eouDRpHYlWl7/Ut1KgkTKE9U1fPp
	 7RElZ8aQY42ztcfvY0KShZlfe3Y1Y/qZ/ZdCKpIebjAGz/FluZLwKV8lVbSJTJu/2E
	 vFGvK1RSMll0g==
From: Geert Uytterhoeven <geert@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH v2 00/10] renesas: r8a78000: Add GPIO, PWM, and CAN-FD platform support
Date: Wed,  2 Dec 2026 15:55:16 +0100
Message-ID: <cover.1796221861.git.geert+renesas@glider.be>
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

	Hi all,

This patch series add platform integration support for GPIO, PWM, and
CAN-FD on the Renesas R-Car X5H SoC.

It consist of three parts:
  1. Patches 1-4, targeting the shared renesas-r8a78000-dt-binding-defs
     branch, contains DT bindings definitions for all clocks in the
     PERW, RT, PERE, and HSCN hierarchies,
  2. Patches 5-7, targeting renesas-devel, add device nodes for the
     GPIO, PWM, and CAN-FD controllers to the R-Car X5H .dtsi,
  3. Patches 8-10, targeting renesas-clk, add all clocks needed for
     GPIO, PWM, and CAN-FD to the R-Car X5H CPG clock driver.
     Note that this depends on "[PATCH v7 05/14] clk: renesas: r8a78000:
     Add SCMI remapping support"[1].
Parts 2 and 3 have hard dependencies on part 1.

All patches have been sent before in some form, as part of seperate
series, but have been recombined into a single series to make hard
dependencies more clear.

Changes compared to v1:
  - Add all PERW, RT, PERE, and HSCN clocks, instead of just the ones
    needed for GPIO, PWM, and CAN-FD, to keep the DT binding definitions
    file structured better.
    Hence I did not apply Krzysztof's Acked-by given on the various v1.
  - Add Reviewed-by,
  - Reword,
  - Rebase,
  - Use DT binding definition sort order.

I plan to queue at least the first five patches for v7.5.  The remaining
patches have to wait until their dependencies have been resolved.

Thanks for your comments!

[1] https://lore.kernel.org/59fef401875be3fa436de1e46d51d4a7c93b73c1.1796043912.git.geert+renesas@glider.be
[2] "[PATCH 0/7] arm64: renesas: r8a78000: Enable GPIO support"
    https://lore.kernel.org/cover.1792776697.git.geert+renesas@glider.be
[3] "[PATCH 00/11] arm64: renesas: r8a78000: Add PWM support"
    https://lore.kernel.org/cover.1793026273.git.geert+renesas@glider.be
[4] "[PATCH 0/9] arm64: renesas: r8a78000: Add PWM support" (sorry,
    should have been s/PWM/CAN-FD/)
    https://lore.kernel.org/cover.1793278754.git.geert+renesas@glider.be

Geert Uytterhoeven (9):
  dt-bindings: clock: renesas,r8a78000-cpg: Add remaining PERW clocks
  dt-bindings: clock: renesas,r8a78000-cpg: Add remaining RT clocks
  dt-bindings: clock: renesas,r8a78000-cpg: Add all PERE clocks
  dt-bindings: clock: renesas,r8a78000-cpg: Add all HSCN clocks
  arm64: dts: renesas: r8a78000: Add PWM nodes
  arm64: dts: renesas: r8a78000: Add CAN-FD nodes
  clk: renesas: r8a78000: Add GPIO clocks
  clk: renesas: r8a78000: Add PWM clocks
  clk: renesas: r8a78000: Add CAN-FD clocks

Marek Vasut (1):
  arm64: dts: renesas: r8a78000: Add GPIO controller nodes

 arch/arm64/boot/dts/renesas/r8a78000.dtsi     | 511 ++++++++++++++++++
 drivers/clk/renesas/r8a78000-cpg.c            |  23 +
 .../dt-bindings/clock/renesas,r8a78000-cpg.h  | 322 +++++++++++
 3 files changed, 856 insertions(+)

-- 
2.43.0

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
