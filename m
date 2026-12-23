Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031103;
	b=2z1/iKRdVyGz17CGAky+YhhQc0g74y4Obr5D/u6VWQpR/RWtzENtzvMAKN2n+EJbF8VI
	 jkqKDHJbMJlC7Awff5K0suv4AWXbcn2sV0/iH2Ed5ze8hbMjZHboN46B6mXNl7KTC06MX
	 j+3jfPVhyjOzEIf/Bq2aJ9WW8/sY5He6EW+hyeZrvGhRs/EC9bhe1xfd5g6YoGXC8WFR7
	 hE6ElOZsPIcPch2DRfqDIl1uXto8sJUs4bekOXGl00g93Y8sM/69Aq3MJiuUdeGT3gXjy
	 5hsE+jNBhDWr2/4TGuRV+loWDQw4AtIBzdjdV+cF+tJxKLGbXf0jkhuOU80R2nhA9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
	b=FdaJ3eJ+3RgCyO1wipF6UdU0ZJ3fM+JCiETZn1i17CXd40NxwOFJzrwLVaLp4PKTjKsq
	 w746JeAD53KJHsZrlcNQ+6fQ+Skpx+xGXWYbL8SdgKN2PLif9FKqgWWxpqyC+C/aS7DLR
	 3VRRfK10COALiy3SjGK7gUPMKZf4WN5G5HByhhw94+s569f2E/DrHOhEvDe2pNv/4wwVz
	 rmGRhYsuAStpp+7Ax8LEJP7tjV85U969rYTHJd9wdkrbsqENv8OADL5/tHMolICkwYKDV
	 Ne+jLDbwsI4Yj7/DBC4pLTO1lSmQIQKWMfD+fD/2HYOk9kWfz1N0tm+1PwPkS3e6MLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83B7606A68D
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 13:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83B7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za9Euj8Z
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1156187f8f.3
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 05:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031101; x=1798635901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=za9Euj8ZM5A4x44cQbBqaeQqgfct7/KbJCP/U3MMXaDgz77SI8Ve/333TpxwZEhFeQ
         5fA2uTdm5bIV93PZ7k+ZgefzD71Ryjk22IxKTdPrrenTFS+tbhUqTqIq4wt+cjYR9SW7
         atlUau18ThEtK9s4OK3PqoEsKK4le21lOJjNw1HTyRHL5G5FtjzKSHy92GviysmbwBVm
         mcgODEq59mghYZkbpED7HImHSu8rsBcAe8JIopzbXv5/1vFMOQNluyoBdwBSfEGDNldw
         sj/ro12gI5hjJpde8EirkAA4a/dZjVh6GuAutwIQKpHYQ8dPbPM6Ns82aNQ750aoYgWx
         ITEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031101; x=1798635901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dQ/t9Cqv3+NW+Q1RROVB3LUCT2dWtAnd/Acvo8fuguo=;
        b=x2Q/oqVb4BDdFyFTPDU0MWAVz36eriAY/4k6Ka6K6GYQJtE8M9nsQXHDhwCYBHBXpG
         5c5DOb3Z6Clv/nWy1RgyCk5PaTZDQDH5xZeOCj3nLep6ZAhmdrdoW8SJn1+zEslcrVGL
         A9p5VU16A7afduTfcVQg9stYpZ2rX8DiP1GkOL/B9+NTtlnNglVGCApbm+WYQKttoTfi
         S/ipVHyeCQmFqoVHqQnnrO/NadDR+d1tV/5tb8xCj0nBk8KWpdnQmNLV6Wu/xTLDlQ3g
         W1whWJe4z2XszXm3cM6pZ+c1FeHiZChSFLR2rmZBy9mUygV6Q7ri7b/UultIS9IVt0N5
         BmFg==
X-Forwarded-Encrypted: i=1; AL+hErEscz5klEVViOuM7C48KA1WaD2FU6q0lCiIgJC09g4UrqoChiD6awvOWvJBmK9k6GUwr16xhrlY32s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvNXtNEMlxw8qqRIeAabo+k9itdaktrEhrtvXd/TT6LpyJjQ1C
	HnzKczFz2s0nIMUbG/T+gE1PFyNpynlZLp/h6sXGuDLG+oYxyGCaOO/u
X-Gm-Gg: AZFdTZfs3ecasmYNthB9O2bwCCfaL1sNB+wc7rMKnMkFvVSm+DhAGTi69CMuCmUUoy/
	vAISe5p+Ck9TvD88BTbGzHSr5b6YlcUiijMHFRDCD31XQtA4hS6CY9Ype6zdrWwSGyjcBZxB66o
	LHY0JuHStZqxvdeWbiKj61wbtUZaFKotdVX6O77cSPrMOruXCDVeM4hXQDBFSoYezwmOfdGESHx
	POiv/rRYGSJY17qF3cehsdojn3zWJhoPscpxLrs2ulQTgQK711qDJVaGqnODpzcgk1WatEIBscT
	T3V8Uyw1+oiP6htuhG1jwje6qTAOYk+4eVF0Uo32TTGMQdeJPgnTif3UMxzMM7iSU27i6yCu8lT
	azjzkhHoMqbr4yz4yW2ATfvZbxZjIx2Yei+v1gBtcFxgGDBlThHG2hg7I7V2qGgRVZ+e+Hb+612
	Ny+xc+Q+ffHzlXDLRIqDzUSE8h1JhjFVw+F64bR/PKXNF85a0oZ3OInLvqlAkLWI1roSI1YHeDW
	7kvk7FTIn0N15fpqbk3jkmYph9O8aI2Mu4nfMkd2Yww81K6ZbikDxOVmVsNpFbCuCeONsfqf9d3
	dwWTjAMzEKSs4KXn6y+48Ku6g2JugooLoOf5z1E3cCr0mKo50zJ5Dxm5BT3u1vvVHlyEWnVt79C
	Vwmn/Xbf8cfM=
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id ffacd0b85a97d-4f14b0ca57emr1447100f8f.24.1798031101182;
        Wed, 23 Dec 2026 05:05:01 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:05:00 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:25 +0000
Subject: [PATCH v2 4/4] arm64: dts: renesas: rzt2n-evk: Enable GMAC1
 Ethernet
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
Message-Id: <20261223-eth_t2n-v2-4-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1158;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=mfHH5jImr+MM94LA12aVh/w05REvKhnZVaynvqu4PpY=;
 b=l6BJsvfS9urrw0ADy+sp4AuAGFYavoW2nBHdGelQNUMLwHKL3t8uH3wl62Q4aOL+CPBjG+jCS
 e3TeS+7WNGFD8ddYBL8UVV+twQvPD5n02mwAuD8NRCOq49AlkPce3PH
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
RGMII (phy-mode "rgmii-id"), using the bootloader pin control settings.

The bootloader is expected to:
 - configure the MIIC converter in mode 0x0, and
 - set up the pin control settings for the GMAC1 port.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- No change
---
 arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
index 387de5034b4b..15017d800aef 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -37,6 +37,20 @@ &extal_clk {
 	clock-frequency = <25000000>;
 };
 
+&gmac1 {
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	status = "okay";
+};
+
+&mdio1 {
+	status = "okay";
+	mdio1_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &sci1 {
 	status = "okay";
 };

-- 
2.43.0

