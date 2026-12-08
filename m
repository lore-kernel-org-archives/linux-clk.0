Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747763;
	b=4MCu7v/7VXJahI0vZhnIP1cUIPl6mwoLQf/KHOOeT4lvPbW+KbvUntmGE9tTBQYtZlM+
	 vkNuS1nSq6+zTpUMW3WccIDEuNs8lJNxuJiMwowWLm0t5Xg0IQ2b27ZR6Eg2IdnehnNTm
	 uJ+vwN0uqBax6mk9soTJSneB3UIK69nQU2aeAPXWkUiobN7gZRjLniSDEb9BShVJnwc5v
	 D8dV8/lJt6rmMKIrqUmr/W0VL1Kamb86MRrQe8x9SQiVbXhEmRJG+Jsirqo2XElyNuHDZ
	 q6mmlopM/t3DH7Qro9h50sfdNNuYBstFM5yK+g+ZDPmpHvKr660O1b8wz/QHA85ko7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747763;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M6RaPxh5jeOea+DNkO/t4pQp8kS13gpasJ54Pz1oziA=;
	b=CImVHT/1lN88JtCIXkkd2P3WdFy5fg1s532s/RFgG/2xR9gpnT+sz7GFrStYTL0j0hGE
	 IPFbFHj0WVfyeqna3THJMpmL5eK5XOD/o4FxwO/eGwgLX87sbEPYvPubgUggzFmFb/4oE
	 JstZu7YFdrzfX52TMjKQjldx+i0aJHk5rwgLDSPP7rawErgIad7lrmXQhK2T8sfRMEz9u
	 YhFdb4Fcf/RNlnCTXcMcMNRi+yCopX2zL1Y33Pgjy+ndC4OYLUuGVpZG0+N4JwpczIhU/
	 ovRFddYHGNzSQkcxvGo7O9SrlAHc1NycBWjVfXXMwk+IA1xZuh8owmAUEQtrJ99kexA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5pGplcO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB77A606A33A;
	Tue,  8 Dec 2026 16:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5pGplcO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747763;
	b=2OtlxSiZ2Ejy7i2E83te3lxC5vI8YBL3+wf/rvtmfzbGanWNOCcLt4otU9WwHjk7iH9y
	 2OZFBJOS5GlVu7jUhSEYhkG+kdIoD+yujq2AgjXi9vM9tClKlwKmwIT50uPO7LRufZm7z
	 yP7Xi5b/zk05REolJpbRLfCYpB4GKTCCCWs504etF1pd6mF4mevR19jPhkEDo3+N1kw1d
	 FNq5GBYSA8gGbx3e5ZWglCulOZieOB/ekFiYMX9UniayMV7xpXqyVSctgRNE4aDvWeYAj
	 cSGst/iWbuCsovriCmeTv4p+csufDFJP+RkHGlQcCR3VpjvHfSxBKgt9dq6ljZm53Cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747763;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M6RaPxh5jeOea+DNkO/t4pQp8kS13gpasJ54Pz1oziA=;
	b=GEaTNrXi8jFTnArhS5j0+bhbDLhT3zmnhpyUz5QoK4rtj4V2WqE4yhUabWRkOO6wJ2Z5
	 Bq7E93VwgSTS27oYWQsEn2Z2ANk4l48nM46CEwMvzaPtg5Y1LF23CzpHHZZEQnWkg1u6Y
	 f7buycsJqke3WXobWBAErALbqhN6DA/e1YciMfeUxemYteKHxo3mZs1M3npyGqQeRjasz
	 2xffdjLpzb94ViEpnx1TizKeGMQJ0eX5OycSnXXjhKX8eVMFgDgdZ8tcpgAQBilIqNr09
	 xBR7l9QaW34fUmOlfbOEHHvVEqvIk+d3Zb7GJtB+QjOmalMsgWaAVS0btkOZWXbsY7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C93D1F00A06;
	Tue,  8 Dec 2026 16:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747763;
	bh=M6RaPxh5jeOea+DNkO/t4pQp8kS13gpasJ54Pz1oziA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O5pGplcO1xppOkgfDiyAgrjrMKFpweUHdr87aHoHtW4GpxMyckt3hcx1VsJYr7eIE
	 eZO30MAdXjWBd8DtD3NLPPnPIuZTq9LTjxnbr7le4vYTPcxbYbmVuLru8/Lr1L4LZI
	 ZhZOp3SU9RBTqpuQ7ZbuUXBOIYO7PMtu0S0LS3HKqioTGxZ8XvnQZoQ6T2RgSUAS4r
	 4abpDrZOaaAG0OsxVX1x+loH+iKXDPr10NNDyKgGdF69tmJMxPSNlrxXekVW40JdXr
	 EJKkHBwWlJCaXuRvAb48FJP1RmFS81/TbjmTBALlGWpuNbyYjxFE6HY20AdVa/1wRF
	 5Q1Byto4jLtkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E04A51426;
	Tue,  8 Dec 2026 16:36:02 +0000 (UTC)
From: Kyle Hendry via B4 Relay <devnull+khendry.reliablecontrols.com@kernel.org>
Date: Tue, 08 Dec 2026 08:35:59 -0800
Subject: [PATCH v5 1/3] dt-bindings: clock: r9a06g032-sysctrl: Document
 reset cells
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
Message-Id: <20261208-rzn1-miic-resets-v5-1-ed858a6ece8f@reliablecontrols.com>
References: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
In-Reply-To: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Kyle Hendry <khendry@reliablecontrols.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796747761; l=1616;
 i=khendry@reliablecontrols.com; s=20260813; h=from:subject:message-id;
 bh=M1270X+5Ej3o4lfYj2fPvQhwgB0Hnw09JaGjrSxB74c=;
 b=mVyt0SzNtO+lGpRoMw7YLqJwpVg/OmkKta/XlnegyJrJ0dyNK96FeHyElYn2zCY+D1M8SMRFZ
 232uOEHbAUACP8o2DaJ8LOLuBQ9IPMMflwOIFuIreuRu8rDSJbAKSKh
X-Developer-Key: i=khendry@reliablecontrols.com; a=ed25519;
 pk=gbK6oghz3qBlBiaGCsEzALLOtj5VklmsuolHQNhDV5M=
X-Endpoint-Received: by B4 Relay for khendry@reliablecontrols.com/20260813
 with auth_id=946
X-Original-From: Kyle Hendry <khendry@reliablecontrols.com>
Reply-To: khendry@reliablecontrols.com
Content-Transfer-Encoding: 7bit

From: Kyle Hendry <khendry@reliablecontrols.com>

Update the rzn1 system controller to indicate it can be a reset controller
and add defines for miic resets

Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
---
 .../devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml          | 4 ++++
 include/dt-bindings/clock/r9a06g032-sysctrl.h                         | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml b/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml
index 26d94cedc871..4222c6cad8db 100644
--- a/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml
@@ -36,6 +36,9 @@ properties:
   '#clock-cells':
     const: 1
 
+  '#reset-cells':
+    const: 1
+
   '#power-domain-cells':
     const: 0
 
@@ -69,5 +72,6 @@ examples:
                      <&ext_rgmii_ref>;
             clock-names = "mclk", "rtc", "jtag", "rgmii_ref_ext";
             #clock-cells = <1>;
+            #reset-cells = <1>;
             #power-domain-cells = <0>;
     };
diff --git a/include/dt-bindings/clock/r9a06g032-sysctrl.h b/include/dt-bindings/clock/r9a06g032-sysctrl.h
index d9d7b8b4f426..244f5b221642 100644
--- a/include/dt-bindings/clock/r9a06g032-sysctrl.h
+++ b/include/dt-bindings/clock/r9a06g032-sysctrl.h
@@ -146,4 +146,7 @@
 #define R9A06G032_CLK_UART6		152
 #define R9A06G032_CLK_UART7		153
 
+#define R9A06G032_RST_TS		0
+#define R9A06G032_RST_MIIC		1
+
 #endif /* __DT_BINDINGS_R9A06G032_SYSCTRL_H__ */

-- 
2.53.0


