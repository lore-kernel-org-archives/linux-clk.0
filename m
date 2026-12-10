Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891245;
	b=0Xe1Q2ttwECKVpTRFHMVxgrBnK5cNFKhEKPbHWthiLuwkdKP5WQt9BL/9nW8bC4cvONe
	 fZiGlQqYLdK9t1ory8kTbFNmsHAKlCHDcy71rwzTziGdqJW887aNY7WodL1t12uW1pI2/
	 BVAjn/XLD+wlvCWb/a6x+xqysPZw644UrcZsUwsMPjpCD6jzXUZ4vH1AqxeZI1+AQ15dg
	 HjZIUdbJyWjmymNR+T7AmXDOxM/8yHF6j6N5b4oMTJJrWboEty79850MOEKn0gqXTUbFu
	 vh7yysNB3IgMNOpYqjEkhPfSyC/YzRiw00aV6rQTHOZEhWSbjqAAHfK1UaAIirmLKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891245;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=X4FiQHlqWFQ5vYJBrXVHNf+He1eQ582BAwQNy+Z2EjA=;
	b=3DTIEpv3BgEC3ccTCH/wrZstE9AtpRRnNto1g3DXDy+nk3teR2Yo9+BQc5BJnL9u8yQh
	 fffLXiCGcxyQIxxJZtTad828C+LgXZdLx8Tzh5Aq/oVO5dNazDkULdJCh58xN2EaRZvRD
	 q11mK1DPC1RJBXZB+GD2G8+rTPJnPUwukQ9V6KNE/C2CK9a2HgnD7XV23lqhlmhUQ3fEM
	 Aw9FrrjsrPTKAyLAIjA1RWumGdv9Vv7Pf0iV9IAMrxVXTBwAFfLkZ1OjpxiCtYt9V2uzH
	 mTEOjcP1sVL7h7y8RBhX+6aGqq8eHBuLoF2eW0QZ0qeRK3cHU9drejQfQYxd8ine39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=H9ZObPWF;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8B9606A31D;
	Thu, 10 Dec 2026 08:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=H9ZObPWF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=X4FiQHlqWFQ5vYJBrXVHNf+He1eQ582BAwQNy+Z2EjA=; b=H9ZObPWF2JYa7Jwf2XuwKbydsD
	9eGsiRxRmNFtFh4HWBVKsaXjLJEslb9c5+igjmd6IljDyi+EQwkA/7YorGLwOqD1s9eSJu4LwOxSg
	zwrPXbrcyXoyc1asQy947YVh2Bbe37ZOUodTKretiq+gdK27X6HrAEw8ac5QF13eRYjro76Oq1L/Z
	SfIDUwBbfcppELhRHYrHtl1sG91w81H35+OIBO3GTvXaGAyxfRQk/ws9SVgKMUcKqpTab3WrknHwk
	Y/DSmyWD4ReLmdwpvxS/RzD1vBEdwFu020wbByosXJgD+E9EKIudKK8CZ/ym5VT8J2oVALCN8JEpv
	pTSQC0iA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZUj-000OsK-0T;
	Thu, 10 Dec 2026 08:27:17 +0000
From: Emfox Zhou <emfox@debian.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] clk: mstar: add the M7642 eMMC PLL
Date: Thu, 10 Dec 2026 16:27:08 +0800
Message-ID: <20261210082710.7-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Debian-User: emfox

The M7642 is the TV SoC that MStar designed and that MediaTek sells as the
MT9652.  SoC support is being submitted separately (arm64: mstar: add the
M7642 SoC and the FFALCON 65S535D Pro); this series adds one clock block
from it.

The eMMC PLL offers discrete frequencies, not a continuous divider.  Its
parent is the 12 MHz crystal, which the binding requires and the driver
resolves through the clocks property.

The gate is not in the PLL block but in CLKGEN0, hence the two register
ranges in the binding.

Tested on the FFALCON 65S535D Pro (M7642, arm64) with 7.4-rc6: the clock
appears in clk_summary, the enabled row reads back as 200000000 Hz, the
hardware enable state reads back as Y from the gate bit, and eMMC
throughput is unchanged.

---
 .../bindings/clock/mstar,m7642-emmc-pll.yaml | 71 ++++++++++++++++++++
 MAINTAINERS                                  | 1 +
 drivers/clk/mstar/Kconfig                    | 10 ++++++++++
 drivers/clk/mstar/Makefile                   | 1 +
 drivers/clk/mstar/clk-m7642-emmc-pll.c       | 304 ++++++++++++++++++++
 5 files changed, 387 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
 create mode 100644 drivers/clk/mstar/clk-m7642-emmc-pll.c

Emfox Zhou (2):
  dt-bindings: clock: add the MStar M7642 eMMC PLL
  clk: mstar: add the M7642 eMMC PLL driver

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
