Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203520;
	b=5q+ZaAoRpFdDHJStwnmunuvxktQNKy7vxPpI/mHjANDb3CXfNG4ZFHX4f06Tf0xbAkoB
	 N0WTGsqGKU8d7nprKqFzTiTy3CALJt4Gcu4l+Eup49RqKg9yb7c/D3AjqCtN8uzp/18jF
	 Up2ffumoAXBC+WbkcseIyf2wFozOX8QPJbzCMaidkGzFjR0tkiy1EyT8xdXe9Tz9uFZIy
	 GDZ0cwXI8D/O8H6bxSIhWQVyokiodhNwLZJg2T3eCR80yZ54csEJnGe32DmP2VUJNv7cH
	 s0l7RlVe9j6fQvaJC8I6ckHaqdLUw03qpAonXfCNG25lcVj/vPnjQNTvz6ElZKNalNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203520;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BkeX8auhZP2v1n9ZOB+Ny2qgDVeQTLt9tnibGaypdCU=;
	b=0qyz2zYeMJHVkpDuOWDD2MWqsIPH2sjlIpRX2RIItItHqtcloSuNjaIY1OWm67HK10F2
	 CwwV6+oRPWRDqGLLiR8jGXcky6FduDK3/DlHF6rpaH3o93bSt8GRWH99yM7OMToQJFsTH
	 Yer7R4pkd7dPP6m7oXDEbJTp4QbCChE5s/sctqM+tTPpAdNO9MfKymmBqiqSzKFrZU6jt
	 AoHqrX/y+CywPVNhCzJQlgxvK99QdtN0yscVN9rwRTP/hlfd97iHGoM0SaxCMDgy67zeu
	 srPSRwsIYyZG2ygolCVl8vXUrHnhJd9Q2tgHHxo9lNKR/JLn9MowIdycS3jS1Ebx9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=RHHDMa1l;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BAE606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 09:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BAE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=RHHDMa1l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=BkeX
	8auhZP2v1n9ZOB+Ny2qgDVeQTLt9tnibGaypdCU=; b=RHHDMa1lOhWABhbCtont
	lsN7AsRHpUGapPbpf4OD0lJAF/VivnUtDbfNm5jAyGOPxdIkFvDn5DAdRS7D9xOU
	dHhHHnPdONXw+E27DtA0zixiyNpurY92FfAMTchryKa53CLyWQRP9jH92wsjJ0BA
	UNGYOziM0fWlbCzYpyb8UHdYDjIpEKelOxiWzne5dRrUSobIzjsT6Wk7yOFX/MVh
	dQNM1VY+0S43Gisg6XdTsH+g3L6MnmKfeE10yp7Xt3VUIWwrfC9/+s7/z6AMACbM
	3nz5In+RhmpwmV7XPFrcBylVXvcVbS+1ltiL/wWYNUJQm6eGHcIBzASHkGa+Mi4j
	Rw==
Received: (qmail 677978 invoked from network); 2 Dec 2026 10:25:12 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:25:12 +0100
X-UD-Smtp-Session: l3s3148p1@AylOOKNh1uoujnvT
Date: Wed, 2 Dec 2026 10:25:12 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 01/14] clk: renesas: r8a78000: Merge debug prints in
 r8a78000_clk_get()
Message-ID: <aw_j-K8G2LPvkDYs@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <375192b6f64eb102ccf2a3d57e9a3de314d57fae.1796043912.git.geert+renesas@glider.be>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <375192b6f64eb102ccf2a3d57e9a3de314d57fae.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:32PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> The two debug prints in r8a78000_clk_get() are very similar.
> Merge them into a single debug print.
> 
> Note that the clock's name is still printed, but its ID no longer is, as
> that is purely internal.  The printing of real firmware IDs will be
> readded when their handling is added.
> 
> While at it, unwrap the (wrongly-indented) continuation of the
> r8a78000_clk_get() function header, as it fits on a single line.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

