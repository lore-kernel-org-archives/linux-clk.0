Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058560;
	b=Hrc3EBpyKBEi0VAxzxbDEnw47qJRSA8Nh3oOWC8l7eNP21jxUrzYEt93OKC7UDQ4DHom
	 gPbIHtgtP0rGE9s62deG2zE01w96faTvflBR8L2TuM3IVSanRU1NC4RSyYRl39BoIy5CM
	 Zdi6iEGK0Bb0US7QeMMBcuaLHUV8ydFxk/HNPfxTa8UxMvO8IUMzt3futXJVd8zp6ykCz
	 go82/B2f7fXp9tyMPtnqbwhl6sGjHImUEs0x5AAHo7ZHJfd7Wo0J7uu7r6sxmjDuGg8vT
	 2dYEAIK0Hj2Dcqt+qL0bsHs61Vt7JWeDAo+DeSbAXtPgm6bk4ir6RuI+rGljFMisswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
	b=02hkM9Q5YfbWuwqDsxNdrnEXpgMA2QJYg3Tu17ZtZiYjCi+ARBiDixZMahA8dPkkS/Dq
	 ImZBSCNYIA9l1NtJtcwXJcpsyPgu3rjWXQsT4upH4IDr7u3dfOaYRkUZw1gKxYWvxBU1I
	 HAsLKnKfH5qD62Slht/XpJVDxr/8Oyiy6+Dzbs2oRgzMNFkU3aHP20s4ku8u1dtubmFw+
	 eVJfMPb7SQt7Jt1rcoVTK9F+lE//EqMOfqcs2S8HXxUP7mxKlUDyX3HpUqqcg0WB661MZ
	 QQ+czK2koyhFb9TX8tIAN58DEJQRa/YHW7j2QGiImwCkBg2FWwHvjvhl9WGoWzD1P6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIuWG7xk;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6B5606A33F
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 17:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6B5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIuWG7xk
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6168637f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 09:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058558; x=1796663358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
        b=GIuWG7xkRo4zQz0ImHgguKh2LDZKJ/jIIgJC6ApYxh9mmHDu8J3UXBAPRdhiVVn98i
         cOlOK1mhF6bUX5XJY0M7w1zq7h4Ci0EkewIm1IVLh+aXFZy4sdwVqtXw6mPjTtNQnKAM
         KA7ppANeT8yM8rWPrrAENd3rEfyaL017gdVQl86sfeVSW5oFNVjnsfFLAGLBKDmcNu60
         rjn3/s75WUuIMRFKGbnvfleThy6iyj0rLVD//SbCg1oEGEHLISrTIrClY6OpPWqN8Oc8
         17/afVhBFi06+3pHZ37IVi+fOUJ3O/P6gW9Gk6lUnbKVSGwNNDpru3+cSAELanDRQx3O
         Zwkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058558; x=1796663358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
        b=O9h1GF9xmy0wRr/Hoh2jROj39nQ3aGO7Y+2SV9ReP1CkL+XCUV8DjA2YrVrdJ4ymjk
         ynnOC3gUs0dc1a8Rkf23m0AUHvn9H0RTveb48u6cY1wrF9XEdmUS1ILBpiubwNIjbH9k
         TjjIIDKpu2rPaUjHPtWFT9yHvaNz1kTeZjzpC3bT7SJ1P/g8nJoMXp47PNdGEiedpdtf
         TGsxEzcro7BZXQZVnnRz65kosgBxV0mfnMZIemXAQeX/9vTREpO6YyG+yEkIqurHZyQc
         0+YiqZ/M0mOzUi5Uzwayk8RS+Xciq2iXViX9lPV3ESv25DJlJhRG8U2wlof6sNwsQwd6
         Ab8g==
X-Forwarded-Encrypted: i=1; AL+hErG7NyHO/xZVGOUuIUiah0XRY7UaAkk+G92Y6dGUk8OX3u8eVF0/AwUg1Y8KIFZjAtUi8jO3fpZLi9o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HhH5Qu7UuaLr75eC+ztTPMwrpub5gXdLlXG4KDPWOKSQnH7I3
	MXEYaeO/Fs2hByFlppoG2cQENdRNnm+ZisdjE5IhgEUAwrErFnSgzr2N
X-Gm-Gg: AZFdTZecXrb1HfyEDrLrdxMbfdC1moqu6IYp7+G+JByQk7Pp9e3jFp91Krz5TW2kwZZ
	cK27oolqdKzKJ3l5Fu59iXXaKQtcyT4PQy66BvlqPDAJEweUZQCJFmXrjT0IpiP4V69hxsrKtoE
	zVQngtMJ8yze4Xn0aFZdSGxIUFmdF6KbUYBdp7i5qXMWuQECQu6oEr8YwbHiJb2HoYBFX2leXhW
	6dEGL0lil7fyheTWFF0C7Tz/CewcubL225DwnlErjRfMVYOhAX6F2Y71EyqoPexxefVzJaQGQmf
	/199OEBh5CJYND429pirMuR6chGlUogBONf0iNX6PnZp5IBkwpP19dKJKcYa3Wa4uRRZnf9+J+V
	iAU7sHfnWZ+qPSQHze4tdfF+Pb1BXn899YhbYU8jH6YzvUgGbgkMRR877EInlwRQsVlwbWvzKVg
	ylOebjXuLb+mW4ZBA4swtFuwVsql2/bQtVJhenQOYDCv5hzJ3oYQTL18TMGhuBsiU/VF+vvCdmd
	30qCwNGtDPtfsNcWweL5ivXWSRitrTdcsyKjsOoxltDxCbXAf3NMbIEtZCnF6u3fZ/yYy5bNCjY
	9j3S3HJcPFa9fXYsn06fEat6Jx5LMdOZ89Xj7P6qb7vq1obW5lLJuqj02ylU18IPBIbYP/uozPG
	g8GsrOpwTL8GeQCqYWMGIyoOG
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr697622085e9.16.1796058557881;
        Mon, 30 Nov 2026 09:09:17 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:17 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/10] clk: qcom: several fixes for stability on MSM8996/98 platforms
Date: Mon, 30 Nov 2026 18:08:50 +0100
Message-ID: <20261130170855.3784416-1-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019-msm8998-fix-clocks-v1-0-370949e4d8a0@oss.qualcomm.com>
References: <20261019-msm8998-fix-clocks-v1-0-370949e4d8a0@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 10 patches applied
on v7.3 (b4 shazam of this thread), booted from RAM without
clk_ignore_unused.

The phone stayed up past 110 s with a shell answering at 1 min 55 s and
2 min 1 s, and no reset. clk_summary lists none of gcc_gpu_bimc_gfx_src_clk,
gcc_gpu_snoc_dvm_gfx_clk, gcc_mmss_qm_core_clk or gcc_mmss_qm_ahb_clk.
clk_disable_unused raised four "status stuck at on" warnings (vmem_ahb_clk,
vmem_maxi_clk, mdss_ahb_clk, gcc_rx1_usb2_clkref_clk); none is a clock
this series touches.

I did not boot the base without the series and without clk_ignore_unused
as a control, so this shows the series boots cleanly, not that it fixed
a failure.
