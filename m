Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223347;
	b=VxFwt/8WpkD+fVCkVqJh1XFZtyFn6BkVixC1bbfe5koHkE7JfJMAdqtU8Rqp4jXGUBoH
	 rsZPtBs4z6RJwXLgb7maa0egwSkYDcfAmrrB5SgfC+jEZIUjnh/gBskIbgClRhzWzrLXH
	 C2da+wrEnZ3iIoWqigltiTmwalOS4uGnScuzmuFewxfwmX0NtM9g9vyQtd2uH82KSSFLc
	 cXHne1j+OMcVLGiSZNEg+ReIRYeP+GEWtnlUUTCre4A2mxEBK/j38JO/Yf51Na7bGzdfZ
	 Cnv9zfzkJrLke0bQRvwKSmJftrZIARvbzd8szWRpIu+TwEGYe20AahBMzbUbeHHmG6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a4ERff4bGJi90SRVf3vrxKYbXXcWlc8VbkvwP9vEfBY=;
	b=GUAw5/dcxRqMfwDzz6WkkdA9HMdJeNtuHTKZvii93cdHoyZmK2NuP0K51eVIQul0gxHf
	 ZH2nAzIOlzYtM8s4YCavANkLTz0RXtR6KyG5ERAiZ1kZeLS1SP0wRZRq/8WVKyBYxCEe2
	 PKFrrXsSyafKC5l0UI2xBISnv03sG4XKm0xaGepVPl890h4hXPJABKlMvZ4lzWDwad6Xp
	 XGEDpmEMB7fymYKnrXPTkSLA5bNgXKtZ9yfIm5Zb30yFMcjfq3FrQKyx2G7imIyIVPTVL
	 asVtibJHsuzvKJipBRPGat/DrxPigfaZUSSEjLUqZFro47XCNrQFcHh3WcjAXgxqkKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UU50aZPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A358A606A323;
	Wed,  2 Dec 2026 14:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UU50aZPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C961F00899;
	Wed,  2 Dec 2026 14:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223347;
	bh=a4ERff4bGJi90SRVf3vrxKYbXXcWlc8VbkvwP9vEfBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UU50aZPCHFa30n0LHEenvnIVXys557kgRRNq9ER9+pAeGMTPGAnFF1h0o1QtMJDqT
	 OaeNK5CcZp476knu4Rh+dWAAZ+CkoVJE/gKvUYq6Z0WWQhMZbxUBygVjVd0pCX7urQ
	 LX/GCcu0/qrLqHTzbRmJUD3NFJ5F+UU61DwgkKPLmPdKQYvaiSFSqERQddUIJ67Tjc
	 aXDT4NrI57YdB9/1n+GuqWRURAmt0NvXCVIw6/iNqxLHXjQG/Y+d31wOtH8ntPfYx/
	 4QWL0swhfWBMiyfI63eodFOyuOSC/ckYKZzKMZ+zw/bam4FTbdZW9zS6zoGV+661JW
	 jv3MurHhaHxTQ==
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
Subject: [PATCH v2 03/10] dt-bindings: clock: renesas,r8a78000-cpg: Add all PERE clocks
Date: Wed,  2 Dec 2026 15:55:19 +0100
Message-ID: <a7421405594a8237d1f6188008d6ee7b9b55021e.1796221861.git.geert+renesas@glider.be>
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

Add all clocks in the PERE Hierarchy, as listed in "Clock List (PERE)"
of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in the
R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.

Some of these are consumed by the GPIO modules.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
v2:
  - Add all PERE clocks, instead of just the ones we need for GPIO.
---
 .../dt-bindings/clock/renesas,r8a78000-cpg.h  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r8a78000-cpg.h b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
index 893da4867238df11..9855630495609f3d 100644
--- a/include/dt-bindings/clock/renesas,r8a78000-cpg.h
+++ b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
@@ -217,4 +217,24 @@
 #define R8A78000_CPG_CLKA_TAUJ_AWO		176
 #define R8A78000_CPG_CLKA_RTCA_AWO		177
 
+/* PERE Hierarchy */
+#define R8A78000_CPG_S0D1_PERE_MAIN		178
+#define R8A78000_CPG_S0D2_PERE_MAIN		179
+#define R8A78000_CPG_S0D3_PERE_MAIN		180
+#define R8A78000_CPG_S0D4_PERE_MAIN		181
+#define R8A78000_CPG_S0D6_PERE_MAIN		182
+#define R8A78000_CPG_S0D8_PERE_MAIN		183
+#define R8A78000_CPG_S0D12_PERE_MAIN		184
+#define R8A78000_CPG_S0D24_PERE_MAIN		185
+#define R8A78000_CPG_SD0H_PERE_MAIN		186
+#define R8A78000_CPG_SD0_PERE_MAIN		187
+#define R8A78000_CPG_RPCCK_PERE_MAIN		188
+#define R8A78000_CPG_RPCD2CK_PERE_MAIN		189
+#define R8A78000_CPG_POSTCK_PERE_MAIN		190
+#define R8A78000_CPG_HOCO_DIV20_PERE		191
+#define R8A78000_CPG_RCLK_PERE_MAIN		192
+#define R8A78000_CPG_CBFUSA_PERE_MAIN		193
+#define R8A78000_CPG_CL16M_PERE_MAIN		194
+#define R8A78000_CPG_SASYNCCK_UFS_PERE_MAIN	195
+
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R8A78000_CPG_H__ */
-- 
2.43.0

