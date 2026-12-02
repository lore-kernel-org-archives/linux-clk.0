Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223373;
	b=jIq+wud0l1MNIR/4nAAWvnQLYGf8aeHRMusUBPSNnuErLi3f+0du+bPUZWl9NfTfzvgz
	 PiitPlUUTtmWj+wxTqk5Cr7aRcNki4feAnrNqUubI151vcJgC5hf6nEoiGjSpwwNVrr7Z
	 OeJJuwralgar3WIRMq3X1eXWMeY5/MLBET60ukFAAOqa+U8M2wLhrqA0tZtbdR9W0s/6K
	 rFQVkcoOxjA9xELoi3fdvpNFM0KPQbOb1rPiOghPULuaTcLApkvkc7ya3qI+2baxShKeO
	 2E5q7lVt7e0rEEvdOr3rFdGEygrPAYoSgsoPsM2HBywblRl8KEVgYi0B9OSYWpmE/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o43gxsv/+B/8Ux2pwP+yqzloZpWiqxIEcdtInwWGtRA=;
	b=kdZpbYVq2hPEx0yr4zADo3XaL0VGVNjhbKaEM5faEHEqzsEX/kt3j9lXpdYuclmCaAIW
	 Y3zKfoRZWcTS60qywMdhJ5OeAJqjRnYhqhzjA/WbwIoySMDToSZgXuPUD3T64Jgg0JIwM
	 V54CoAjazArHqiohwdGNM7oncL9bvFwkNT54DibyzKKONVsSXzOVJJZinju+KzjR0opSW
	 6NjK0hURpB0biwTBTeyewUiSu5XSZoxGKgMIR2RHf3iOw8iLlvtJVAxZH3Y95+iDulvin
	 0Fes9VAOa2wrhdiVx7HHE+Rd3MwA0P81fj41Jb0YyfO5tMxwdUpDNivgp3LWe79bRwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oY2TwKlG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB24606A32C;
	Wed,  2 Dec 2026 14:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oY2TwKlG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936701F000C1;
	Wed,  2 Dec 2026 14:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223373;
	bh=o43gxsv/+B/8Ux2pwP+yqzloZpWiqxIEcdtInwWGtRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oY2TwKlGnMuazMAHXypDX9iX3r16PI24xsl2Dbkj8jRv+Jt88JRdq7XCvRjaWJzYx
	 RMHJaIrh9jzqxG2Cei3axSDOz+tA3E9kpbMWEMMxWehbmzof1+4mQlMXXIzEpXpxJd
	 oNytF5IGnPiBKbKiTb8MJe7EdMZVz/4VSormk1A9G3eMa5Dm0e6oOky7XrT8bGGlZW
	 BidOM3ioJxYySrhhLbYFlLL0B7+9lF3MKuiq7xhbWiL/jkfXwIKn+laJC1CgKgtheZ
	 +BujmU9V9U1aO05VSDutFR+Uq4fjnhv2rsvbZWBzBO9zE5aKLuhQxZd9VmTYC6Eoj4
	 iSaSeOUAdLhqg==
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
Subject: [PATCH v2 10/10] clk: renesas: r8a78000: Add CAN-FD clocks
Date: Wed,  2 Dec 2026 15:55:26 +0100
Message-ID: <31518dcbd4ea45228d2c808e838018aecab177b2.1796221861.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796221861.git.geert+renesas@glider.be>
References: <cover.1796221861.git.geert+renesas@glider.be>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

Add support for the clocks used by the Controller Area Network Flexible
Data Rate (CAN-FD) modules on R-Car X5H.
This includes SCMI remapping table entries and a fixed-clock fallback.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
This depends on "[PATCH v7 05/14] clk: renesas: r8a78000: Add SCMI
remapping support"[1].

v2:
  - Rebase,
  - Use DT binding definition sort order.

[1] https://lore.kernel.org/59fef401875be3fa436de1e46d51d4a7c93b73c1.1796043912.git.geert+renesas@glider.be
---
 drivers/clk/renesas/r8a78000-cpg.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/renesas/r8a78000-cpg.c b/drivers/clk/renesas/r8a78000-cpg.c
index de022797286e625d..79e2dceaf4dd76f7 100644
--- a/drivers/clk/renesas/r8a78000-cpg.c
+++ b/drivers/clk/renesas/r8a78000-cpg.c
@@ -44,6 +44,7 @@ enum fixed_clk {
 	FIXED_CLK_66M,
 	FIXED_CLK_100M,
 	FIXED_CLK_133M,
+	FIXED_CLK_150M,
 	FIXED_CLK_266M,
 };
 
@@ -53,6 +54,7 @@ static const unsigned long fixed_clk_rates[] = {
 	[FIXED_CLK_66M] = 66666000,
 	[FIXED_CLK_100M] = 100000000,
 	[FIXED_CLK_133M] = 133330000,
+	[FIXED_CLK_150M] = 150000000,
 	[FIXED_CLK_266M] = 266660000,
 };
 
@@ -290,6 +292,7 @@ static const struct clk_id_map_entry r8a78000_cpg_default[] = {
 	MAP_FIXED(R8A78000_CPG_SGASYNCD16_PERW_MAIN,	66M),
 	MAP_FIXED(R8A78000_CPG_S0ASYNCD8_PERW_MAIN,	100M),
 	MAP_FIXED(R8A78000_CPG_SGD32_PERW_BUS,		33M),
+	MAP_FIXED(R8A78000_CPG_SCPBUSD4_SCP_MAIN,	150M),
 	MAP_FIXED(R8A78000_CPG_SCPBUSD16_SCP_MAIN,	37M5),
 	MAP_FIXED(R8A78000_CPG_S0D24_PERE_MAIN,		33M),
 	MAP_FIXED(R8A78000_CPG_S0D24_HSCN_OTHER,	33M),
@@ -305,7 +308,9 @@ static const struct clk_id_map_entry r8a78000_cpg_fw[] = {
 	{ R8A78000_CPG_SGASYNCD16_PERW_MAIN,	1651 },
 	{ R8A78000_CPG_S0ASYNCD8_PERW_MAIN,	1653 },
 	{ R8A78000_CPG_SGD32_PERW_BUS,		1660 },
+	{ R8A78000_CPG_SCPBUSD4_SCP_MAIN,	1451 },
 	{ R8A78000_CPG_SCPBUSD16_SCP_MAIN,	1454 },
+	{ R8A78000_CPG_CANFD_SCP_MAIN,		1456 },
 	{ R8A78000_CPG_S0D24_PERE_MAIN,		1690 },
 	{ R8A78000_CPG_S0D24_HSCN_OTHER,	1499 },
 };
-- 
2.43.0

