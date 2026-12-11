Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956182;
	b=a3A+V67iFdQOQYXUl6Ii/OAYQCS5ETsgJFTKiJrry2t036ElYhSkBt26TB9/aqsRZDYj
	 /LeGQMJXFmwXn+bVeMXzaWuz8EM4sGl5E5LgQ15LRYlQMibwkfTZ4Wj9gjhOLmI4k3CPQ
	 jJOJsDu7PXuybsomk6TjR7FRvFmpB0hRvgVZXamBTZlUlxI1Tmf/OmINxExiX0Xxeqlrh
	 TImxGaMLZQbH6evoRJyos8XGNH6Rq3ibuBtiFYDoS6l7/w6+4QJ2IN1W8ldG0rAXhDS0F
	 OYETTVRplfKMXtL01HdBKj82FxTs2xPa2A0ViTIgeZ3YWe620r1fD9UeJgz+O6fVHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956182;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2nt2rlnKiKfL3qXzVhmzyUMQZz+3QToD7V5B55Ko+PE=;
	b=rXmf+wmzfl58Ri8ygY1d6ayDGVIP7LJPot4/x9Mxx8WhdyOg28KtZxyHyn7gc0vtKqev
	 jjnR4JCeADksIxOWTONpQvQXH72qq7Avp0pDmJn4JGjcgfTD0YAgCk3HHeKTVVUoLpqzi
	 j2kIVLtOnbQ2U1Wugr0rJrgb0XwYfPvOA4m+xXOWcnkZ0W+aoWAjYX9B+WE70dNAT0gzf
	 gIznd/r4JC63Q8DEN2FiPKudsHKgibtjwSHsYliRFXEM5nlDerrtxqQAkaVpULofFe28B
	 dXxB69daH2mcLkRpzvZROGmmiaB8yoSwm2uqLtWUKQR9AhLpz/oGi1KocI6aT4dhxLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=qAZsOtt5;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0071606A31A;
	Fri, 11 Dec 2026 02:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0071606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=qAZsOtt5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2n
	t2rlnKiKfL3qXzVhmzyUMQZz+3QToD7V5B55Ko+PE=; b=qAZsOtt5KEr608CiX4
	4Pun25ZkvuSvf8IqRpGzbMV/tZUAZFU11OEz1DMmTVF7SIMxzPqYdm8h08zeHSnE
	7+wShie5Q/nQSV00ilucSCRzR2G0FYbffVffpEpUbEFEeTfeIKZQUj72mDdAhfon
	rLDEZ1HFXmUsxmZYH4msAAa+s=
Received: from jrlc.. (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD33+3vXxtrU5_8EA--.1072S3;
	Fri, 11 Dec 2026 10:29:04 +0800 (CST)
From: XueBing Chen <chenxb_99091@126.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	XueBing Chen <chenxb_99091@126.com>
Subject: [PATCH 1/2] clk: renesas: r9a06g032: Fix OF node reference leaks in attach_dev
Date: Thu, 10 Dec 2026 21:29:02 -0500
Message-Id: <20261211022903.188410-2-chenxb_99091@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211022903.188410-1-chenxb_99091@126.com>
References: <20261211022903.188410-1-chenxb_99091@126.com>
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
X-CM-TRANSID:_____wD33+3vXxtrU5_8EA--.1072S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1xtr48Cr1UKFWfZF4Dtwb_yoW8XryfpF
	s8Gw1YkFnYq3yIga10v3WDu3yYk3Z7KFWxGFWxJ3s3Zrs8XFy8XF1xXF93Cr15JrWfJw4q
	vas8Crs7ur1DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UFoGdUUUUU=
X-CM-SenderInfo: hfkh05lebzmiizr6ij2wof0z/xtbBlBC1e2sbX-AMdwAA3u

Each successful of_parse_phandle_with_args() call takes a reference to
the clock provider node. r9a06g032_attach_dev() drops the reference
after trying to add a managed clock, but leaks it when the clock
belongs to a different provider or is not managed by this domain.
The RZN1D-DB RTC, for example, also references an external clock.

Drop the provider node reference on every iteration, including when
adding a managed clock fails.

Signed-off-by: XueBing Chen <chenxb_99091@126.com>
---
 drivers/clk/renesas/r9a06g032-clocks.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 871a915c2..4922233cc 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -778,17 +778,21 @@ static int r9a06g032_attach_dev(struct generic_pm_domain *pd,
 
 	while (!of_parse_phandle_with_args(np, "clocks", "#clock-cells", i++,
 					   &clkspec)) {
-		if (clkspec.np != pd->dev.of_node)
+		if (clkspec.np != pd->dev.of_node) {
+			of_node_put(clkspec.np);
 			continue;
+		}
 
 		index = clkspec.args[0];
 		if (index < R9A06G032_CLOCK_COUNT &&
 		    r9a06g032_clocks[index].managed) {
 			error = create_add_module_clock(&clkspec, dev);
-			of_node_put(clkspec.np);
-			if (error)
+			if (error) {
+				of_node_put(clkspec.np);
 				return error;
+			}
 		}
+		of_node_put(clkspec.np);
 	}
 
 	return 0;
-- 
2.34.1

