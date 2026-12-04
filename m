Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394485;
	b=ZeTp7bUNJS20iX3Vr3zywxkhePN6MRSnYPoVVuxZNDbuTdrmNOEmolWpNTdRHyQXTVwa
	 qNR5Db9txEDBg0enXiP/pT1YJr4tfi8i1AZWwEj4IqZ42k0LSV2GkEvw/YJq+DNr0dXSI
	 lBvhfizFCGVPLzz4EGUo/ysdJaSo4C1SanMZo05XObtMz04zQoK368LrIAd+m3CrdYPD9
	 IpG5jPpTmJFzs+rgzVF7tDFORfFeXRer8YrEB7CwUtXt9XxKDRlqVTbFhsCa88n/EK+0V
	 V54v/pH5Qd00bjhJnvTdZif6fxjFNszR6vbCYvzZXe0fqUGbhP9Wx/T1YFkmEIBV2Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=63pVHVdLZ/AAb6QhX+KkOYKHoBRqlXz1mx2wQQLYHRU=;
	b=LN2USToKyNAFhliFH8HsYE2OoUxlon9UsY4cLkUWAP3iUxZVAcPUsfiEixV5LXUI64BV
	 XLZWQFj2YBzEQ8gzk233oOW8oa/JKm3gaonhl2h9CTEitWkUP84ip1JHPEdQZXkvXIRau
	 dgFn8gY7r5SuK0Kqj/TYHBducVSVtksJq6LZeBxt46InoTjTM0fVssgHdsgCYzU5bvete
	 5RatrKDst17B8hSCdZ+2uFbpPd8qJgXBK1JQIsdj25rM1t6b+IYGRxeOA1mwtLH+zjB3w
	 uF5RV3tklF6HXBpkx9jDST/eW6Uhg8sNVfssVpow2lEBDFYmmigfikaP9LOQ1Uxi0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ml4SJWG9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ABB606A334;
	Fri,  4 Dec 2026 14:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ml4SJWG9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40CF91F000C2;
	Fri,  4 Dec 2026 14:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394485;
	bh=63pVHVdLZ/AAb6QhX+KkOYKHoBRqlXz1mx2wQQLYHRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ml4SJWG95LoZkZO8WYmTLOlour5v8O8VzR9L6qlhSDXHZtIf+5vdSH78IHPl9rHLY
	 h4+1mW8IkG8ATfbUrzhGtw4wKR6PQdigeAkYLEoXizjwHH83X15nZkIfXJwx85ejLR
	 5Exb+yMvwEcCyEW1DdrhnskjCR5ehz4TlMQby0xd450mdxtFSlCtobKMCkNbhoRVN3
	 EUT8DbKPQIRWK/GrujF2foQS6K2z0mnEwT9W8a7TKy9Y6rfUmIAALbf8jB3ptD/6mX
	 To2mfrmiWpssCfh1Vq+dn5ScoBYUc3gSNIhcwO8aCJ13+AdCRu1NwWmZt4dyYG/i2P
	 nqql71HjwQ+Uw==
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
	Philipp Zabel <p.zabel@pengutronix.de>,
	Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	mfd@lists.linux.dev,
	Richard GENOUD <richard.genoud@posteo.net>
Subject: [PATCH v4 01/13] arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
Date: Fri,  4 Dec 2026 22:07:14 +0800
Message-ID: <20261204140732.31223-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204140732.31223-1-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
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

