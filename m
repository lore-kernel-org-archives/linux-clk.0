Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908112;
	b=aeN6FohI+Ms83MocbrsHCsGS04TrKniNOxutY5t2KzvNfnUs1nr9myN5ZrMSzlu1o2Ft
	 fh5B1VoiUZ80t4pjUKtRuKw3AI6bzG00e0dpxRe6b25Dznou1ZjJcVkFhfCdFwUxTyQiy
	 58ACvWj/qGl8fUdcX0Vss2VYvYUudqA+FlO/kOI/li4TFp5ctp2J44I+AXleC9oLXl+jW
	 /6z9BC1hGx8U5UnbsjiuM8+u7xD0aI8jQoVP62s8ypggKq8GWkY2DgGi5YgsGmPMTWiWi
	 FWFNVaiCQkkgpkFBEIGCflLGtVHhzdZ+ytNsgRbcUS1zzwJ6VhxiZ3PTygirZWrfEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908112;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+tpL1Wdo13nOuX3lvl4sn6gsffxn6a+f/kgKuham5bE=;
	b=lqlXpadmOxwOVxiJJDDRrNaPzjs50HZv8GnmVF9y9iXjRTgyj3wmDjpf+pcbK4r5PbgJ
	 +s2Z0A3TuX5u+nfv6CUfolJq6L1EccW9tOyaivHLw4aagG4qjshAmMz69+OdhzZB7D3aX
	 2wshVp1GXBmMK/BmSLXwonF3c250ebodCJrREQzWAIPplUZAjiy9tS33N4IZN6WCBRXaK
	 eYCHhEYG7/jHGt78o0xBuM7PdPur8Vrb/6+axpWytVdrDWfFlKlyLDM02RNKnu7wX0Vax
	 py/xao0VqBOlNCDWSy1ZbSL7+0UEHOpPtzwPkyVHsVY5MDFSeMCKGnbMV5oWGM13HqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=G7RVYIaj;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABB8606A33A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 13:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABB8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=G7RVYIaj
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7077226a0;
	Thu, 10 Dec 2026 21:08:21 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 0/2] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Thu, 10 Dec 2026 21:08:18 +0800
Message-ID: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26011ade103a1kunm81d65da99476e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTR1IVk1CHk9CH0NLTE5IQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=G7RVYIaj9hm8pjuiNxLhKCdHS0509MDS5/xCBy9068KRteFqRI4YZmJhDse18ow9l0kLcABW24pckRjUi/YGwHC6iDS2yMYud3WrepVmJdSNBxncseF09k4J2aaTiUYZTJJwLyQn/JWVU+IGn1lD0PfoVwjoU0S+AGHR3Ju2F9o=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=+tpL1Wdo13nOuX3lvl4sn6gsffxn6a+f/kgKuham5bE=;
	h=date:mime-version:subject:message-id:from;

Add a managed table divider helper that accepts a parent clk_hw, then
use it alongside managed gate registration in the AST2700 driver.

Changes in v2:
  - Split the new helper out of the driver patch (Brian Masney).
  - Align the macro arguments and continuation backslashes.
  - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u04-0@mail.sdu.edu.cn

Guangshuo Li (2):
  clk: Add devm_clk_hw_register_divider_table_parent_hw()
  clk: aspeed: Manage AST2700 gate and divider clocks

 drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
 include/linux/clk-provider.h     | 22 ++++++++++++++++++++++
 2 files changed, 35 insertions(+), 17 deletions(-)


base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c
