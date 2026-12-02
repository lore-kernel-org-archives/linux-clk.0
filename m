Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223340;
	b=Zk37Cs40UU+2MkDKNoGdt20vGyy0aeDaTU+q9Fja70H6VRt8nOnItmmf8Eepxe75PeLC
	 iBBa7hl+Kr4+NUyJCM23FU1KNbcDvrjD0Deg2OsEnI9yGMtsd/5BBlzmdZNEr7WQvzG0m
	 AxxCBDFmZQm9cFlaiU6RDduDXL7/uOoibnJ3Pyeo29CTS+DsC5wcDKv43JZ40UxBQdBDX
	 MloXhd4K32U5sUHGqKpx3AlBKXlrsH68xHqmlEm0Fx70SOt7BCRowwv75OBP6V8E+K2Ez
	 tm5yez/FubZpMZEkyByUZfIgM8EJ3jHUkz1WOJBR2GZRqc1ZVT6ftBh7YkuNfnVbmJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RaR4KIyrhrJnveerPTdG07BMJxy/z+hs7oTrDCX0DGM=;
	b=S2GruDlZW3plMLcJ8dxsNbCqWVvB/3PdH5q+6Jgqhfy6ipMCcDv+a6ljlPIEVw8h/ngY
	 XyT/yiMTZjvFnyJX3zz4074QsZrv2rhY/zva7LfcnPikn61Y/bHEEqcO4MjXfjKWe+3/0
	 AlIym4fhRnwviqhMlW8fEpyzhZRP/8bBqSxPtzma4CYYExyHReQpllkNxj80t5d3RaKHs
	 rcH3JfnZSwY+yX9A4DUJaJcrIx3p2jakB6xAAVOFNvRuXSS1GpzFRcNyanWdBoD2Ci5uM
	 IP1ZUK1CLjaDbWh6JaIK2v7aljcD/rN9TMXYnefKMy9xwUlVf+8TQq9AZueoZT2jKLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8YAKfqg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E5E606A31A;
	Wed,  2 Dec 2026 14:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8YAKfqg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A051F00929;
	Wed,  2 Dec 2026 14:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223340;
	bh=RaR4KIyrhrJnveerPTdG07BMJxy/z+hs7oTrDCX0DGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P8YAKfqg4dODNYMtVXTEfhKHoRC626lMzO0sUTA8ie0vMN/6k1qMNFWJi+FNQd9pE
	 N8mvA6P1vKC3R0CH1IrT0xdz62dZPiMZWjKfW/S4ztXUBqE0NpxMXnp+4/noI6hewd
	 WCIGywpA5+Xg8vj2PBtiKLWRSMnA/+Q/hsnhJ/5SVb9ldJvBmyZXt7HQGu9sZ6kRRw
	 PgGrARL6L8xZOo2e+0O5+ZmCMpFjNX/JGG9gzSOvVCJs17E475ArQH449KBZUWl5x+
	 A6q/IAMVqB3XV/S1xJmLHdJC/hJ+OBeeBWRsl6macUpDBy4Ea3Wqc06WB39KqKEv99
	 QG0+bRnnF4ypw==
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
Subject: [PATCH v2 01/10] dt-bindings: clock: renesas,r8a78000-cpg: Add remaining PERW clocks
Date: Wed,  2 Dec 2026 15:55:17 +0100
Message-ID: <5d312e7e9801ca97da58b2d09991808cef0533e0.1796221861.git.geert+renesas@glider.be>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

Add all remaining clocks in the PERW Hierarchy, as listed in "Clock List
(PERW)" of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in
the R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.  Include
comments for already-defined clocks (which are part of the DT ABI and
thus cannot be changed), for easier comparison with the documentation.

Some of these are consumed by the DMAC, GPIO, I3C and PWM modules.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
Note that the documentation lists S0ASYNCD8_PERW_{MAIN,BUS} twice.

v2:
  - Add all PERW clocks, instead of just the ones we need for GPIO and
    PWM.
---
 .../dt-bindings/clock/renesas,r8a78000-cpg.h  | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r8a78000-cpg.h b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
index 14b3885f2d9933a3..7415f196277f81a1 100644
--- a/include/dt-bindings/clock/renesas,r8a78000-cpg.h
+++ b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
@@ -13,4 +13,57 @@
 #define R8A78000_CPG_MSO_SCP_MAIN		3
 #define R8A78000_CPG_MSOCK_PERW_BUS		4
 
+/* PERW Hierarchy */
+#define R8A78000_CPG_SGD4_PERW_MAIN		5
+#define R8A78000_CPG_SGD8_PERW_MAIN		6
+#define R8A78000_CPG_SGD16_PERW_MAIN		7
+#define R8A78000_CPG_SGD32_PERW_MAIN		8
+#define R8A78000_CPG_SGASYNCD4_PERW_MAIN	9
+#define R8A78000_CPG_SGASYNCD8_PERW_MAIN	10
+#define R8A78000_CPG_SGASYNCD16_PERW_MAIN	11
+#define R8A78000_CPG_SGASYNCD32_PERW_MAIN	12
+#define R8A78000_CPG_S0ASYNCD8_PERW_MAIN	13
+#define R8A78000_CPG_POSTCK_PERW_MAIN		14
+#define R8A78000_CPG_RCLK_PERW_MAIN		15
+#define R8A78000_CPG_CBFUSA_PERW_MAIN		16
+#define R8A78000_CPG_CL16M_PERW_MAIN		17
+#define R8A78000_CPG_MSOCK_PERW_MAIN		18
+#define R8A78000_CPG_SASYNCCK_I3C_PERW_MAIN	19
+#define R8A78000_CPG_HOCO_DIV20_PERW_MAIN	20
+
+#define R8A78000_CPG_SGD4_PERW_BUS		21
+#define R8A78000_CPG_SGD8_PERW_BUS		22
+#define R8A78000_CPG_SGD16_PERW_BUS		23
+#define R8A78000_CPG_SGD32_PERW_BUS		24
+/* R8A78000_CPG_SGASYNCD4_PERW_BUS at top */
+/* R8A78000_CPG_SGASYNCD8_PERW_BUS at top */
+/* R8A78000_CPG_SGASYNCD16_PERW_BUS at top */
+#define R8A78000_CPG_SGASYNCD32_PERW_BUS	25
+#define R8A78000_CPG_S0ASYNCD8_PERW_BUS		26
+#define R8A78000_CPG_POSTCK_PERW_BUS		27
+#define R8A78000_CPG_RCLK_PERW_BUS		28
+#define R8A78000_CPG_CBFUSA_PERW_BUS		29
+#define R8A78000_CPG_CL16M_PERW_BUS		30
+/* R8A78000_CPG_MSOCK_PERW_BUS at top */
+#define R8A78000_CPG_SASYNCCK_I3C_PERW_BUS	31
+#define R8A78000_CPG_LBCK_PERW_BUS		32
+
+#define R8A78000_CPG_SGD4_MP_MAIN		33
+#define R8A78000_CPG_SGD8_MP_MAIN		34
+#define R8A78000_CPG_SGD16_MP_MAIN		35
+#define R8A78000_CPG_SGD32_MP_MAIN		36
+#define R8A78000_CPG_POSTCK_MP_MAIN		37
+#define R8A78000_CPG_CL16M_MP_MAIN		38
+#define R8A78000_CPG_ADGHD1CK_MP_MAIN		39
+#define R8A78000_CPG_ADGHD4CK_MP_MAIN		40
+
+#define R8A78000_CPG_SGD4_MP_BUS		41
+#define R8A78000_CPG_SGD8_MP_BUS		42
+#define R8A78000_CPG_SGD16_MP_BUS		43
+#define R8A78000_CPG_SGD32_MP_BUS		44
+#define R8A78000_CPG_POSTCK_MP_BUS		45
+#define R8A78000_CPG_CL16M_MP_BUS		46
+#define R8A78000_CPG_ADGHD1CK_MP_BUS		47
+#define R8A78000_CPG_ADGHD4CK_MP_BUS		48
+
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R8A78000_CPG_H__ */
-- 
2.43.0

