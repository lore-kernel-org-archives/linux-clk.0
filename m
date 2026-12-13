Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195762;
	b=QaDm6YrObgKpLOP3JRosDvhXxAvUPj/awkUp48adhxdyDxfHBW9w6MUHIGGKRoMzQxgi
	 PIhFQUw+uTjw4j2H0BYbmcKx0RFCTmd8/sTzfgkq2r7BnzaiVowrk84i7+1LKIfJFhOZQ
	 7kRA01yaeIlLDM+h5eSV8Nw4tp1YX6Ss98pwL2BAgxlE4Hm22tVL4MpTlmjX699c4djXP
	 fVnuYQONRq1m6ngyWRFLpJl1JDnpI2OOlfP+Qz1J6QMR9w8jyVqKF+qhbPuIcfGPkrvD0
	 AlyJwPOa9cyuKasfZcHdOZ1+LjahNSzEd5HmEAOG9DwLHeMNmjhM5NbQjxn4CUZ/qDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195762;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nrk0TYG19fk6D+VY4Orh3jKsypDBtEkh/nBjCKiB0Ns=;
	b=vzlH3O1LOncTghEDMJdDi6OZPemFNU6kYhO614Q/9m7ko/UyYyhYZvxy346QXbAHUG4k
	 QrJrgONMcEJWBGcB5NEBJ+BcfbndxdHibts7pVJv3MgYXNEav6kwq7HJH0UOt0HT2L80Q
	 8PVodobPgVKwbYkcPymZWBuQJb58l3TptH8ClsbhPM4K+WBYLj7YVDJ/smWge5VWMdGn4
	 WZIInQJHlY/di2rCOYGv05aRKJGeg+2+8aJc1+S0ImyOQ38cWAWSUhLetEN3iAL3+e/qF
	 34f/PL90+tsWTV79lSdumbKINK37ipOGn5Omp4osibu7UuFBVDIubiSeMmDVVeTu+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b+Zr1Tvr;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB51606A68C;
	Sun, 13 Dec 2026 21:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB51606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b+Zr1Tvr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=nr
	k0TYG19fk6D+VY4Orh3jKsypDBtEkh/nBjCKiB0Ns=; b=b+Zr1Tvr16FGtt7vKm
	GuGBqF1zWVri4BQXFUGpgQLRMWrsUYyvacp4ktPc+NN/xeM0hr/IrgFxUh6+ZjoH
	PxFDqjHJD3f+kZEL2CbedGvrwedOUNqSHDdeaoMzZBBISeUgKezdaPOSp+wTcvoN
	Bn4LJ7NKX4MM1rtcijlBm5LsE=
Received: from localhost (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgB3VqXdBx9r14VsLg--.21057S2;
	Mon, 14 Dec 2026 05:02:22 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v2] clk: don't power up the parents of unused, disabled clocks
Date: Mon, 14 Dec 2026 05:02:20 +0800
Message-ID: <20261213210220.26543-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267181@kernel.org>
References: <sashiko-outbox-267181@kernel.org>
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
X-CM-TRANSID:QCgvCgB3VqXdBx9r14VsLg--.21057S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUjrcTUUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6h6boGsfB96ZrwAA3U

Hi,

You are right: clk_core_is_enabled() already short-circuits on the parent
state for CLK_OPS_PARENT_ENABLE clocks, so checking it before enabling the
parent can hide clocks that are still enabled in hardware.

I withdraw this patch.  The problem it was working around no longer exists
in the series: the DISPCC byte and pixel RCGs are not marked
CLK_OPS_PARENT_ENABLE anymore, and the DSI driver prepares the PHY PLLs
itself around the mux update, so clk_disable_unused() no longer has to
touch the PLLs.

Yong

