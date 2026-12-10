Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886747;
	b=mRUuSFfbVqOjoaFAqsgDPbJQvZQ9dYyDKDGsfiLxPfAsF922nSxv7cZ4Xmb5BcC+vJy1
	 xyzOFN64bjLO4fOTK2RPsCP88hCdNrTl2fas/k2IIN1I7iBLpqWBBlyhCP26MwXcLgezI
	 C1nKkVWhnvsJ3PBDr3O7QUgQJpQJ5E0IqPq99fwQCPB8NxIFXTqWmQMjTqMpvrdruH3xD
	 2Rz+5d2fit60RWho+3gxAyi5j0i53wtwWHx9B/eYLmxkZwUtCx/wvowI+aaNCiS59IAX8
	 I+LBkUO2KrbL1Uahqp2oGxahliG6lFTl0pJ545G7SXYTSSclPC464ZnIfsfYbg3rljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
	b=RO1RsrjI9Oy4llv3HyjDh9zlALQ6S+WsldImhApKH6eHqcg3+SQlLnJKBeDcGDHAEzNT
	 iYPGT6jQtXwuNHF3pRXefrgzUbjvVN+kxgPhxYw/rv8aBTeHL+qUyeuXlHwhM7ZvS4wBd
	 CgCHbMzYoC/sX66Jimad3uYfMRS0E17vaeNW4awwaNm3ubOJtWU3bUOgy5g+IMzi90+ZU
	 N0QfYhLZHMrAM79Q2FPxh/9oH753UZPdbfhHHgXdFeLMn69XvWkvWrVohe/Bk0g8qrTHl
	 R651hQrQduqfvF3jaUDW8W3fJjxxjWjBT66cRvgpxduICes+w6eu8+4XK4JVgGlJZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzgAdUyo;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B414606A334
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 07:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B414606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzgAdUyo
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so8764365e9.1
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 23:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886746; x=1797491546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
        b=JzgAdUyoHaJXXlb3nwWP/pQDayN9TGmD6sdOH5jXUTl5s3FBDag3Tm3aiq2hv6gEV+
         97mpaUtto+28vKxvFymcChv+FMgKhvRtxy8V2FTNSa1YJQtJXYiRcLfD1Qu0R+XYDufc
         +lXUoKGsB0GyRRmM3bA4ke01yYUxLU/BBKw4uz/kDI0YTAGCo3IDM49sFgjxZ3eqBj3H
         CFFZXYJMqxgWpWg1P06iPF09AMjp9L3iHZlc1ibJAZzWX4GVDdemgIJmJ6dDTx/fg8p0
         7JB4O86DIAzmXAyfqNNOdv7wTcHnh/NE2WlGBfHUuG8Jurb6ReoYff35AhVPl2Q5FoCu
         LSyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886746; x=1797491546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OswiYF0PEG1Krdo4iTsTLz/qmp7gzH8fDTlln7k59/U=;
        b=Wjnh6N30rkGc2EM2BskKKSDPXyij/5I5YrZ8/ZI6Ni/WvLqCAaKP5aWj+qubs+pC3B
         uPcUudDnkXHVotPDk/rkGtfskqlvKH62XBt8R7xjwVcH1eVc3SggErTTx7IBgeyPCr2d
         TyWKvp3LJruBQmM8GMRr8tKd7oRyENU1pt2EOaeGCIqFmcN2gWc8kwNtuWQ9hCsC79Wl
         gy8ODIfOyE2qeceRejy8aV6Eo9H1unXkNKVVq6LaalcYhbOCUVLCMsEynZ/eeMVaLTEc
         AMSFdL7DoXM3vhhVlhSqwOS+qY72Zjr8Llgg2MNPhGUQp8K2X4jMXbp5MOSlxm5zC+K/
         ffNQ==
X-Gm-Message-State: APuU4Z/XhAfmEHW/t09lL8t0lJXChtqAKwK+U0twAwaILB5KWuq66/U0
	f0s7FRFTdkP44Gwii9QMM474xPIyd+CKOdUWkDA8NHvF2MJ6VlD21aZT
X-Gm-Gg: AZFdTZdaOE/EAa3IqNzcDJwXpdxOALAjRJWUmOI35focfolXUYKhtvlbhHYG10XOIVb
	dV+e1uh+6r+1ceGTaZJTrEcriKkh4PYTJpWhnE+QfDp0sUQntiGai4LVwpBYeEiOuBI8RjfVcpQ
	UWQpWV50bOvmOpcPr5u6ryOX4qA3RR/vVxPcUnFWXayh+2KXXy2tLN4m/N4GSadSVXhsECyknHj
	qOBFMa8G9Pr6HvW6X+h/YKD0BkU6d99j1pwoSisTKwtEVGDXYgkcc/i1NJ1Q++2QR7v4tZCrGOe
	RG6GmYx1GM4Ym2JFUZSz2zdlVrCRnW/7gtoOx8UD4L5nB/5cQhIMRPYcHJegxRlXoIM8XSvkAjk
	qYYfbFOGL82cfbD9MsuGufa8xArWkKF4TXuTnWmywV1jPYotA9GzEkLxjGLUaR40f3EtG/HA4Cu
	LeCwqUPHLrsy3xb0O3osZqmNHlZvf+SvDnh6Je4sbSYCnPj2OjVvsaobSHfTB/VC1MsJGhP/ZYM
	5rU5wYbJiN9kYHO/cnpHmOVKGLk+K3usF5lvm4jbsihezKE684nt9ueT1TfXceCAfMkBtKnKKJZ
	cY98YwoP0BtHmDQoLvpPl6MC6AYSl+JFvDmDyYlyvCMF5Wz9PwN7UBIxsVXAI+7+Ud+bEXj/JHZ
	G4qJr9dovtQ==
X-Received: by 2002:a05:600c:c11c:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bc0ed1e228mr73950875e9.14.1796886745746;
        Wed, 09 Dec 2026 23:12:25 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:25 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:23 +0000
Subject: [PATCH 4/4] arm64: dts: renesas: rzt2n-evk: Enable Ethernet
 support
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
Message-Id: <20261210-eth_t2n-v1-4-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=1125;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=sYOLTWP2+iGYcfoLkPuZdihjjbv/1Y6dzJDMsguqF7g=;
 b=Cm4tJRYB6MIhh7U0v7xF6e67VY8w9ejX1T5MBdk+hkThSU0BVRZJG/SAd0Xm3KELEvxQ63UNC
 cXyidElg7rbDI4xduk0WX6Y9247IqJKfGvIp2wpRHrR2HlzArSCweYV
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Enable Ethernet (GMAC1) on the RZ/T2N EVK, with the PHY connected over
RGMII (rgmii-id), for minimal boot with the bootloader settings.

The bootloader is expected to:
 - configure the MIIC converter in mode 0x0, and
 - set up the pin control settings for the GMAC1 port.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
index f786be88926f..79bfeefcb302 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts
@@ -37,6 +37,20 @@ &extal {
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

