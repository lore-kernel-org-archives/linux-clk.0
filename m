Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907008;
	b=endeFQE76l4ho+k6i2aAsid0UbcmmBhr6142xO7lk1YAR09TgZN3PPoJQpkxsakTDyod
	 NZ5EcvwXNl81LQ5SdDsE7cb8ICncfESdGc4S5an79uwF6YoJLkiGOp7/e4ohZQmDeNgZ0
	 9oTFqzINVatT+9vkPiJKZW+mkdEmsOUdLEOcu2OXmNY2UOZY+duIQPyNC80/DrbdZ7eTn
	 E7fzTbZs9pVHlCnAtqCfDqiJuGd+5zWh9qJqC+X967ER7BhlBCw6gCKnx8GsfVX1QZtHN
	 7eFHxtv3C2/fSy3CAqh4NEO7OpDAWXVeKI1Yyb58PN5lw/PxOiyMVM6ttRWDujt2sVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907008;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=pJMMR0QVPy+TcvTCH/tJv4Wo0U7GJo7tMgeMnQVV/bU=;
	b=TgEEnpCP/ie8Cep92rFmbYw1j7OIScfi2A64YVgGNhzp820vwJvGcPyJXy93OSq65ojc
	 af5ZriJ7LGUYGZAqpC/GLfEu6vfM9B7gWXRGtJj6Ul92W4vN5vMhYDqCGanSmNwbqYPqu
	 +T9s593+9fkaeSJTE7fwZNpQ9HB5bO7vvdB54bese09TAMnHHL7zYnA02k5Ec6PjQw/Xl
	 FlxTewiE3QLjrU27bZIiZHci278qqFtZqkulDuOm7FxKFBbCIQWZ4sPksW9eOnhpj3k6P
	 c8ibUT2uT2ySQpbRdwW7EYlASbRt09ChapKT5dluKIPqla6y+gMYd3Z4f2U9lui292w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Mby4KWFY;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0B8606A31A
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Mby4KWFY
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076bbd76;
	Thu, 10 Dec 2026 20:50:03 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jbrunet@baylibre.com
Cc: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: bm1880: Release clocks before unmapping their registers
Date: Thu, 10 Dec 2026 20:50:02 +0800
Message-ID: <20261210125002.180668-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179637262495.3916230.8575397708031870219.b4-review@b4>
References: <20261130-7242f82796-u06-0@mail.sdu.edu.cn> <179637262495.3916230.8575397708031870219.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa26000ee8703a1kunm713aa4a8937e1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTxgeVk4aGEJCTk8fHU9JTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Mby4KWFYUDHJmQ6PFm8fcCpev4ZsOwC92jqjpRgLsaFhlhaPkYysAGRgL3+PBjnbW0RwEhGr8jWYTRbLHPl0Fn/Vle8yK65B6o7zTHJLWu+VbcUOfogw2aSygA03o6dSacDuKcOjB5rbtFslOLIGprs2JYOD7wGCsszRrFa2YbM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=pJMMR0QVPy+TcvTCH/tJv4Wo0U7GJo7tMgeMnQVV/bU=;
	h=date:mime-version:subject:message-id:from;

Hi Jerome,

Thanks for the review. I can pass dev directly to the registration
helpers and keep the PLL helper's base argument.

Would you prefer me to wait for the core change you linked to and
drop the local copies of the init data? If so, I'll send v2 on top
of that change.

Thanks,
Guangshuo
