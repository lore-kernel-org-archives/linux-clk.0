Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754791;
	b=dIAQI3RmXrXefscB5RhwRGvjLmGXbQ5jiAxmo7d6tidwBtrdnUbMGpcAhwxmlFog2/gW
	 cUuLkfjLijj06Hi6jB2tEs+zdgwvvJkOJL++lW/dLLr4KcDXLqI9ZIZzUJoHYguWm3a64
	 VE0Meuu/Ca9dS+7tyag6NhI0YytZmbKEzEWHuxQCDx0EyWriK1AbV3K3F8P1AtSI443ck
	 j3K3JsGRFiFeyPPq4vFn7jeibr7gOvzFIvmBIhDlIotbFEzmTPvQRMHHnrO+2VH1CXkbf
	 vPdeOWDFcwz6okX42uvGEapOtnJsqjndZQUWra/6Fu987+MnMvW67hRC2HY8MZs/03Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754791;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tjS/qPTUT/vck0iEoqHQF2GsAL+lfb+ARArubaunutk=;
	b=SWOrRs9NIITH7hqTsbzP0jD+mPcJ9g3OIMJ5x2pJLSHtW4mBSS3VyH+OEWuLI6NXEljE
	 aFmJ4CAKdHriyWzZ5vTLYy03ZVa/8OipswrmMvzgi7k+glV6NxUw8Yia05r+C/Tp85QvZ
	 Jn1M/8CjcEoHixTCFTHilHIZngbzIUUPpNZPpcYgV+eSi2sMIuET/mOFMFBQnI4qtgKfT
	 /S4Qtq9/5A/QbVqItNKwQ0o++5hd+vkiHGSka+D6FFocfNwBVF37w3Lepl7+gbu9wmZWr
	 CvrxkgQchaX9xQHUWXSPQ1VzJdM+7DoKEspuv32yuc4NzTFRFF3s019U3ty5IbHjQzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8Gme+Ep;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CE0606A31D;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8Gme+Ep
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796754791;
	b=NPvJS2tUZDShRkxaf2JGfk7fwkSIVEnG+rUSiOkxCVE2YY5XsPte+UrxyG8YGZYd1Kv6
	 Di4n4MoRSfI7pg41OVoysMXJ6q//5BjTRwvo0XkAxEmk03yvMMDN55omflNOwfTvxTS4o
	 +wWd+TytPPqau+2YfYdEbS0d9kusBwp0qsAoGPhWD/wR5LX/oqBUU9s9ug7zD7qZWebWO
	 HYmYmn7uWFZT3nSRaDQw5ul0zW2nx+SZDW4u52tCvKK2YsODZYZkQnNJUYRdRZCcYfg+Q
	 Tkx5wkR00nHN6GWa63fsVT8Jj5+HSSe78BPlkcMs+LSc+4oKjkUwxC0RnNVplzJLRiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796754791;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tjS/qPTUT/vck0iEoqHQF2GsAL+lfb+ARArubaunutk=;
	b=vYf0QUo9XpNL9nmzJcvowYNgiowPsmda/45LCmqM5uskTrIxlZMpcekb2V6LG4clhzYy
	 d7FkNvfqUEaWpVb2zA3Ccs+wkyxy/5tJpD0j7q1ayF7Pq62RVFb6KC9gU0HTxCyKPA2IZ
	 esLhLvf27s2w46b5dKWsr1s1IVpucvFSNPbQ6GaPpDc4+Un+XcakWPHetebEw/ukV28PR
	 tiiKE62pi2TEQXKu/cdk2d15pV0YeTbM97tNwczgvLwrocG2q73jNBx12JR/3YmgpPgmi
	 gSZ6ZBDbd+3HnaxsqGlfsZB7OKgXHzK3XVFTwZXKzhkutHi3X/NFMAE+DZiGe283ADw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC1EC1F0092B;
	Tue,  8 Dec 2026 18:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754791;
	bh=tjS/qPTUT/vck0iEoqHQF2GsAL+lfb+ARArubaunutk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=a8Gme+EpkQpi6ev0uP+uxz8FVYUfiu0hJigyjv0CoskTcpX0wi9q3w6OAfRm1W2yl
	 MY/ytqT7/OKF6oxK62fC+OlDegygimhi7rNE8YVsY8CQmbsiJXZds+N4KfJyUXTckd
	 DJe3TxdKKARRC10GY0OAM+w+I3k4V5NQaOoBUzXkV4odpGQaB38UqofcYVwTmHzcpU
	 VIoU+J3avso9OAA/NX4/Cq9+4q6PwUrnYjZZv44KbsJ4xP1ES09Hila23/CZWVfqc0
	 yu1GuA192VfAM0mhQ5QDbVAGRfzusjGobYDjninJOvu7g1U+02ze/BfkdVvsm72q8L
	 fn2xE+jgsZNVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4267651489;
	Tue,  8 Dec 2026 18:33:10 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v7 0/6] soc: cortina: Add CS7542 global clocks, reset
 controller and pinctrl
Date: Tue, 08 Dec 2026 21:33:08 +0300
Message-Id: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NwW6DMAzG8Vepcl6mxI4x7LT3mHogTmgzrTCRF
 q2qePeF7oKo1uMn+ff3TeU4ppjV2+6mxjilnIa+DH7ZKTm2/SHqFMpWYKCyFlBLZnKg8zXL0Gt
 gDORIuO1AFfM9xi793Hsf+7+dL/4zynmJLBfHlM/DeL0/nOxy9197stpo19RUxwqtc8374dSmr
 1cZTmppT/BUQ9FWAjsPBNA9aHyqsejOiuHWssGu3mq31rTVrmhEZO9NQO8eNK01bzUVHahFRmH
 whra6Wutmq6uiiTCIE2NdZdZ6nudfc33/EPIBAAA=
X-Change-ID: 20261123-cs7542-syscon-273d545c7af2
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796754789; l=4879;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=9GJKhd+jy9v2i0GSkDAluVyB459OxUnAX+9xKfSq398=;
 b=KMh/BibAxe8WfobeRM/lWGB/otdleSUqm8X8gofU+X7APHDYJjh+oYwxIbKRTFnEP5VHuCRd8
 8t7EwCkP1egCgIa9h9tmNEGYGZGpS7ZSSorvohfSrG3+lbqc9tUHIus
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

The CS7542 global register block contains the boot straps, resets and
pin multiplexer. The clock driver exposes the strap-selected APB, CPU
and AXI rates. Only APB is registered early for the Cortex-A9 timers.
The remaining rates are provided by the clock-controller child at probe.

The reset controller and pin multiplexer share the parent syscon. The
PCIe clock gates are deferred until their inputs can be identified.
The PCIe host binding still requires its controller clock.

The clock, reset and pinctrl drivers build for ARM with W=1 on
v7.4-rc6, and the Device Tree examples validate. The same clock
driver was tested on an Almond+ v7.4-rc5 board integration in RAM.
CCF reported 150/750/150 MHz for APB, CPU and AXI, respectively.
The Cortex-A9 global timer measured 149.97 MHz against the RTC.

Changes in v7:
- Limit the provider to the three verified rates, as agreed with Brian.
- Register APB early and CPU and AXI through a separate platform driver.
- Keep the reset and pinctrl providers on their existing paths.
- Limit clock Kconfig to Cortina or COMPILE_TEST and sort the build entry.
- Rebase onto Linux v7.4-rc6.
- Scope discussion: https://lore.kernel.org/linux-clk/axg4zKJ1qttDkCp-@x1g10/
- Link to v6: https://lore.kernel.org/all/20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com/

Changes in v6:
- Define the pinctrl child schema before the global-control binding.
- Put the complete parent and pinctrl example in the global schema.
- Require clock, reset and pinctrl properties on the global node.
- Drop the unpublished composite reset ID and use contiguous IDs.
- Link to v5: https://patch.msgid.link/20261127-cs7542-syscon-v5-0-d5a373c72b05@gmail.com

Changes in v5:
- Treat failed regmap reads as unprepared in the PCIe gate state callback.
- Use devm_kzalloc_obj() for the native reset controller allocation.
- Describe the separate flash reset and add its reset identifier.
- Retain Linus Walleij's Reviewed-by on the unchanged pinctrl driver.
- Link to v4: https://patch.msgid.link/20261125-cs7542-syscon-v4-0-3337bb0d3b48@gmail.com

Changes in v4:
- Combine the strap-selected clocks and PCIe gates in one clock driver.
- Move reset registration to a separate driver in drivers/reset/.
- Expose the seven network-engine reset lines individually. Leave the
  PCIe reset pulse timing to the PCIe driver.
- Fold in the global-controls binding and its clock and reset IDs.
- Global-controls v1: https://lore.kernel.org/all/20261124-b4-cs7542-global-controls-v1-0-12548785df2c@gmail.com/
- Link to v3: https://lore.kernel.org/all/20261123-cs7542-syscon-v3-0-f1c07a1703f8@gmail.com/

Changes in v3:
- Introduce the parent pinctrl property and schema reference together with
  the pinctrl binding in patch 2, so patch 1 validates independently.
- Re-run dt_binding_check and examples at both binding commits. The final
  source tree and driver code are unchanged from v2.
- Link to v2: https://patch.msgid.link/20261123-cs7542-syscon-v2-0-1cd74b2522f9@gmail.com

Changes in v2:
- Identify GPIO mux functions with function_is_gpio so strict ownership
  allows a GPIO consumer after the default GPIO state; UART stays exclusive.
- Link to v1: https://patch.msgid.link/20261123-cs7542-syscon-v1-0-49858e631449@gmail.com

---
Fil Dunsky (6):
      dt-bindings: pinctrl: Add Cortina Systems CS7542 pin mux
      dt-bindings: soc: Add Cortina Systems CS7542 global controls
      clk: Add Cortina Systems CS7542 clocks
      reset: Add Cortina Systems CS7542 global reset controller
      pinctrl: Add Cortina Systems CS7542 pin multiplexer
      MAINTAINERS: Add CS7542 global control support

 .../bindings/clock/cortina,cs7542-clock.yaml       |  32 ++++
 .../bindings/pinctrl/cortina,cs7542-pinctrl.yaml   |  61 +++++++
 .../soc/cortina/cortina,cs7542-syscon.yaml         |  79 +++++++++
 MAINTAINERS                                        |  13 ++
 drivers/clk/Kconfig                                |  12 ++
 drivers/clk/Makefile                               |   1 +
 drivers/clk/clk-cs7542.c                           | 172 ++++++++++++++++++
 drivers/pinctrl/Kconfig                            |  13 ++
 drivers/pinctrl/Makefile                           |   1 +
 drivers/pinctrl/pinctrl-cs7542.c                   | 195 +++++++++++++++++++++
 drivers/reset/Kconfig                              |  10 ++
 drivers/reset/Makefile                             |   1 +
 drivers/reset/reset-cs7542.c                       | 118 +++++++++++++
 include/dt-bindings/clock/cortina,cs7542-clock.h   |   9 +
 include/dt-bindings/reset/cortina,cs7542-reset.h   |  18 ++
 15 files changed, 735 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261123-cs7542-syscon-273d545c7af2

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


