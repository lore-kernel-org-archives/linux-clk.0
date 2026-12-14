Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242634;
	b=oBDpBwpdyeiQU0aYz2yC2HW/Dm2otIv5KUnHwgge0qRq9sRkt5dHaC5zHuKT27ADJuHX
	 CDLI911BHk/qGh7RiUSEwwQDq+t7ts8L+AWigepltTkgtDSia3DFSX4OWlzgcUWGxOsWA
	 ISluyZpAmaCfO213iEWe4QYHJNoG5NKTP2HFNct17/kg0Pv/H9HsJguJCbXHIY23Xe6zJ
	 L4yp+xRRmBxudQkWEZDQsWAPT4mFNz/uFhFeoIE3CHtt20uIhAanUNzJs3OtZTO7MmgZN
	 phQMw+5yPTTIrSmW9O9o+JNQSj5Z8l9//vS4FOoNiNwwHFTPw9gk+Lau0oVltVHX/bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242634;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1sn52Sq8xPa55aKN81stGnlpa7O9jIL/tKlLkha26RM=;
	b=f6/XXNqCLz4E9BHbCjxHm64XBNfiJTaEdQ4U5sfbSuwhptXzSsnLcgDO4MeZ42XdpUY7
	 tLUqFC8LQu3uB2ReRBR10q7mLksR53Q3uTK1NXpQ2Ysr4UJadpAYKr+j+4QwPWdUcCO3I
	 TNrLGqT3JPzLsakWTNmnYcoZrvhFQEi1rC6aK1hHDFEME8m8K+WgGr60vHFVPibXjzZD+
	 OzEvt6VvRVwxT427+a4aUlT2BHgEWuCedxLrIvp/J6O+GQHSCVic8JHizZsR0tISpLNRY
	 bmix+E8az/LRJou1WSNvYG53YOC/30tfrj9j/6moAt5md7JvA2i3HO6Iv7A0HJwTlKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4+mGGWC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BCC606A32D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 10:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4+mGGWC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242634;
	b=IrxlZX6NmjdE5zSykjHO72Af08IrkMhedvbGnIJTCz1nB4Smz8DWy4RUDmBDoupkSvPr
	 xCLiTUXvXVxplbvj9sikM4GDlFMbAtpeMOteEzElV8Up//1VL4vHuDh+IuRIUATuOkE7b
	 U37kRB8O3PcOMuaRskE8cpxIXjkyyVZaY+FdHuazWxksNktNTsBPfXhwxgZj0Kip+p5Rr
	 ZGgn4Yx9ZMswgP+6Apbty86Ge3nYBVmp1HjVoGsx+lzOJ7a85LvQXHa2v6XpCbmT0wegO
	 FQu6K/OUBEsNTkoklaGdlBTBNMvQlFUZzhoXovdLG7hGdISNAVoBIP21ZAY/AbmkCTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242634;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1sn52Sq8xPa55aKN81stGnlpa7O9jIL/tKlLkha26RM=;
	b=MMNsjdItTc+hc8C9+shku7uDOO0pdHCHSV0e5Uy7ZwqORrXjmYGR37iBvihxut0P+7Rl
	 j6q6+3cWqxwt3pK9q9Ep4x3d1L+t6wjBEuwGqSHDHVNOJSssyEJuuDHCkW8CuADjFZ0zT
	 V+BMD2ygr6LKq+7wO485/eG9JtpKR+YAQvL/WVIrdH4w1AJqmtAPkWuErfbv/xw8r4/pL
	 HMB6MjulHTpF0EPEb8kKWmFj8Ej+9O6ip4t3nQt15e4oTIkilGhnw+5hlUqEANvTBNewf
	 aseVhhOqjVQ840pV27QGMEPN1A7JOJHcqOEfmlHOkkVeA1fvyjXIrG3IXZQPyy1tc7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6ED9C1F01568;
	Mon, 14 Dec 2026 10:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242633;
	bh=1sn52Sq8xPa55aKN81stGnlpa7O9jIL/tKlLkha26RM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=A4+mGGWC/xvIc3ShU1nqTq8/uRekZcYCes7VVCdWj1K23VOj/pdrYH7+p+4YxNp+R
	 5AVf7Qq/p1bIZb1vBgOrekUtR8tP9W/g8seZh7hTmaFOxHmf4N5qBZ6BgguXNuCx37
	 duyBSUFVNJ/KDm52GO7PwmPfcd+bGU54JyuGEXou7Hwkpr0FZKxwlXZzmeU6aKT5+N
	 QC7BHgmTKYju4zJovDkEh9HFVGrSMu/e2oY5CARfugb9vdaSvBWxZ0Z0ZuLjCxMZnL
	 dqQuw7HIsXoykeVDuZ4v/kLZb1pV36X1P5x4EaZXe6AuPNwxeKfyDWdP+9XZe81BTc
	 f8pTNkiJcjTuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C383C53AD0;
	Mon, 14 Dec 2026 10:03:52 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v3 0/2] clk: qcom: dispcc-sm8550: fix the MDP RCG parking
 regression
Date: Mon, 14 Dec 2026 18:03:49 +0800
Message-Id: <20261214-b4-rcg-v3-v3-0-0266a86b4df6@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MyQmAMBAF0FaGf3bALG5pRTy4jDoXlQREkPQu+
 Ap4L5JElYRAL6LcmvQ8EMgVhHkfj01YFwSCLW1trPE8eY7zxrdj572RqunarnIoCFeUVZ//6oe
 cP4hS6EdbAAAA
X-Change-ID: 20261214-b4-rcg-v3-3441e5798953
To: sboyd@kernel.org, andersson@kernel.org
Cc: linux-clk@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242631; l=1363;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=xBW1kw8snyL4590HCccXPoxCSIKrg5/Y/QE1Sdwhdqk=;
 b=vsgWxoqXJjDbwtOGAzRLEI0FWvwtNPu6PS9tYvNYuJHucLQ+U2GRuFMYLz5i248uZxki+ALCl
 e2zI/8om1vWD76UzhjAIVtUPhLlDxdqzqTzGm8FBdBV+/t/Wx+m/HGu
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com

The applied dispcc-sm8550 change switched disp_cc_mdss_mdp_clk_src to
clk_rcg2_shared_no_init_park_ops to silence the init-time "RCG did not
turn on" message.  That leaves the RCG running from disp_cc_pll0 while
the clock is not marked enabled; if the display driver probes after
late_initcall_sync, clk_disable_unused_subtree() can disable and reset
the PLL, and powering on mdss_gdsc later wedges the GDSC.

Revert that change to restore the safe parking behavior, and quiet the
expected init-time force-enable timeout in clk-rcg2 so the boot log
stays clean without leaving the RCG unparked.

v1 (db2fdc637d82) is already in the Qualcomm clock tree; v2 was a
duplicate of v1 and was withdrawn in the thread, so this is the actual
follow-up.

Changes in v3:
- Fix the regression reported for v1/v2: park the RCG again and only
  quiet the init-time timeout.

---
Yong Zhang (2):
      Revert "clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe"
      clk: qcom: clk-rcg2: quiet the init-time force-enable timeout

 drivers/clk/qcom/clk-rcg2.c      | 22 +++++++++++++++-------
 drivers/clk/qcom/dispcc-sm8550.c |  2 +-
 2 files changed, 16 insertions(+), 8 deletions(-)
---
base-commit: ae50c181b7c7be8ba8a83ff67ac00ecb749f658f
change-id: 20261214-b4-rcg-v3-3441e5798953

Best regards,
-- 
Yong Zhang <zy349931@163.com>


