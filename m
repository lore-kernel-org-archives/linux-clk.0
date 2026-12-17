Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467613;
	b=KSavRnwVKHyNxbIMh0+sL2FaY6GHuaocxiV5CaHRo4Bwaw49lW2UtzqEJf5iMiQERkBJ
	 PeW8XucaRllSbAic898QEd9iBtU1DFVMvKjZCOSLCnM4Weltxpd81gXaufh1NG0I/SR1g
	 L4vYwsVZsbNeJ9xpcOW2nLeINzVvp3LQRsGKHgSsCi7ZbwHQugNaVG6M8po4gf5a5IY3a
	 JunQw8qageyjHcKcVd0iEK3Y79z1H5qg3yxMSlbCDdrXOkoMa7AUqLcGZxSPf4o05CpN+
	 8pgqZdX2nHSzbV7nc91OnSP69xjKBy2XspjXceLkZps2wTrBz2zu0eQa8QQOd59fmeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
	b=ZgzOnV65xM2akd28dPnxlf4i4hgfhYmeLCtXOicYf2HYomnP9hC1GYQIc0rHMYnodn46
	 TvfmIV4vU+2F1tJFd7Xu2Gzl8S9ogVJTZ8PInWVDqbJcTORwwmlrvuuF+z4ZNDmihRRLb
	 SehEcKAKdEv3ZYnFp3/fzpzxrr1w2Gia6uh2aMp7b3dPxTLBsEkjesK2vzD057hEec7ZW
	 NE8Rh1Usx2tcnH3xAf2qV93vuiNk8HHk4/uU7eExce06J9VAZZBXX0gOT+qe3JontFTXx
	 jeZ1KKnD1T6ZbvJEMRhqNoOuZbcLbGL/42dN46sxunAY/xT/Qf28MtUJWkzNrlHjfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyRzq2+i;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BC6606A320
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 00:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BC6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyRzq2+i
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so2483211cf.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 16:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467612; x=1798072412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
        b=JyRzq2+ifjQsmMCHSkSnMI0bPEhF2aL6ln+IZq9XhWev67hfGlpwQrTKkgOv+O6WfU
         tWnvgFFPengrMYmY+JmCAWcnKcjD+XCkI8bX+/nKxcwYLsxENsT33+yfrZrBnQVID3LN
         29jd/kYP/OXbQ9itK+v8dHWC6gMDjbT5qeE7qb//efNKrs+mpcvW43pOLPNNmNN0WG50
         /yIHKL77EPzCg8pARBZqQx4vS+Ns09HtImUo8FKqHWOr554H3A4Ueu4PhB04KwYZW4o3
         m4m8+mj3IX+F3JHvn5Aa0lRIG97+a2FDAPHBAvY3Kw9RwhnZH42lIoeoFTUV+BMmPq4h
         Bp+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467612; x=1798072412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
        b=tYl3MSIQKaZtAfY+WaEqS31SR5baMvNuS3XX6V8E48JTq3adPCQ41NVg+xyLSxSfWn
         fH7MaaPSWyVNc3iXc2Wr03Y3f0yMJcBKHJnuNJWc8wEkHNvxxWTQBaYJqq4prrc2ni4A
         Z00Cy8fPmU3CeCQewFOucUq37FhkQH93Bq9W+91n000ZgvINvAuZoJTuE5PxrJ67wJgX
         F8JTMfsPrEk3RBpYPPOc8nsaw199fjvGxcBTVduKuKKl2BYHJIytYs1vazLD4jzLmWut
         kCjwbbCvkHSV4QK1tuWLr7uvyFidOxrlp/k70WJYNnbsJTEJQUYcS7lUJuQy/F/o4USH
         Fgvw==
X-Forwarded-Encrypted: i=1; AL+hErE4lM7SIwQleSSd5Ufn4zvSsZz+iTK7YoXZw4CHz0IiF+h57JruuBI0GaQ8T2s8gfBUqVyyXI9bERg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO0+hbZ8WZ5PUXZ4imokEuvikQ5wPOqJZEN1kCitdZ2Sy0HcRn
	JPWBGgUoKtOL2uXQdWeBLXEuG477oBX8Tk6kxrQASndQqu5TURK/Fb4F
X-Gm-Gg: AZFdTZeU59xS0JOM/Qex1PrSicm1VAoNL8/6VItZSnUBoRK9ElsStni6iONIY5LId0Y
	SULtVNffPw0jWoT4fAanKjVqBD9yr+8UbaGNArqO9+RBkq90SRZT+ppA1xQCVSmn9lhVwyvPsCy
	gPH3+jDScBMAyzMcidTt+9vgS6PcT6gHJDBeI1+56J+LItRAPNkakJO6J2x58QQIgqJV/Tyv72g
	lqIpyeVW/EvQE3gPR2h4M6XJEXDJSSjiZGF77BgNFreaFBoVU8Qi97m8Z472sm6iTvJwmnQhdxH
	lJotIn8rMkzNSbQh2PdeHPZgy69wk5B7aHF10c1MqPBNxo4+nXAC/rRCCnDSQJddHUNo3cnBJXK
	RsoMJLLr77Ovz+jN+umjkm1nHclS++vVIuivmhJQB8q1zaGMwINVZlhU5+Lox3lVCybbvBXLWyd
	gGEtwgIBGDXJuSXABVi44VA/rO0nRqVkPDjTghe636fw6t8P+4QG6gd6oJzcvcXNfs87S49bL86
	gzpWn7lq4Yb26RmW6dQXQDMCdpqdkEwxcUZtu56Qe9zWEz6GiQeawgVFOjNxtR8HXELjigsKjAG
	zU79g7SXgEZIFWdYfR410J383UVi0WvgKIH2NjpGH71T7cc/Gs9L5brxOTQ1utI75mw9aUGlg6X
	XOO6M+ket2Cm4Hf7VWxVKoGA5O6HWHBn8OOvMCUY3s/Xb9ALZpil4J3tsIsIrMASIWtXZUMWzF3
	/f5FrQ5wwUhyPJvjH09mQBahOAYkPT396bC8zzVOxtkCN9iIw9F5Gy3qqS93z5kAKCFCS2138xu
	bHzdQVrFXt76DcEPvV+HKfnytEjdrPnX2EwFRp8lsgF/WBiWJ/KMbOHcSs3gsU3cg==
X-Received: by 2002:a05:622a:8408:10b0:535:84e7:5a76 with SMTP id d75a77b69052e-5603ffaf11emr48322241cf.59.1797467611983;
        Wed, 16 Dec 2026 16:33:31 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm32235071cf.8.2026.12.16.16.33.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:33:31 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration fails
Date: Wed, 16 Dec 2026 19:33:30 -0500
Message-ID: <20261217003330.87031-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
References: <20261110173354.41274-1-jesse.casco@gmail.com> <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com> <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com> <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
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

On 12/16/26 11:06 AM, Konrad Dybcio wrote:
> Stable kernels are more or less a thing of the past given the LLM
> advancements, so I don't think we should spend time on that.

Makes sense. I'll drop the stable angle and send a v2 using
devm_pm_genpd_init().
