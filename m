Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123228;
	b=SP5XA1JSiipIa2N8jx+Tu/d176S/Q6xZoudn4mfLdjB42KH1XzXCbjTWBD+Y0fO7cZdJ
	 GOotjr8MaqZRcbBG3iRbpvLbxi77xU+DxDVBVEitYdi9RYLTrrCza7aJViJkcLTRK1JHK
	 X87IpZsurk+DrCa/cRossBTREL3yrrG5czuPr1JNDK9AiiKuQaYlg0nWnfyVt3VldPH+t
	 6XrZnjm6fspuoqivxj5P5rsx0PQuyYSul70PrWGgdwNnOPoUofR+rgTPF2w6/g7wMfFnL
	 v297eqEPQf/qSVB+gB7ff4YHIqHVPa2tlyrDgkI3Yw/JBLGgBGkmNHKlDvEK15Al7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123228;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=YNWmhV356XP4LuG35vt2h7dikLOsnf0RQF7ZCCksJnY=;
	b=X2Oo28kyrlkCdsow/iuXQZ9X0rN8kTFglidJZGADO+KcYf4p/PVAuHKlgkGxtrwaDLtv
	 lfs9IzkwAhNMQ0KEe+dLgafzFmFVnRA2BEdrVDTqivjWTYHiqD2SJzrMkas+t8ivwF/tK
	 6mu1V15q8d4OdIGv8Xnxri1uXVzhXC4K7vtWIVmx6IO2YNEgJxXvJ21AfzyDTU4jBHwtR
	 xhWk8e2e/Dmz3E3tGuXWXeHdhh935iHTTLVD+aDqm/HpV7V/oudBaM57yWjsFmOfr5Mrh
	 TmzriWv7huQXeefQ/k5LwktHlxe1uShd5gNZZCD8nwTwaZwdx/depeBM5Vh3phpWUmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d4JdohtR;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C83606A333
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 11:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C83606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d4JdohtR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 146FC1A188F;
	Tue,  1 Dec 2026 11:07:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D28A6603CB;
	Tue,  1 Dec 2026 11:07:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A99FE11EA0985;
	Tue, 01 Dec 2026 12:06:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796123224; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YNWmhV356XP4LuG35vt2h7dikLOsnf0RQF7ZCCksJnY=;
	b=d4JdohtRzmGdtHMPX4Jc6r70RlZUbTjZ7ckUy+wyTLQ4hDBDQUM6e2A4g1coXEyDKA/Rfj
	TjZ1DXZagpDgkKQPOPnr7FHKEHPLnAjj8TEZYfieOrhDvEYyJXTcREStnOvH99qBQqen3n
	aYoP/NXa02k8Piy2hUOBiEt/ezFx+8S9sQfvmN8ulSjBrNkBHfQC+afLybIdk+2bvcR7e2
	5BYgUqWBPO5fY9Q0VkHag7V1wbd/m0509DMszmyHWgXiVteWUkzCR8uMciW0sv+XZ8XASW
	rsDJuXR3owVfDzQc1ZrfxZ5bEy7ccKi9o4zH/2qL+07hJTUbrYem9xYinpfM/g==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261120-dcif-upstreaming-v13-0-966ac248773f@oss.nxp.com>
References: <20261120-dcif-upstreaming-v13-0-966ac248773f@oss.nxp.com>
Subject: Re: (subset) [PATCH v13 0/5] Add support for i.MX94 DCIF
Message-Id: <179612321600.746409.15285433725024342182.b4-ty@b4>
Date: Tue, 01 Dec 2026 12:06:56 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Fri, 20 Nov 2026 12:50:35 +0000, Laurentiu Palcu wrote:
> This patch-set adds support for the i.MX94 Display Control Interface.
> 
> Thanks,
> Laurentiu

Applied, thanks!

[1/5] dt-bindings: display: imx: Add i.MX94 DCIF
      commit: d1768e57aed2739702092e6bb77b22842893f528
[2/5] drm/imx: Add support for i.MX94 DCIF
      commit: 28f286b0dfa9610d4ee2447415e964e8bc603056

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


