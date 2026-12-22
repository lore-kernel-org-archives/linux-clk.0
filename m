Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942350;
	b=K+Xnyo48imJhoZ0/+x2g3javkY61zDgh438gHdgWthxiecQpvwdrYxhiSw6m+QreOaJm
	 4t/TkedHkVBZeRc1yjl+OtFfRbIgE/6wL2N0wYyAIMAS31+Q3ETT8v7kZF3epwME53F3k
	 CBLeqk34fdo1hmXEA7wCr6Q3OE2lbgcv41wTCOhsOoGolYnbhg8vXMywNX28YMmZbFDtn
	 iN/y9TTTO+PhIsb4qO7v49vlcBT0GmG+bGgE2cBPBFFz9cII/DpvhVaPCkBOx2UcAvsXU
	 ezNmPb/yZZ+kNY6J32RQ3XWgSxTqKAGwo4j5X5MxuRVEmjzDqgycVmmfKTvs8Eb7tsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942350;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=qYQqKP4CErOz46k+vbohX1w2uQjC8HqA4scoc1UrRB0=;
	b=ZLdzL8G/yHFqdNPgwBZkhQU3lYTIayCzI9E0kJ2QtF9MRepjRRBHn6FRO+xJW4LqJgLE
	 bWn6T8uplgKdkf0CCNqKHcN5WveOTztqHK4mYocheoFgvEjIejA5zpM6XiKtmMqzvvOci
	 UJc9gNMHe13bJMGzSJ6Bkn1XdVJ0px8IvuYD1ln1vBFoITdX3tDeqQYyBWiZnqUnO1lZs
	 LkclFSPp6+/eQTBwHS8xhdYORbK4ZyKV4+TdFrLMDdMrRcMFrlXEmO+HZXoMzcbzc9ilg
	 Prmb3HULdggPF82fBn5jFpdC1ehpi+zxvOa6hdpFGYm4uF2bP9HldzFtEvRv1C4BWyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Hre3Ok+x;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4878B606A31A
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 12:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4878B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Hre3Ok+x
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932291;
	Tue, 22 Dec 2026 20:25:43 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jbrunet@baylibre.com
Cc: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] clk: nuvoton: Manage MA35D1 mux clocks with the controller
Date: Tue, 22 Dec 2026 20:25:42 +0800
Message-ID: <20261222122542.1097272-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179578998230.3130490.7646408699296668212.b4-review@b4>
References: <20261126-a35bb25eb5-u10-0@mail.sdu.edu.cn> <179578998230.3130490.7646408699296668212.b4-review@b4>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29db6f80a03a1kunmb8e3ecc31410ed
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0lLVklLQh4eHh9LHUJMT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Hre3Ok+xZNoRZMANH69ozR67+PynP/tfnf7f/ZSBYET8cEW8LQ7ZR0stttyUg6DSDkj4iVP2mfF+UFf0gEJhoJZVuo55D9J+qVJ412O2zwys9UcYbgf3DfafY3y4FaGwpH/heSG+l/evhwB5/ZI4Gvl+f0z+Qsd2WHPnBgxwjHg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=qYQqKP4CErOz46k+vbohX1w2uQjC8HqA4scoc1UrRB0=;
	h=date:mime-version:subject:message-id:from;

Hi Jerome,

On Fri, Nov 27, 2026 at 03:33:02PM +0100, Jerome Brunet wrote:
> This does not apply on top Miquel's work, see clk-nuvoton branch.
> If the problem is still present, please rebase re-submit.

Thanks for the pointer.

I checked current mainline now that Miquel's clk-nuvoton changes have
landed: ma35d1_clk_mux_parent() and ma35d1_clk_mux() (as well as
ma35d1_clk_fixed() right above them) still use unmanaged registration.
I have rebased onto mainline and sent a v2 covering both the fixed-rate
and mux helpers.

Best regards,
Guangshuo
