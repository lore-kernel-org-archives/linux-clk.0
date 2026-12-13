Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195764;
	b=zgjMNoUV2+nwNdRzxxGm4KFR7meEfCIBdTIh2dODMucMt/j5jjPEGoVAJm/tlsss9ztk
	 Z+IVDfFtx8m7i0XfcR0N2d9vyIaShNbpBZ4mjd0Ky12xlpWUNtWRfLmADPgB8DNqdvMFG
	 xkx8+mAix1XkvlvRmYlXzI87MUiH6QSoKV5rU0u+/z4T+FYUvKSVgtovFqAF+o72ogU4V
	 kFKetROfRvj7r8K/36b2OcgF3SPmMwkccuGh3CubGtSIvV5xJw4rhbCAPVqlX2yOIIZmp
	 3mDjTqTeiToHoBxpKtsP7rZ888A9iSlAcyGPCJHjkPfjlpsGtMrhts8PExa3uQe7VJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195764;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rsNzuV3p1upl+N9QV9s3O9Z4StdoxHH2KJG/59pYyrU=;
	b=pGn1jpyOrG/STutWXerJVovkq+ZlKoGJLItZI7DWzOmZ/q/am4LxhcnvQu8VdtjxqFNe
	 NlOhdQcSESL0DAv5C2DBclaHm8ncTR6NVZgzwyuGqoVayECrHw4JCst5iaf8fRAPi7+67
	 ab7LSD0F8UUmrVn7Y7uUmzVrGjLpV0/7ZbmLB4EhVjTamugSeNNJTASKEQeBZNEozwiGi
	 vRMayy5QqTclZfw8vwGK+oRNi44pKvQeo2HIKoH0CpNYCmBZwwl2CymC8/8Ib8mRL6zN7
	 5dLGqm53ZajrlceI5BAI5Q4RiUbTCJW2b9ZVDEUIzK3yO+kukfOFTDfNwITZwwEyEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=beT5qltO;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4659C606A33F;
	Sun, 13 Dec 2026 21:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4659C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=beT5qltO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rs
	NzuV3p1upl+N9QV9s3O9Z4StdoxHH2KJG/59pYyrU=; b=beT5qltOK5onIwOwwX
	WO8lxqpbf+uM3vy7/cllJpY0ee5mlM2O7rJN4qdbdHsXMAnUeF016z9tLlsr4opU
	whJKqCnpMJiRC1zDcnNdMGSFNCQckOOoFn6/nr50IRT6Q+rH/m+gA9mn6iAoxdz3
	UdL1bzb/gMkPxEefNHk8H3cs0=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAnJTzgBx9r+g0eLw--.49580S2;
	Mon, 14 Dec 2026 05:02:24 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v2] clk: qcom: clk-rcg2: clear the force enable bit when not parking
Date: Mon, 14 Dec 2026 05:02:23 +0800
Message-ID: <20261213210223.26587-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267191@kernel.org>
References: <sashiko-outbox-267191@kernel.org>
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
X-CM-TRANSID:PigvCgAnJTzgBx9r+g0eLw--.49580S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUUT5dDUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QGcoWsfB+GRjQAA3b

Correction to my previous reply: I tried the follow-up that parks the
RCG from .disable_unused, but it breaks the shared RCG state machine
(.is_enabled has to stay tied to enable_count for parked_cfg to be
authoritative) and I withdrew it.  The remaining window can only be
closed by parking at registration, which is not acceptable for these
clocks, so this patch keeps the part that is safe to fix: the force
enable bit is cleared.

Yong

