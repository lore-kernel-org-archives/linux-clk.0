Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375661;
	b=DCH/mmFnxJTNvCMd6U9pi9/LipXZTJ1Jyv8SCpOINIl9O7SV1wTxpWHZbYMoO++Tq5Xg
	 mcWZT+gD9oFPEOBH5QbbvM8Vt8/WWeSK3pWQ4UZMt3sW8z8NrcjJshpOWnwa1VoDdxrd9
	 65xco9f8A1DrZlWAYlY/iq0LdrfG1ZgbySgmcSumuSWFozsqkYiP4J1+aBvNCvC3Ok7YJ
	 v9rsFFqgAIPK1ARYjZD3gbhkLiJFzj+bUAi4FaHZgSEUOeWG8BV5drmsHLIHA6Pk9coLO
	 nCafJv+PMlkY/lfTTJusU18oVBFgc8Crd1J4Zsg/7GkjFGj7BfoaNdvDFewRUcHKeTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
	b=QZad1io4CfKIbClX+iammQcjkaeYaRxnvCIi6hyvSka4Lq+WQPp43jpR2c6Ax9xWFUBQ
	 P4e8SRwk+qdPrPB03Wh0rt0z7JV677+3cDfyTx+cJtvnZBFGopLHi7I3eMmNmjQklHbJu
	 pivUsQWQhDpjtARk9IfGvIzw3BZ2rav5aF/Cl/ij/+eyb5OkQuqmvFdg3CS3Om6r7N7Cz
	 ygCYAUWYT0fza7jNxaiewqPFBRW9tN1V75vdS36m5pKXWodk/pvs8jHWAFzTuoe6JKmcx
	 l1UD1F5xjS3RZEe670Dc6Lr4qjvY7XNmw08lcNx4aB8Lb3EDfu+mR/HdiIPyCq/lz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WP30dgG2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F041F606A322
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 09:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F041F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WP30dgG2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6212255e9.1
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 01:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796375658; x=1796980458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
        b=WP30dgG2k9ZGRUMHzMj0SbuFHOHKsF22iedvPPYLJwMKtUVTb57koR/TqAzmgD7/ja
         OOjCbXrTND2O1fEr5iWnruGo2H90uxPrHsFsXQ9I9enCcjqLLns0YJ6Z6v3gJ8SQHwgW
         p6RWZeXwuokMr+5Zg0auOUOT1HKmCPFIxchYmJ+sBwGmg557SOoGPZwXBEBN8heJJSx/
         uaJqkWZ1S2hF4JG5ygk43U5S9Z4Pbr55karhEm5/0oIRgT11gTRh4J7uITnSF6Opz0gm
         A920VwsI8s9iAiH90zperAmxnnego833jnFEghC6Kl2iYYXyzud6O5YxpCQ1i87APpgJ
         rZDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375658; x=1796980458;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
        b=URXObkdi6PMV1XJ7tTaeK0N03ihdnG0ZbR6GnuXXpsyKZ0ceZ32oJ3/9/9LabWWbvU
         8zmj/6dUna7savW0Y/FCQji58/SuWNRJzBoa0ALnd9FOGvGjj2VOj7EYwryF0gAFw6Eh
         uCTHvrH4AuLr2WRbYJHm06pzcgeEkj8UILgfOR6iOqF6M0VVZKuVG1LpAUW/CS+TTB/5
         zI7WHOrgliUMHC5rtFCDTROWgXmxM7ONQmBvgYbb9GdifDlMjfC3jk4Lvl1nllvzf3Zz
         Y9n39ds2JoqAKTksLtzBBtwdDhHdsUuyEs2/zb02/7YPXj56ZPQSE2DNrsEcaQ9qNZdF
         s5Ag==
X-Forwarded-Encrypted: i=1; AL+hErGVqDh2QqJadKKqPH8ji6TwIepQuICWJ4mg/EpAT0PSjP8HCYw5qaoJJSpCIXXPbvzf+OVbnGEmgoM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xwkvG8v8rM/g/F4Vu7HOy58LTDr4A9HxoqtCAqg0PIPKywWUi
	gKa5LkRIkOQxeaxJ6Aiv4xEIXxg2E5E2ZACDyo80MFfiBJec+tF+vv5EPtySDJP7eCE=
X-Gm-Gg: AZFdTZfAIjQAgEt2L/H16Ye/X/z6IxqVPtaJ9e9WndT1ARwrQZ8OOZgOswaE5+lau0V
	sXHMKUwz6EXnXPp+57VKv7uGL57osDqGSYVeMRSGRogXGE9GFT1O1Kck3NHvc0DAFuXEZ3YUD1S
	otZHh20aA9XCAnNUigKnah1GOa0W/booU30/kqlnF2HlwP6f+Nb+6xs51IXD2mQoWapo80avwiV
	NTDY5O7BIiKOsKp9V69e74TrSQLj52W/Wm87yyLjKSxbNGWOX85baNlD+1AL+otzXi/7pPkJfly
	CjfsDwP4TzQ4fmt69hK1Z9eOa+PX/+3ihgEPEDFiFtEMCFiOXRwGmLcwdRaSaJCkp7wAOSa6My+
	khLZ0nMXJAQ/lGcRoV3vX51csrBspNoDEHriLsJzYOG+mJvhVaW3pN+vGFTZGVLw+5/fxSbtqtT
	7Fjnryzof8GuaukYoWbMOj/JCSMHywODJiQbDIEBSLP60YVpYAJTRwcKMuJtKHPBW7KkbCQxEyc
	ifgK6SwgyIXgL0DXz15dooQ+nTGyxrvsnErStuPLK+DoCpcnI8S2eEMsbMDH+CT0fw/fkE7UAHe
	fLM51ALsVS5GZh9MiW2U/roHYLA9BRUNc0AO43UDmEAw5C5z
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr22482685e9.7.1796375658559;
        Fri, 04 Dec 2026 01:14:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm161182875e9.0.2026.12.04.01.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:14:18 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Nishanth Menon <nm@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Andrew Davis <afd@ti.com>
Cc: linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261203224910.861331-1-afd@ti.com>
References: <20261203224910.861331-1-afd@ti.com>
Subject: Re: [PATCH] clk: keystone: sci-clk: Remove firmware based clock ID
 detection
Message-Id: <179637565302.3916230.17049823675789612274.b4-ty@b4>
Date: Fri, 04 Dec 2026 10:14:13 +0100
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=204; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9LCZ9maUwG66kjUYhEb3uPGZr+b7e/oFtfFsO2OCU0E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCLZkXuFb1CRxRztYua1y+9cFrmeKN+sp7ojSdlbm7F
 POP3LnVUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIn0pDD8z9yx/Vqp7653C04e
 frXZ6tvhFapKfjLrmiVbfl6V2vLex4Lhv7veIvl7CtOSX2+bqmrhcfvz1VKLFTMfLynNTzZS33K
 qnxUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-pile), thanks!

[1/1] clk: keystone: sci-clk: Remove firmware based clock ID detection
      https://git.kernel.org/clk/linux/c/d44c6130fbac

Best regards,
--
Jerome

