Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008539;
	b=sW6kmqta0H7HFQngelEAXiphtr9hL9XsKdEg3xyzPZ0qntFUA6UgwIf9rnDAhv0LoU5j
	 LwMcXBQbPQpYmYMLXFEGlFOViEozfZYcmqtMzypCqgc4WvJykBMvKu+acRPgUNe9CG+El
	 X3vZYx7PMcTVNEq3ovK8AHjmgVHmKOjqvgJct8hRBmCFvon5MWviWpE9itXF95iWcUwp0
	 ZXcIMv6auni6xq4UEe/Uj9uWkuwyQ9DxAK3GFMFzOrwSnZe9dYA6jNb2plQVTYYn/57UI
	 CnfKurMRJiYWoqyq3aLP/WMIw8YemN0hoj+2cwkcC1uzmaqx87bQ3DHthtpTjMKOt0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008539;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DdUC9rUQMjvY/1tIlzsnwDSu0QG6V6GW25pIp17roDM=;
	b=mR5TzT4kBMsWqI2YmhdFMNgcmyGQrKwCT9cF9g4bbJAR+Wlk6//mbAw+S8hMAJLljyt+
	 DsJEtUSLeDajMiByfV2qPaEV37WTtoxaQbOrTouYyUdLzmaCOgXTeE3F+cXp78slDxYJN
	 NhKdaEcLWHHsxow2xnq76euVwtZggeKYfZWKFns9QDPKeH3ta4H2XF2E87Hyeixj5xAwu
	 vtI2Asgyuz5pXNfLQNpzz+lHQyu1UYRfVD1/5MHhVS/oRBz0BXJCFUR/c2hrMTQMlfPKm
	 hsSR0A+vkPxPk8LmU3nes3O356UF4ysAmwx/Ezq88wC67FLAcMarIYjT/KXlBhLMV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhOr2g3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5FF606A325
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 17:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhOr2g3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518861F01569;
	Fri, 11 Dec 2026 17:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008539;
	bh=DdUC9rUQMjvY/1tIlzsnwDSu0QG6V6GW25pIp17roDM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HhOr2g3bGsCEPNXC34iNoSK+9rT8qXhwDYCvPxvdQ6ld4gXbuBK3YsT64awV/qhmH
	 1MT8mXjz6ytRBdMnlZ9bU3W5d8Di/g9BET1nl15hbZw/aBJRQLaPUcQcY/HpfZen3K
	 g5U0Wh2MuDxaCZRsGCTD29ofw2HVM32RMvHrBrUvwyD8Ye1Oku3oNwr+Vhf/TB75Zv
	 aT6ScyK63iU61ebmWg41UOxr6TzaUkzgBnMKVFipcHyqq4zSvlP768aauQkHiZEXJQ
	 YBjF/2v/SxpgaI1/8LsduAtDUtSof1i/1RCF10UbuG/y2Wf/9FrdxmDFTBwlml0rhI
	 CvhahZGkLWBag==
From: Brian Masney <masneyb@kernel.org>
To: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 nobuhiro.iwamatsu.x90@mail.toshiba, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210125250.181888-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210125250.181888-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2] clk: visconti: Fix potential use-after-free of
 provider data
Message-Id: <179700852565.65042.15111478485027568622.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:02:05 -0500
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
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=323; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=8Ne17cpNQx2s8kA4MdeIWdO2pv5vkqJAAVOiL2Qohv0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJldKY8YSwzTOS6++td0IKoF/rimy9mXp4TUHB/knLDX
 pdfkiZSHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEwk9RPD/9DqJ5M4Bcq2vE5V
 KJaNy5icw2h24Wj28rBeE434O0qGaQz/I89wG7X0zfC9usm8ysbeUHlCZfRTo23X7N6pXHGaP8O
 fDQA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Thu, 10 Dec 2026 20:52:50 +0800, Guangshuo Li wrote:
> clk: visconti: Fix potential use-after-free of provider data

Applied, thanks!

[1/1] clk: visconti: Fix potential use-after-free of provider data
      https://git.kernel.org/clk/linux/c/fad2487c7d7e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

