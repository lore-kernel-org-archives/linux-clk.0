Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202377;
	b=w79fEYOL20kjJQ3zfcJOHK10BGvhCwaQ66+hdjlNNSrdqn81mmTOdtH7rBPvrO4MfMgR
	 DYyuLslswjovoIuNSguY0BMb7sH6evK3QPrbRNbAAYQgI/3R1UCrjaN65HviAZ+jGYbXN
	 smG/RCxtporH28DCggfpgAnyoIlSwaSkpNwQFNbQOHJCJ6UCzeYhzpeowOUHAwEX59fDn
	 hpT38KHYD//m4m0aTaWz0vFZd1qD2JLm6fgkXaSDHA3w/Mk5SqIKsbR9wIQSWtt1Ncusz
	 1xAwG6Q6gW32LuqPBdQWvMAqn3gyDeA4jaDBot+5gf2LemzUAu/SLAQ17H9cKbBaTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202377;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=B/PEqe717EcSassgJ5qflXz4k7Li3O9+aHN1QF+AOk4=;
	b=n4cAB7ZyI0VlZffDU26eI6DV6LeMeHddmmDSFZb//Z2b/hpq54BopdG6ujaEV/zC/w6P
	 +iAswGvXn68dGVhIr7w/KEEDAvFzw0Lc4lNPoBfs/qd/KIIoUYML+Ociop72H8EPgmhnz
	 XZ1Vl8B+pKGd5HngjmPhf67ATvWK3UhvSbp1sNVDnHeJkI7zWQaKm2TxWysMTkqneSMMM
	 UT+5Syarz6D4zPA18k2ebmQLWSdzyA92hBDcBO7rbPimmEEB/gxK/aECQ4vVAWphkWZuV
	 GFpcIUt0CJctBcrUeVxifIyy/qX7lWjnfQbfv/N70/1c1D7rZqGLtO2WFwF+mqr51rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hT9B2d9l;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88257606A31D;
	Sun, 13 Dec 2026 22:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88257606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hT9B2d9l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=B/
	PEqe717EcSassgJ5qflXz4k7Li3O9+aHN1QF+AOk4=; b=hT9B2d9lLrqjyiIUq9
	r6Ziuf/8VhDg4oUw09pOcMexS/vqED3e4WHbkCOK6EP8iLrAFlsSGOH9vxPoGg4S
	7AwoL8Mi4ZIu+8J0N/zl6XdST7N2qM/W0BRgh3aWJvKr6ko9CEN65+US26Ar4L7G
	juBgEOfruYmqaNTKF+jJ2v9F4=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3P1OzIR9rVcf8OA--.36544S2;
	Mon, 14 Dec 2026 06:52:35 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v2] clk: don't enable parents when reparenting an orphan clock
Date: Mon, 14 Dec 2026 06:52:34 +0800
Message-ID: <20261213225234.32225-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267184@kernel.org>
References: <sashiko-outbox-267184@kernel.org>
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
X-CM-TRANSID:_____wD3P1OzIR9rVcf8OA--.36544S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUjJP_DUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RMXHGsfIbNTuQAA39

Hi,

You are right: __clk_set_parent_before() and __clk_set_parent_after()
were added to the orphan path by 99652a469df1 ("clk: migrate the count
of orphaned clocks at init"), not by fc8726a2c021.

I have fixed the Fixes tag and resent the patch as v3.  The code is
unchanged.

Yong

