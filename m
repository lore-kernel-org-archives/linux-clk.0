Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807533;
	b=kNKsWD3rbc6I+WWEeDRmsalrqekSp5G1w3MkXXcmk6iR0Y+LlCv68vq5yvv6Pu6SuMmo
	 yld4Juyv+cTHrOp7H0DuSH2jACf1JIgYfSUI05c+hlkNkAbOtUUw+sRuCGi6FtqN9EyAP
	 UPCv462WvuAq2CSf/ZKS1F1/Fqx3U5/08kqQ2E5GfghToMvNpBoleWqA2eJJ/HkQVsS69
	 2LFuP51R872XBrvADXYTsoq2PsCURkdWis+P/C3w0XWkYFwMb/sKu1gst6YplL4BKrunG
	 XLdeRvZecLbLlXPmiRwfyPvdV4TkjzI13zjdolcfI/VvvheGPL5Uwwc5vFyqMmNeE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJlmS8P7Y2Tyt0V1jX9gud4XfptnWgrmug0af1hOkEI=;
	b=i2d1KOgq2xLePv0AhQWsjuBQvC8rSrPy/TvPrepyP8j0PMgAm7FHT6ahgna7vgX3zcH5
	 3hDehuaUTcjgGioArRnVnGOBa5jXf1kepj317WbwzSTAqqh2C/SEDAT4uJKCbGfmln3+x
	 THuejTFr1K4IlrLF5cI8BaVNv326N1tHI1BrAQKX99og47d2yQ8zKK6Kyt/+PX7dr9uOE
	 msYiF93i35rhc3dClmNGPzgpQ92bGPffHFGURLowU3sVZFhCWuamL/lVzNtHi73yMLKEo
	 Vt5mFhPjsMp/S2G4p43kYRBB25aWGVr51FDjpuhf2QKusLvTqhLKoQy52etgtd0dtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIuc0ZBB;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9058606A31A
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9058606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIuc0ZBB
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f712c0186cso4097055ad.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 14:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807532; x=1798412332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJlmS8P7Y2Tyt0V1jX9gud4XfptnWgrmug0af1hOkEI=;
        b=SIuc0ZBBuRhl6JOgqJyZpWFp/p9gQCPUqkkpqRU1IqUDdM8ie9TXx154+Jb6woH0jx
         Ah0Iw91nZ5t/JgVjOHuDlxk+q8BgBii7QJ3ZShyI6y4Euc4kPWu0IKW39Ijss9i+C8mE
         RwBLLXQK7ksHsQFrQsjicytYhYoHjT7D2eXgN5OJtztA76eeKEVOGBP9hwBs7SGdhITS
         99Txx65h5kyYdOToLebIWa6jaciSQD9F8dLKSh33rKJvLA4ZKeOVmk12VPA2aOIeyLy4
         J5HuwxmAijKr0gB1qoNd19lq1wUt/0etTMCdv9bi/atWaWfGkwx7vJ5uJLty3fvIztaT
         ZPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807532; x=1798412332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJlmS8P7Y2Tyt0V1jX9gud4XfptnWgrmug0af1hOkEI=;
        b=RgTC3IUivl4B9y4peGMcwD8YkI6OTwfZreWxHQzoSN10VlJEpDGqhJ6v+ffeTuNOWH
         CCmu2j81JT2fR7cPjd5UE3ayIJeskUg2DLPbojkaJONMNefXfDgiuILhpyWm5LLh7r1k
         veGb9imM+IdO5+cH7lIkbOMvRbY58ks2ftUeTZtX7dMGNtmL+4VrnkxEYZMZ9yNkkfEU
         UDqbzyJUFovHrJxTgEX4cny/7sDtbAzAknlEFu5vX6kEw4ec5E0sfA+VbyEQId213eJ1
         YUyVqrysO9dRKWseGOcP51aSOVfpti727GXRKE+DuOw0HyAtV3pt876LLW3cXFOs1E2L
         mksA==
X-Forwarded-Encrypted: i=1; AL+hErE6f2z4WEFBqL26J06CzX/2b8cvGAulHLoiQ34yJKhfSGHAGVD7xfS7u38+OO/eJ1xjuZcfI/ntIN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt8i6gOB1XdNrD8ZNe89CEJ9IQpsUTF51x04CPDscwATKHPlEc
	tNOn3gRHnJXZ19JGWp0COk1KxatBDA2luwSqvqY1lkfIOXhbsZG0hOJ6
X-Gm-Gg: AZFdTZesX3X9pAmPpbeW5gfneNeK9dfko8G6Kl8lbFwuD9U+k4woSyEWeQaqVxaf48K
	ot3b8U3xqeFiHWrl3r0f1HHw5lBmCH/vdmh1lATlS73QdRVxwY7lcdNa4NJdPRMdEr4kgt8PwIS
	qZ87ZXT2UhyrtHPqQDtypGI95+Yp9dOzMno6BDtmBMdNBRvesY/ffnFbCCcmrF2+zdgKAzgrFGZ
	VCzSFER2tHwEHdAock+8rF7YnEp/NLTDxWsGsBiB6dDViMWJFSpocxmyMwpfjkici8srhr9+0Pc
	QB0+oDhqgEoskDeLG2+3e9Fk6tw/yqtT8/kRaVBnAITxJ1MlAzk9IdXKuOJf1atHLuc5B0WzHrM
	ARbnkgH/NIIRAKY4W9gUq7xqZ97UZtajyRu3Hm1GU7kQoQoEw06dQeBchTVwFcrMV0on1hXlEX5
	V+UrdnVv24z1YI/dgjAOApnUCunQJjuTqsidmKy7753pycZaq/72wdLwLLHdE+7mf71tgx3aYvZ
	bPXH01faKVdDHVYYr04CnCnzSmry8jpdTD8dsIe/LBUHK6nsnfLb2McQRLKT9tZHyFWsLpPx8xx
	4ZxSL4YC3AxTOA7t+koTQ9e3vwbsBhVvZ0+tbDvHA0CSFOdXQNrohOVTutUz2weiamy/sRnDb8U
	8EZ6upEa4D8higg4SBDSa7Izj/kUbRVJU/QHCP93dVtWZoLX/4gMJS6ZgA9aRK8NHxkQqQFOkrJ
	fA/lA2a34B5bIvC7zQszwxFHBl/Cai3OWmwf6zgG35oPMZykRUGZD8Hl+ZCac=
X-Received: by 2002:a17:90b:1846:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3b9b693dfe2mr3907965a91.37.1797807531903;
        Sun, 20 Dec 2026 14:58:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:51 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 2/4] clk: mvebu: size the CPU clock provider by the possible CPUs
Date: Sun, 20 Dec 2026 14:58:37 -0800
Message-ID: <20261220225839.275525-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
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

of_cpu_clk_setup() allocates one clock per possible CPU but registers
the provider with MAX_CPU clocks. When fewer CPUs are possible than the
device tree describes, for example on a four-core Armada XP booted with
nr_cpus=2, a lookup of one of the missing CPU clocks reads past the end
of the clks[] array.

Register the provider with the number of clocks actually allocated, so
of_clk_src_onecell_get() rejects the other indexes.

Fixes: ab8ba01b3fe5 ("clk: mvebu: add armada-370-xp CPU specific clocks")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/clk-cpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mvebu/clk-cpu.c b/drivers/clk/mvebu/clk-cpu.c
index a7646a25726b..57e3768053d6 100644
--- a/drivers/clk/mvebu/clk-cpu.c
+++ b/drivers/clk/mvebu/clk-cpu.c
@@ -220,7 +220,7 @@ static void __init of_cpu_clk_setup(struct device_node *node)
 			goto bail_out;
 		clks[cpu] = clk;
 	}
-	clk_data.clk_num = MAX_CPU;
+	clk_data.clk_num = ncpus;
 	clk_data.clks = clks;
 	of_clk_add_provider(node, of_clk_src_onecell_get, &clk_data);
 
-- 
2.56.1

