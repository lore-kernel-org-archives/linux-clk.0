Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347758;
	b=RSp/BBiRGA4IjlaAaZtOwaqiJJF85nkz4p6tDe6Z73IkKO0v5wr+n4e4BJj9R457soy5
	 mt4QH01zp10Z2ncT2srbI/bmHwp2v9wuDW4wfcYb45jiFpqij28Ek9++3RXbhiX/VM8Na
	 IqRREsWGD4gt3/AdxsFmbqEI6iUJuZ4iZNWOkvySqYr6LWtt6gfms0Lfqis54LdUjwyyX
	 AzSIlxy6rJ6bSi2dvzkqBL8bA0uA7cRDJ6lhbET7HQP+9fKiUfibGwRqxoD+Q2AXeYAzV
	 dLSmgccL0hyHtDS5BEwiWrArD5x4/ACiLjQ1AvcmEIG6JZX9PoD6XPk1ouhqB1QtX6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347758;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QishiDcS3LL00zbfbOAtDP03L9lIJvHZzRVMhigxE2w=;
	b=pgZagcUhl1sbnKTFCTt1k0Zy5209zsD3k7tWj6rM33a6AgKRnyjk/28VxXU9dfcGJQIc
	 VTuvHccPOv7o1d03PQLhcGSoSule/ycVrtKo6pq97yyVtPG5/5DYxwI2Dzh6EJBcKFSM9
	 iMikR475SUUm3LaWiK6v1KsdMcb9ERpiguq6/3zvtWY6890jpnNuQNG5noO9soXoUAVVr
	 PRNH54F3ORNvTjif1cIVwKEsTmOksC/VuP+6TmsWB3SpLx+flEb9i+fFXWQEjZJw3/+vU
	 NkGuXFWhirY1aE2V7rB7b57BfzCyopfRPxLahHMW+PipJ1ZrOp30AD5Q1kGQOZL7kug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wwzbs+1R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78A6606A322;
	Fri,  4 Dec 2026 01:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wwzbs+1R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796347758;
	b=YyZfLY/JcxcVQwA2RxlbN64/9kCRa5voiSz37jJUyxA4zcDLd92r+rBOIJ+0Z9EROdHp
	 l5Z9lmqDIgwMcWwuRwomZF2zUQQWNzg+2GpiRG9MA31L6m1XofxES6v5H+gHoumuGrXB4
	 dNc+XIQOC5bkZxhEca8ILPOTsTnQq8jPsWoG6RDnWf/U3lf+GE0OX0B8c4yPdSRO91rA5
	 8AKIjUN8UHcNKc0dytitWPSgJpv+yLgM6nxYaNIYO1i8kFdZ+COu2NwiYJU1hF+yqc281
	 m0fg3ORLCEODzZ2GkAYOCfMtTpEldYMQafBg1IYu1mXmMwjV249BMnjrjhJ/driM9/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796347758;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QishiDcS3LL00zbfbOAtDP03L9lIJvHZzRVMhigxE2w=;
	b=vcnutGS3r1xSZ6e+qlwfBoNo2v0kxx1q8yHRfLB51h62H7ib75JtJ5ahC2nyOMQXRU7V
	 yI/Z6pgvN97ZpU1FvCp8kOyIJqKdfmwEimEolB02t0k7fPxxC1SP8DNzY93q3haQIWEbH
	 H+qEHOOXS22otoaJBL+n5IAo/h6eXCpbOXD7tB9olB1jaGYGgAwV9mApYdP0CktL8+MSs
	 lFskSh4gfyVoShKjzyTYrEDdVU6UcJjfO1x+9f1cJ3aHvgp/jaTsK9oWjopd1jzJJiLYn
	 f2wI1QEO/Au/2Ty/w3N7agcC8MgwIYAwpXVB736zyOtLhA+DsSzbutWTvXUIBRosuFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF1171F000C2;
	Fri,  4 Dec 2026 01:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347758;
	bh=QishiDcS3LL00zbfbOAtDP03L9lIJvHZzRVMhigxE2w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Wwzbs+1RZdpc98PzlYT62EGo7OEknKeP1dV8JClbIiX+D3WWcxyuWz2lIgfLcY6eE
	 LE3Pdws3YzW36/aGZKbMUWIqW4qsxzCv2gCeeE4LQd7RkzE62yo5cuuzNo5G7YdpBI
	 l09GYmyNxHEuS+mtx1u3z+CUn4kprtA9UAdVWtMkociXKB9a17VrByo3om4jdRr11L
	 E1hCcaCjbkCYcfR7fI6H2Z5tuj0UM4Hry9z+xPlbCeRjM2RFsZkuUICMvux/BzIwGL
	 beAe44cgZ3HQXvpls70+tYSLhAqiJJ5US00SymeiFNDiNKTaA0CXkahnE7FLocufdt
	 CcvFeRk2iOcww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3953641DAB;
	Fri,  4 Dec 2026 01:29:17 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 22:29:17 -0300
Subject: [PATCH] clk: qcom: gcc-sdm660: Use floor ops for the QUP SPI
 clocks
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
Message-Id: <20261203-sdm660-qup-spi-floor-v1-1-4836670e274c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJW6SNXMW4wDKVIUJrB4wJ4
 e5WXL7F/xsIZSaBttog05uF41ygTxX4oZsfhNwXg1HGaqNqlH6yVuFrTSiJMTxjzGjOnXeNcsH
 pC5Q0ZQr8ObbX29+y3kfyy+8F+/4FjxKX03gAAAA=
X-Change-ID: 20261203-sdm660-qup-spi-floor-24ac7507f719
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Craig Tatlor <ctatlor97@gmail.com>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796347756; l=4459;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=zFiBo6GtIZ+HPtCEe8NnyRl/6y19t+kmFUsPvMnOwyc=;
 b=97WQ/sl84aE2hB+F10zU9yEIYxSEG7zJxOLtGi9XDlcvi/0zGe26XblpXD5yynMAEXkOHaDRr
 6iIpkWQbKnDAas2cRXUsu58DYf0eMfuzUL0epCwp13jaFFzgGcOf1D8
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

The QUP SPI driver sets each transfer's speed as the rate of its core
clock, and the SPI core takes that speed as a maximum. These clocks
round a request up to the next rate in their table instead, so a device
whose spi-max-frequency is 26 MHz is clocked at 50 MHz, the rate after
25 MHz.

Use floor ops for them, as is done for the SDCC clocks.

Fixes: f2a76a2955c0 ("clk: qcom: Add Global Clock controller (GCC) driver for SDM660")
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Found on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's kernel: its CS47L35 codec, with
spi-max-frequency at 26 MHz, was clocked at 50 MHz,
gcc_blsp2_qup3_spi_apps_clk reading 50000000; with this patch it reads
25000000, and the codec's register map, read back over SPI 1000 times,
does not change. Only that clock was exercised; the other seven have the
same table.

The vendor's kernel runs that bus at 25 MHz, its SPI driver picking the
highest rate at or below the request:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/spi/spi_qsd.c#L235-L283
and the codec's limit in its device tree:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/sdm660-moto-audio.dtsi#L239
---
 drivers/clk/qcom/gcc-sdm660.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/qcom/gcc-sdm660.c b/drivers/clk/qcom/gcc-sdm660.c
index 5d00f1fd4d53..8ef4bed8ec3c 100644
--- a/drivers/clk/qcom/gcc-sdm660.c
+++ b/drivers/clk/qcom/gcc-sdm660.c
@@ -307,7 +307,7 @@ static struct clk_rcg2 blsp1_qup1_spi_apps_clk_src = {
 		.name = "blsp1_qup1_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 
@@ -335,7 +335,7 @@ static struct clk_rcg2 blsp1_qup2_spi_apps_clk_src = {
 		.name = "blsp1_qup2_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 
@@ -363,7 +363,7 @@ static struct clk_rcg2 blsp1_qup3_spi_apps_clk_src = {
 		.name = "blsp1_qup3_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 
@@ -391,7 +391,7 @@ static struct clk_rcg2 blsp1_qup4_spi_apps_clk_src = {
 		.name = "blsp1_qup4_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 
@@ -466,7 +466,7 @@ static struct clk_rcg2 blsp2_qup1_spi_apps_clk_src = {
 		.name = "blsp2_qup1_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 
@@ -494,7 +494,7 @@ static struct clk_rcg2 blsp2_qup2_spi_apps_clk_src = {
 		.name = "blsp2_qup2_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 
@@ -522,7 +522,7 @@ static struct clk_rcg2 blsp2_qup3_spi_apps_clk_src = {
 		.name = "blsp2_qup3_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 
@@ -550,7 +550,7 @@ static struct clk_rcg2 blsp2_qup4_spi_apps_clk_src = {
 		.name = "blsp2_qup4_spi_apps_clk_src",
 		.parent_data = gcc_parent_data_xo_gpll0_gpll0_early_div,
 		.num_parents = ARRAY_SIZE(gcc_parent_data_xo_gpll0_gpll0_early_div),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_floor_ops,
 	},
 };
 

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-sdm660-qup-spi-floor-24ac7507f719

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


