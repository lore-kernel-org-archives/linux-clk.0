Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956182;
	b=kW5Jx9s2tav0IgGyuJS6EHMjlgXqi0ZyMlZBjZK6Hv0DGPV18lT3hJlQ1amyt/2uNcPn
	 xpWBPlVijXxPBxS9eyKAp/YGGAgwq3yWHuLXXsUhvGuO8B8HexzqAPXboH3YfhNARTJG5
	 6rl9EX3vwFYZpk3w9xLCRjcyi/HrPic1Zxj0t3W8R/O6lvxaFNho8VlyqofqzJge88WO8
	 OkTLSaVVdGHH1TpYZ6q8dM2STn07aaNDOX6fEse+z/LTN6+FnYTHzmvIELIe4dMtSlck0
	 gRE/vz/2jvi5+wTfBztEK1yD91g2d/YOsEbxdOHx2Vq+FMgslwpPe8WiaxyMMFlMrmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956182;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SdvKkqRwY0V06R8mnoZ1MhoQLMUQail8JyHl3cuFnVA=;
	b=yZZgBBxs2lSTBfKrGVvILQyhj7DX4XOa6g/dJFp4vajI8KPST9xgbGL3s9VBULUL21CO
	 BpJFkOK3GSKdr5Mq8uDR7jwvGO4IaRhFLkfvGMDmlIRYI8OPVTezyf/sFa80rD0l7lY7h
	 tN6md/IRofq2MvOn68zzms5PC6nNCOc+uWz/e1yo+UH21nQzmho29ocj/tp4PvhhhcJU/
	 x6Is4WMyigOQA8IU3WcsXP2vCT1ABou0ZdKKbXz8emVAXtReTF1b7I7MTO0zAhHKnjxGs
	 GOlXwAuCnX8lIL6EejQVmp3g0sQ2X1h5wsT+TRlq2WQxoGS6GGQNLFjIpvjWlMI7WaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=BhJvACWe;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1437606A31D;
	Fri, 11 Dec 2026 02:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1437606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=BhJvACWe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Sd
	vKkqRwY0V06R8mnoZ1MhoQLMUQail8JyHl3cuFnVA=; b=BhJvACWehXQxMxxsYB
	fsQX2XLQXNZ/cwofDNHjrGoy2Wpa9/heuisaA6TpanqPdejNCNyfGLqL74KpIwan
	zys8B49nZa/OKDkrqT5XioI24DfQn7rdPguL6t6bY70BUinJNvXXr5nChtcJnAc5
	lQT6iNvv8IZwMhXVUtmiY8uXs=
Received: from jrlc.. (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD33+3vXxtrU5_8EA--.1072S2;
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
Subject: [PATCH 0/2] Fix R9A06G032 PM clock reference leaks
Date: Thu, 10 Dec 2026 21:29:01 -0500
Message-Id: <20261211022903.188410-1-chenxb_99091@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD33+3vXxtrU5_8EA--.1072S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RsXocUUUUU
X-CM-SenderInfo: hfkh05lebzmiizr6ij2wof0z/xtbBqBC1e2sbX-BPPAAA3a

This series fixes two reference leaks in the R9A06G032 PM domain
attach path. Patch 1 releases OF clock provider node references on
all paths through the clock loop. Patch 2 balances references to
the PM subsystem data and releases clocks already added if attach
fails.

Both patches pass checkpatch.pl.

XueBing Chen (2):
  clk: renesas: r9a06g032: Fix OF node reference leaks in attach_dev
  clk: renesas: r9a06g032: Balance PM clock list references

 drivers/clk/renesas/r9a06g032-clocks.c | 37 +++++++++++++++-----------
 1 file changed, 22 insertions(+), 15 deletions(-)

