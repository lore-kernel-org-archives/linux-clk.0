Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632021;
	b=UWNZLNOs/BnmuL+uZrb62g7GEXKtqF5TdT7kjx9Sg4sb2Flh3wgy4y/5frRe38Mwi/Xd
	 CbiVwmeQMP6EbUGQ6XqTa5WWOs9R8qA1Z2GUxo/Q0gFZ4Ru8zIQTcJ+Lu/f0cOVtpIdH0
	 rtnfJ34vSyQyFA263l8Xb5wBU5nzN/JC9Mw5JGOqNlaf0f9+n6E76wg+aD15RZzFQktRU
	 +UE5z97sdem/wDPQUqgFdjZmHPn4CP3bzHsZZ3iZaAqFDAbMNvZoabZ68RJxARnDYV5s0
	 lzsQxzDdFTc3RStmceA3bcAZmoBG5rTbh6Im9UVZeFuqMPRt37cct4tuY25euSL+CXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632021;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+ITtrG4GP9u2nTeftnMSsdCecxyDg8Z9qMeb/jn1hZM=;
	b=IqTg5n8U4jZ+jNLkhu6ix8kd73I8OlFsrz/yAMfwqftGUJUrA/Y9gs1DZmsYPEnXVq8B
	 NW4k7cY3ogcRSXZtgoe/Uxjvn5arzOUKxmUbwGrVZ9paPIz+/IiDT4ERebKCZvPX3vqID
	 VDK4R4yQ74DdEI6vc7oSJagK6qxHSfQ97Ozc69oRA2bNRSQmR5TgyzCdv2MkzT8kc66/h
	 yWPci3XKPoLU7UJoNUmweRHVh66qcJp1CiCLuL48Jlsp57ns5Xtfz1vi2Sd2KWg8Liney
	 YyMemHLOaYUIatqk69AYXvn2FjBP7ZQaZ8xU2RWl0VmH/cCgH8dRnGr7qXqeor/o9Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TX+VCF0l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290CD606A31D;
	Mon,  7 Dec 2026 08:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TX+VCF0l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796632020;
	b=U2Ihd88eZMuJdO79AV179MpAmaQpG36z662fo5ltL40gqfR9LL/fuq4anO2/gU5l8yxr
	 xtDDfY0Fa8ESZsqenmLVYvXAHrOYELGzq1nehzdEWQG+eYyqYutafD2qh0/eXgjO6yFnR
	 ulZ/934xJeifaFL787M1gHKvj9MJaNxLGoEquUXZkzOsApDmm1xuQmHpSSSY9kQBVF/ei
	 wGVWAcyszJdHwI+uGyL0fPr75iBcTjBaaJ9NkAJX8p7hPWG8SIZ/0WorseqmLUX+tu+2j
	 xEtJQdxmpLEWSnGw2CALMzl/HRZ5vhU1WYW+A11jJrdtuVAtRTOVGSGa8JEAwCP5Q7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796632020;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+ITtrG4GP9u2nTeftnMSsdCecxyDg8Z9qMeb/jn1hZM=;
	b=rBQbBSNuXgsJWAUXKu35QjIvlGWru026LD4VqGYisX+xlEUIRfraYH7SuByeq5wCMiqC
	 N2UC3whHPspcwfrzb5fwmd4kN1K6jonxAy5IjaVZAK8PWggRZbutdar8VKVoNEYfwNKwl
	 YrSe54PO5lRBOwLhnhUpLCJQJd2HuFuPqR75zbYzs7RfTZ531nGvf/1TbQ982Q8hJ9pm/
	 7dbHP3X1KuVYT7yTFGnFMBClJW1vAtn0hpjzzEutmTe3exUNkR5fvK6vXZp1iksGbf8lq
	 TYEAfB9S4IdIdcQtiH0/LwVuTdhM03gylaKZ4BtVSsYUQknJQQebZjRVGiydo31ZrXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D8611F00936;
	Mon,  7 Dec 2026 08:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632020;
	bh=+ITtrG4GP9u2nTeftnMSsdCecxyDg8Z9qMeb/jn1hZM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TX+VCF0lHAnkHteVNh6S3NdrKSgnDns2SiBVPfNEATn0PBxoNzW6QmiQMVII1BqD1
	 O4F3lKf8ESOIDYnvhQU2yPkw+J/pExWvdnMifUaVpyOERMqJlZDGdV5hBwfKGEl17I
	 7t6HEEL7WoFuig5MJC3LmC6mMB3XQT6sNAOb9AGfQPE3v0ek4BFroyshRTcUzJS4OS
	 v0FYWTNtWvwEuDG+UvZgo99DcJpZaNXzMFUA6FwGyk6IoWR86T8LxlCiAqIu/DrDyz
	 yvPUXCgpEyf440zkGizG+7BPpUazbGvVikDsTvW17H87N/Uz+4u39Yek6eIdWp3mAp
	 GEicgfqOlDgFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5BA2050BA8;
	Mon,  7 Dec 2026 08:26:59 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 09:26:58 +0100
Subject: [PATCH] clk: qcom: dispcc-sm8250: use
 clk_rcg2_shared_no_init_park_ops for mdp_clk_src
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
Message-Id: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQrCMBBA0auUWTuQRJoGryIu4mTUsTYNmSpC6
 d2Nunyb/1dQrsIKh26Fyi9RmXOD3XVAt5ivjJKawRnnrTMD0mPEJFqIUKfgeoNTKphnlCwLllh
 HtCEOdu+p9zFAC5XKF3n/JsfT3/o835mWbxm27QNjJv6EhgAAAA==
X-Change-ID: 20261207-clk-dispcc-sm8250-mdp-no-init-park-18a7136c56a8
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Douglas Anderson <dianders@chromium.org>, 
 Jonathan Marek <jonathan@marek.ca>
Cc: Stephen Boyd <swboyd@chromium.org>, linux-arm-msm@vger.kernel.org, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796632018; l=1550;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=u7WOPHqlR/GQcK5NMBCSvdSpDO4t1CLpd6yrj3UI0/I=;
 b=JfJDhSvnb1Kw2jW5rcYUrZBzPXnTwS0n6yznMI2lR24iLfxM/pZxn1njzFPoxmLFDBikSm5j/
 k+JtV6SF+dwBUqdrvgisM5lbnVcX6FIj8iCahe6iGn2e0+VwPSmAeRl
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

disp_cc_mdss_mdp_clk_src is already configured and running when the
bootloader hands off an active splash framebuffer (such as the
2880x1920 UEFI display on SC8180X Microsoft Surface Pro X). Parking the
shared RCG to XO (19.2 MHz) at clock registration time causes an MDP
FIFO underrun and visible display glitch or blanking before the display
driver probes.

Switch disp_cc_mdss_mdp_clk_src to clk_rcg2_shared_no_init_park_ops so
its boot configuration is preserved at registration, matching
dispcc-sm8450 and dispcc-x1e80100.

Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")
Fixes: 80a18f4a8567 ("clk: qcom: Add display clock controller driver for SM8150 and SM8250")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/clk/qcom/dispcc-sm8250.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/dispcc-sm8250.c b/drivers/clk/qcom/dispcc-sm8250.c
index dc62eb18deed..4a94b4c5a95d 100644
--- a/drivers/clk/qcom/dispcc-sm8250.c
+++ b/drivers/clk/qcom/dispcc-sm8250.c
@@ -564,7 +564,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
 		.parent_data = disp_cc_parent_data_5,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_5),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_shared_ops,
+		.ops = &clk_rcg2_shared_no_init_park_ops,
 	},
 };
 

---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261207-clk-dispcc-sm8250-mdp-no-init-park-18a7136c56a8

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


