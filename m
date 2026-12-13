Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194103;
	b=QRRj1EKOvRN51UYxgl91AfvvYVJ0MvF/y8VlRD+VYNDndjGDZ9me6Y3LnIXxjPRSPe5a
	 wnlaYDD6JW1k2JzpPBF9AeygYHLgcboRKazNq/m0MC+h7nU2pI6DuicXwV5dtlrxgK8Ak
	 yvdmuvfz4R/nCezpRCdRU2kWa545IyDGIf7cChk46W04fwwpjWbGuLJyb0zu1Nu/phIqr
	 Y6VtoBea/2Am8mQENXn4K+1uWzuPfjFRKFGHmSK4YbR1ZAWgFeBIBvCkm/Rj+nNNHaADO
	 ajs5Akl0tyHJhwB+M6fJBWG8q+w/aIjTYIi3mhia66Dz936v1GPTjRwhybIZzzCM6NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194103;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=r6KlSYFFI11KXHXtsEXauybbJQ1njphNsGbkLFrae+M=;
	b=Gn7eA7CaeQGBlKi7t505dACBVvcx4RbSy6LxOCXnuOfwe7MJG0HcjbUVdn68hCLaMR5F
	 vJpx2kAOECpd9K5QqnPXs2fSqXibuH4Oa9ekmqxIrpR5AAt5RoVYZ6tdpAWimwgOz1eSQ
	 eZ3ZsbCi+5N2nmBvA0fa25cz1HcLj+OrnSX69iinGRZtgkK128Xoi3OdDjkikha41BlaO
	 JRUDZpIOgGt+YWdHoPHgFX431DDhwVtGa91p6d61quTUxi/r0KlTKweyi8wgQ8vhqUXvw
	 lE4pHI6l33mBnDQe+CvJLmElabzKr2mjCYEIcEZHbFwW0CyY+2kPOMk9SjEOL2/gnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="M/zUqgWK";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F53F606A32F;
	Sun, 13 Dec 2026 20:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F53F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M/zUqgWK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=r6
	KlSYFFI11KXHXtsEXauybbJQ1njphNsGbkLFrae+M=; b=M/zUqgWKHophsLo7O9
	0KPvH4FfrBY9mL8wE4P/AbycS/hx5h95zMY3idpH1WAVuom/7Z1QWUIgm9hmEvLY
	hwWIwVd8Q6PGXhErofcGMi4/Gm/VqblJeCw3o68y+it/lrEZzpDWPSX/Mjml7g28
	lE+I4Z5ZFmslKEI3tkbe4e1S0=
Received: from localhost (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCn0xpiAR9rwavWKw--.13568S2;
	Mon, 14 Dec 2026 04:34:42 +0800 (CST)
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
Date: Mon, 14 Dec 2026 04:34:41 +0800
Message-ID: <20261213203441.27438-1-zy349931@163.com>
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
X-CM-TRANSID:PSgvCgCn0xpiAR9rwavWKw--.13568S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFyxXF43ZrWrGFyUKry8Zrb_yoWxKFb_X3
	90vwnYgw1kuws3J3W8Gw4kAFZrG3sYqryUXr1kAwnxK34vvrZ7ZFWkury5uw4YgayY9Fn8
	Gws5Jw18Cw10gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUHmh5UUUUU==
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QP6AGsfAWPj0wAA32

Hi,

You are right that clearing CMD_ROOT_EN alone does not close the window:
while CFG_REG still selects a parent PLL that the framework disables, the
GDSC can still wedge when it tries to toggle the RCG.

The remaining part is handled by the patch that follows this one,
"clk: qcom: clk-rcg2: park the no-init-park RCGs when they are unused":
it reports the hardware state through .is_enabled and parks the RCG from
.disable_unused, so an unused clock is moved to the safe source at
late_init while registration still leaves the rate untouched (no flicker).

With the two patches combined the RCG is never left force enabled and an
unused one is parked on the always-on source, which is the state the GDSC
needs.

Yong

