Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223344;
	b=fSyT+CRsyhySaU9Xp2+OFWDDfQ9BnV4NIl7HAOJKAK9NXFfer009NV7EsvxAq5pyt56y
	 CyXAjHHTXNlYZAESi7pEL4CuBdl36keXgbQN2NtdY49f3QKzhdzIWPbDgJ7y0yI8ZNUpr
	 zrrmURMOaHWMhB5Axu2gdyvIvPxVJCJqGwPld/OxtY231c2iwkhgJzXO8G3Jr9QhOGFCt
	 a+1iX8M6DLyFNFUPESEc8psYLKWaYUqevCHIxuaBI/69bfN04X1g8JE1CdVPzCmjJ8VVi
	 CAYT71PB5aMMG16HtqDF/h7/xhjEEwa5J6H8woiXEiS98pMH3xDVGOMEfFubOj0Jbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=COL8t53s9EaXKqIyZFAFWpoXXlgzYh3FWChTz9g2EDo=;
	b=X8h53Zd82jB9ZAlJivTRxlibm+Tbuvq9B3VNrXyfvmP5WdxDE4lktKQ1TDMG6UlF40Sj
	 +M0rtyC6RmvC+XkihETpxd/4A1qXXHKuJiSlz60XzF4qU5BuL8vedgHogExzQKT+9tgJw
	 lkd1HaZWlmhYr+A16SnIjo24B80O1jRSuJK/GreILglO/FQb0y/En+JogAyKxQrzH3fL4
	 HME1aur7UqkFiZWB8u/PmM7HTFM34ttalAuH3GFu3Lqw5qP1dVFDa/zaCY8Gc3uWwoIS5
	 1+67ZvFFXQrwo08ieHFyWxcK4QNqHm23h7sQBzB5y/QwOkgL7jU4+R9Nv2i28fOb8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3QXqI39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C810606A322;
	Wed,  2 Dec 2026 14:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3QXqI39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63491F00925;
	Wed,  2 Dec 2026 14:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223343;
	bh=COL8t53s9EaXKqIyZFAFWpoXXlgzYh3FWChTz9g2EDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z3QXqI39K1EvfvfARjZg2EZnSg4TYvHSf2ZfXmCm4eAJd8kxlcZ/nRXlbNHsXBB9u
	 0wAgW1kd2p1AqTzuvOB/FkuZ+YvWDTTHZJq+GRD0bUS6QdNz+hKTYR3ee0wXhzzwTb
	 mMAd4m2WmX+bSB2H2IHhX19Xf6UimRBGIH3iTAvbnRr++9o5K2sYN91JkAoCN4ky9q
	 wF2B4SonGgolzKlu4aiC+Tg4prNNrutfHxte9nKe+T/r1hwopzUbhdosR+EhQnXS7s
	 h9wRTnaaqcHR5MbGZBKUdTXrdSg958TGM6dBg+6YyJjMqD2SuhP9M2vDkr9ClX4CaH
	 rLMoQ/I0Zlssg==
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
Subject: [PATCH v2 02/10] dt-bindings: clock: renesas,r8a78000-cpg: Add remaining RT clocks
Date: Wed,  2 Dec 2026 15:55:18 +0100
Message-ID: <9eafd2df7879b502d7c654e5daf36b280166cc94.1796221861.git.geert+renesas@glider.be>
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

Add all remaining clocks in the RT Hierarchy, as listed in "Clock List
(RT)" of attachment RCarX5H_TS_015_Clock_Controller_supplement.xlsx in
the R-Car X5H 1.0 Series User’s Manual: Hardware Rev.0.72.  Include a
comment for the already-defined clock (which is part of the DT ABI and
thus cannot be changed), for easier comparison with the documentation.

Some of these are consumed by the CAN-FD, GPIO, and watchdog (RWDT)
modules.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
v2:
  - Add all RT clocks, instead of just the ones we need for CAN-FD and
    GPIO.
---
 .../dt-bindings/clock/renesas,r8a78000-cpg.h  | 151 ++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r8a78000-cpg.h b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
index 7415f196277f81a1..893da4867238df11 100644
--- a/include/dt-bindings/clock/renesas,r8a78000-cpg.h
+++ b/include/dt-bindings/clock/renesas,r8a78000-cpg.h
@@ -66,4 +66,155 @@
 #define R8A78000_CPG_ADGHD1CK_MP_BUS		47
 #define R8A78000_CPG_ADGHD4CK_MP_BUS		48
 
+/* RT Hierarchy */
+#define R8A78000_CPG_ZRD6_RT_MAIN		49
+#define R8A78000_CPG_ZRD12_RT_MAIN		50
+#define R8A78000_CPG_ZRD24_RT_MAIN		51
+#define R8A78000_CPG_ZRD48_RT_MAIN		52
+#define R8A78000_CPG_ZRD96_RT_MAIN		53
+#define R8A78000_CPG_ZS_RT_MAIN			54
+#define R8A78000_CPG_ZT_RT_MAIN			55
+#define R8A78000_CPG_ZTR_RT_MAIN		56
+#define R8A78000_CPG_POSTCK_RT_MAIN		57
+#define R8A78000_CPG_HOCO_DIV20_RT		58
+#define R8A78000_CPG_RCLK_RT_MAIN		59
+#define R8A78000_CPG_CBFUSA_RT_MAIN		60
+#define R8A78000_CPG_CL16M_RT_MAIN		61
+#define R8A78000_CPG_SASYNCD1_RT_MAIN		62
+#define R8A78000_CPG_SASYNCD2_RT_MAIN		63
+#define R8A78000_CPG_SASYNCD4_RT_MAIN		64
+#define R8A78000_CPG_OSCCLK			65
+
+#define R8A78000_CPG_ZRD6_RT_DMAC		66
+#define R8A78000_CPG_ZRD12_RT_DMAC		67
+#define R8A78000_CPG_ZRD24_RT_DMAC		68
+#define R8A78000_CPG_ZRD48_RT_DMAC		69
+#define R8A78000_CPG_ZRD96_RT_DMAC		70
+#define R8A78000_CPG_ZS_RT_DMAC			71
+#define R8A78000_CPG_ZT_RT_DMAC			72
+#define R8A78000_CPG_ZTR_RT_DMAC		73
+#define R8A78000_CPG_POSTCK_RT_DMAC		74
+#define R8A78000_CPG_RCLK_RT_DMAC		75
+#define R8A78000_CPG_CBFUSA_RT_DMAC		76
+
+#define R8A78000_CPG_ZRD6_RT_CR52SS0		77
+#define R8A78000_CPG_ZRD12_RT_CR52SS0		78
+#define R8A78000_CPG_ZRD24_RT_CR52SS0		79
+#define R8A78000_CPG_ZRD48_RT_CR52SS0		80
+#define R8A78000_CPG_ZRD96_RT_CR52SS0		81
+#define R8A78000_CPG_ZS_RT_CR52SS0		82
+#define R8A78000_CPG_ZT_RT_CR52SS0		83
+#define R8A78000_CPG_ZTR_RT_CR52SS0		84
+#define R8A78000_CPG_POSTCK_RT_CR52SS0		85
+#define R8A78000_CPG_RCLK_RT_CR52SS0		86
+#define R8A78000_CPG_CBFUSA_RT_CR52SS0		87
+#define R8A78000_CPG_ZR_RT_CR52SS0		88
+
+#define R8A78000_CPG_ZRD6_RT_CR52SS1		89
+#define R8A78000_CPG_ZRD12_RT_CR52SS1		90
+#define R8A78000_CPG_ZRD24_RT_CR52SS1		91
+#define R8A78000_CPG_ZRD48_RT_CR52SS1		92
+#define R8A78000_CPG_ZRD96_RT_CR52SS1		93
+#define R8A78000_CPG_ZS_RT_CR52SS1		94
+#define R8A78000_CPG_ZT_RT_CR52SS1		95
+#define R8A78000_CPG_ZTR_RT_CR52SS1		96
+#define R8A78000_CPG_POSTCK_RT_CR52SS1		97
+#define R8A78000_CPG_RCLK_RT_CR52SS1		98
+#define R8A78000_CPG_CBFUSA_RT_CR52SS1		99
+#define R8A78000_CPG_ZR_RT_CR52SS1		100
+
+#define R8A78000_CPG_ZRD6_RT_CR52SS2		101
+#define R8A78000_CPG_ZRD12_RT_CR52SS2		102
+#define R8A78000_CPG_ZRD24_RT_CR52SS2		103
+#define R8A78000_CPG_ZRD48_RT_CR52SS2		104
+#define R8A78000_CPG_ZRD96_RT_CR52SS2		105
+#define R8A78000_CPG_ZS_RT_CR52SS2		106
+#define R8A78000_CPG_ZT_RT_CR52SS2		107
+#define R8A78000_CPG_ZTR_RT_CR52SS2		108
+#define R8A78000_CPG_POSTCK_RT_CR52SS2		109
+#define R8A78000_CPG_RCLK_RT_CR52SS2		110
+#define R8A78000_CPG_CBFUSA_RT_CR52SS2		111
+#define R8A78000_CPG_ZR_RT_CR52SS2		112
+
+#define R8A78000_CPG_ZR_RT_CR52CORE00		113
+#define R8A78000_CPG_POSTCK_RT_CR52CORE00	114
+
+#define R8A78000_CPG_ZR_RT_CR52CORE01		115
+#define R8A78000_CPG_POSTCK_RT_CR52CORE01	116
+
+#define R8A78000_CPG_ZR_RT_CR52CORE10		117
+#define R8A78000_CPG_POSTCK_RT_CR52CORE10	118
+
+#define R8A78000_CPG_ZR_RT_CR52CORE11		119
+#define R8A78000_CPG_POSTCK_RT_CR52CORE11	120
+
+#define R8A78000_CPG_ZR_RT_CR52CORE20		121
+#define R8A78000_CPG_POSTCK_RT_CR52CORE20	122
+
+#define R8A78000_CPG_ZR_RT_CR52CORE21		123
+#define R8A78000_CPG_POSTCK_RT_CR52CORE21	124
+
+#define R8A78000_CPG_ZR_RT_CR52SHADOW00		125
+#define R8A78000_CPG_POSTCK_RT_CR52SHADOW00	126
+
+#define R8A78000_CPG_ZR_RT_CR52SHADOW01		127
+#define R8A78000_CPG_POSTCK_RT_CR52SHADOW01	128
+
+#define R8A78000_CPG_ZR_RT_CR52SHADOW10		129
+#define R8A78000_CPG_POSTCK_RT_CR52SHADOW10	130
+
+#define R8A78000_CPG_ZR_RT_CR52SHADOW11		131
+#define R8A78000_CPG_POSTCK_RT_CR52SHADOW11	132
+
+#define R8A78000_CPG_ZR_RT_CR52SHADOW20		133
+#define R8A78000_CPG_POSTCK_RT_CR52SHADOW20	134
+
+#define R8A78000_CPG_ZR_RT_CR52SHADOW21		135
+#define R8A78000_CPG_POSTCK_RT_CR52SHADOW21	136
+
+#define R8A78000_CPG_ZRD6_RT_SEC		137
+#define R8A78000_CPG_ZRD12_RT_SEC		138
+#define R8A78000_CPG_ZRD24_RT_SEC		139
+#define R8A78000_CPG_ZRD48_RT_SEC		140
+#define R8A78000_CPG_ZRD96_RT_SEC		141
+#define R8A78000_CPG_POSTCK_RT_SEC		142
+#define R8A78000_CPG_RCLK_RT_SEC		143
+#define R8A78000_CPG_CBFUSA_RT_SEC		144
+
+#define R8A78000_CPG_ZRD6_RT_MEM		145
+#define R8A78000_CPG_ZRD12_RT_MEM		146
+#define R8A78000_CPG_ZRD24_RT_MEM		147
+#define R8A78000_CPG_ZRD48_RT_MEM		148
+#define R8A78000_CPG_ZRD96_RT_MEM		149
+#define R8A78000_CPG_ZS_RT_MEM			150
+#define R8A78000_CPG_ZT_RT_MEM			151
+#define R8A78000_CPG_ZTR_RT_MEM			152
+#define R8A78000_CPG_POSTCK_RT_MEM		153
+#define R8A78000_CPG_RCLK_RT_MEM		154
+#define R8A78000_CPG_CBFUSA_RT_MEM		155
+#define R8A78000_CPG_SYSTIMERCK_RT_MEM		156
+
+#define R8A78000_CPG_SCPBUSD1_SCP_MAIN		157
+#define R8A78000_CPG_SCPBUSD2_SCP_MAIN		158
+#define R8A78000_CPG_SCPBUSD4_SCP_MAIN		159
+#define R8A78000_CPG_SCPBUSD6_SCP_MAIN		160
+#define R8A78000_CPG_SCPBUSD8_SCP_MAIN		161
+#define R8A78000_CPG_SCPBUSD16_SCP_MAIN		162
+#define R8A78000_CPG_SCPBUSD32_SCP_MAIN		163
+#define R8A78000_CPG_CANFD_SCP_MAIN		164
+#define R8A78000_CPG_FRAY_SCP_MAIN		165
+#define R8A78000_CPG_LIN_SCP_MAIN		166
+/* R8A78000_CPG_MSO_SCP_MAIN at top */
+#define R8A78000_CPG_CANXL_SCP_MAIN		167
+#define R8A78000_CPG_POSTCK_SCP_MAIN		168
+#define R8A78000_CPG_RCLK_SCP_MAIN		169
+#define R8A78000_CPG_CBFUSA_SCP_MAIN		170
+#define R8A78000_CPG_CL16M_SCP_MAIN		171
+#define R8A78000_CPG_CLK_LOCO_SCP		172
+#define R8A78000_CPG_HOCO_DIV20_SCP		173
+#define R8A78000_CPG_ZS_SCP_MAIN		174
+#define R8A78000_CPG_ZT_SCP_MAIN		175
+#define R8A78000_CPG_CLKA_TAUJ_AWO		176
+#define R8A78000_CPG_CLKA_RTCA_AWO		177
+
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R8A78000_CPG_H__ */
-- 
2.43.0

