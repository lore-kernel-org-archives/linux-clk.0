Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807230;
	b=ioHKisNmY2K2SRY5sMTF8766tn/M5F1eF2dWMnAp9oRolNlz3kArCa0Pp+EYPny69Vjh
	 0Kow3ROdO4mDc0gceq7cumqAVUn8HWJ0gIP7qDNc/enApbbHWkJlLRb512NCD+opOzQKN
	 VHg4P7HWt3HX6sf/o3R0QuHP/QFR+VeCtLv9AXCbc64oMKGeooaNm3YfMjKv8h177XYlD
	 dzPUDYRpfvWjuuqnRMuqUxZmiqh+ZvWV5sUZxktZ74Wz1w8ci8RFXFLJYMMPWX1IZ2ftU
	 gbiMJqUtlvLqUuw4oINei51IbhdLlKJrbqGgJY3rykkLgobTWA1yroYG6TptSd0jIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9At6aRAj/2ExvbzHHr0kU0LCz/mOVUqrc8UWIBqxCYo=;
	b=0DdeeO8WkLGx0yjK1+AonKT6wnWaefs9uoQUK+D49AVdYgaX9A3+/noYxOwmGPEhxvCz
	 QNMqYbcNJZNhWK441JG1oWJT3aV3Y3DukwgMb/XPvpFIM75xWPoVjABlKMzPNnawsMYPq
	 vT9CKsKj69iQDe+Ucojh2BLujcbw2/BaOPTDYd/XZP+X6H07193Ft9i9vXbyurtROkJei
	 Rq46K1E+wwe2JGeuu1mHK0Ccp/kOtb1eubX+9CtMnE1pR0FqHpbHN140WPpg57gKa7Jd0
	 A155wUallFseCeNG978D2F+rZaYrF9CiSuNLKt4usnTFa70Y+4oAP4KISDmSybHEI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=silcn+Dd;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B914606A32D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 09:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B914606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=silcn+Dd
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb61185057so3966555e9.1
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 01:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796807227; x=1797412027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9At6aRAj/2ExvbzHHr0kU0LCz/mOVUqrc8UWIBqxCYo=;
        b=silcn+DdyEgXPx2vDsm0QkxVsmvXMuNOWXQqn+rU/tLIztYLp3mRurzs7TFmtcuHzH
         KoviJ9VWHursp3XZA8XDsu2yqx1BWJNFL0bBL/w6jPsG6e6YzH+3lHWZlkD2w8eywuax
         JB16qdRMG/wfck0xagtPLAqHw8XVWbzZDd+wf6qjwAQw8QhpiamxiNtfiQS2X3tzT8Yp
         n10UwOq8DkYca9pkW+wKu8sg82wO+inCQBgSBJxuFMThiuyKe8UHTtK0qTfzlcDqceCf
         NOTpIpmbqMTs2Ze6Z88BjLgaIN1oW0bvWeBEreZtCO3JupxnWvjfiWBojZmpVyP/3g4n
         FDBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807227; x=1797412027;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9At6aRAj/2ExvbzHHr0kU0LCz/mOVUqrc8UWIBqxCYo=;
        b=NszILigu0iOqYKQeOc0auSSBRJpoJCS3RQdGfFPHI33Cxcu8dnAUBp8/gFj1lmy3kp
         3BXgcQaSSLkqmTyCxWr8S4tRkdw4f4Hi2jONFBxRe9aHyCNYh9LcBkHzRWJnEFWFEw/t
         cEj+1FMROn4oMZnmkQfOY7ZoVAlP7zkZ3RYBXuwnohmRN0jiH87kDlOzpWbXb1pHA0Qb
         fAylWeHOos+e8hcoTsiqqBopsy73QWW/WkaM5Fm4RAO3RP/JfWif0ywAodlTBCcK0iYw
         ZWAa2s6HeRQIiVwYkAJFgL6mdTAiN+PY1Oh3xjQdIDylNqQcqNITdSnvrzBvTHU9tUA1
         fZfg==
X-Forwarded-Encrypted: i=1; AL+hErHDpihOrph6A5fRWmUc5FO92UTU0Aynb3zwLTSbWPap25lQoIorsyPkBQ8jQ8xPsaC/nLq7TRENRhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VSm3EqTocGaEc6Rqm1fKHD65Ek5OzMoB/jMGQH07eBmUYxl3Q
	y4BrUlJPsLVi5IxD0rlYloku6A0RbN3WSz2GC1X3NL4FM2Ux0JiWbgZ8yknR9hJYqSk=
X-Gm-Gg: AZFdTZczh9sHHU10U2Md4PLxg03nR9+h358+MgKNwzG4oFNJTtAf5XNieMqIhRcFQY9
	7NCA1NVOESH2o0AVo5OjaBZwqXbPPK2vtRneM0k0ygBNgt9cLoWqf2bOXGV3TNrQGuQHUl6OmG8
	zHIeDvtJsnyjY6scfJboA8y0HgEs+8uC2LglKXJj50t4KC2nyHfARaQr0NpmNmksMm6YC2Jt3Py
	D0DFsYxN/GC3IXYnZVqiaemWU0o3VayTJGFuK/X4yqhmGnijOZXmkyROQENYM0Mz9w3ehLLTuIi
	SV37F7jWNLuSxxDElpyIEgMKynOyhytHyB22Ntqvvcyqo8N/u+GSFnv/s6CEC4mLXhcbtTgmyY+
	VMn7KVaTmO1SKNbgvsKlMYBXo0H+0jBU4T2tdwT2F0exP0yvdFTQMi5XXQJLacyzdl6UIbIar9+
	hH7n6bDEB4DSYldDLpWpKpiNZdBLf6mlfoWmSoqVQiAlif8tRTfD+sDtkHNdpS6PEWXafs9km80
	XW5lYK+nwxvb8YUfot57T7t+UIZioJXG6ZhcHdET4zfdwD4KbNfL/u9XUn/Xm4HeIK3rVh46DbO
	car3+uZ34devzjGwfFnqAis3WjiHSBRz2Jiid5J9phBNC7uyiA4LiSn8RvbX92+FJ+rQ7A8QQ82
	CWqA0r4Q=
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr38947085e9.30.1796807227288;
        Wed, 09 Dec 2026 01:07:07 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:a842:35a4:afda:d9d1? ([2a01:e0a:106d:1080:a842:35a4:afda:d9d1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc12491199sm16051935e9.11.2026.12.09.01.07.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:07:06 -0800 (PST)
Message-ID: <55461012-fd61-454c-9546-a5e3492b5059@linaro.org>
Date: Wed, 9 Dec 2026 10:07:05 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during
 gdsc_disable()
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
References: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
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
In-Reply-To: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 18:41, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
> switched off during system suspend when USB wakeup is not enabled. The
> controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
> memories cleared: on resume in host mode it issues a DMA write to an
> unmapped address (arm-smmu context fault on the USB controller's stream
> ID), xHCI reports a Host System Error, and every device behind the root
> port is lost until the cable is plugged in again.
> 
> Keep both domains in retention, as commit 8b75c2973997 ("clk: qcom:
> gcc-sm8650: Do not turn off USB GDSCs during gdsc_disable()") did for
> SM8650 and as SC8280XP and X1E80100 already do.
> 
> Tested on the Xiaomi 13 Ultra (SM8550; v7.4-rc5 with out-of-tree board
> support, gcc-sm8550.c is unchanged in linux-next) with a USB hub behind
> a USB-C DisplayPort monitor: without this change the hub and its devices
> are gone after a 15 s s2idle suspend; with it they stay enumerated.
> 
> Fixes: 955f2ea3b9e9 ("clk: qcom: Add GCC driver for SM8550")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---
> Same change as the SM8650 one referenced in the commit message. Neil
> suggested switching SM8550 as well in the SM8450 thread:
> https://lore.kernel.org/r/c3c3826b-ed90-42b1-998c-7b482b0cb051@linaro.org
> 
> Bjorn asked in that thread for a documented reason why retention is
> needed:
> https://lore.kernel.org/r/ufhknluapvb24r7p6sykxmj34gtjp6s4mejitj7d67uf6hobdq@4braukg5loxr
> What I see on SM8550 is the host mode case discussed there: USB wakeup
> is not enabled, so the domain collapses at system suspend while devices
> are attached. On resume the controller DMA-writes to an unmapped address
> (SMMU context fault on its stream ID), xHCI reports a Host System Error
> and every device is lost. With retention they stay enumerated. I have
> not measured the power cost of retention against off. Limiting retention
> to host mode from dwc3-qcom, as suggested there, would also cover this
> case; until then this matches SM8650, SC8280XP and X1E80100.
> 
> Only tested on SM8550 (Xiaomi 13 Ultra); SM8450 also still uses
> PWRSTS_OFF_ON for these domains but I have no hardware to test it.
> ---
>   drivers/clk/qcom/gcc-sm8550.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/qcom/gcc-sm8550.c b/drivers/clk/qcom/gcc-sm8550.c
> index 80a44ff7d211..ec903f1d13a9 100644
> --- a/drivers/clk/qcom/gcc-sm8550.c
> +++ b/drivers/clk/qcom/gcc-sm8550.c
> @@ -3063,7 +3063,7 @@ static struct gdsc usb30_prim_gdsc = {
>   	.pd = {
>   		.name = "usb30_prim_gdsc",
>   	},
> -	.pwrsts = PWRSTS_OFF_ON,
> +	.pwrsts = PWRSTS_RET_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>   };
>   
> @@ -3072,7 +3072,7 @@ static struct gdsc usb3_phy_gdsc = {
>   	.pd = {
>   		.name = "usb3_phy_gdsc",
>   	},
> -	.pwrsts = PWRSTS_OFF_ON,
> +	.pwrsts = PWRSTS_RET_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>   };
>   
> 
> ---
> base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
> change-id: 20261208-upstream-sm8550-usb-gdsc-be5a4e32ab89
> 
> Best regards,
> --
> Zhongyuan Zhang <zhongyuan026@gmail.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
