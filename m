Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214220;
	b=MYoyN92KmI7gricdDXqDr23AAqwsdoFUaA7bqvEqZS/7Q48u3IJTwrZ6fjkA0nRMDqCw
	 VlI19f5iOZVzk/yDlScFzi+C5vcQCBPhIOT6LQj+2kaqXyyh9ji/lMrC8Ms0XlbRUU9fN
	 M5IIsj6n1OA9Et8PH4Y9QkYdt4uQTrqARpK6GrCPUvOxcJW0pmWYZqm4qjizI74xMysYP
	 qp4imR8y4Hl07leSxSs6h2rusHVcq1oQs0L+bpv5o5hUqiN+WplJYKp4SlMsJBmcha782
	 Mrsr1h6kucE8Tc/FmU1GeEuy/REtS0EP/YER2G9c9IiUgW/eWTAjZuua/yAgTU7jlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
	b=a3XwopcuR89mr5ux3x4e42T9kqPI6UmYqxzRnWy11uuJ0YatUQHHVbUBYoysHc9DKrtu
	 ed2oaUIhXz1mxeC7XaIeDX6hIZOIJYNh2L7pjw6tzVZA+ik0uhcQ5zrUKcgkA72/Fb6U7
	 zGQZxUDi8B5CBqy/xtoPM9Zog1elZhc6U9ySCMDcDcHivim7p5u2GUOXxr0ta0rZ6tois
	 G6uZOL5H6us4abcQdfzUKXGk6X574fI3F1DpjR0wM7qg9iMhMw+19+OBUxfa8a91v9Ue5
	 WHJipKgnwIozf0OQ40/fTCrtHTqimtwyKxB+NXYRhsHPLFUEHSE5vnmZ6AaR/dWJpzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7134A606A32C
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7134A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-490d838b425so1416089fac.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=T7O0VFEw9MP/B9gXCHz83gTrZ886TR0Ach1NMz1egjup5Exte1v8HZEtyCSmAo17wi
         SAfSdGroymMTDX9w+/PD6hcB/QfqifvyTHn5PixQvY+SWSTzzS71vaTfZaaYKoWtvxYE
         qGKRqt0M/hk17qvFgZzWOs8eaNt0ayfQhEbaciiUAgR8j7/DpuYGxQha5vZP54cGYiEV
         vIGnSBStVlBEMSsS3zUJVcVERktKzSVK/VU6Rgz1C2DFUV8sc7J3lfqgY0jrCPblkYzu
         rxOVQA5TFMjJVRt9SJf5jfR22RzvdoPA8I/b14bHG9Ti6JTEPeM53egN316DgYhawND0
         e9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214219; x=1797819019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=lRqBldJZPYr46KdRxWKbhqnZqE8b2v4GxTXVf4PlRT1BGmAALrdrT8lQQrDKK0GcYy
         J+zyljoy1RcahH4jP+/eN6ut6u5fUNB+M+veO7piaeHTcsWFDrGOx4+hBboLxuAsXL8q
         rsrCfDm+dU/KkqQdaOySM1RB/5dPexYvp5WIXG9rZ9FVdiNm9ACnSkvyzBgEWPQuIetW
         4XgvzC7M/ilgqIjOBix3ZMOOiWuI/JQ6xrD/v/4CWHW6bBTV/v+zILLSQqDbbcTuL59I
         qzangNhXIzlgF6eiVIPPtTHdF35s+9ntT+eDSJrYn73nsdoy+knyFoLBEoPY4DVXGSu8
         BsTg==
X-Forwarded-Encrypted: i=1; AL+hErFRrUCvCIVQ8Yv4cGOlrO/2FBiq5tgMZIdZNxxIxjGPqWBiDazx01v1fEwmwqTa+NcSMW++eVO5LB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yi4hbHR8ZPEa5SVvZcs1BVvpJ8RzrGVcAjUziSbO0iua7A5sM
	b8NpFaDXpwSY2VzSWO5aH/i8Skkz/h5MUFOGYtngIx9cbyh4HAgeRU8y
X-Gm-Gg: AZFdTZfEoX35athsEJbNJU4PdY82MAIdyBo9c25SLsJcQyKeI2ngZQH/zNmw6n1xHhq
	jtZgLGBmZBTylT2QjdWIH+4P+b8GDlSgBkMXxNb+UBDjpGE7T1FnmXnGvo3SuRMs1n6GJfz4Col
	WVAz2ZBXxDkIOovrbm+m5+jjEKiafBOxuL07amfWqRN1x0HPbjzRCJjWw2CgALmFzZY1QtP6pY6
	E81IbjS8RL3tm7H7UjxM8YxUn6n16w7XtH2/W8ggiqbF4U5zWhlKnovv5bSwnxhwW7MXDF+8E5d
	Vw+Hc2IoKmIujX/kye0YcPB3/IgSt3OruUvR6m7+hwuTx4LXR03qBNeKAQh10O65QwHY2GLHlBh
	e3Lv3oCW60njMOiz6NsEr9T3Bfurx0yuuQn3z72A6WoZcHOOCjFI2MyJ8S7ztYRLT5LmE6zxboG
	c2JA7LeiVSBoIzqgD5KJh58WMMlGOKjYLlyvOMyJiCNaqoVIWC+5SRVW22MU7hgCvOek0GNHAsb
	d3hkleKPATv7Z/VTg8Fni0RX0mik5UuNqc0RURENtRA1D5PvhKEZjylSq794CxR993l4Nd74Z+K
	tMvh4LKHIdRgYWIxQZR3u3FkojDs5xHHF6emLHAGKhVt15auBMldyCylySN1AKMb/TCNrJSB/x7
	2oxSM+DYWz15PmKDqwJBoOyjttIs6uZ778CuXJZnkH9j1Sg0XtAY=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512;
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org> <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi
