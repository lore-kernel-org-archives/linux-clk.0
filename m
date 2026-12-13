Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194101;
	b=MbgGZUDEIxQ1Xk7HxUkfQUAVrOVDcIFzxiuQ2raE+TMrBGBbNLDZEhlcEeOqolLdVxnk
	 8VbaUld/5lxCrdCoAH82nSxjzKXk8XcFHYAAnuhMC/OBhibsN87eJNuSAbm00buFO4yJJ
	 q4kU8IAoXY9kakvvFWsGV8lf5DquXKYS6veYb7LIxiMkB2GebLh+9YFkr79a+jX9dy2YK
	 Av+OjyF6mtaaHNZ4ka9MG2xSetxQ+haxoJC4B70o9xBxo6uVrqSwRiLV11OrEj9z52eYh
	 s1PUEVwTqi8gym7SSA3WqzAkmeY9S0/rPWHBrocgAndeLBhv5rYigOQGZb3ptQrQufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194101;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nrk0TYG19fk6D+VY4Orh3jKsypDBtEkh/nBjCKiB0Ns=;
	b=lXpQXRr5SrxZcOrseUbBbyOHLCBhayMvJ4+hclupy0wH9CmJPh9/8oNEUxwBEBQgyP+m
	 T1SwCKFXH0Q339AVpJYBCoSfOR6apMoBC3Z3I5AgmnfiCWjCNvuYv5KwARoEd7GL13zR3
	 H7BzhV7oIAwHoHzRxknBZlKbsN191F4bc7PvIhBMN7sRh3nZ6EF87MojlNGMKF2CNqUgX
	 OgiFZalj/txd9EorRXty9V97r6Tx4vcVeOosWSTivd8dD/ZBFo3CE57tP2FMpmQSqnJGf
	 dbS/jkk31PpYWZffy50OpgkMfMHs+/+x/uAcbyuv1iAs0F6wU9rHiuSmrZyuvv5e8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mORbHf3o;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED218606A336;
	Sun, 13 Dec 2026 20:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED218606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mORbHf3o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=nr
	k0TYG19fk6D+VY4Orh3jKsypDBtEkh/nBjCKiB0Ns=; b=mORbHf3oj2aiX8Mlh9
	LKM2ehT9GKnl22GPnxcY97ScBbigTb2RBlzNU77Vnt5rbaj9uEoqHOMR5x30KDja
	UnHh3x+bdEkcHIVOwXANY9xeYoeQfDsvGwxGzjbFI7mGtjQl3UjYx6SnimHNZJ6A
	7QMZuNjJ9LS6uekGlxCnJ11m4=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3sDReAR9rKIcaLw--.49029S2;
	Mon, 14 Dec 2026 04:34:39 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v2] clk: don't power up the parents of unused, disabled clocks
Date: Mon, 14 Dec 2026 04:34:37 +0800
Message-ID: <20261213203437.27379-1-zy349931@163.com>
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
X-CM-TRANSID:PigvCgD3sDReAR9rKIcaLw--.49029S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUjJP_UUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6h-5-msfAV-tOwAA3O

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

