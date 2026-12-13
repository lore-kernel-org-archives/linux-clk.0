Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195764;
	b=cWc8tWrcuj/8whJeHVzuc/10ttgRHdwBr/NpCXKNLk0YoWj4m80s59pqAHLr/HV2cDAu
	 pIKfAIMcFq4qOwamubT9sNSEc9b+AZuWtBM5YL1ndXslFSXVAPLRa25fOOTfZze1dk+Xe
	 x0kBxt5NQZhz/pP5+5p1emWdWsBHkBWl+1m2ITnw21YfRytlwkeKUUuWZaRXyY1u+xXOm
	 NtEiEYgs9l1tEGtC24yxBXcLLgCEzcEXv86LEHTQTWdPPOSUVI+TWq0eHz2pUD/URebf+
	 BXrSEv4tRTx2FDZCqi5qlsPRoHo17zIDsrY3tRBZ77H+aJzgyLkRof8DZlcznDFWgqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195764;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2wmpsg8/fjlRIS3DYOWUpZ1eszHpQCMiAhcArWqzyHo=;
	b=p5mNqkfqeaNcVf8riHKcYYudo7W5mBQibyWyofxfh6U45l/RZ9pNgv/NnEMcE6bYjL/r
	 ODopdWDL4BDQc9awf21yfs8vDjra6bMBNrc+/YIWe0yvGFSchK276bDWDZYu/j+mU/X/Z
	 hfUTWEE/RvHieXQD3Aqt2z1wi+J8uCsT/3gmc+FwZvqK5+TCEXkio+JVpucSlJ+U/puJJ
	 U05SjlOwc/x7gq3yA+FsXEjp77O3QWQCQp8SwXesj1vhLr8oAwJUOCnZUOhZjDdIlZdNB
	 Ysj/G0NbH2dvtWzGVS2gIIpTAS2I0ZJPlARloW/dlLIOdO09vA0M1tUyyuZJWRUfQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LLDjC4QF;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AC4606A69A;
	Sun, 13 Dec 2026 21:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AC4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LLDjC4QF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2w
	mpsg8/fjlRIS3DYOWUpZ1eszHpQCMiAhcArWqzyHo=; b=LLDjC4QFhxg1P7IrfL
	NMuiBZMjeut0cfzKAhW/+5Uqrg6B2d+7Idjh3fvqyKqGu1bwuj5xrw3z0JrgssGX
	hOyOT3c3UQdcJotjBr0I0fmAgyP1McgqI3wryNDfO2Bpb6N3IlnEy19CbGGjfrf4
	XgHQv/+mKr+MBwV3JXzK4Zcn8=
Received: from localhost (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgC3_HjhBx9rx0a2KQ--.54449S2;
	Mon, 14 Dec 2026 05:02:26 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH] clk: qcom: clk-rcg2: park the no-init-park RCGs when they are unused
Date: Mon, 14 Dec 2026 05:02:24 +0800
Message-ID: <20261213210224.26608-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267240@kernel.org>
References: 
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
X-CM-TRANSID:PCgvCgC3_HjhBx9rx0a2KQ--.54449S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUUT5dDUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QKcoWsfB+KRsAAA3m

Hi,

You are right on all three points: wiring .is_enabled to
clk_rcg2_is_enabled() breaks the invariant between clk_hw_is_enabled(),
parked_cfg and the live CFG_REG, and parking again from .disable_unused
can clobber the configuration a consumer asked for.  The late_init
ordering with branch feedback makes it worse, not better.

I withdraw this patch.  Parking cannot be added to this ops without
reworking the shared RCG state machine, and parking at registration is
what these clocks must not do.  The preceding patch keeps the part that
can be fixed safely: the force enable bit is cleared.

Yong

