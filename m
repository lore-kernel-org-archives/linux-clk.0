Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676137;
	b=aVvWYYhFmWMmMO5swWt1Mj6YVNEYrQgSICdIARoZzPq6ZnqvXbk/l/8eytgugjYc+0hM
	 uTlStEpYR1Uee6qkkvzrd33S8PGCsoxHxRRn1XYZHV44GbtzV/rb/PZYSb24wHqieFV+p
	 9Im968zkIge6yFDcMeL/4Ucxu8bWmu/KzYIJHfMSFhYtv61T7J9HG+8hJUkOoR24eq58s
	 /qy7HHe17sugx653kP7wFYgnt0YQpiUfsm3ZdtE7G4YortmUpqyzchxk7b0qZh5FrlMOl
	 V9/jciLdJ/emG+Z3mLlqes2sqIfuwT5LP+Tf4aRg59Jx/ba2Fuc6XcvnnzwRNUmteXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=mRsFgd909ISAXHADdHQ5z6ayRfo2r2oMHFysjRFcE5roAQXnIp2ai4ubCgY5HxvV9vdM
	 FKKiIL/O8Y0EyJ9d8F5ojIE/holwjvsycwvgQ6QaZLVzbDPXmgxHomDv1WLyHNSnI+lAh
	 fnSUs6wK5xMZrxffVswtzPHlZrxBBNtKg7bud5dEjI4Zt15d1xIl9M6iLgIwY0Mji67W8
	 ov9XHpzd+MSBCNJuu24Ixv3oO4BbMhW/ZNeOxJXX9dtbxax7M3BwOgFXsA0BtVW+QwOaE
	 CfK4t6/9HesQAVaB1kuaBcztQPAqYOaAbkXgJu7+KTxRHQPvPDZMREldMIq2mjgiFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D9460A260C
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 20:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D9460A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0481b35c9so25973055ad.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 12:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676136; x=1797280936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=to5VSLRlSIYQcZVDGHT18oLwNvgF5vL2P7U3CtU89t8JK3V7jlaEY+254OZCkCaWp6
         96fydov7bnIszq5DtY94WBMH3VqdCpqhQvysrV9hbKMsqmgm0aIAS9jjJfoSsXGwIiYp
         2F1WvjoLv+M2/70z/fdZ2w2H28ymzG80IONfewv3nrnyQPLdfXckkj/3dJXM5XJbJKzT
         s8CUhUjUWNJbM8N5Pk2uVCUNspO0cev49kOKRDmf7NPun/MfE0N3UEryzfM6Ozo+zcZ2
         quNZ43d7K70xcUC96s+qhsI2ybfUtUbzBO6W1O+LELARaahFuSPPw5l2dmtyFr+cskiy
         1GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676136; x=1797280936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=pDMp+L2FIe1IlFHK8XNNbC7iRgrf6gnQzTfzRVJOvWmZBJkcqkuaBbNdHt/tm65AB0
         m8YOKKDBQHno7ZEm6vSsRNBK4C9oiuluLEDM8dvXa4SniitnouN8B/BlVkltddDlq/Ft
         +sF2SRqqCdYY/zXSE44fp8sKFWVljbNlzcdiB/O9NZk7qM7KUTcXQYtiOBcgd3TgROrw
         plrTYNxkGnVgy0TbOv/ES+rAoT+O/WKKxjtwkogLRaKmIkGqRIraTLXYvg+IKcb8zH1N
         lCS49jo5dofL5nswrab6cmOa5tQ5nr6gZtXTQM7kk3kOY7j8O5rdzA/qHloIPw41mjHB
         aSmQ==
X-Forwarded-Encrypted: i=1; AL+hErHfCdLNrogACZZUplVpQjq9DeuqElfihwCi4QIDyHDLpidFbwxOu4JVSHJKN2n4D0jtSzlc8fCEzUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwvQyBZhxeo08sRkAufMxOASHhhKotrw9pk2uJuNcw6aGkawXT
	Zaj1AEcAu2MeIi/8tDBaSubFFxqkvFe+aS/JPFr/vXu7jCz6/q4vKsOKZRWcBw==
X-Gm-Gg: AZFdTZesXF6Hr0O7eLpwfICFjU7xWz2sl5/so/TlPrXFqVRqLEePKEk0TFBtBCUYqQV
	kEmz1IwjC0XDIWcISyx5PNrV5uVUQy7vlWUglVMePA57lolfLPzm1rBkbIA1hzCa9LQuqsrIKnZ
	J2lIHdutEaG6+A+DOp6g0lusIGqKl74evHObjTTlvoBI8CKG+LlP7jDuvXZmTixag61D8HjWcnm
	v9hhesdTN7LU1qvmgA1OkdYu5HhSevunLnmqLHisC7LUi2PJ476g9OmLkRKGt45I8pPhNc2punK
	RKeI6XEg08PIkv7qrfLwcN0rAI0QFJYeZBazTJoLzl6t0dEn6grdHnp6Rfy3y6y8finL7IUAXGR
	qP+UqH8YcL98oLuqqdyY+NXzogcDemc3B2IGlQeZ0cP1LvsE6AjtsqLhRseg9BPJ49RLbEF47en
	p8Rkyk5f11MuDSFQRPpU/DCBjotDhkTfSBHNT6+brDaSMHx8oQboO0lpAoFky6N+efrG8gh+FuX
	1qXgUGTjXwCRGAK6kXgkE6CBW0ERQXvGeYXzsuX2cfYnzQdoNEGIdx0/tPi7IE+MkapkzpT5sl4
	g2fRiV+xqlJrasP/T25p+wI7E3ZZNWRCoDhnI2/t7xw+VGwcY0axcr54+E7iH2kVFVvs0qPLtAB
	6atQwmQb4narCglVdMaqof/wgaGFWvMqFyUFenz0oBJ+WcDmwyRs1OOWAfFriIhD/pZyV647GKF
	+Vvw==
X-Received: by 2002:a17:902:d2cc:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f1ba12c05dmr102631055ad.35.1796676136412;
        Mon, 07 Dec 2026 12:42:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:03 -0800
Message-ID: <20261207204207.55818-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ATH79_CLK_END counts the clocks in the dt-bindings header, which means
it has to change whenever a clock is added, but it is not part of the
ABI. Size the clock table from the IDs that the clock code uses
instead, so the define can be dropped from the header.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index d72e4e4dff97..5c366965831e 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,13 +25,15 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-static struct clk *clks[ATH79_CLK_END];
+#define ATH79_CLK_NUM	(ATH79_CLK_MDIO + 1)
+
+static struct clk *clks[ATH79_CLK_NUM];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
 	.clk_num = ARRAY_SIZE(clks),
 };
 
-static const char * const clk_names[ATH79_CLK_END] = {
+static const char * const clk_names[ATH79_CLK_NUM] = {
 	[ATH79_CLK_CPU] = "cpu",
 	[ATH79_CLK_DDR] = "ddr",
 	[ATH79_CLK_AHB] = "ahb",
-- 
2.56.1

