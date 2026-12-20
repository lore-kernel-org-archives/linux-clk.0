Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794145;
	b=wRn9a9ZDZD2hyUNh/rcCsrZrszaq1VHjxytk1HGcTc/n4/9Cwr3R1hk13uEqniQGGtas
	 HH21TWGRqfLExopDgVYxM0tiKFilYqCLdvj9+nN+PKxjv42wqyQikSwoV75oWnGYmo4zW
	 w7IHM5w8razMMZdPwXZ4TarfV0IL2K5AOl9sVTioh2K5c7ArqRhLcuJSlXg86sy+7Z/ko
	 zRfuw129OojXsWSvjcgwtGG4RBfZ5vQsATl1AA3roH9uu2jmyTa23zMAg/PjDYwos5DT2
	 f4TK1fx5dJ2DIfgQPBfwHEiEFfHLPW5r4pV9DsPzh5CF9UtcFak7dJpNtY84031xJ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
	b=VKT6w+33N//2H1InZQPmLaRPWoe2NSaNFuwumXglY/UHcdtsMHfW3/SmnaehqYRLlmTY
	 X01clCU2TjAslDrfkPNcPm54IjJOfMAldkehTuErVxCpm4NsrHbLwwBkb912oZnfxqfRD
	 pU2y9PWYL4rYQBEpgX98RQK28dYiKs3TYPInE6rmCR1zH0Pki0O9x2tbAO6Y4EmSxzf2Z
	 hcntlTAxz6PbOI/JvnFvwLK5P+5IsxDxoNzTTCF5uGJ/NkPe1aZ+MymbakBZpczHCprS2
	 3I/YSDP6LtLgIUzY/4HmBQLL3H4Md4snqpv/oejDjXCi4tt4t/cC6jjNdOJLW/VHLCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156F9606A32F
	for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 19:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpMKVtT0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so512774f8f.2
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 11:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794143; x=1798398943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=jpMKVtT0ZrbGmZcBMUFlxOFubnmqOFywBNYgOLUtTFXqBWfFokEJAXWRdwcmyLbGNz
         enqw0STSVYckpi+qkmRiX0Tf3rlEt745FIh/xJ7IkxLYMwAFP9yQ8wZMvKdZEGIkue3J
         bIp4Obwmg7Xvbnf7AY4HiRSU0zoX6+DcMwscX0gfryst/mdkZ5JGpyDiS0gOd97TDdZI
         //JDtkidNYm1VJkUO0OI/Pz6bH3X7hQ+JTo781fVSjAnZyB4JIDnrjZmSn7Oo0PokuOS
         UbzWyRhLcVY/IcQaXW8DZAN6nUQ4mj/lBz1LRNrchFAzMd8UCKuqnwGLDKRYUGH5X6xY
         u1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794143; x=1798398943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8udsNZZGicQijwBR4Ymy9h0OAE8Hju9g//SlwJ+d5M=;
        b=tLb8swtJAza8HNdxAKKJ2O9/mQAoOwAZ47mFA+ooi27pkaWNre3SJI3IixCmbklMX9
         Vm7D8Mhn9Naa/qJUiXHRqBmozam4pyfh5yRsQEEjr7J6lPdG1PXcGLl79m1wk49GgPKk
         icWoFZIeMEapzC5cpA/vQ4fjq6wnEeW5s2W/RirY6BtstTO+AEbkkfR0kcBLPkQJJSju
         chHGARA0Pm15Q9qlcoETyKJLe9DKcrovN1Z2G5vj+DKGEep5c4WSiUO4acW0wE3ARbAX
         Mq2gfDgae6DlSx4V5qu39CvFIi2UJZPLwczH51uNDuJtLO0ksqNJgZaF0VdGGw4F6FNu
         1uUA==
X-Forwarded-Encrypted: i=1; AL+hErGLxTcACUcD6EZWo5Mr5gerr1wvQecUEfCRyBAFsc/R7A5QEIOCz7pmAeoQaZar5BvAvWmBy5AHFKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpQkaNLDLIpZAl90vtshacT9Rj1RFFfN2VRfqKs5deHoMRjK5l
	b5SvQV/FFErP8CzbosgfQptcdm6NOKPttBWXQaj4Ol6Wmnz1gAiA06aY
X-Gm-Gg: AZFdTZcbHrXg1OyN5xSMpeffkarWsuX/706OXj5bVhx8OdMlbKs0LzSjwgwFCYOmjWB
	JcBzMIuS3AIDIDk2xdTJ7EPfsJMqd6tNj9Mp8slPtUB7UaWq68oQPnpMuax7zGD2BAJ/EKySHPU
	hhmIjwnj4vPcHWc96MGhHVLVc2hrvrK8ubJle6xbaKP1AgIp+NwAL7eOp1TdeZZ/FFNKh4rkRHX
	+viH2fJr2ZRfKre4nLoW/vYJKfvA3pFDLvbgQdMJPJicyJZFXhLlVLMq2g71wFEwuuidykbyVGq
	omp3IEzcDed6qncws7Mqcm+tRGB0hbHu58EnD3Gtlb3GszNRkqKxJgQT13Jhvii18wkxgIIjDGP
	LdfZ1uWtZbIuNPk3O6+nOSCHKhXM6ihK94iEIqg0Ax93p8/OfEOSXzzrjTvGlGSoc7LaNR+xmR8
	w52riLf0PGKD7Y7WpxZVoHsGamvvkXSYFjfdXrESj62qyDVRJVy869dXP/eFq88ycOMSi+INbgx
	40Dr4n7CS5Dy4R4bo7bbkiA7vL6IijCXogl08KAMS5HnMrQxkkmKL9R7iyr/SAcYnBPkSM7v2+f
	hDfSw6d5bVo3ead/e/TO3OfTpuhvZf9Bbn9uGk1/dHGlW8Wm107/FbcAfP2k9+/tHYkkWAQUdsC
	2hvgYjGdfOePF0h/mEqqSABoDha8FbfNsd38=
X-Received: by 2002:a05:6000:4388:b0:4ef:dfb5:d650 with SMTP id ffacd0b85a97d-4efdfb5d8ffmr221533f8f.2.1797794143318;
        Sun, 20 Dec 2026 11:15:43 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12151224f8f.53.2026.12.20.11.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 11:15:42 -0800 (PST)
Message-ID: <252a871d-4fc0-4657-82fe-a50cae8f8938@gmail.com>
Date: Sun, 20 Dec 2026 21:15:41 +0200
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
 <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261220-celestial-shiny-cat-7e18c2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Right,sorry. The tag is for the two driver patches only, 2/5 (GCC)
and 4/5 (RPMh clocks), not for the bindings.

Best regards,
Andrei
