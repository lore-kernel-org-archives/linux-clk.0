Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223366;
	b=rRuhAeeLvFn9AHTm6jHTM6S9NVwHlEbY8LYqfqiDOBjn4xK9PmQdc01u3EQjv7HVFMSP
	 Qqw4KLXLi95t0oW6ZTSryt+qfGC8DVQKTEf8DKK7W+algIF0Ha00CYyIPC2xqYA9pSAN2
	 ZFuXfp1TooBtrX0u0gdaF8GSvCrkaf4fxykGq/p2OQxFvqJQpd/DK9F6NkI3nWK+kX91+
	 5HPc21m1FS7Wx6Z58YWTJte29wGqPnKm6BlreQ/7GmbAYZ/qKvzeSEuXVSpGFPScDPazp
	 tc2RhwqkIH6rZ4haeyVrRfKtnhsfmdhRVUColaSFcJjgd3zzHGrtkzOu+aCsJ6ZixAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l8iebDeIORl7J/MxIUgpflduPVxs6914t+OHQVAAfls=;
	b=LaPdx43vScY5c45iOkgbR2ge6OPfeGmT7lLkFfQXC7TMOI5C6MGV6UZSpZ01A2wBTXKJ
	 A5gOQKmbSzr2NhzWHGSmaybZeY2k3NEvslpncoiDpMgjorGP0DohSyEHlNRh59hain5VH
	 Tt+yG4jYXD9MMs5WM0x6T+K5luQgq6hK7/kv6n4Ej0gNjnAgdQGGnS2q8GmUP6hozTwxu
	 ymgCAwtkynFg5wf7rnvPXvzHamCojB63Jp6CE4ORX2kGPAVQUfayoax0KHrW2gXVq3f0h
	 IFNwd9OXgt6/2l6pKSMPBvPrFZYBw1jnQ8U3peTq9FUSBjLopdYvCyRtUpc7PWBBPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he5qFbYx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7C6606A33F;
	Wed,  2 Dec 2026 14:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he5qFbYx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426231F00A1F;
	Wed,  2 Dec 2026 14:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223366;
	bh=l8iebDeIORl7J/MxIUgpflduPVxs6914t+OHQVAAfls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=he5qFbYxoqtZyG5EVBifMe4FVzL8kjflfX1rYnNFfQGSFuVcfQB6jyK5KzZRvUNr5
	 q82iJRbjKa3L5E2dvqAjgx4PKFUAU5ETkCWT/zDHTRtOU31U4iLmSekum8ThNp/+cd
	 0moisg6yKdGUkWdPPOTrPqBMsEQ5o2jQUJ+SXz9eMWbbppb9g5PtjJ8QnrrrkIRlxg
	 xbDxEQCrzktF7VNmqP1l9cOH8riuiNnLLiW3OtyBFFw4HrsS7b6f0YXPWNMHDoKG27
	 I4ww+5aSAYPEeQKsMd4mLPz+uo2uFNTnaElwE1sKIKwTEP1BhUQPokCr9qKMVR+JBf
	 xGpVok79yPpzw==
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
Subject: [PATCH v2 08/10] clk: renesas: r8a78000: Add GPIO clocks
Date: Wed,  2 Dec 2026 15:55:24 +0100
Message-ID: <25134e6a1a8d592ac6e3c8dcee291fc30e480ca8.1796221861.git.geert+renesas@glider.be>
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

Add support for the clocks used by the GPIO modules on R-Car X5H.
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
 drivers/clk/renesas/r8a78000-cpg.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/clk/renesas/r8a78000-cpg.c b/drivers/clk/renesas/r8a78000-cpg.c
index 314a765fcd6caf4b..2f44c84d88bebea6 100644
--- a/drivers/clk/renesas/r8a78000-cpg.c
+++ b/drivers/clk/renesas/r8a78000-cpg.c
@@ -39,12 +39,16 @@ struct cpg_data {
 };
 
 enum fixed_clk {
+	FIXED_CLK_33M,
+	FIXED_CLK_37M5,
 	FIXED_CLK_66M,
 	FIXED_CLK_133M,
 	FIXED_CLK_266M,
 };
 
 static const unsigned long fixed_clk_rates[] = {
+	[FIXED_CLK_33M] = 33333000,
+	[FIXED_CLK_37M5] = 37500000,
 	[FIXED_CLK_66M] = 66666000,
 	[FIXED_CLK_133M] = 133330000,
 	[FIXED_CLK_266M] = 266660000,
@@ -281,6 +285,10 @@ static const struct clk_id_map_entry r8a78000_cpg_default[] = {
 	MAP_FIXED(R8A78000_CPG_SGASYNCD4_PERW_BUS,	266M),
 	MAP_FIXED(R8A78000_CPG_SGASYNCD8_PERW_BUS,	133M),
 	MAP_FIXED(R8A78000_CPG_SGASYNCD16_PERW_BUS,	66M),
+	MAP_FIXED(R8A78000_CPG_SGD32_PERW_BUS,		33M),
+	MAP_FIXED(R8A78000_CPG_SCPBUSD16_SCP_MAIN,	37M5),
+	MAP_FIXED(R8A78000_CPG_S0D24_PERE_MAIN,		33M),
+	MAP_FIXED(R8A78000_CPG_S0D24_HSCN_OTHER,	33M),
 #undef MAP_FIXED
 };
 
@@ -290,6 +298,10 @@ static const struct clk_id_map_entry r8a78000_cpg_fw[] = {
 	{ R8A78000_CPG_SGASYNCD16_PERW_BUS,	1663 },
 	{ R8A78000_CPG_MSO_SCP_MAIN,		1459 },
 	{ R8A78000_CPG_MSOCK_PERW_BUS,		1667 },
+	{ R8A78000_CPG_SGD32_PERW_BUS,		1660 },
+	{ R8A78000_CPG_SCPBUSD16_SCP_MAIN,	1454 },
+	{ R8A78000_CPG_S0D24_PERE_MAIN,		1690 },
+	{ R8A78000_CPG_S0D24_HSCN_OTHER,	1499 },
 };
 
 static const struct cpg_data r8a78000_cpg_data = {
-- 
2.43.0

