Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828980;
	b=23IYJbKtbKciNGFJFZYfc7jLbCfVr/tdM6qMl6O9/zcSeq+vPnLompF53nAGA/GElGm6
	 u3ftKylXGKdc+aUbennI6ED81IQqqJvIs+JwOK401TJPvAmV7PG0E7TuXr/wBB2SaIo21
	 yKmmOMnpsLipHX9lPJHTx3iPJMg1uIRQWAIQ9EepaMyP3/J484yvIkJfMAOHUxn+CI7/9
	 FpCqc/mdYwIQDS6GT2C81GvY6w+QXIlApWlQGZDPAOicgehPhK2Dpc/RUuKP1TWxg3bAG
	 tAMET+KIBt35D7qVk0n5oMa2FvZxb0YgEbPANKAVVHKjq9IVMAJCJyTSPYsQaPkFfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
	b=0FI13gibuUH2Viqs6P8mi714rfwXiek8jtnfnQzIZ06N+ZYW7qpCq//crGnX0T2kQiL1
	 sLmt9eoujANlWxrS0uoALKpB3asEvg0rF7WsmZR1uX/0hLtMl8RindtbR2YayLAmFGAET
	 rxEwq8eLeTHYTVurECLh3H33oOre5zLrYSnCha4LIVfHvlvrTtNqxJqLQ3+L8wlSSVH2l
	 /4zNIjXgmAECht0Wj7SZoLmLqp1k6xHic6mjEeueCbKTCi0nxIJWqzIcnm1ecq3ljMG4y
	 Ja1yThXL/lOLFR2ctvjXLydqDcflQQmXnHVmbka0WQ8DIuemFqJ3vwQZB99OUsMrXNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5D6606A336
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 04:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5D6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1c00498b961so3975545c88.0
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 20:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828979; x=1798433779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=JweBMPL3EpQ+xkBwnDCwFJ32ZeeBGLL7VNURuMlnALPWAr/uFa/spNndUTmRuzXOKC
         7GLFgosqwmIWSJfy3BNsxN87MkuHQnIEfl6eUVJvPv49LGNN6SHcEHevHB+OQdYMF4iM
         /dO9fUHD1cFzfwfrSLTBY1SOu/SblQ3G3CF+79wrg9bpL7VZIJbPFbOHT8gKSdJjm54t
         +R4me4oMSEICJlF8iw1osmw1OASGzszpH4iFsbjS8C0rDuh/+Jbx8Gic5PQ4iYSD3q0P
         IGEkkxuxXW08EjJGUAEnFQO/N2MkJ/QqUDB4SmYPfVSMSGQnbTKmReWmEkdB8K/Clc8r
         asSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828979; x=1798433779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=U5rGP4MB8CrTAITsJukMJrSyl7jvcW02Z1G1e33LPkpiXHr/KuiOV5wtKWo/re317U
         ab8SfgmUMxzzzrPCnX+aT6KraM+z9jv9qheAIxK9my+EknNHNtKbK8lzbzV76LA+DNVD
         T9ag0ONbgvh8aeDoBc6SNTaHXMyp9xRRdhuqFQLPfHQrrdIIat0j8kFByYyDU2Cpibwq
         nPm6Fmbc6GI8bVpkQvwsdDPmOGd6RGGFjdVxulUflIDx4HsTL+udVtYqHi+EV62q8Qdd
         nC5uFJNEAnv96b5L1J3AapRgsQDadAjJNWTFtxT03Kld3ZEwliA33ZlDxrOB1ZOmR4fq
         AgjA==
X-Forwarded-Encrypted: i=1; AL+hErGXMWHZh7tAQ7YJKt8QZXzhjsDP16YRqOIuhQuEDUQsAXaaqlIvJXfR8I8R+WcbjPRXIrcYaCWPaaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdlKdIWD1e7Gck7o+MxR0Lw4WlhjdSD3ImYrZxgaxBjWqOdp8f
	shPWkvbQ+t9rzBUhKjrtH6TCYlS5OOlj2MqNQ7So1WyrjKjXgbp+ZBprDgcrnCQ630g=
X-Gm-Gg: AZFdTZckPMTWl8T0KhCIj2+DqBP72RTMvSgJG5LwM2XdkH6HsifEvk4Jg0CPK5AlBp6
	V7YtHjA9yy97OYO8FjbpbLglSPxcsNS8yevaJtjiTRJlcvLRMef7aW6VqhMTLcromcfkUkDaH9R
	Euihh6wdKdTRWIz32eUmu0vLwv/vV615E551Rh/Z6OP5B+Sl2SLrUtS7nrMO7VPm81I1ylftaDF
	orL5rouFpjXHA4sBg2HnJ+bOjnX+LjEtz9FJjHuyIklXX2OSu4oBSRehChasdnZVwZrZINKYvzg
	MbGdFIFARuQSeWPd1DiYc17SNrgsrsdNn8eYUoGQX0JF86+temeXqOUzIDDh/3Z3ZKGPM0mugPu
	mudOSvxsCj2a/rNQO9dbWWFHn2kM91aYl0TGuYlpEdYYwB+Ubf+ZoAlGEmYhEESDl1Wd+8lMybi
	VBL0/74YjZqJMFAAaG6Ts9g59ak7Y5milk/+Fwqz9ljVi/8SfOhrKPGPZUrh0GbbLri4/LL3Zby
	gv+VWUSKt884x9+UmBlKLUavAvWJd6DFWeixFhsiBSAz8qJUpzryUETYKW6kCbf+uO+WfH0GlgP
	xiAe37l9oHB/IQIfNuq1oYBeOguabz/rnXI/B9t+SFemO6XKqeo=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7983:6b0a with SMTP id a92af1059eb24-1c1c1a16113mr5175151c88.7.1797828978994;
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20093652c88.12.2026.12.20.20.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Date: Mon, 21 Dec 2026 10:26:15 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	Harry Austen <hpausten@protonmail.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Message-ID: <ayixb4IASHg-ya75@vireshk-B250M-D3H>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>

On 19-12-26, 01:05, Dmitry Baryshkov wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Some functions may not be very straightforward to understand:
> add kerneldoc to some ones in order to improve readability.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> [db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)

Applied. Thanks.

-- 
viresh
