Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203824;
	b=Tu2xQBQB6751JccscEoRNyEV4HCKeODQTsp3yrIn9M/0+uXZfY19ng1SfotpazbFFYKg
	 bOZuF+Jk2XK/8y6BvSNXH0mrnE2vyV3DXPJkdduVyMJebFA6rsezDhOk/2j/lj+9qzgQA
	 v5fI0OWvx/o1627kM6wN49w92WL1AIOgKkHy9cTVXyaPCVTQO6BKan1lfxU9ovbzQUkbX
	 awwfARzEELCbOqkJEOPD2sspp37cjTj7pUCzjXIvI2E54XYm99gHTOrPwam0ugQnWvKJr
	 0vtbuu/MkmaEwLExq2sJrhnL8YsP+non096SHvGaD1zVU8Ar53m4CNdWdKKT38AO/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203824;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+sCkMMhiNwl9aG9d1Q0xQ0W3EDH2CRDE+LwI/EWhwkI=;
	b=hUguoiJg0kzUJM31MUtDoWzA6UBvHlCLHPqDOWXobzenZmU+BcVndsIWs4FroTGlQRGK
	 cM44zX2hLXqbimocHWZz+/E8S5lzJEbcrHfh7CdhYN8V+rcU7dLDtlFhZGTVZ7thKCbXS
	 8ewa1F46ywy7igBklGZKjlV4hZ6O6+8gI0OqAiqDMiMNEMmolTFAglx6w8CVc5R4Ze3Yf
	 ZQQqXsjYEJOojZ7H2gJunEIGMiF8kajXC+OPSgFkTlU2Kx4fg+8Y+2KMLmGK+p+lwKnR2
	 TRq+JCisjCitoP0R4TQBwIUelpq7KnXhN2MTPzmdwoAHG5kwmR1sa2mUG96irOjTumA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=X9mhWpTi;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A2A606A32A
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 09:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A2A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=X9mhWpTi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=+sCk
	MMhiNwl9aG9d1Q0xQ0W3EDH2CRDE+LwI/EWhwkI=; b=X9mhWpTiNag2h2O0XKZT
	44jxDawboY4taX2Wu0LLlOIdOAlwd4fISr/VdnQmljtAJRAYDfkw62Z/GwldAEeA
	XWJgB1I9lmMZTDcIuv9INM4mZcyo8VkHqYzA0pPcRFLBs2QDEL+yAicgNRo4JHxe
	GrDT03zrqOsHdeV2byOoUcZf4cM5lTPXyaiuIBSipAvhpEbGadTN4psLYR1dhbUN
	gtOi4WIAaOVHfBb6+ZCZHuJwAmLJ1YKRFFOzNKkKm8T/W3BOwzBhiuAkcPh2lIuy
	He5SNaeWEs/UbN5/bBR0K7Rs5xC/oVgYkXVdH/wUuwv1VPgZwXwmle1VdGmqzA8h
	ZQ==
Received: (qmail 680251 invoked from network); 2 Dec 2026 10:30:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:30:19 +0100
X-UD-Smtp-Session: l3s3148p1@jN2YSqNh4IIujnvT
Date: Wed, 2 Dec 2026 10:30:18 +0100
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
Subject: Re: [PATCH v7 03/14] clk: renesas: r8a78000: Shrink IDs to 16 bits
Message-ID: <aw_lKgQ64l0hpCae@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <14c4d0f33c38d00ba567a5aa6e0ce8292e1af42b.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <14c4d0f33c38d00ba567a5aa6e0ce8292e1af42b.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:34PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Reduce table size by shrinking DT and fixed-rate clock IDs from 32 to 16
> bits, which is still plenty.

Fingers crossed ;) (Yes, we can change back anytime)

> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

