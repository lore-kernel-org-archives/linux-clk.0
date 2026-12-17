Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497303;
	b=czm8KOC8FMnPnhCs0fZlroPgyXIRj0V/3MSAMhqdpuPVYZRny+e8ZGLIhmqeLYjPBZPH
	 nFeCEQD5ZWN4e/Lht71oKivJqVwPChmL9Z4uKI313KZcriAP5LcfI8b6XdYDSFMAOYW6T
	 jRNBITSAI5MdGYKD25aicAmmuzgVj9Z5T3ea+Se1QCDF6s+unSxfl32vf6PL4ttlnzUgx
	 SkQpCFBynVuNRm1IC/S4HvSvRci6oG72xx871/Pe9m0vdHwGTPH0kNhWvxPG0AaFUMk0u
	 h648aqMwFWAHjoUki1NHhfM8/lDF0ECKGf9EIOnwJFMXmlQ4g2yD0V8tV4XfSEWq0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
	b=xlVlQ4ltzCn5n+jn5F2+VhJZG7uAvmf4lg1mdCZIuVW+sNctDcQEnWnVtTTLbnHfWfnG
	 r+A3nqxWtlzh4DltjxC3dTnmzDSfE4kl1Z1rnhPQ3Kr4poYtCRKa2LiVRE1m6FJYvFeGT
	 F/EThzMqv7AJboxC3rtOeVQFQiHLnqAYi1Vp7S01bzV7ATffDc7HiHBewh2P1Z1cmEe3N
	 NyEB3EDRmtvzGDxGXYTixBZ8zLV25ziB5UPdcdp4f1r0PQo+1Y3erWBPthcR4ccJVay+2
	 iyIo6AqkG4kwij7/Ke1deYCEJKBo0W2oJDnNuOjZILAkL9RG1pUHILegiGd5i1aSiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ngPEZWun;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752ED606A689
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 08:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752ED606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ngPEZWun
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso202862f8f.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 00:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497302; x=1798102102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
        b=ngPEZWun+ksqvx9g5B3QDc9zt55QamyA8l7dyT2LPRaaXjuflXHb2WV1UPX9k0aCIn
         8SQg28bQeTcXw/SVxsgGGHjh7utvM9aOAJ3y5fftuwqxnzAkn6p6V+gm13hyzTSMlxcu
         1DA1xvjJLGf2PmAjPJQeIXkCjB0/YxTHhUxORGz+ghY0nW5Yb7voGoFMQ84k0kvPiE17
         f8VBiNpB/jCGBqPhDgRd5Q1tCMxFdgus0pIxkNmWF9nroP28qjJCCSpA1aeujIkjAKQ5
         7kEQ1foBeZVVzAyHshEyX1WqaSplBojFrhbh8GdKwnYXcDEr3J8fm46jSNkMK+esByIY
         P6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497302; x=1798102102;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
        b=Me+bb9I37cB2hdwrjMaksh+gPxGaKaPcWiaSk6vCxGHa5dhocrvmNAVRKmV/V7WaY7
         aZMWzzkmwmCvFe6W19FtHvL+lj8p3ID237c5zefWURR8vlkVf+tDkWRGMo31uKjaqvtW
         Uw65FgYYPhbnmWKKkUc+rK1RbzdYHx7C/2JNEqZIbxTSC+N1seUU5QPybVq/eqzOQqFt
         ku2Ata5DPQJBoEs2XkeXU+zc7BaWOExzu7gc5ZaW3zz7Th4uhx+gwfP1LoysaSMyePe7
         /feyxHN7H3h7QNpynvTwRruaoFuJAoQF2+GNJck1TaVnwAQg6vR+1LDHp6Nj5vvNFKZt
         BspQ==
X-Forwarded-Encrypted: i=1; AL+hErEtYH4C/fv218uxNBSC+NWteSJF8kBdEo47Dmo/plSYhWpziRCyV8HVphjrcMpt11KS0ZP0JsC71+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiIg9n6yDXBfER3SCAITmYCSx1f6/eG0waW4oTfuktKp6cisok
	FEga83xU2leOZkLLQcXGRsVYluncPDBNN/Kz7b1L4aDh44iRCQwFSZmnPpbMKAeS4a0=
X-Gm-Gg: AZFdTZd6Lxkf48dz/fPXMKOpJzfDFmwXw5AflJs5DCLeD0BGa+C52FvBxd7kuFq5cCO
	dHHeDJAB5tZJ7ekhR7Yr29iDJU7n1GaCCn9+L7Eeq/kZK9kGSi/YpMuMUh+xeETPvyIhGk06hjl
	kXEJ4MbpJgrfqcSUunju78HIadu3PYRsaNOuiBt6Rfyl9bRUSMqe9Sry2/k1RM1PPHVxijdPJCV
	6oUSvkHNUv3CzHppx/vATPWxPzHqXt6vKtv+p98pCOyGFfFD+RjpHpGcWp2cPs/kM8wxrTbx+CR
	xLgzPxo06um04Sj79Jv+5n+H9MqOKKs7kSw7QXcEZ1KZxuBJkwtAeGlYd1yOtvK9hhkM70Iez0Y
	XUKeajV7SIZI01KqqHC2/gW/0/rirLi15OXWWbcJs1DooXzqgjzLxaVAKBSctTX8p8yJAaSQaEP
	aiWyff91WRklZTB0Oh0q2wPetGGVElZjLPGu+R+mOG40nCAplcjUan1LHEsO2fN3pQzA7BvGmkP
	+qRJRrqJ5qBy+/6Gyb8dpz+H9K7IUoIni2JgF1FC2hP73hY5ZL5vvueHGes3fOxP8O1BIJpntd8
	Ux6jw92w52R+n0FuTeGS6utoWnOPoBFscHeZN5kkUAhXdL8BX07JAhfBSZaB2XmoPzJhtQDA0in
	F9mze3NM/5D04s6s0Klg2yq9kc6N2Bw==
X-Received: by 2002:a5d:6f01:0:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4ec1cdfaac6mr1738184f8f.26.1797497301728;
        Thu, 17 Dec 2026 00:48:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11091815f8f.9.2026.12.17.00.48.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:48:21 -0800 (PST)
Message-ID: <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Date: Thu, 17 Dec 2026 09:48:20 +0100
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
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
To: Lucas Tanure <tanure@linux.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261213100421.907799-1-tanure@linux.com>
 <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
 <20261216154650.1406363-1-tanure@linux.com>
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
In-Reply-To: <20261216154650.1406363-1-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 16:46, Lucas Tanure wrote:
> Hi Neil,
> 
> On 12/14/26 09:51, Neil Armstrong wrote:
>> It would be better to reuse the current drm/meson by making it more
>> modular, try to move the current GX/G12 code into callbacks and implement
>> the T7 with this.
> 
> OK, I will do that. I compared the registers: of the 81 VPU registers in
> the T7 driver that meson_registers.h also defines, 79 have the same
> address as on G12A. Only the two OSD scaler control registers moved. So
> most of the T7 VPU code is already in drm/meson, and the T7 part becomes
> small: the encoder routing through the secure monitor, the per-OSD
> colour matrix, the OSD blend and scaler setup, and the video clocks
> through CCF.
> 
> My plan:
> 1. A refactor with no functional change: a per-SoC ops structure in the
>     match data replaces the meson_vpu_is_compatible() checks in the
>     plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
>     (G12B). I have no GX board, so I would need help to test GXBB, GXL
>     and GXM.
> 2. T7 VPU support as one more set of callbacks.

Great plan

> 
> I would base this on Ronald's CCF series, because it also changes
> meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
> should I wait until it is merged?

Sync with Ronald, it's fine to rebase on pending patches

> 
>> Separate nodes, as today for GX/G12.
> 
> OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
> (DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
> node. The HDMI PLL and video clock setup stays on the VPU side, as
> meson_encoder_hdmi does today.
> 
> Other changes for the next version:
> - The T7 HDMI TX PHY has its own register block in the analog control
>    area, accessed by MMIO, so I would keep it as a separate PHY driver.
>    If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
>    series lands, I can move it there.

OK for a separate phy if it doesn't duplicate too much code

> - The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
>    their own series. My vid-pll-div patch does the same as Ronald's
>    03/18, so I drop it and use his.
> - The cursor plane comes later, as a separate patch.

I merged a patchset adding OSD2 for G12 on drm-misc-nect which can be used as cursor plane,
base your code on this tree.

Neil

> 
> Thanks,
> Lucas

