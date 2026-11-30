Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016902;
	b=1e5xhJ9gBKnmAhE3EHoEC/H/9yoC+LGcZ50ivNoUJQ2WTi2ZIxkI2ToVA9+R7mjJhHpR
	 DwlvX5mxI/47+Q6EqARf6p6EjcHBlpdhUsY0jTB9EwrJtJY5qvofWiRZJSfAKkWNdplrm
	 N1WEV8X9tQsXfyEfnHaaZ+hVLgv1YB7I6UZX9+GtL/lmlq+30oSVILayNqTrq0/v3aBXx
	 BzwRCZy36aE0rDTgBEr2tcja2zmSvhnswC8vsChjcr6kEnC6UY0n/dekqwFj+qVMEZGYb
	 DAvi6iRGdVuQR16qOZwJyQudzBJxRsLPzuqm8g/22lpO9+08znr7Uq/zbQtC0j6tolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016902;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sUGpOschMgKcNOmhpOl6DU1Uf2oJ2iJXfUMTPyLb7GY=;
	b=3AnD0NXEAY+2ZloapSg13y1Tuw4kRjsg/rIQ21sbWFIEkCvzOS06JvlEaJTBVXa61Thk
	 986w1xZpjO+wDCpIYSM/+zL5cbQl64CMbKqyvkOe33u2KajZVgkYXUHgLeNhuK4IztF7f
	 U8gfA5HbtR2jjgLzLN0CGpbzIS316sZPNnHuhz5myVrii+qx33fZLiOh2RxDfCh22rfyK
	 qFI+sIxG/k4BuL5tB2vFVj4IjgjrGdPgs8S2I/qK1Upxws6KGmmXEhdr7h5oPMKj1xuDU
	 QQzK9Rfl+tx9s5xkjPS24WxBzbxOs2Ba4JrM0ICQAlKU3vDxIQqlectR7R+EG0DFwRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=K4SQ41A2;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBFC606A32A;
	Mon, 30 Nov 2026 05:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBFC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=K4SQ41A2
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 4857545861;
	Mon, 30 Nov 2026 16:34:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016894;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sUGpOschMgKcNOmhpOl6DU1Uf2oJ2iJXfUMTPyLb7GY=;
	b=K4SQ41A24tIaB3JNKB+caHF79BtpalUXMH+AbASx/1G0BYhNcIhPcuRxGBnN8QBx+fJZj/
	NXzAgAu0f2lltgcNKSCrCquvb+svuKzO4ykBEH7SRxm8z1JyFPSUJlUNihfIMCbs9khDUr
	d8yHnLodILL47dL8Uq9sDKT818irHPJDlqDaUeKaFpLYUMIwaiXfGmycgIeDuGaaMG3Md4
	EIEa3SVjU864QBdf5maWhumha6JeJjCCkDvCQpQwy7j1JrEmnPWnIDY5WUUALNQ4UA78yq
	bjqcBj3I9sJkfJ1ztUhVUyzegaUuvJpUp1GlIcQvK6nadsuBvCz1yAPu3q7FDQ==
X-GPT-Reason: legitimate; the email is a technical patch submission
	("dt-bindings") consistent with a software development workflow;
	the From domain (d-silva.org) matches the recipient's known personal
	domain (alastair@d-silva.org) as established in the environment
	context; there are no phishing indicators, no urgency, and no external
	URLs; the content is a specific, non-marketing technical update
	related to hardware/kernel bindings.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 03/14] dt-bindings: clock: sun60i-a733: Add USB2 bus and sys clock IDs
Date: Mon, 30 Nov 2026 16:33:58 +1100
Message-ID: <20261130053428.253765-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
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

Define CLK_BUS_USB2 and CLK_USB2_SYS for the A733 CCU.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h b/include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
index 81924cba58ec..1e751cfd75e3 100644
--- a/include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
+++ b/include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
@@ -287,5 +287,7 @@
 #define CLK_FANOUT1		274
 #define CLK_FANOUT2		275
 #define CLK_FANOUT3		276
+#define CLK_BUS_USB2		277
+#define CLK_USB2_SYS		278
 
 #endif /* _DT_BINDINGS_CLK_ALLWINNER_SUN60I_A733_CCU_H_ */
-- 
2.53.0

