Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606407;
	b=N4MIowWxHO1QKx7xEOQ+dvpGyjL+0Q5d95EQ5eLi5TxSD8LSNXBXrWIU0lksMDi06dln
	 3SxYljwe7ksd8ELNDChRlufN4xuzZOkuig7NXbLJk+COqNPBTacQNOOrm4u65Cbwju8fQ
	 ImjAaOfhsrIQFOTB3PogCht3WNCtC12k887VQF7OJ2FeWL1ZUNzL+DfXNjX5bLOYFIvHv
	 Z1dVdN81a9OPYyN29PQyOAqORy51HE0Hc7O9FXF6Y0/rChGxTOUnl6iWZMuzRlILKsTki
	 3CzCjPG0aW2zURLJUUEY587NzJud8dhrl17Ws4H6eCMSc3odWVWOGyRG7b4/f7wOiFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606407;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2gCTwRV57frYXCSTB04y4ZtDJZl5x0q9FFJMFxcq8ro=;
	b=5LcagB1FlyP3vUytD+joHam3SZ0Abuv4qBrpzXdq5lzkxPdNVAoZpWX5xTwurKAo8yfT
	 iH24EHMnF/bvNe5D+HZ1RTScwcI0ZATs8+s6ZO9zg1CGdQKBBtXWAk5qYuqxhaaUwnZir
	 ZiGhTgIxO718ITBohpR5SfpQIFbRnnYfkf9LSEhvvx/dLpifCWbgPzImog88RC25m4l6a
	 ezQqZtZbq8tnzyxR1NC44ljybOfkn3Z8VtYUuy4E+cUIsiMRdHuPTmwZsBWk21iYrpIna
	 RfAuO5rkqFjwNG4zZEAaDFq5GbcfPpKJCBEY7/86HmIeQ8txtgZm+Gndp/nJpDJBlDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l58ncDBe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875D3606A32F;
	Fri, 18 Dec 2026 15:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l58ncDBe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797606407;
	b=ZyVZF+2VuTiNMxTo0+zsrcB0PCPFTFVYlM1g1K2IVb2zK4AcPvuC94Zgk59GbqjFMiOG
	 bYmp8CA4VgmMzCLh8VGdTmHBrBZCo4DfLLsjKIDUE8uTBSg7YmWwG8ktywBy7vcYVkGx2
	 HQT+6/cUZSMiV4UFZyG/CsWhjc2lRnP2wIPQVUFVxOatWS4q15FhJsoZpddSWCGjquPZq
	 xfhwo9DHXqxKX6U5z7WvIQZkCdVYHGkbPpUy3KFz5un2Sg9KNOlREx6Txhpmj9jWzJhNb
	 h+jMMyWxg6gkCXh4eSpz6TzX6N+fAZ7YWS6zNKaYXn526EvI/7JeCQfjHW5+lHJrPIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797606407;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2gCTwRV57frYXCSTB04y4ZtDJZl5x0q9FFJMFxcq8ro=;
	b=2MBJcsCgqp9zCwoCE9tdXJ4WPbh0ZKvAlMZjSACf+SX6fu++eNj0scQatxouOP23YidX
	 B4cfBcsJvCJxye6DnNifBreVXaBmlkkmQ1i6qLPYH4BvCC7dNHX95jX+l5wwsoa3zcNJ8
	 JSGfh0dPU91+/L4inTXtQ4oLqLmI2ix/wfCu0oubZ0e/gaqNtsNSeuUpQQOxaUKw/jMQA
	 UKGIXpAN+7+TmVvq9t8LctjEnzap6wtHnlmHet/mFFqlj6T/qeMdDeEe1bQLFwn/qWgkA
	 Z8ypi6BKud1GF3JIrr8gWeZkCFd8xRlgaV74PJm04JHzISLYB+KXZ8G/4jJA8kxBUVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 991651F000DE;
	Fri, 18 Dec 2026 15:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606407;
	bh=2gCTwRV57frYXCSTB04y4ZtDJZl5x0q9FFJMFxcq8ro=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=l58ncDBeAeaCUAG0/tltMwmdbqDw7BhEiRtVbrEdGX5659IkYWUCWNMNg4BK0H0r5
	 fHxxYRhwX5/oBtmodZNl9w31xcwqzXC7IcRI01uho/Fo/AktLwOjHYNkjRtgICm+w0
	 40Gtc+/plJH17Z0GdhbVpCf5MGWzIGQQcjvcTzR3Y+HmFVqlu/fk38dpN7w0+OgsiX
	 +FTfagQgfAs30PIVGtP2cIdWTjuU3CjKgvhMg5AVYjIXldO5r417wLU7117PNfUe1H
	 8BUQCVw/ro1LAVh5oa5XLAM6Y9+bE3gFfb8EreoXUv5lVViDBuj0rvWRmV0IIiphLl
	 3hYEbxq0QLv2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2854655375;
	Fri, 18 Dec 2026 15:06:46 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Subject: [PATCH v3 0/2] clk: qcom: Add SM7250 display clock controller
Date: Fri, 18 Dec 2026 20:36:30 +0530
Message-Id: <20261218-dispcc-sm7250-v3-0-c0012a85e5d7@brar.si>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOywrCMBBFf6VkbSSTPuPK/xAXTTqxI2hr0gal9
 N9Nq1AQXJ7hnntnYh4doWeHZGIOA3nq7hHSXcJMW98vyKmJzKSQBQiZ8oZ8bwz3t1LmgltMASE
 r80xYFp3eoaXn2nc6f9iP+opmWEq+CYePMQ4NW6wlP3TutX4RYLn+GwzABRelbtBqpSoBR+1qt
 /fElp4gN1dC8evK6BqESmlVqLyuNnee5zehFZ1GCwEAAA==
X-Change-ID: 20261023-dispcc-sm7250-fe31e147540f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Wronek <david@mainlining.org>, Jens Reidel <adrian@travitia.xyz>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Ishu Brar <patches@brar.si>, 
 Danila Tikhonov <danila@mainlining.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606404; l=2009;
 i=patches@brar.si; h=from:subject:message-id;
 bh=Z+BRrjo6zNraZGVELOwRKYXNg+ujnlnYdKL0Rx3tjKo=;
 b=YYDU6VssCpoISg0coSpCPlp12tHBlhW1rXzLNfItQt2at/LCX8ACbEngmuVIX7mluq07c2S9Q
 he7fQ6ondIJCuzfUYWPLJoESXwhWjUZe7ikEeGnoIis+iqRemcLtPeB
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si

Add the display clock controller (DISPCC) of the Qualcomm SM7250 SoC
(Snapdragon 765/765G/768G) to the SM7150 schema. It has the same input
clocks, power domain and clock, reset and GDSC indices as SM7150, so
the existing header is reused.

The two are not compatible: SM7250 has a Lucid PLL where SM7150 has a
Fabia PLL, with a different register layout and rate, so it gets its
own compatible.

Tested on a OnePlus Nord with next-20261215: the DSI panel works and
five DPMS off/on cycles leave no clock stuck. DisplayPort and the second
DSI link are untested (the board has neither).

Signed-off-by: Ishu Brar <patches@brar.si>
---
Changes in v3:
- Patch 1: reword commit message, register layout is not same as
  SM7150, PLL differs (Krzysztof)
- Patch 2: fix list of differences from SM7150 in commit message
  (sashiko-bot)
- Collect Reviewed-by from Krzysztof
- Link to v2: https://patch.msgid.link/20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si

Changes in v2:
- Add qcom,sm7250-dispcc to the SM7150 DISPCC schema and reuse its header,
  instead of adding a copy of both (sashiko-bot)
- Set CLK_SET_RATE_PARENT on dispcc_mdss_byte0_intf_clk, like byte1 and the
  other SoCs (sashiko-bot)
- Rebase on the qcom for-next branch, the GCC dependency is applied
- Link to v1: https://patch.msgid.link/20261023-dispcc-sm7250-v1-0-07bdefb99801@brar.si

---
Ishu Brar (2):
      dt-bindings: clock: qcom,sm7150-dispcc: Add SM7250
      clk: qcom: Add SM7250 display clock controller driver

 .../bindings/clock/qcom,sm7150-dispcc.yaml         |    9 +-
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/dispcc-sm7250.c                   | 1018 ++++++++++++++++++++
 4 files changed, 1035 insertions(+), 3 deletions(-)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261023-dispcc-sm7250-fe31e147540f

Best regards,
--  
Ishu Brar <patches@brar.si>


