Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938938;
	b=h8JbyPBId64hLqHi29DccSu/QL9dgYYBa+AtTFlmJQU5iEYGk+ykOCno5KN3WzoPjmfY
	 YnPklDpy68CDF35vPH+EcmbxpKUS4wYBxYvmrxTDcgbbOaH8Mifc/uUcIKpUi8OqSqH8i
	 T6qfcQFbDhZ9NrlhBpjNHnb7QvIlPkBdNo+NeyydkClEBE+MlABhJpK6bjxDs5GPBBDDY
	 WR38gYcHhMCdL2SV0P/VksfT3gSL1+xD9lq0XeMGvoEkGZjV3xBNxsVDQMAHkEAf+9C8U
	 zciI0LQ/1nnsJ1s3MAbBB0NCiP90WmYtSrrm0v7Cxw9iD5nZNwQIh3JGdBwhsnK4Pmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
	b=snFSh3eqfGXveRkkkPJ36u+SRNZ/bzD4PsXrIvQ1Mx9AuSAtEKI1Xovj1N3eAHyZgoAj
	 DslJD4y8JUholJw/8ujTMHRd0LPlP4p5rhoXpYthu6fUJdcop5NUo0PuSJYqZJe9sVVOd
	 hhzfuL5HiX0hiA91t1KwPriAfjaJl1tPA7zRqPYo43p4q9UvkwhTQDkeR1P+i6I3YtU5Q
	 LyWNw6ST8EJf+iEU9uxOiCSMcE5148PBYNSHCgRFsM4HWQ/GgUclPwJ1wDqa/IstQim31
	 YRpfOWCTbplIYk61Z5hFtwNYmJnt58++mw1Ky7/Is9m3meDiFXP7W72/PmMEOEzqXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vetv3U2h;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D223560A2608
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D223560A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vetv3U2h
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efdb556955so303838f8f.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938936; x=1798543736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
        b=vetv3U2hE0gea3VKh6CEOQu4JQwgrcCPZMMcoGYv07hmNR7xCx3Q9lxTk7RSK/wXZH
         BeQ8/+2AIV3kYyQ8XwE18t7iTFrV7/2HQP3tQS11fJ6BLi+XNnzq+dDUgYaxo9/DtpAN
         bqH/6TPmblHDEZsCvSGct1PirXLL7iYqdQrTPQRuUERtFFgKF93oK2eULoYZ9Pb/reIb
         rOjR41Lwit2FThNLa6xTSby1YaoFhXh/v45titP/IpneM2h5giq5yTskNRRahVHtqxla
         0AzZuDHpo0FaRH6RpyCOJ9ZIMMOKL/RpP+iM1aFr/M226s/XUCAuK/UCKe+6BnxzM4QD
         UBVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938936; x=1798543736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KAkqiAuMZhrRER40NPPRU1NNH5x76zvnFN0h2uXjQf8=;
        b=GGiTV1NiU6xSUFTc7WFOzEQpG+WNrauDHBJmFaLAHBiyzBWO0+1kHyO3zl2WSAd6U6
         c2pSq0ceu4CgSEga+syVS8S9QNwTzF24/bf65EI6d/yZJgUaoisd9U5dZwuKw1VNV/iG
         /dVBUTSalO5+SPX9OWJIPQtd9wu6AjJoYamF6Q3eHNXaw5aru4RoEQaWQDUgiAhlu/qX
         jG19tp5KExnzTyerZSAbl3JqMbcCXpy4JUwMGH2piSs+nysibKMSD1JcMs1WvU1iCV+y
         nBdFUuXdV3cHHDjtKUbatyZ8vqS+Tg3bjqONe5Fp7/SpqjpnSO+7m7WK0T6XAN2BVbVs
         IPkw==
X-Forwarded-Encrypted: i=1; AL+hErHERzbrOBcYW2hyz1/EZwCOG+LCSIzvsX6KqqzpadAI3TymnzyBjfalX9ZiFOWokw1KEQ6DtF93WPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2CFzjpoGlKpwbpX2V8kIqqch1D2rW0cnNd+dRc5gTrmASbAYC
	Hpp2aetwxXRr3rMXkyuhZDc+uxFfM3acTjMijaiaPenYPEO04SGzeYkG
X-Gm-Gg: AZFdTZeO9Zh7fV6KJU2g1w9Uh5RxaBY+Yp1vBQVzq0tCvAIbpRrppJhADOiunGFm2sn
	/j5AOYq09uHmZFftV7k6tdsteVyc1EOwDaXRZCywf4M/riImu8pAQGwQpfQsuYL2jB3fiXz31XI
	iBM0US7ryNgbUoDN06UluWl/Pnbvo5VtOra6PwusbsQ55kTsi1n5dRtuPF+ocCBf3zwNf90CM+J
	332WN9qmpR3DJXqNM1KSzXyKdNn3c4BbpD6CS82uY/yOL1fhwMZKs72Ime+j6phELVNdlbydoeu
	UvwXm0pr2aD/iWnm8hY5tANf/QBvYv7Y0R2kBJtlQx4C0LbYFtkp7wP7Ur5442t78DYptVG8W4n
	wXrOptqC72NX3ycgZF4HY9ZCwEVWKFjinTcCOLeaHA/LG4uq+tPeCgUi30g75KCJhS0GFlHj/F2
	Sk/NHcuNyPOiyvVoY2byeYn1RPLRYV7Ny5kAoGcdSSvbIolpRPYxEqbqCWOn0TeFQHKouXvuV5K
	h0narKkpIM4AfiEa3D9/hifLMsTXNf63ILKlZ+k0l7FErmhJpotRRd0I9Uw6FvX3IDJEZkkGr0b
	8/Dt5QhTQDpIwkNwaruMD2eVh1TOwP8+uTUjq0uMm5E8dzAkkMkDw5iic1F0QSSwyv+KYkA7QRn
	VK7Oma39XL1wZ6w==
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id ffacd0b85a97d-4f13630f810mr2067962f8f.47.1797938936392;
        Tue, 22 Dec 2026 03:28:56 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:56 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:55 +0000
Subject: [PATCH 5/6] arm64: dts: renesas: r9a08g046: Add XSPI node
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
Message-Id: <20261222-xspi_rzg3l-v1-5-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1673;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=/yLxvmMEEQAqCT1KqmvwwU4G0q+yBWdYWtEgB0pkaB0=;
 b=KSO23sdQZrHWqcGYGt/gvUiBdkm8VgQB5M+6wSB55Etskum7Kr4aRy5Ism8DRHm9gJdA2UgcS
 sEP1glmA+NlCsWwr7c2eln7y90mYqSyKkLFNyBJwPSxYS8DJZEp87iQ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the XSPI controller node to the RZ/G3L SoC dtsi.

The block is compatible with the one on RZ/G3E, so use the RZ/G3E
compatible as the fallback. Unlike RZ/G3E, the interrupts on RZ/G3L
are level-triggered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index d31e238e8909..4f00d3912063 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -385,6 +385,28 @@ scif5: serial@1004e000 {
 			status = "disabled";
 		};
 
+		xspi: spi@10060000 {
+			compatible = "renesas,r9a08g046-xspi", "renesas,r9a09g047-xspi";
+			reg = <0 0x10060000 0 0x10000>,
+			      <0 0x20000000 0 0x10000000>;
+			reg-names = "regs", "dirmap";
+			interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "level", "err_level";
+			clocks = <&cpg CPG_MOD R9A08G046_XSPI_HCLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_ACLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_CLK>,
+				 <&cpg CPG_MOD R9A08G046_XSPI_CLKX2>;
+			clock-names = "ahb", "axi", "spi", "spix2";
+			resets = <&cpg R9A08G046_XSPI_HRESETN>,
+				 <&cpg R9A08G046_XSPI_ARESETN>;
+			reset-names = "hresetn", "aresetn";
+			power-domains = <&cpg>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		i2c0: i2c@100ae000 {
 			compatible = "renesas,riic-r9a08g046", "renesas,riic-r9a09g057";
 			reg = <0 0x100ae000 0 0x400>;

-- 
2.43.0

