Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377538;
	b=YGrHQcTipMPg835yAJR3GPwHXyxGd/GUakIRbC5neLbWE23kVd51q+4KAIouo7B62Fo5
	 923e5qklHJeKRJNCJA67t2RFehh5aG/G0+jGtnT4IdTq6aIQ9vKLBrKKKvlBUg7yPLq3x
	 3HajcPCUViyzqhQumcdzmBD2QmlNTMvrbCT3yR6G5rX0q5mmIFFRg/Vrz1o3uZ+H6oycv
	 44hu5P8ydLeR7I6VIa6VLCFbFek+c5JANeq17UI9Qp5BOlRAaywKgS5P86VbKc+egri1i
	 5SWV/2UQbnBFb1UDg+NmUnoIZN1jg6deFwlR+ehWfGONl9mFGCy8/toZ1sC1i82ikaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=teFguVV+wrwI9Fz+2px1dbcKKgUcaJ7zaEG0A2bxvOA=;
	b=fgqfkBEP8ih94HPvcM1y0qZqDAlREejbhqR/aJN4ocCMbJMnjjN9bC8ZXHIQ/an8pmq4
	 5bJWIdylvzQBjdQfia3sNHs1jDF034jcC+miH0d8qsgtt/sNq1ADj+idsa7GwImq0iFS+
	 ZFQPKFeqBtPZAjty/ikqCaieR4c1kDFScO4cOQpPXIy62AE2tfuF9EUKneVwAR+QkCmkR
	 +//MTpjWj1zGtcaBM/YGHxZ6Te6jKx12Cpg22Gvkge/4xPun66/U6E4BdvWSpNEbdsOeM
	 TKlJIRzqtjk/AH0vcDRt2HRsRf5K3olIrem9japlG+xYm4TpbslTcn5jyxaFxV2owuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5eKzVqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3883E606A322;
	Fri,  4 Dec 2026 09:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5eKzVqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1310B1F000C2;
	Fri,  4 Dec 2026 09:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377538;
	bh=teFguVV+wrwI9Fz+2px1dbcKKgUcaJ7zaEG0A2bxvOA=;
	h=From:To:Cc:Subject:Date;
	b=F5eKzVqGuZKeLA9FgpuFTnVc9DVUyxWyeNP7wI8pkxoWamlrKpii+4nilDuLtPMQZ
	 v5ItBnokOVqK6BWYYNJ4Fn8MRUr03Vk0AsJrnLFAocbnKpEazUEgc8ylDxBGRTRJP9
	 fxIQdEuZrEYmxDV0hmhj6dRJrM5n3lcO6OA7tFTRxj8YpJHoqWxBVTGvnJW/cR5IcV
	 EKiI3MeK/sPXFocc5ntBy0KVvITMV764bfcttyr6Pgtd7l3k7WTqe5roeUirlxvXH2
	 i6qmLjVXOqcoIdYER7VNvQ3d/BjdP7hWgd9ujnH/e+TffAuz6atqWORwvoUxhyii58
	 YIEWSGWppUFtg==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH v2 0/2] clk: renesas: rzg2l-cpg: MSTOP adjustments
Date: Fri,  4 Dec 2026 11:45:30 +0200
Message-ID: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

This series adds two patches for the RZ/G2L CPG driver:
- patch 1/2 fixes the MSTOP state restore when resuming
- patch 2/2 skips restoring the MSTOP and reset settings when resuming
  from a suspend that did not go through the firmware (e.g. s2idle),
  as the CPG state is preserved in that case

Please let me know your feedback.

Thank you,
Claudiu

Changes in v2:
- added patch "clk: renesas: rzg2l-cpg: Do not set MSTOP to standby on
  resume if in use"
- adjusted the description for patch 2/2

Claudiu Beznea (2):
  clk: renesas: rzg2l-cpg: Do not set MSTOP to standby on resume if in
    use
  clk: renesas: rzg2l-cpg: Skip resets and MSTOP restore on s2idle
    resume

 drivers/clk/renesas/rzg2l-cpg.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

-- 
2.43.0

