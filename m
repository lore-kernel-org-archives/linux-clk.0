Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285453;
	b=KZnPMfmV9sND4W+md50NUohnSgRqUL0T28cb5SRLE48qNO5pDiUTM4t6KBVsNZ9Gj+xM
	 sF3raKDFpZdN/9b+po1pBmcQpz5txQV+FMkf7KKuhLeiYLy/2C3jOP5grkPaRWs5uie4Z
	 LEimhMDaW675CWyEu3kuoMl28FkWOSgS/0b0Skkh7ssMjGHLqAGQrrN0P/j8WZL0Jm1Kv
	 RX93xtjUjxUoVcnDULb3SB4TtC/1J6Ks2/hlru61foWJBlKkDG++uWHckzk/suwrxTceu
	 3wK92xd8eOQ1k2SXx6Aqd/B63S4s8wwfnMDTzRoyxd4zZ53LBFMYG/kV9Xg35aJHsfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
	b=wqtCVgqDvwixIK8ziP4QBKTPaprzW87lpAywv4h0oxFluXEmOJGaIOjiX8nR9l28hwRz
	 qk2g1MoL/L1ZylTNnsEIBSq2G/O5wnaqJ16kZO1G3vT0QTiADukdBOnpNb8QSsWqWgYnH
	 hxCKtWCQ98OuufojPEvk+ExPFQbqeQibBkBInXTUFTbFr2bHptEMdK/r0w84F82b3logS
	 ACIjPFEY7d2zrJCEFaUCS7JgQcmiiSvKh5osne2nhWxcPKUxqEvPqbGBZUb7iKzcRoenv
	 k/8ZLBfjByJYaTcf/+SHYw9NkUtP342hnrNxU8yXTBeOzlblfOT49B5OxIzFQVOvqHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDks6E1w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE7D606A321
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 21:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE7D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDks6E1w
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso1320301fa.1
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:57:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285451; cv=none;
        d=google.com; s=arc-20260327;
        b=AICojnAcuCk4JB55eMgokeYs/3gAzvopwaP6uD8jEMnEQR8RjYCNTnYljD10baYxPG
         riGNTCF0WoUTzPz6tOE10zvhvSPJdjQHrpEs5pZ/GIfY5SlUHWVcN+UmIzcHlEujMNX1
         7Ky0aRFVHsBbV3s49jZXYh0fIzcrYYheDqEGN3REQYmGjifFLh+MOthI0MBOGnIud9Np
         IselYbIZqywaUQMA5yUfGkg880uGLjWyMzNTerO73r49epPB0VzdBmhhXbiKnJ0xo1O7
         DguZed681AR383PBwiYP24RLttPczFOkd/l/t+bBrhvgm5bhighVVvMywCSBT1vS/L0Z
         heQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        fh=iMkUsz8w3IC6+G2sPkTCx/zI4DfHwrB5teJioeqLQoI=;
        b=KC1XTr879Bq+FvT1J4FGWDMhBMUn+KCrwyCQK8+0tC7qPw3yYDwuQocj1wHqy1pNi4
         lVxMp3Zqpt09/rMtJ9mui3vdR1Ln3Y1uVIBUhz4D5MzCP+T1V8tLHqpAp1AqI6i0+Mh3
         iMa3IJPhjdV71w5gIz2gQq1NTARdB+7Jf9deNbhe56RQS7Zx9bWsyLD0zPgGIqy+fGa0
         qoYF3Ec61JQEE9G0pKle1h546Z8MT3yXhvKsvgHUccFQXdijJpgbpI0og0ocpGTJOThZ
         WFPvDOcmMpd+GyTS/tQtHRmZJmut+USfvp6r5r3wvrlAfwmff6avQ3o1Tsx60n84zk2J
         hdHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285451; x=1797890251; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        b=EDks6E1wsSHnfIYSMgz1MzD9kcNaN1e/4XMqXr0FJBFiE/G8/LNIk2Sg984H/WCi3E
         ZI9By4saos4MCzEaW1KNxW0inmBcqyQANfTuS7O6MgdGOTJGF0+8k0nya9RDK1OWlxS3
         2RUgd+wfP/ImVT9MDTkPCvLQv50EoNRttDlVoEApRBfRStYgxFEO1ez6aFImuReGRC75
         iRKhNulxm3ByKs3cE+xC9cATI7uIzqx8U6jgvcYOotCSbppTzAdAtpV1oOXWjZdAfOyF
         P+5GVkE4++KjfRAE7TRPxoR8ZWK/KFG+pBLG7pOkiWSGQdaz+SPxIgaL5oiIGJeOs7uH
         I+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285451; x=1797890251;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        b=IrNlGQ/ruqm75ogvZZ3SvR9sUi1c8GqkKoYwQUMdiy3TtvhAKFaq5Trxtbgmb3gzVu
         il/pMS+uug50LQbVMIewrxaq/xbGmt6TbmnD7MN6YBj6vf5XdEMueyOxekVGDGm+xWmX
         BHnNi2GPy5VGnZKtgyXqU9n4p+zazdS0W+W5ip0w71+W8zopE9QGsFJ1ILRvzLAqEY2R
         muZd1Q6r+Xwb2ciZX/pgZFqUBdtyZhXLruXxbCFs0pM/wNpfEJ23nMHBDmfLVBisb+ar
         ezS6sCDSIKMrpqpAfiNEsTCfMFOVJ7e2dVn9DhIqpBf6xG1LDcSD+I22CUpc0lGohxc7
         /a/Q==
X-Forwarded-Encrypted: i=1; AL+hErE1Rg7oCyi1bCWqW5r7tIatBA9f7V+iFPSBYN3UZ6ht5hxrrR1JVhnMaYE+o8rQHhvPcQaU8HQV3nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD4B6Sm5i9+jOjPS53cbCyBGB+cnl2v63J5NCJH6Jns8K+eqSQ
	ElN8X/WqjFg1Udy2W8IMVae+tYScjxo86zj5b7WKT7juTmbdTLVTudG+BVfG7u/wqVkGQnMwImN
	pyz5TYFj/bCzjN5bWR9RexbNGz6brzAQ=
X-Gm-Gg: AZFdTZeJuUxprpf5B48a+2Xm1lAx4smcGYSIgBo7sP6IKuPsq7bQSKOq3Lr+qwc3yZx
	utysyC/uy71rRZ6T5+YkIJVrgl3/Go8wX8qZFZDbLairmu5S1lUl1J6A5QwS8t0ZlKWYI+2K4Ur
	uzIKdujJMx5UE5mVxLD94r7l52aTR4LjOp1GqTLpNJ7wy1N3OdRh6HLg6vFb7Sb2oTfn3HM5Ryo
	pokNM12ahzit/nQuMXZpgb8Kl8UMMmvK0utz4IP02FOoxu/5bmsZaliWGh0F7Z4rgcZeZW7jbR2
	uf34pug+4Z2J/63ggW1uOalu52vsQrHU9opJlgm6by6oPtWrZu1SCpG1lEfe7UoA1xiqiWI59Df
	VyBhk9HP8fWu0jCtcu+utFp0bcMp+CYpF7qKQOjVmMSv6vH4bdlk2HWY4h552FCSmK0Y3byFwsG
	5V+19xo21K/aUsnUz4iSyOq8nZT6f5RaBdsB5GokAn2jPyQmZVeFw0OR3qdiqHLM8o4AuZX+D8r
	w==
X-Received: by 2002:a05:6512:2552:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c53f0c1bf0mr78830e87.12.1797285451010; Mon, 14 Dec 2026
 13:57:31 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
In-Reply-To: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:57:15 +0100
X-Gm-Features: Aa3M54r53g_cVIiBQX4wZlQLgab0YSAtVBap5ww8e8rFPALAwBayY6jUjyxOadY
Message-ID: <CAPcTEm9Kk3KCQMKRbfBLitgFOt3vHak8N7tP6HSoz=Me-3J=ug@mail.gmail.com>
Subject: Re: [PATCH] clk: qcom: dispcc-sm8250: use clk_rcg2_shared_no_init_park_ops
 for mdp_clk_src
To: Bjorn Andersson <andersson@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Douglas Anderson <dianders@chromium.org>, Jonathan Marek <jonathan@marek.ca>, 
	Stephen Boyd <swboyd@chromium.org>, linux-arm-msm@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please drop this patch. The same change from Roman Linev has already
been applied:

https://lore.kernel.org/r/20261122024001.375239-1-admin@mswin.me

Sorry for the noise.

Thanks,
Robert
