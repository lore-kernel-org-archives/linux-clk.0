Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176660;
	b=KWJKfAujHIWUny7bdlYj4tJjgtcWsvCNKw9hTgSKffLXYm0rWTTm62HIgsrkhpk/MeXK
	 SPlrRXu4cyxhdGiYVEqqpsDyezSQKaNa9XNXDXKAYVIpkQRrI4PqOcUJzpdrz0TyTSn2y
	 +iRuIFq+TFx2A0Tk4M5JuIAIPlUbd0dmyphDB5aYQXI6iuB0P9GXhxsRZyli7Uf0I130u
	 fw0bahXMtTXKiptfGqvFbw1xjohkM3zfIZ92aWVopPsOI23uu8Er1XvznN5SBszBQdKWH
	 A2SYzqqY8hpFAuPQjFGJ7s812mcxxA6K/YgrFJPgGlaWKGUxxT0l0bqJqn2ZgZqRbYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
	b=Z5eyf7PRUnqahdW3pNc0phB97v0Jw6KC1Syq3DPto7jblYxkZv+YfPObFmdS0cfoQALD
	 XwAnqK6uqyihXk7Mx+qB1cMwsbT36LSyTkJhKzo5NWs4XP1yOFDG88FWjqnskYxMJ2eTF
	 N4OydmXSQoH4Z0ETGZbAjLCVlqxnB3RydDFeRc+Ff91bxgW8zYNqt+CMxgK+Z6Uug5kNo
	 t7ZJZ96E+VOzuxUfZr5eQpS1UbYHDcK3td34ubcFFJiR6LX/zDZODLcx/BWQw9zTp5XPZ
	 b2nNQ39GzZCI52taKSQOCABU1j6AznBbCcAC6Czc4DaIA0uKGt5+E4//q0OgltEeQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZonloqkB;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAB3606A680
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 15:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAB3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZonloqkB
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1540035b3a.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 07:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176660; x=1797781460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
        b=ZonloqkBu4sBa2QS9HqWNOAkKJgnK0npDR99QtFzsUT8nDGu+xTsiYsJbDeiePOoyC
         4tchf97o+VHa7mOntAfEXqGg0pDBgOyrIgfcUi4bSBPuVn3cXu6Fzpyt2W3UlnyEvg5g
         9PTiuBcYT8oLCqKNoWj/JdmdHett9NIUYdYT+WE1bKKLKblr7HDZkKALKzAYbtDbpgHZ
         E7NANOJfppfEMpEoWp1ewBtctfO7unvRXqW5J3496veKZYui3nsvjSeQWMR6hTZC3f8Q
         76XUKtbCVbllj6EIFrgzJUEgDulTWT2LzVWuhm3n5aIgHZ+HbKIPiALkT6A9UYL93c8K
         409A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176660; x=1797781460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
        b=p7wNlSBHfOJlviuMnT/OEh0jOPFR8lC801IO9C4CZ0/xOcuVW8n7FhOK42nw/LC3YY
         pMSwJ6E3e0fyzMOsddwLiZ8B52TbJGvH7Yz8TIYk1yF32i9GamjdHqtdqFlyCOKJVsE7
         athTyJmdYfspcr/xx8JKF2XNeSwpD6IO0Gj6VveXoSlH10UaW0lBlx07JCE9Kj8eTGF4
         OsYEyBs/sCUCai/sjrDBCV9/Mxfx2x2DvRoDabtDTYjImY/LWkCdDXGFlyVVUntvdXcF
         +WLdiXFKhrTwHykq53J6ZIsBgpRtzDxDfMsJyUi2eVIcQ+2MTIc3qe+Xzk0sLg9Of3bd
         Zrhg==
X-Gm-Message-State: AB4q+uHzp1PvgW733m+A+b+2wzAzXNNLTtbVbcz4+w1dHovKvCVjNuRh
	9yWw3zzgqx6usm10uFptjQmMjZDo2bwaGPk86EVzcw5ttHfQNcvgyCZw11tLJRQA
X-Gm-Gg: AZFdTZej9os2Fa3n6IogBCUlqCamsTTRpyNi99L5Y8DVafDPnczhjTBvf8uhGjMkYnp
	JFOXZyvntRNO+45ioUEn4HFPs4XsokzwZiNqKwU82/cpXAMFOKYVQhj8mVqQYVTHum3RjcAIzjO
	dmenvaarDuzlMdKf64H8v4LlAxGBF61Qz0G9OaaZ3OIQU2jK67oMFTJ+H/kTpD251egoJUQZ7OM
	rR7/S4pHFIleBUQLY7Im7tWkw2x9+PwHxoBbpcZBYJGHwOlVwnYTboA0raqyFUrx/lbzB3WiZf0
	zeCKVXto88UgFxG6HQKYI5wnnR5shuuZZMIf5HxbPX2sMg/yji5GkPZDNnjANjDp5GEtvMASBVQ
	4SRIz0j7D9TgDwk7NE3Ii2xVdtZp1gFWHv1zPAjXqZwclF5M/+4y75hEXF7re2CrAXemPdYIC7a
	H2zZ+muHRs4sgQnOGOsNj8EbF4Vavv/M9Y59s1DF4aaz2d8fViWd+mbm5VHz9VpPDeWJch3aUa+
	cWaPewfiL3+5tW854WvpDgFyiLsHE0UhlvcYZDFGTTIb9UeaA5umlDBjV21IH3InUr+CNJsZhJK
	4/TLfB3tKDO3sd6jngOQsOQeThDHziQXVX4QolPGQZO0oCI+lwC044loGajaRcOk4X0llcRgXho
	vNtwnQA5HlNF/to/Ze/IfT0tLyd4MC6UgIlBz+tUo11J9NZ0jYtPKx65onRgUk2alSMOFGUvD0q
	8O8xu0Fj+SmXZtszmUGydR1hHPyLDrm6GfXBE69ap0ds8Jeme8LQGEfF/lY/wg0XMfqSJPvobfE
	AR7u7qiGigb7bia
X-Received: by 2002:a05:6a00:23c5:b0:8e1:4716:9386 with SMTP id d2e1a72fcca58-8e9eaea3b0bmr2674530b3a.33.1797176659671;
        Sun, 13 Dec 2026 07:44:19 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:19 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 2/2] clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A
Date: Sun, 13 Dec 2026 07:44:14 -0800
Message-ID: <20261213154414.98684-3-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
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

PLL_A takes its reference from pll_p_out1, and every pll_a_freq_table
entry the init table can hit expects a 9.6 MHz input. The Tegra114 clock
driver never programs pll_p_out1, relying on the bootloader to leave it
enabled at 9.6 MHz.

Non-NVIDIA firmware does not guarantee that. The UEFI firmware on the
Microsoft Surface 2 leaves pll_p_out1 disabled or at another rate, so
PLL_A has no usable reference, fails to lock, and the sound card never
probes.

Program and enable pll_p_out1 at 9.6 MHz in init_table ahead of PLL_A so
audio does not depend on bootloader state, matching how Tegra20
initializes pll_p_out1.

Tested on a Microsoft Surface 2 (Tegra114): PLL_A locks and the WM8962
sound card probes.

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
---
 drivers/clk/tegra/clk-tegra114.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-tegra114.c
index 01c31f62bda16..f89da295ed4b8 100644
--- a/drivers/clk/tegra/clk-tegra114.c
+++ b/drivers/clk/tegra/clk-tegra114.c
@@ -1132,6 +1132,7 @@ static struct tegra_clk_init_table init_table[] __initdata = {
 	{ TEGRA114_CLK_UARTB, TEGRA114_CLK_PLL_P, 408000000, 0 },
 	{ TEGRA114_CLK_UARTC, TEGRA114_CLK_PLL_P, 408000000, 0 },
 	{ TEGRA114_CLK_UARTD, TEGRA114_CLK_PLL_P, 408000000, 0 },
+	{ TEGRA114_CLK_PLL_P_OUT1, TEGRA114_CLK_CLK_MAX, 9600000, 1 },
 	{ TEGRA114_CLK_PLL_A, TEGRA114_CLK_CLK_MAX, 564480000, 0 },
 	{ TEGRA114_CLK_PLL_A_OUT0, TEGRA114_CLK_CLK_MAX, 11289600, 0 },
 	{ TEGRA114_CLK_I2S0, TEGRA114_CLK_PLL_A_OUT0, 11289600, 0 },
-- 
2.50.1 (Apple Git-155)

