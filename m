Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635616;
	b=JKD2wJX4JwnpEhdUm2Rfi0m5byGPIBn7KO5qVFayCwo5sdGuES/e0tATypU9HrLt8JpY
	 cdTtx5SGXewkvZilqNA8AQF3aCbswgJfCq8bKjG+Bo0eI11envyrWRsqcat483GM15wW/
	 vXLTuV5JLT67+jhKssAtxbcLnSM+GGlsHFpV3P9LUU0sASRGUQ7LwhKzLMaehWFDoqGe1
	 MNlO8fZISa68t8zL1briZ5sZSfUGY0T03P1TmRWBnVgS34k1b+Pz98cHHepbMGp1ublBs
	 oHVRtg2yqrOKjhYVHdpmY8RKWekX+8ja6ztLbCAMHoY45RQZbkl8f3ZXSkVcvPxCBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635616;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wThthX7Zshnjpblj5mf0U6TU2wn+T0vnd9nQ/x61mUk=;
	b=FfHN9CJyZ1shGtEyfO4zesjqJpzfXclQ4lmMp3rBBdRBHXm79gl26t8yv3ykvFHulJwg
	 93GZJM7ULPA9iEjtwe1EgUvBBpRJ43Zlc/AbkAGbAZ7iqC+n6HaZ+u+WSPN7LRqir9fnO
	 4Bvb4vwQzD8xapWsQEj42XHLoTgAc0g3uHPkUcZ2dhgumgoltcVWGiVwXNfQIIddykBKL
	 BH8Rnafqvd7Ix+Fp+zh34IjIQKgF3GvAVqMyQ7wUwgXxDU+kU/C/BhWYaeNUwsZjecUTq
	 76D2CKziu6PdMh0dQzxvp8ydfSKW7UF0QqJ5R8k+5nZeRMaNyaC3FzD1cwbI3c1bUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MIp4yknG;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F4606A31F;
	Wed, 30 Dec 2026 13:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MIp4yknG
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72c05cadf;
	Wed, 30 Dec 2026 21:00:08 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andersson@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	ansuelsmth@gmail.com,
	quic_srichara@quicinc.com
Cc: abel.vesa@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v3 0/2] clk: qcom: Remove the KPSS and Krait OF providers on unbind
Date: Wed, 30 Dec 2026 21:00:05 +0800
Message-ID: <20261230130007.1743351-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2c7095ade03a1kunme1c32dc99e810
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSRkYVkJDGkJLSktKQk8eGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=MIp4yknGAhFCJNbY208owZT3XEUih2l0KCsBiUM8YvYsJpyU3koC6aeWqQDFsDunT0SqMNBgV0J4a2sAxJf8zjd8D8+6lr5vlPRAPFmiy45piuWmF+9Ke0kBaFvf21ZzOmJv5K+C6NmNm/TKQlwUz0LxIT4aqMMgSdWGkZoZn7M=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=wThthX7Zshnjpblj5mf0U6TU2wn+T0vnd9nQ/x61mUk=;
	h=date:mime-version:subject:message-id:from;

Use managed OF clock providers in kpss-xcc and krait-cc so unbinding
either driver unregisters its provider before devres frees the clock
data used for lookups.

Changes in v3:
  - Allocate struct clk_hw * directly for the Krait lookup array and use
    the underlying struct clk handles locally during probe instead of
    converting back via __clk_get_hw() in krait_of_get() (Christian
    Marangi).
  - Collect Reviewed-by tags from Christian Marangi, Konrad Dybcio, and
    Abel Vesa on patch 1/2.
  - Link to v2: https://lore.kernel.org/r/20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn

Changes in v2:
  - Use devm_of_clk_add_hw_provider() in both drivers (Konrad Dybcio).
  - Return a clk_hw from the Krait provider callback.
  - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u09-0@mail.sdu.edu.cn

Guangshuo Li (2):
  clk: qcom: kpss-xcc: Fix potential use-after-free on unbind
  clk: qcom: krait-cc: Remove the OF clock provider on unbind

 drivers/clk/qcom/kpss-xcc.c |  2 +-
 drivers/clk/qcom/krait-cc.c | 33 ++++++++++++++++-----------------
 2 files changed, 17 insertions(+), 18 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

