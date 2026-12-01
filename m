Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141351;
	b=QK3uDMYInSC5SksZnEtmE9ptIfgdN/OkGjJ0QczjxQJ9oEIvtKQp+e9/d0tTH08bnP6l
	 9mNB2uV/35/5xBZ+LIAVHjD7tVzmbXLnCuSCrSdJvRRjfQOKidEDdm3TxFawAW05HJlke
	 ZkfsDaO91NcjF7FTKE3BePmGhNxj6R9HbQamFDwjh8TQNpBimiDIpzmW9ZVSGl3pvjrMp
	 mzRo6SGLbjmW1zbwxs3qyAvmeYY3NlU5DUKkGJ0V6IVuTJVg/YYaNxyzgreg8FH6ZbA8F
	 VzDTylpBJu/2qn6gLItc5KYcZUJMbvoWjYQw3nngRCBilUTslLzb7xwnltZBBeSArUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141351;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SIwM3Y3uc8BK/L/WSVof8W2HDYO0FxL9EH54pxYVaR4=;
	b=tk1rKoXPMBHPXQ2mj3D/sHNo58F20x+ab0TlaZRhed9MIjO+2IGPCG2UwDG4rH0sGOEQ
	 BATd6uNOHDl+gI7m4wQJDBwaPqKpl7k9kebjMJcSxaW6kEdz0pgySD0fxIUcbAJPBb4ft
	 riOxQmDfat02R0Pc4xV02R+GEDalXoJAqW1fHsPRTQKbRcbLVtDpln9ahlRrDx58hhCCC
	 PV+pUiCpOMinbkn/aHCivE65lqn5chqB/ibpFc9kHjtvyWtlmbaUpEHBZIfvCRzfcIugV
	 bHwO0SEPf/W9ZtVtLtj4+1fMfKiSdJwRTKgvqNBolUWr2cKjIonI6mr2oRSCUZIxYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwGsEW4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A458F606A31A;
	Tue,  1 Dec 2026 16:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwGsEW4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6F71F00898;
	Tue,  1 Dec 2026 16:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141350;
	bh=SIwM3Y3uc8BK/L/WSVof8W2HDYO0FxL9EH54pxYVaR4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mwGsEW4L0E8H4V+c+DacgPeFHdbW6dhfZMIv88oCeR/t8M7q5BkWkCHVQMimfRcPD
	 mKTESoM4Sz3nLoHQhqQQOdZUP2iuBIRZbGld13PvED+xSCvenBe1ae9ngDU3kE9Tx+
	 zPJn8XjHAl1YImvmyLI8Ec6PDaLNrF4DktVmm/9vV1iYHGW4ZMgJX8JX0FW3sF+sMF
	 qFM7b+kKnbb/AC+eO3qC5/3E20XM2V2cKTLkU8QBPQ00SdiHDYCJaONLSZNwF+u99s
	 gpQD9LpmOgMrAdZqSMTFkfjS1Oxpz3MDIKCY936Vva2KC2AVCvZZiKY/CAMIB6Jphm
	 ayEKwgz+V3G4Q==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Felix Fietkau <nbd@nbd.name>, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
Subject: Re: [PATCH v17 0/8] clk: add support for Airoha AN7583 clock
Message-Id: <179614127789.410917.17580060771652380588.b4-ty@b4>
Date: Tue, 01 Dec 2026 11:07:57 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1367; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=NEeH5vPXXSTcxgqayDz1NB2qfmOGA9rBDNH9aINMMEk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5Psp8FMswdHPR4Hdb17j40oKU2jXeaVWOmU/EWibLe
 jNbLpjaUcrCIMbFICumyLIk16ggInWV7b07miwwc1iZQIYwcHEKwESSIxkZJs5ZaLLjhfIeDl3u
 cJmXbNG3ZL9+yvcouKf+IKrA4pOjA8MfzlVpJxlPi+ybxnB+V334YyvDx3p562VePvrgfOdq3SE
 ZDgA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Mon, 30 Nov 2026 19:12:45 +0100, Christian Marangi wrote:
> clk: add support for Airoha AN7583 clock
> 
> This small series introduce some cleanup and support for
> clock and reset of Airoha AN7583.
> 
> The implementation is similar to EN7581 but AN7583 introduce
> new reset and more clock divisor support.
> 
> [...]

Applied, thanks!

[1/8] dt-bindings: clock: airoha: Document support for AN7583 clock
      https://git.kernel.org/clk/linux/c/36c8a4a41e94
[2/8] clk: en7523: use devm variant for clk_hw_register and fixed clock
      https://git.kernel.org/clk/linux/c/be847df3ce3e
[3/8] clk: en7523: don't call PCI clk OPs for early unprepare
      https://git.kernel.org/clk/linux/c/eec81142537b
[4/8] clk: en7523: protect concurrent access to reset and PCI register
      https://git.kernel.org/clk/linux/c/786f917543c4
[5/8] clk: en7523: convert to full clk_hw implementation for en7581
      https://git.kernel.org/clk/linux/c/c19d882f1f40
[6/8] clk: en7523: add support for .set_rate for en7581
      https://git.kernel.org/clk/linux/c/5411cfbdcd66
[7/8] clk: en7523: generalize register clocks function
      https://git.kernel.org/clk/linux/c/46a1fa112106
[8/8] clk: en7523: add support for Airoha AN7583 clock
      https://git.kernel.org/clk/linux/c/57ea10cca339

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

