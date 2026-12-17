Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501623;
	b=17FqWlaZIAdW3hMt7HY+O4N0LSvTrpGErlR/FNXDTLRNO9LI77VVhrgQ1Ic4sQjxL2O3
	 Kk+NjQ+eaYqX/W2a6JEm2Ua7gz5nH3pKYfQJ3VjY0FDyZ/sQvP0HSqpdiClnVNCHdbO8o
	 TxLdbDQHAFgeB4NBYVKxl3066gmUIuIQqgh+rCPYS2OCQ/iNayWEJxY/yOvwQINhNWrxO
	 xmV/3HDQxdDLvX/zRsAMiYY8g3RnLVd2EaskrPI80z1C4iVw03OOEVPkVeEkT9QqnPnFf
	 dlzvtCa0aCu8V/J1tTBw0HsgWRVcT4Uy3kSH2xj3x6pr2v+XRJKuxl+9eZSgXvOkhEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
	b=xuN3JgtwNDLpBn7qrBAfZniMJZXJPacBM46ZvdrrvTX3jYfwU+BfICKs+pll4xerC0Ch
	 hpAZCLEoWwBHbd3mrF1kr+/TNKTaS0ghduq4CegS6n7CrwrtV9SyDMb351pdNCRm/ho3Q
	 bf+5QbJYA4kw2gOIeTlh7s3IX7ogwRpW1nWpbWhsSBZfSZKEp3RLUtlIL0ok79y6xnDId
	 WLQWZHK5QXp4l3PUbJk0HDilux17Z2FbKfUXQ/pWL1pfVqS1TQdX4OTbX7jutbwkqZDDV
	 O6MIQxfbhh553BGUiJz346dFbrZRwS6j26N/n5ZMsLsSd4r6xN5w4DeIlVCU3matZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBR3OtNM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A9A606A32C
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 10:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A9A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBR3OtNM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec721089f9so204024f8f.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 02:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501621; x=1798106421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=GBR3OtNM+ArampAz0e4Y4YAEYqnChZRHZB2G8BEcB3ilDGoHwOH7O1Rt8woab2AwpO
         VCW2wH3vbJOxqvEC7RfQrJ7z1q8B1MVZInjLa+wM/ak1NupnHlKSVaM7Eu/LhB9kgMIF
         0cDa+i9rIDE/dUCdKqKPzTJ29YbqY3asWnamsvBXPu0LDuBfzoNFnz9NyHmJaiMrhthx
         5q12Lih3Ot9WuvJNYgZcb7pBL3qexjXh0Vf9EIbpGABb7NLuLBahMhYgt4rks8dGhqWA
         zBjFOD5KEL4J5IESEqb44ULJYWq+ws0ZuuSCiITE7nOa4mR3CQFdtBO8A11rEGVi1KMd
         A+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501621; x=1798106421;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=T7AlIao0BlSKLKeXf+DcPZqllzbEt/78TC/ZXJLEkVi5VeXpyIxfgvnYGGq9p3eEg8
         YzlA9KhZ+VW+Czgy0FYYVEM0BnXmA+OT1YqypkZwsg6NBg0ibEXaTaqMDDmpkrtw/mwJ
         nD55U6sx58XMkxnkkMjuNWcopVfnIMGHyxonARIKTUNLDG+F44eutlcDQhla9NpH8Kgl
         3o0HzmWyQ7Z3ia+Dowbkh4p5RyxqMkATgbXYyRFSw1QyfD+HPTmqb6Ayvh6OZy61gTfr
         FchDYSikKitPNhqIU69b2tcNwL16iQfN7eORlmZ6sugp1fJYdfsEh0uPmGHvCG0f6MOD
         1lSQ==
X-Forwarded-Encrypted: i=1; AL+hErH+vIkotgfVxvbr2ZE1EA/CUUzw2E1XPb0akcJmmsmF+riDJRHNlASb7SH2BN1vxR/fv2l6B03IAw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEas2GhOmfzwE4EA2eWlYCSpCGE927xF7CKC8dACJuOKPA3booC
	P+RYr96d17uepGxWUwjuW6RPgJv9nQ2JEry4QpvkSvHjq6IVGtc/snVq9tsu0mNPDWg=
X-Gm-Gg: AZFdTZdEHGx1tLC5ebMw96fdH5rqRvqqeNx6zaoNn2XHDnB+RdxhHW9tj35i835BimP
	gdxtfDT60eZmuVihqAaUFPVX4y4ahowhSf46D6ogAWzFs639lXCdtEG3XPYEdfyEzXQ4M93rSU/
	kPCleuHgYyWPrmbZiHBFKhyCXxKhuSnDBsXvgygNTJnbfy5n87XV07CE+tZD7Nfs4h875WCRYzl
	RG4QFEmOUE+L4ZUG/G2zLc4SGGpHg1mvoj0qKz3M4rtNArRldXc2x6FXC879HcSndqPhlFQChvS
	il9u/6g7C4mUGOeOhQf1gXkyAIoiEy13gYbiHUUwXDHz5bg7FuUka53t40/TMBHh2VXORfN5rZr
	MVRse+ALJKpEV7wLVOdzhoFQqvAPxS8IOIlKlf8YsjUfa38x5JnP+dmikGlzlLlO+h39RcHqk7w
	SboJSMYRzOUbPUyOMZMH3z32ciNsMVcu+0Sg2tMvU1Oumf0q1Olk0T3f5HeHirf9Vwj66FyZ8U7
	uNCmDKnVEMKsIMB9vbP5FHJiG9Osv2ZEuQJ6OjbnMpqhs274Y7B5W8YjoTyaFyznKuuBK7280OY
	olTE1/2j4wltjPy88LVbqfYELW5VDQY5kz75Tv8XKst7ao/+4blVgIpI1QQ2mlrSJlU5cV6Ccqf
	mqVjmBnRxmXTaZpI=
X-Received: by 2002:a05:6000:29d5:b0:4eb:4194:3f4d with SMTP id ffacd0b85a97d-4ec1dc6d2a3mr1610730f8f.15.1797501620325;
        Thu, 17 Dec 2026 02:00:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm12214624f8f.53.2026.12.17.02.00.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <80b36cd1-3388-47f8-af20-bb7db594b675@linaro.org>
Date: Thu, 17 Dec 2026 11:00:17 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
 <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/15/26 13:01, Abel Vesa wrote:
> On 26-12-14 18:44:58, Neil Armstrong wrote:
>> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
>> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
>>
>> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
>> controllers, the HM, audio and AON controllers. With the audio
>> and AON keeping their iface clock enabled while in use.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> 
> I'm a bit worried about what Sashiko is saying about the CCF
> prepare_lock related ABBA deadlock.

Thanks for the review, I've been analyzing this issues which is
not specific to this driver but all driver using the same pm scheme
and it's not an easy one... I'll try to work on a fix.

> 
> The patch itself looks good to me otherwise, so:
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

