Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021768;
	b=GjBE0ClYlxaHR2YvyTmh0wcVYq7yKuUVGLf9IlcKcJ+BVi9RX8mZFfFLTDdwlvFX0xeP
	 ZLqbRut2gqSeJGSLWbFGlWA50UeXupvWwe3a0zVoTCtDVG5NsFxEgHdxHm8WEjsHz4uJ5
	 BYXZtLwIZLnHFZtunqUMdBNKLdMj7nyBQ0jazEVkV7Oeo9RvX2HeZKYD6/0H7LVHw/4BW
	 ysyTQVM4Al1VZq1YSqyaKFdGEQ4g7uusVfWs5iK5VZZSP2jBFqnAeZWSzy2Br58FCeDmf
	 dXCnbGLN1DIUDpiRXauc3k1hvXcDFkEx4m4iOAMg4yfYHOU+sI7s9ANCX0KNHvRT8BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021768;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GYrAEiaq9sauXK0K/NKlWrgI5GvqQHCz15tr4t5QI9I=;
	b=xKGMFIwDyZbJMmiaBmavod4ftcey9nb1gkXgSHAxZl9j7J//JXk/IEg3Nb/YUaQOnfsF
	 N0SPAhJ8coMo6qLygneiuNY9z9sNIQbexmygc7RsW9VA1On0bfwArfn/BuyfD34prLOLl
	 eyEscG62atQlqDG5OpOlY39gQ4pl3TG6IA8r4g3OjQdh2PLreBJtZXpuVPMl7EyYrk+Tt
	 WKPI43wvrG64qbdOlFKjXrgGe28X+doUtV27q1otxcY1GAfzFoWYIIW0zFcBVB1QnSC5T
	 FfU4jvCRbc833TokwndfTNab72ooutAJULMzVmqYM95K+CRSDARaK6Sg9mFJ3hd1B2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0W1axdN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35DD606A329
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0W1axdN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021768;
	b=3mPp1hsC7XDchvmoho4Z3VYoQlnHPxyC2SeTq9KzamVLN4kKlNCXt/eperFxuC1piL5q
	 H5UO0RUNxbbWtvyBRXksrVl7ogJGGs++P0m+mjKBk9AdkXgvkINz7qX/8WNDmMQVCIaBH
	 tDw78+TMS06pW92hP85qx7R3FSwlEzc7OyhjACt5Dt4TqrBWwxClaf533EfLwEUcfAoZy
	 cN5ztseQXAHF4uTk27bxZI1KW3jly59bzUhn/xg51OiScnTKj6EHWd9zWLkd6bXeqCrDq
	 p7LL/9Ou/2Z7+qKf3fWPewZRzdhlC3T2dqKG+fP/YXopzUzOOwrrCPqnZ6YXFWJjV5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GYrAEiaq9sauXK0K/NKlWrgI5GvqQHCz15tr4t5QI9I=;
	b=m28VQl12dRP/ZkCfwU4ScjHa34J+Cz/1Dt8ILKEj0thVeL559j2BEcDov32wF03kpnhJ
	 3YT4iLKOmmTe5j3IxLgkqXFGKC857q7ZDT/mMySHkMn59vCmqiuwoQtN89eCSoq4Z3kOL
	 +yeCcwSypcZ2ROmZhX4iZfUtiaI4ZYvpLaEGO1EeEoLAsIO5iqgk0RAJZF4y42O5wgR2O
	 VZepTlnTXT1XSjrV7Oa1swpa0L2d4CKO0x+AW8tPWnrdx8rFLASRh1lJ4tbpWC1I0mfW/
	 ylSLpL3WKuo9Cj7MhvvJ8M2m4yjDZLn93NjuUi9Caab8VRjQGDZTtn5RQQDJtve34dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E84EC1F01564;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021768;
	bh=GYrAEiaq9sauXK0K/NKlWrgI5GvqQHCz15tr4t5QI9I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q0W1axdNN0hVOUpxPYv/0bL+rQ6aafqHJFB+Y6thOSNZd1N+wgl3iCATfELTEs5bi
	 ziVbKnFqZXlCw2MeldcDjmwoM00yWwNpgzdHKROxyt6RX8KJLN8qLrsJSTE9pi29jW
	 q+tLLvJBUc7AEs293DYy/4FZAEt0L9y99iIbBdOjqBxeRqwFfS4LbkAk78OHlncPxJ
	 oZ3V//KCkkNQxWdHAIyX4c3qQsR5K8y5Pr8OuyV80fFnK7LoRtA0Bp7R70hLFqaKcf
	 ZQhAnorjoUpKPZYakqqMbL071Dqi9AYiJNXfUuMcFd9rQ+CBGUd+zJj6Gh+36Ht+aS
	 puSjWtRiB8p7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6985C52A7E;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:45 +0100
Subject: [PATCH RFC/RFT 02/11] clk: meson: pll: add support for fractional
 mode enable bit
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
Message-Id: <20261211-aml_pll_clock-v1-2-2c8087f6b0f1@aliel.fr>
References: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
In-Reply-To: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1451;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=0hKqE8XN4dFeNySSOQGjFkqEMXRJHzDvYuii+4V7+/U=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgpWaOueto/XveS6edi98PLssSPKAf9aqpXru0y+bm
 flkXW3oKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACZin8jIcPZP3VuBG3fOyRd+
 fXR3d2nABNtTzI9Pu82d+e7BaXulz7sZGb6eldWqfd3Dv71raQyrhPtWEe5wpdyWkomneH1Wu0x
 8xggA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Some Amlogic PLLs require an explicit enable bit to be set when the
fractional divider is used.

Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
update `meson_clk_pll_set_rate()` to set or clear it depending on
whether the calculated `frac` value is non-zero.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index c7ef84c8a23f..2caca36f7105 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -490,6 +490,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (MESON_PARM_APPLICABLE(&pll->frac)) {
 		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
 		meson_parm_write(clk->map, &pll->frac, frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
+			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
 	/* If the pll is stopped, bail out now */
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 1100bd795056..c8ca0a037413 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -24,6 +24,7 @@ struct meson_clk_pll_data {
 	struct parm en;
 	struct parm m;
 	struct parm frac;
+	struct parm frac_mode;
 	struct parm l;
 	struct parm rst;
 	struct parm current_en;

-- 
2.56.1


