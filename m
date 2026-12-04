Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343468;
	b=pDZLqkkQB1rgkqVd92x/Lb37nVEMtQHtPhifK+a8tpdQ7mcckOGgBzO4ywdHNbIfiw0d
	 XOiHZV01YHFEn8RLagWLgBWXoBJnvIwIpgpYkUaHXLiNOgwK+nmFGk8GUg2JpN6op7lD5
	 F2hzFJSAMVW/Hi+xLD+JL+mBMg8rnzPozw6t6c+rL6IFqNxi4Np9KrPHXxsyPEfbpcvGm
	 xxf2UyuOfrXDiNJf9tAo2GCVWV6siOx8To+ZW2YvZIzpe42HopujqHWZ0i/3UVm9oDDNa
	 QKyypBGqfoj5sWvzNKYXMYHiA6e1+1EvyCzzIMPZU+wt96YavVUyWkyqIb5UazTZSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343468;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=9UFWeAKRx4/gnJQmPei9RWS7t6vaDuHcaYJmIs+UTEE=;
	b=VbfI0W1c9SXL7xmrggBiwS25caTsLBYrsF3ziOa5SPmDqIStxI8CeSsVS4qgDZunGEju
	 MXuyoqa/P1v+2WE+GxcwoY5asIR35VvgZQAXitAyhjij2VpBp9GI4gK5Jw3rRY4i2Ug4Q
	 BAppSaVKS9X55UJpzn1vhSfVgclwEj+pe2DJsGLiJLWvl2yjmKL819ttY1E2EmVU7KAg/
	 5cKh1Nuf8rVyT4Vo9+H1xhJXBrV9bJSbbh8guOOCQ6/ekqf5/Y9WetSIfjkkC4hh6Rjqq
	 ojuSBfwxka65zV+p7/LxYgZO173aKrxKbTqFdVpS/EVOQ7Sd/MqzOR2jzzbU48Zr6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=bJcu4OIw;
	arc=none smtp.remote-ip=91.218.175.248
Received: from mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4671D606A32D
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 00:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4671D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=bJcu4OIw
X-Envelope-To: linux-clk@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LfSV0qQNija+3fqtwhEPvv8ZI6hksmeMy+jN+qOHhPc=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343465; v=1; x=1796948265;
 b=bJcu4OIwSqD1DvXwu3/+dVpvvaSEF8/609/3IvYKGd9GMW5nvWAgNl7rEXY9a50P1Z1k5HW8
 5FLPBWYt50wzocyKQ2hsU00pvSSQA+Tm/VU3VLovNN8INNlLyldeOyxUTl+sBBt6lQCp0I1cHdD
 1i9rWFMoggveglamn63fc6C6Z37vFu1K65htynZCkquow2sA2fv6+dxjWJNcp/XKHVJ3/B/3Hnx
 sRFDCGLmIx0m6aan+MdUaChUfBQbgiLbW2sXr8lvhsuw1zTah+aqrVS04acrmUwc8wkiQzr1U7t
 MbCXuWmGGwPcYvG1owJ1b21MUZhJO3R1jjRLqPofuAX+g==
X-Envelope-To: linux-clk@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 63d03206d27dac6b;
	Fri, 04 Dec 2026 00:17:45 +0000
X-Mizu-Trace-ID: 63d03206d27dac6b
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 08/11] clk: starfive: jh7100: Assign .num_reg before
 accessing .reg
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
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
Date: Thu, 03 Dec 2026 16:15:46 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-8-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

reg[] is annotated with __counted_by(num_reg), but
clk_starfive_jh7100_probe() does not set num_reg. The count stays zero
with Clang 20 and 21, where devm_kzalloc_flex() does not set it, and on
v6.14 to v7.3, which use devm_kzalloc(). With __counted_by enabled,
CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
probe trap.

Set num_reg as the other jh71x0 drivers do.

Found by an LLM-assisted check of __counted_by users.

Fixes: 838c0a41d7ed ("clk: starfive: Make _clk_get become a common helper function")
Cc: <stable@vger.kernel.org> # 6.14.x
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/starfive/clk-starfive-jh7100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/starfive/clk-starfive-jh7100.c b/drivers/clk/starfive/clk-starfive-jh7100.c
index 079da88ec66cf..c16343a41b21c 100644
--- a/drivers/clk/starfive/clk-starfive-jh7100.c
+++ b/drivers/clk/starfive/clk-starfive-jh7100.c
@@ -291,6 +291,7 @@ static int __init clk_starfive_jh7100_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	spin_lock_init(&priv->rmw_lock);
+	priv->num_reg = JH7100_CLK_PLL0_OUT;
 	priv->dev = &pdev->dev;
 	priv->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(priv->base))

-- 
2.56.0

