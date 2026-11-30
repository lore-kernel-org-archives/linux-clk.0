Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059458;
	b=O1gfvNXYYytGs5wHinv3pm/uUt4BJk9GiYLyXa+VuJqv2w+mFiVlUbHKNivaTEbuBel3
	 t/ugtCmcx4xOGpQttPReevOaCwyvwFG9DjWkUbjnwj/mWGGPisPjgejmDPckt0ji4Af8U
	 C+dAYe+MvH7h6Hga6p0BsJoVk6rHbU8F8y6ln1/QjR4rKNX5wEM1ZdcXnz2yhC5a6qt3k
	 5lmZ+nTG1zV002u01VEfl3EbWCxUUUBFTpNzUlxu/7trFRhKzvMQVKGgslLIYQM07Na3T
	 zl8TFn7Y5WoTOw9iH6L2NBJXLh61ZYdCrjWR1Wz2cLtqNHNGpTSVw2tuwVQanNhs1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=63pVHVdLZ/AAb6QhX+KkOYKHoBRqlXz1mx2wQQLYHRU=;
	b=dzBc2GZ01XXWBUKRXkTsQPX3rx3ev5uZI1Ry3QeGZDGByIlAJpAkL3IDA6JaDuBVpHcL
	 s39OTl9j0voR3opsYlVaQThdyd+/P0Co2A2cwoCbzYEiLV5nRXcqvc4qw/ojttwspVqFq
	 YLa+oEs+5pxPUYKVg7U1W1zS7CNba7BvETqO4Bsmj6ygNp/JFc/pxhBKMSlJTnnGAlcLD
	 u1S4pedeJlRTjAxYtNQg6EmnrASAsTtQsDu/M2R3cepH6dOX9w3SiJw9U83kLz3Ht7LuL
	 ftwqFSStvyhEvAnFhFdTj2bLj1hHqYDzf68FfC6Pq4QbvRH5jZkhNFmzOsjeKDngVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmFNJM5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05FF606A68D;
	Mon, 30 Nov 2026 17:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmFNJM5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4251F000C1;
	Mon, 30 Nov 2026 17:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059458;
	bh=63pVHVdLZ/AAb6QhX+KkOYKHoBRqlXz1mx2wQQLYHRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OmFNJM5DvBglkCwNsjzPjJRByc0gpEjJxJvsP7Wd8PUu7Egc61lBQdejCs1N8KHrS
	 UmFtI97niwp3Z5L+kCEfXGY3GbTd/q090k6h0QxqJYDo5M1RxvtZb8Q9RoK3jLkzjl
	 qGo4/3ufgrlkO5L5ZQv47+dM4w3D7/DPgrQhWYVAoBn/NHGelE1sSilcQcgEgoa74c
	 s9eJtqy3TrBdI26GODP6z4bGgLVrbApg344me9U0anCAJcZZqaOPlQv9F1bRb71xe/
	 IURORADfCAkhS+fhVXMwcjREtC2Xhr0RXt7fJPZuJWgAn20y/FuGh59/NeyRKWEtK1
	 DeSRi1KI2YTcA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v3 01/13] arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
Date: Tue,  1 Dec 2026 01:03:34 +0800
Message-ID: <20261130170352.12853-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130170352.12853-1-jszhang@kernel.org>
References: <20261130170352.12853-1-jszhang@kernel.org>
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

Extend ARCH_BERLIN to cover Synaptics arm64 SoCs.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 arch/arm64/Kconfig.platforms | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..b830161fe68b 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -108,13 +108,13 @@ config ARCH_BRCMSTB
 endif
 
 config ARCH_BERLIN
-	bool "Marvell Berlin SoC Family"
+	bool "Synaptics/Marvell Berlin SoC Family"
 	select DW_APB_ICTL
 	select DW_APB_TIMER_OF
 	select GPIOLIB
 	select PINCTRL
 	help
-	  This enables support for Marvell Berlin SoC Family
+	  This enables support for Synaptics SoCs or Marvell Berlin SoC Family
 
 config ARCH_BITMAIN
 	bool "Bitmain SoC Platforms"
-- 
2.55.0

