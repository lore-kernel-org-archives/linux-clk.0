Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223370;
	b=lVWKj88n2OWYEy4or3si+Ia4/HYprLaOeoFu6mFwhNTb/vSOec/1cbA+aOvxbqvrYlrc
	 4GaklB5uCGJcJ0O5UCjTjPc6i5rV1dOsZ119TTKIxCZFSriuW0VcAwn5Gvd0/LdXEPh3z
	 9r0YM6VM6JjnIrBxbyclomdXJRGOBBH4xFhUapDVLABblQcYphfwLvA8QmhGEw2xLnGa4
	 Q5BCj7HuQypbLKp6cnQorp9+NH6YgxIrlcrGnben5Hz9cfbh6C3WEG/h4JAo+S88vh5Os
	 Tk5MuctloNFsS9x1Jhe908+IdMHx+vcrrKjFb7kSXl8m0jR46BiApjTZRUWtzIcciIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0D7vxuEJH6Ik8YWhoBUk7t3qDNq6d83+bzm+nF4WTL8=;
	b=aUmuzqO9B22kXzLQelooHAJ+4PrQlzZqSwsDavQibU0XXXDghG5ysQNEd2QzHBiRYJ32
	 QI1RykJW1dSRDAtNIOcvL37dpoMnqqUZmxT8JK62MfE0RsoeBa7mtqw658XB430KVgvcW
	 Y6YwqZV7gSlNhyuBFJoQYSkPkWYi2ZAEg1sUcQpH6SdC7jUdTgn7/PYE1rjpTSYned5N1
	 K0qqUM/mx9Gh8RSwGmd/j1H8mx4wLxMv5mQCmOoGOQjSjjaK1ViRiMGFv5OKsPZrHezHC
	 elWloTDqFjAtBc+cjCmbrT5Y+ZZOJNujHeRCXLUNMQL7Y9653Gzb5AQw8MQJWUIktaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9liE0Ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25325606A322;
	Wed,  2 Dec 2026 14:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9liE0Ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030311F0089A;
	Wed,  2 Dec 2026 14:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223369;
	bh=0D7vxuEJH6Ik8YWhoBUk7t3qDNq6d83+bzm+nF4WTL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K9liE0AgoVCbDYGqtzfgL8wARj+wba1fJuSByZzkAb8542rSS2tdKrnz3z6gV+Y/F
	 BXwoPor6m2Sy4J4iunBMx02SiCU3hMZAvIRsi5LtbIM3fUX1IebUSt/05J8VOZS5A2
	 9bfPuXYE9pGNbEVtqpYW9A1X0PDYUk3jcN2kwuX2rjuWqG+b2hUOZvWaVScCaGvKRx
	 4nWR62S6M/r+mgkzIITmEJHOXoGE8BQzBIUAkge4iNS0ou4xGtcztsjwN9FNjqgfJh
	 floJXq9BIOW73NymmEPl7DAoZBUhqHstkpQ1S8+BwtGayEHhHGemVTTAX1mqxAf20z
	 b00ulOYKvXQiQ==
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
Subject: [PATCH v2 09/10] clk: renesas: r8a78000: Add PWM clocks
Date: Wed,  2 Dec 2026 15:55:25 +0100
Message-ID: <c79bf5497c0d45c8e923163d9a4b3aaf46e9e613.1796221861.git.geert+renesas@glider.be>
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

Add support for the clocks used by the PWM modules on R-Car X5H.
This includes SCMI remapping table entries and fixed-clock fallbacks.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
This depends on "[PATCH v7 05/14] clk: renesas: r8a78000: Add SCMI
remapping support"[1].

v2:
  - Reword,
  - Rebase,
  - Use DT binding definition sort order.

[1] https://lore.kernel.org/59fef401875be3fa436de1e46d51d4a7c93b73c1.1796043912.git.geert+renesas@glider.be
---
 drivers/clk/renesas/r8a78000-cpg.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/renesas/r8a78000-cpg.c b/drivers/clk/renesas/r8a78000-cpg.c
index 2f44c84d88bebea6..de022797286e625d 100644
--- a/drivers/clk/renesas/r8a78000-cpg.c
+++ b/drivers/clk/renesas/r8a78000-cpg.c
@@ -42,6 +42,7 @@ enum fixed_clk {
 	FIXED_CLK_33M,
 	FIXED_CLK_37M5,
 	FIXED_CLK_66M,
+	FIXED_CLK_100M,
 	FIXED_CLK_133M,
 	FIXED_CLK_266M,
 };
@@ -50,6 +51,7 @@ static const unsigned long fixed_clk_rates[] = {
 	[FIXED_CLK_33M] = 33333000,
 	[FIXED_CLK_37M5] = 37500000,
 	[FIXED_CLK_66M] = 66666000,
+	[FIXED_CLK_100M] = 100000000,
 	[FIXED_CLK_133M] = 133330000,
 	[FIXED_CLK_266M] = 266660000,
 };
@@ -285,6 +287,8 @@ static const struct clk_id_map_entry r8a78000_cpg_default[] = {
 	MAP_FIXED(R8A78000_CPG_SGASYNCD4_PERW_BUS,	266M),
 	MAP_FIXED(R8A78000_CPG_SGASYNCD8_PERW_BUS,	133M),
 	MAP_FIXED(R8A78000_CPG_SGASYNCD16_PERW_BUS,	66M),
+	MAP_FIXED(R8A78000_CPG_SGASYNCD16_PERW_MAIN,	66M),
+	MAP_FIXED(R8A78000_CPG_S0ASYNCD8_PERW_MAIN,	100M),
 	MAP_FIXED(R8A78000_CPG_SGD32_PERW_BUS,		33M),
 	MAP_FIXED(R8A78000_CPG_SCPBUSD16_SCP_MAIN,	37M5),
 	MAP_FIXED(R8A78000_CPG_S0D24_PERE_MAIN,		33M),
@@ -298,6 +302,8 @@ static const struct clk_id_map_entry r8a78000_cpg_fw[] = {
 	{ R8A78000_CPG_SGASYNCD16_PERW_BUS,	1663 },
 	{ R8A78000_CPG_MSO_SCP_MAIN,		1459 },
 	{ R8A78000_CPG_MSOCK_PERW_BUS,		1667 },
+	{ R8A78000_CPG_SGASYNCD16_PERW_MAIN,	1651 },
+	{ R8A78000_CPG_S0ASYNCD8_PERW_MAIN,	1653 },
 	{ R8A78000_CPG_SGD32_PERW_BUS,		1660 },
 	{ R8A78000_CPG_SCPBUSD16_SCP_MAIN,	1454 },
 	{ R8A78000_CPG_S0D24_PERE_MAIN,		1690 },
-- 
2.43.0

