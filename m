Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371599;
	b=kUWmgRHWVbXlfOYEnFlcWebZN26zDNcyP5wQ2cOBHvGCxcuV1HORm1BWdHe7fqD9XYpA
	 7+aSXZOb3t4yGtXv1BZpLnoGtkedq94hBNZA8BRrjrW09BU3E7l1xfRsV/aJW9fD5FU4X
	 BfZ3j03m4fORbMiU8VZuSoheJLn/Qg3RTltM8RHhl9D3e1q76yHj8nJSDNfQbS679Gpuo
	 f1PXpu9yRoAqRN/f7wSlzMRGGfrROGp1dMDQcKDxTBfRUcbdlgQyAiEnbbNRw49iiEGp1
	 hh+/whXT/XIzQkJ74kb6ES8IUp0YKf336Be4/MztpD97Bo3HdscG/HlVEoIFM3UhgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371599;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=nah3Y9Aiz8sDFFQUu8padO2LyVuvKe54e1mDlCKRa+k=;
	b=jnmmh73e39FLTOWD1hnuPN68fFz0nSqV8om7e7Ycdwot0PCVX9MlbujJRv/reJWVUGjP
	 irTyNXLee1E2dC/BMgJSvNeLq9nVJ95GMglrXwv23J3tPozYc8my6aKYGtm5Q9NexJ1mZ
	 1qIT3r7OxN3zsM8S/OeKXv2boYG0bEOqg/AxkuzvKEvLqimzscXTDq0dMGflAI4BYKaCv
	 XvMS5bkAzCXdUAHySujRpYf3tHChDGhiJJo+GYQYRHWxCkHt6ihLtAwwJEzfFSEZ3O/x2
	 kW86nhO0PNS4QxcE9Yu/9y+b83QrGA2CzUEbtUXH4nKi9yBLfBfzItoF3mBx7bw/q1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XkwxmmLX;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF80606A321;
	Sun, 27 Dec 2026 11:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF80606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XkwxmmLX
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 725bfc72b;
	Sun, 27 Dec 2026 19:39:47 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jbrunet@baylibre.com
Cc: mani@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] clk: bm1880: Release clocks before unmapping their registers
Date: Sun, 27 Dec 2026 19:39:46 +0800
Message-ID: <20261227113946.1498313-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179637262495.3916230.8575397708031870219.b4-review@b4>
References: <20261130-7242f82796-u06-0@mail.sdu.edu.cn> <179637262495.3916230.8575397708031870219.b4-review@b4>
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
X-HM-Tid: 0aa2b74cb64603a1kunm59b995e3285f5d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDH04eVkpPGkMZGUNNTUgdTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=XkwxmmLXj7JDxz+gAzQUJJeKOakA/VhqCsl8aIpMpzNYW5zE0krednhv002PadG3WwOTk0nzXvapzDvIqF9Rmu6X1S1L4WwJZoe/4unErucLveQOb6KopywcjHd/3zE+DQI8z8KhQ8BzDlp45KtcZoipwjLNWCw4fyccsIvilE4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=nah3Y9Aiz8sDFFQUu8padO2LyVuvKe54e1mDlCKRa+k=;
	h=date:mime-version:subject:message-id:from;

Hi Jerome,

On Fri, Dec 04, 2026 at 09:23:44AM +0100, Jerome Brunet wrote:
> >  struct bm1880_clock_data {
> > +	struct device *dev;
>
> It is not necessary to store that, just make it an argument to you register functions
...
> > -	struct clk_init_data init;
> > +	const struct clk_init_data *init;
>
> If the problem fixed is re-registration, please follow the discussion here and adjust
> https://lore.kernel.org/linux-clk/20261124231751.83938-1-joshuacov@gmail.com/
...
> ... passing the whole data was not really needed then

Following up with v2: I have passed struct device *dev directly to the
registration helpers, kept the base pointer argument on the per-clock
helpers, and dropped the driver-local clk_init_data workaround since
static clk_hw re-registration will be handled in the clk core per the
thread you linked.

Best regards,
Guangshuo
