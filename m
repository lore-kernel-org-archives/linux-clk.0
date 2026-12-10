Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906742;
	b=TcLEfDdfHRrY/m4/OtjmK0cnO7XHAWLcRM8Y+04Ye0tjMSsRidz/QaXcPZ3/byilBIk+
	 MIEIM+vNl6xQN7Q4tDNqHdSk3GUzTPqQ8fl95irRef92qO4mLnONqJ3UFTZAMUgBoQNUq
	 McqXBKtxpZpOUhlB7Twb/FKAT9+KAftGwhMb6nwjDNUEme/cLaE7+PHw/KJwQezqD5Oc1
	 EnGUapawv/yW64D6ZoUk+VEioMV2Rrt6CLB5J6fEJaeCIdCQaebxqR/KC/jSClYqPhPqO
	 Nh0TIxUE47Ro8B3lhpIw42oM5sqMRwupTOdgg2QUjVSbko8uyrI2TvipdIwmJJjOIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906742;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=RpV8IpWdLqTN/20z5+X6D7fbINHg9M63wYLOl02tnFc=;
	b=em1P8HEXiJzqBEGyh+ShcchMoTwsMh1imU8lqu7NQJPdk5TzW24wZ5PeZlMa2zCW95nY
	 1KVdLu3K3y+eXP8uQZH5rHWtI//oOrWK/JbzCiPO4x2jfIejTuwIUZXnpQzPrSKo3q435
	 pKVN15ehYJfHklwnNKAX5s/NHoAbT5qP1I0A6BuQPRSJ+bYPLpwyJkLNOvCB7Gtv0QJXz
	 j52KbQpAEvD9fJBJMXQruTMK3qJLOlPZLwOU+YG+MrOOfsmGiwE75DgzoGbhilyLPp8ly
	 VgtI++s5V38eQw1byMmRHS5t8iX+Y0Hwy/begVlSefnMbq4NHQcF09pygc8RMhyX6Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U+jTNWh0;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51F3606A325
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D51F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U+jTNWh0
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a3788;
	Thu, 10 Dec 2026 20:45:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: peng.fan@oss.nxp.com
Cc: abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	m202171776@hust.edu.cn,
	dzm91@hust.edu.cn,
	lyx2022@hust.edu.cn,
	zero12113@hust.edu.cn,
	mr.bossman075@gmail.com,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] clk: imx: Manage the OF clock providers for i.MX8M and i.MX93
Date: Thu, 10 Dec 2026 20:45:36 +0800
Message-ID: <20261210124536.151416-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130032042.109355-1-peng.fan@oss.nxp.com>
References: <20261128-f81b700d6c-u08-1@mail.sdu.edu.cn> <20261130032042.109355-1-peng.fan@oss.nxp.com>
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
X-HM-Tid: 0aa25ffcddf103a1kunm593e4e95933e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHhlDVh4eGk0fTh8dQ0lJSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=U+jTNWh01PIF85fiZTopgYqn9rrQSC8FErMdFQj8fLioZbOpOBo9rnrBIcRQhnQ3VTYir+2kBFeXgkIJ23bH9PJ3xVQd97WNsrzB0zMHc5zf5n0iKY10xVtoHyo3wtYZk55w7o+9Qo1TLH+eBINNlZ3Yn+Hb8XvCtyYzzIEevE0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=RpV8IpWdLqTN/20z5+X6D7fbINHg9M63wYLOl02tnFc=;
	h=date:mime-version:subject:message-id:from;

Hi Peng,

Thanks for the review. I shouldn't have assumed that runtime
unload was supported just because a driver can be modular.

Would you prefer to prevent manual unbind on these controllers
and leave the provider registration alone? If that's the intended
behaviour, I'll take that direction for v2.

Thanks,
Guangshuo
