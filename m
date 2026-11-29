Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980575;
	b=zCYahvJ3srKJcQ78H6K1n67/OK9CSxTpWHUdVtLlFRKyfjHGAkluui6OuHlmxwDzGeJN
	 ZNdwnONCozyIT9fzIJPAmya6UtkAH8wPS3W+M0z/wVb9gZ8btqcwZur/k01oDOLWAmCzr
	 Cp4XOCZQvcxbayB926Gt0CtfnC6WVOUbZJWj1+Q1NM/v4BrgxL61md1HTkNLy4lmu5GzD
	 e5Du5NIP8vLq+RSAXU0mujr8aQEEpcr73pluxfe8jRHs1FxjCa4Bb5D1GqTmCR2hUKx31
	 UUZoBU5XmUiKMAJMu7hMTRAfIih3+XiQ2a73bZQJA/JzAUole8BVeJPe4XwXzDyNrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8zxzFtkk9VDGLfGZnzirANJNBwq+fRWfQc7N+NDt4Wg=;
	b=bReoer0jfvkDwGzRi8+Wc5oDxjSDCGKdFLf3JaRwWEK6IvbsiN5zACeS64uO2sfyYCGt
	 /OXriC573t5ZUj8tk86N0JysbyePOX8irOwobyd1NVxKtXP2hTWeeIm1FR+vPHBumSt8i
	 St1smVyasPWbijw0JaQyqe3HjOMpESU7tVWMEc/obn2Bd4JEa8h06wDfpVJDR/N11fyfg
	 ttZHA2nogXPmpOCwb8Pk6rkdURAFTvoOT8nEvtaYg4T+KsceqeUL6TLdEGUjvNFiWe8VY
	 wBE2Gl4sCUt+3aUwshMuI0CpxeINvEU5thS6RckvdOpxN9wVJPyE3291/3HlJtBdBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vq/PMtWR";
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F7F606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F7F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq/PMtWR
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso9395398e87.0
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 11:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980573; x=1796585373; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zxzFtkk9VDGLfGZnzirANJNBwq+fRWfQc7N+NDt4Wg=;
        b=Vq/PMtWR3ajuyZIRv9wT7RY6eO6HuJLE21II2pUm9vmj9DIUpInarnYtB0OWh3evE0
         rp0xIWhn3hm+JNy3nZZ+BOWLPhbJ+G7WMHxcpneI8vQnhORz4Vlq6SpHngBWpxoA/WBh
         441gYrg4xkOcPmurXK/HN+d4/uFu+6FUCEEfTA3n/uHCaA8u2ImRD1+jpSWIxRl84cWB
         nGVj9g07aAk+67PHeTiy9inkAo5/RfY1DkBbPTIX16wrIuTT7lzp8sHHCRIFFo7eqvEl
         9UOd14yRhrHd8fWKKACktL45O0BqUY1VurqUtowXZ5kQ13EIxUmOmK0RtXOKqUFUezpc
         coRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980573; x=1796585373;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zxzFtkk9VDGLfGZnzirANJNBwq+fRWfQc7N+NDt4Wg=;
        b=yFxY4jjXD72l2Olr4290fx/9vBmTykxsb6iW8GymY0fZsXYFjF4qW46NMK4SUOv6Y0
         Vgjo5J5A49e8Ma9NXUPPUWOyuiZUQ1G+LY7C6EyXgwdVdvvihUks0ddRzI7Gacmk31MM
         L9ejDJocGWTBZy64CiP6L9Ln4Igv1UQtghDG8rvv0VaQJ7L+gsle4ncM7NitxEFbF4dN
         Z5CJOVUDFh3fYmjnnzQz1nIhPxiBF/o5sQKWwHZjHmKcMHkhrQPBNZVL7yTLoVHbbWMt
         wfGwgCiZmeagSZTL175rsdWlUGxG5xqbljtkbScIlEbEigetJ4/42L3JEr9WHB9P6Rnj
         0Zww==
X-Gm-Message-State: APuU4Z8vy/DKgO2JvBhJd1xu1RnMNJNUfEn3OVyey/uHSo+FyL8oLV5s
	UTbl5VmXFvv+EPs8OimgHlu1zi7tBh6c12edUsFsL2B85sTV2gLHO6iAg30R0XFb
X-Gm-Gg: AZFdTZfmJtOYmH/jEubto4MtwYtlKLOWKbFHEJKMMCSPq6eLzWeLklUo8UHtJ0s/Hr9
	VuF7Dwqi3xI31Vsg24hhc0jvj7bW1Y5S0R6SDYraDYUNyG54IIJmzWQ/M9wVn7uieLkIcS4fYca
	Rqbiqze2rzQCs4ofO6Fg/WpuuDN5y51LkETp9UBQZcOlRwVcB4dl4V//NSMYgFQZxUY16GChqwp
	Rp946VMehoeqiOUCMripV0X/cbrHWNT+X1JRE0H1Q7rB8lEeDwRQGbI4t1NfiXFZPq5dQpSJuq1
	9i5EW4QEb7FvcdM0eLRi7bVDv0tYiFr2sETpi+cAZFN2fBgQMawWdXUA7ug6vemFINGJnUqSBV6
	JTZ3LJyiYsGLOCmZCqBwBqZOyv2o1kyJtxLUT5BXTF8Nb30sSqA+TtxOZLO4gn99yhwozR6M6js
	SX8ysFE3aEXxuOKYmsW1ZBTBI2ZxDLe9V+4QUm3hKiWn3tFBohGxxZ6c9fiOzRp2Wv4ndQNRuzr
	HANz8i9tuFchLOIJsO4gwh2UI6F/JjwORe/rMhc8NeiCyZVKFj+iFwxz47sz0cmQftkhJ6bHO11
	hKMmjYNG/B+8PsrZFs2/6FzrY6IB4w==
X-Received: by 2002:a05:6512:23a9:b0:5c1:57bf:e7f7 with SMTP id 2adb3069b0e04-5c1bc716f8bmr9998097e87.1.1795980572541;
        Sun, 29 Nov 2026 11:29:32 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:32 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Michal Simek <michal.simek@amd.com>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: zynq: Check CPU_2X gate registration before enabling it
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

During early Zynq boot, of_clk_init() invokes zynq_clk_setup() for the
enabled xlnx,ps7-clkc node. If CPU_2X gate registration fails, for
example on allocation failure, clk_register_gate() returns an error
pointer. clk_prepare_enable() passes it to clk_prepare(), which
dereferences it before the driver's registration check can report the
failure.

Check the CPU_2X registration result before enabling the gate. Keep
the early enable for a valid gate and let the existing registration
check report a failed gate before the clock provider is published.

Static control-flow review, an
ARM multi_v7_defconfig build of drivers/clk/zynq/, git diff --check,
and checkpatch.pl passed. Runtime and hardware reproduction were not
performed.

Fixes: 3dccfecdb867 ("clk: zynq: Force CPU_2X clock to be ungated")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/zynq/clkc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/zynq/clkc.c b/drivers/clk/zynq/clkc.c
index 777187744f4e5..2464abb2dc831 100644
--- a/drivers/clk/zynq/clkc.c
+++ b/drivers/clk/zynq/clkc.c
@@ -305,7 +305,8 @@ static void __init zynq_clk_setup(struct device_node *np)
 	clks[cpu_2x] = clk_register_gate(NULL, clk_output_name[cpu_2x],
 			"cpu_2x_div", CLK_IGNORE_UNUSED, SLCR_ARM_CLK_CTRL,
 			26, 0, &armclk_lock);
-	clk_prepare_enable(clks[cpu_2x]);
+	if (!IS_ERR(clks[cpu_2x]))
+		clk_prepare_enable(clks[cpu_2x]);
 
 	clk_register_fixed_factor(NULL, "cpu_1x_div", "cpu_div", 0, 1,
 			4 + 2 * tmp);
-- 
2.34.1
