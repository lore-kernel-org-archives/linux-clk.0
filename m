Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262630;
	b=ZNE69HKzVuzNL3lpjFCqOf+cWUr2AiQ0nwgM0yAZayNN8z9DZgH20CTTIJ+MDbulD34s
	 7rTDnBNmOW4J2ZTpWpBcrkNmesKM9fweCuRUwMLNp1xgosq36251zdmzBhnyX0ycs9/2p
	 s3AYQvDMTboQUgcW+hzxlYwZ4XpFqcIrPBO8JbEZWee2i5sl+oXYDyj6Lurwlcdm9zdtc
	 WLF8LubZ6mbLbX9lG/nzNVBCeUPDhQvyJnSF70n2rY7JM6HtQenohlLMIJZyhPW6smfHa
	 24CsdH2JvNUWysDhvPrrvw7C+/NkVXd+or4z6ZrX0DSSfO+srtbKLfJycow6nY2DXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262630;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WJtvCtUTpks55c8T/TG2pLpGxwCs8stYaTjzfBZ3PLI=;
	b=4hw4rDWC97WVawNlNHgAyMi9P+KOgYsaQuye3PcZBtQo8JK5HaY2sZ17PO837tJcwjHM
	 Nqby+yqZgEWTeIfpsVjEBJfsBntmNANiDXAAebvi9MqMdJ7w6FBl36QxAYRmqYOuPYE5O
	 iQXW4T9S6BOAqs9FuX9G8AhKwi8axCRJ+ftS47UuCAC4eQJlReYACTuh9sHsEMNvAXFT9
	 QeLlZp+3dKrCY75GnDNJRUOWpwgotubpegeJPDn18UeuCmk+BrXHnYMTQ43mm6Jf9ZKr2
	 I5hcMMW9V4yapkxDRBg36fCf8vxmf8fWFcexaOI/+7Yh0BaQftyDiYPhVPf3T72d25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eav0MvXz;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451F6606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 15:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eav0MvXz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=WJtvCtUTpks55c8T/TG2pLpGxwCs8stYaTjzfBZ3PLI=;
	b=eav0MvXzHfAhbXxEUJz2tcGE15NK+dAJElmnVh+spPtUdA7PvIgJep674FwGyc
	d9Ufn3F2OZ/EzrcfkxCvcCCyysy/xDxBFioJ1YD6OMlmqsMgvKaaXwbvQKkRQ6yx
	0xwac0Vd2PmrAO8DW+OcmNhucutAo3qpI0YST90/gutJI=
From: Yong Zhang <zy349931@163.com>
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org
Subject:
 Re: [PATCH v3] clk: don't enable parents when reparenting an orphan clock
In-Reply-To: <20261214042432.GA888917@google.com>
References: <20261213225123.31059-1-zy349931@163.com>
 <20261214042432.GA888917@google.com>
Date: Mon, 14 Dec 2026 23:36:40 +0800
Message-ID: <179726260078.11474.6195765963239917045@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDnV6MJDSBriX+sOw--.20210S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4UKF4fCrW5uFWUXF45trb_yoWxZwcE9a
	yDX3sxtr48Zr4Ikr4rKFWUZF1YkFWvvFZFyryDW3yrW345Gas3XFWkZr1Iyr1Sg3Z7GFs5
	C34ftFW3Kr1YgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUU9mR5UUUUU==
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QooLWsgDQrnyQAA3E

Hi Chen-Yu,

You're right, thanks. There was no changelog because I was treating the
list as CI: every Sashiko (sashiko.dev) review led to another version
instead of batching them. I'm from mainland China, and email is not part
of daily life here, so I did not understand that each of those versions
also floods every inbox. That's on me, and I've stopped sending new
versions now.

I'll re-read everything and run more tests locally before the next
version. It will be a single series with a changelog under the --- line
describing what changed in v2 and v3, and Link: tags to the previous
threads. I'll read your reply every day, so I never forget how much of
your time I wasted.

Thanks,
Yong

