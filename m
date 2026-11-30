Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059042;
	b=R7FB7yoNfSUX8Ic3fPVrSa3fri0PqSZfRlRDRk/Fnh4sJ/4eQe8q3spUKnU1q5Q5UK0a
	 opoMMeH8N6zJGndrMoM+8J1IYYB0okcJWuw5HqPX9rZB4kM6ZwXXCo3naV9BrgVVgq0da
	 wC3UxmaUZBaeuklxp1wLUxJXXzn8V0NCL6rPswKDgdSYb0UAEZUXWcaiyRhLjOsq2iV1S
	 FDqOszW1iejY070TDFIQi1sRVHL7lRz7m0YpPQ/5avT7NbJIjL/gINQMLgjAdIC5pEaMT
	 YwrIdmqfgc8L0lp7m94m1K5R/IhUNQyqaIZx0ecmI0hvSH50eDXxb7da06Eo8ykVbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059042;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Th7BaYPgN+J6Cpd4kirm/pbEhtf2s1JkBU6Lw4B8tf4=;
	b=2mEfXvXh7LxmI07vufBLGGvj9MIR2cjqHSaI2Ep9DL+04bilzeMTM/Mf4VUMzPc+XF1l
	 fNuW/1CB/zFLnc7IU6SpIOekG3BM+PCJPCEt4nSOJM/84nRSjc26I2MSSpsZ1xLapttOk
	 uDnMulRiVydu6tq7vCrDiWicu/b74m4cylsbz/ZnIowWJsvzBPxvTgq8d2pLxVfLXy2Mp
	 2lEsMPJjqyYcnpDsTO12oLghpCrFY7Rv5NKDkDMrktLmzSPBSjp9v6fDoaxpye4MuYDUV
	 1UepeL5Hvp9mByMKaKV2DrTb0VBjKve7+kTx3X36uZXBk3aRo/x9uuM3Wz5HACzOOWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2ElHjh0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F1E606A333;
	Mon, 30 Nov 2026 17:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2ElHjh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 610861F0089C;
	Mon, 30 Nov 2026 17:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059041;
	bh=Th7BaYPgN+J6Cpd4kirm/pbEhtf2s1JkBU6Lw4B8tf4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=f2ElHjh070jsaHwQQdx9A1M8AyBEzKgRRAZRs1Wc6L+3pdKgIOuyy+gcqxfdbRpt7
	 YtaTYd1HXrlIjynM3wXGTinTtVDfiJ0iNAFnvteBTUgFTZpQH6IBfuV+zqHqc9dIFO
	 EkmOUFjwT6O9mU/bR19L8dQoauxAKzxJkwLWihpLzL81Gigp3daFrJn/POWArYzGUA
	 8b4FRJK8/61HZJ4y6QIemMuU40Nd1hT0Xmn1t3TPoVlbb3SKOqAwnIP+k0tXcPPfi0
	 ZRisI6eCL4I0/DhyGu43sf/uGD8aA0kWJVILkNsZmm6OZbsdV1uf5X3gON4sLueInq
	 TGswU/VpFq85Q==
From: Brian Masney <masneyb@kernel.org>
To: sboyd@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, andrea.porta@suse.com, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261130123449.72565-1-hppiscas@163.com>
References: <20261130123449.72565-1-hppiscas@163.com>
Subject: Re: [PATCH] clk: rp1: select REGMAP_MMIO
Message-Id: <179605902257.299249.12982868329205070569.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:17:02 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=259; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=Q+m2nbsoh1Uo+WkqBvB+vdgour3HXjM3bsu6LLDz4D4=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5189ii94V2LS76cono7qzQY/XzRA5ydr11PDPyTfOm
 8VulHxi6ChlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiyucZ/gqnzfP9d7m4OqBu
 WwnHlvOZ2h6uvq5VQfKhgWtbtXa26TL8r1m/Oen98TfHeqSTElfVRkm3TSifnHdGQWCJ3OU/Mml
 5nAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Mon, 30 Nov 2026 20:34:49 +0800, Pengpeng Hou wrote:
> clk: rp1: select REGMAP_MMIO

Applied, thanks!

[1/1] clk: rp1: select REGMAP_MMIO
      https://git.kernel.org/clk/linux/c/7c2e093783c5

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

