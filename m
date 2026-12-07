Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685607;
	b=H1MX81uJE2rb4rTu6JwFM1UDh5si3q7xSZjHEiA+i7N94tnlLcttuGJaD2tZQx8VTUn9
	 rhlm7x0knU66R6Q4dGT+A2ngRlIhd7AUxfjN+6AXHxB15awKaXyXGaB7tt/C/4PqI6UBA
	 T9rJu96XeE/Cs12mfNt3XHqtCPXG0IQk/d8JmI9KrhDJYKwRWUIFifpGt1/yqxUk5/LlL
	 N/E5iBOmOf+31sQqC0naoSHh+8JPLI69fOXr++N95k5p2tKgQuc+o+yZwBIn3b65cgred
	 GLkI9WmZvqe/sPGS3jNJIPNdXJgJRWkD43djm5IY0Uea3fAK3swZUYQYUh/XcZsvlcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685607;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M+o+VscvbXjp8MaondezWxHO3EQs2SQGVNRNgaIEfrw=;
	b=4L08qKZTpFNgERNXSAKvd1GKgB1EJeU/p8TtmdYnfW+Wh7XbBypg3CRgwyJougNm6uII
	 FLFZlWgk/acYX5kEcBXEUdKpopfcKB7GtJCwu8isjSI84qPzo7l5Dp59dR8Zw5o8T7d6d
	 TAG08o2wgvym8Bb4YmBaPkniHI89849qIqSbcIuIPMDycRnki5lH+nzrXb0Wvi2c1pTnH
	 VXj8+1ctf6AV9G6S6w4PYw4XjH12K7xv5U0MR5xrL9bTy0s2O1/kao+9WUEZ5I8awzteB
	 0fYyCbupl4da2U5rfgTYC8Po09J/+9OIfPxoZCiGm5nwWzdxg+mtVT9EOEiBuUD7iUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuxZwRKN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423E6606A31D;
	Mon,  7 Dec 2026 23:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuxZwRKN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D061F00936;
	Mon,  7 Dec 2026 23:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685607;
	bh=M+o+VscvbXjp8MaondezWxHO3EQs2SQGVNRNgaIEfrw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JuxZwRKNwGcfRhPHEedzKNxhn9Mk0o7rQZ6aqQdwfBrghI7RjhhZ7fJgKRbuu/lso
	 2p6p6OAbtyiMl2XwvOHyDb27VSOyqDlRBq82ZURWvG3/RFYF11drfRHlltrTQX5s01
	 XcN4jjSUnBPvyHn94cTYD6t7TGPOVTs7qsjH56r1Tx7VbvsTlwCEsZPQiJ6OVYX8R5
	 1SHxgZx05vfF4cLaS+qRpGG44tUC7Yqa/oz/WpBMQ7ZvyL8ANZwT7+XEvDpWlnXQIU
	 mLg705T6GCbUQVGHrSxQO6vzUxSCkpR3FqreawAyOc/bYQf0/XiaaUK5Ky3RMEC409
	 3b9+L+3LWRB9Q==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Weidong Wang <weidongw@illinois.edu>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261207-kbug-l1923-v2-1-a657839e5e7a@illinois.edu>
References: <20261207-kbug-l1923-v2-1-a657839e5e7a@illinois.edu>
Subject: Re: [PATCH v2] clk: vt8500: Return the error from
 vtwm_pll_determine_rate()
Message-Id: <179668544406.43109.8551781505687519215.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:17:24 -0500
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=371; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=/LvVwPtwnXznEJ9WuMHjP0vzXDwvkfiziB8qvgnK5bg=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLF7ZUe3HhitUPX3rdgyY+VRz9NLdvQO1Xp9bxdc+5+T
 NNyVvp4vKOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJLM9lZJi0Lu+ygcDnZ50y
 y/foavKfX5P513TF4isLTG/OqtPZ/9eC4X+xZvK63z+q7L4WmdfcK7vDtLps7cnE46J/3mU+k1z
 xL5sdAA==
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Mon, 07 Dec 2026 16:48:06 -0600, Weidong Wang wrote:
> clk: vt8500: Return the error from vtwm_pll_determine_rate()

Note: I updated the commit message slightly.

Applied, thanks!

[1/1] clk: vt8500: Return the error from vtwm_pll_determine_rate()
      https://git.kernel.org/clk/linux/c/fb1b42352b48

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

