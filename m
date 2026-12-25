Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222639;
	b=Q1i2noSKXPJDe9qqwrzqP4m9jbTHVrADcIgbhz2F73vsCTQ62ijoZyi/dYfLZVebZ8nn
	 Wqsiokre159YbQqu93hhW4yy8BVhVDxoHb8cX9x9ugZSw4hIniF75HHsI2yaVJ8G9koNP
	 BSlfZczBE8b6Br/P1rfareQBOQWHetM90GRp6uXO09PpCQKTka1HTcJenggXogPcqw/I7
	 CaF0fsihEQxNzktYO8UmAK+GNOQfKOdQ5IWoQp+GKwzIXz09rYNu+vcElA5idi7eVCk8i
	 INoDBlzA9Cv6xzMpR5rHl9+azsMfMNsEGI0xPKTGyeHYx7jl2aNZxTN7J6wbUUlLMuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
	b=xqd5Qw/YrpzXgSn7BvSql5lnu3gANXJR0l043I8KdanKNBZ8voKVk+1LjsqZKKPTtWpi
	 DAOc5/3vwHLnwfB2ywPY5nXS7bupmWVHBqAtVBJt6w+LP1L74D/IkiFSV60IQxMoq1BvT
	 TYomZYb2fqCuWiXsLQ9MRqJP+fm90FJ6bD0g8o2HwtSi32g/f7+9uSxSzqNBEbR7ZnVTX
	 /z43wQOjMEYNX/dUPE6SFNk8U0rqmFFnjI7TTuv1gXDenLp7VN67DJSGJaBAbBD8ObeM8
	 AdN+lV3qqgOLDIaNjZ5fXiF9J4SRRvoZzlFERqwSyuQyfsvlveRK/2VAFvtbwr9gI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F48606A31A
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 18:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1KLF776942
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpdU6S6PJOEkYJGlSH9laCbO
	vYCWOt16RLRxlhAY3FI=; b=bUXGkbjk9e6GxZZPD7jncb+i61poekiUWnhokTD/
	jo/Z8E3mFVK10h4HiUkTVjTmZ2ZhOZ2BQ0nR/8nq5CI/x4u0Ml3UoExxs0FmcvAt
	IuWaWnb1aNqRUYXk3d5CrMWdzrt00Tsms/jjwS1bcNYieeN8ncUGYVQNWOeY6tJd
	XWReUwAHyNwkHwPJCpXHXsELD+0GOksiTa1A1IKJdWlSjPf7CFxOde8eX6EPPPRQ
	JglVPEAvSVELY50fzVVKKlKIQpMTFBVVowToGkOkx0CEE9YbRLnnyIItOrWurkGS
	o0YtUhz9MWPChQw5CGPBySv+ESw8ti64s69JJShsc1jemg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v9a6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso632278785a.1
        for <linux-clk@vger.kernel.org>; Fri, 25 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222637; x=1798827437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=aGwEGPI97c9w8jdBG1g3cbyK/J3gnW2af5tU7gpfoMTKfpGdQ7+jG8iom6jG9EO2EW
         2OgvmGOdYRxbIgJ47pJ9dPZXpl0S8RzCSxdsWRge0Bbx37LVq8j9tQk+L2jcghkRwbGT
         L6ol8ubP5wLb8DxZu1ORALGz1BmdJeTSab8ux641nONDwgTYSZCakkiRdWxoSybMdVwg
         WzQ7ehuMwI0n+EecRYD6G+rgjTrhasfzuubw/cp0T5avM+CGtrlQxwINjnNjjxUxlsgW
         hLqOnGpO35oMxgQcNLhNwe9xWwZZTx3QZwHAyXauhsQATT87mCZdoKqrVrK9XXxoQy6g
         TMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222637; x=1798827437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=JIfMJIFm/f1PTzeLuYtgXxakZOgYiMwMXSB8Htixv2UZeZQ2RrngXa0eeDxCilMasp
         hQOmiSxqLfAHwE57H3mpvF9fAcEpYxGpAsK0J9Mey5p3Z+MOn16l6viyKCxS6MrOwB3q
         0csZ4lueJjGjWiYwe8hgog86AgFK8erimAB5hGoHZmh3E74ddpQ7YdzzXZcXzJOQzGxZ
         IP0oWjOrTjEGCDZXchjfnFmidCo7p8JjrUmK75rJy+VMGVCcpd1SPToXDL8zA/Ly+uYQ
         D1+pbYW6x+gZUmQcnDqT9YOaVGUWv2rpyj5IidS07CCmuvJspEDVnO7lxiffYGCEqMx/
         /Tgw==
X-Forwarded-Encrypted: i=1; AL+hErEE8BLmes6PTRABTAlG2h3zUqeXg00nJ+gLP715VnrreSYLWrN6LYAbDWEaGj0aiH6rKbsd+KZJlE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2gjlARvh8hIkmDWLbBr7g6tSasINS+fI1t32zpAkjJ2kVKtPc
	bNdLiGfSfxovRsO+jqUjUUl6EvT1vm2OVf+4t3h6NDpn/lssByYIochw1Y0h8BFo8tD04aSyoXi
	HeFUoVyJ3s1qBrTiZ8UDhZlkxOF3HwzaF0ywd29Sw9TylphqoHnbHpohEo2Mq4x0=
X-Gm-Gg: AZFdTZcQ6ls5HUAabJdln+PL4N3iuhk6inZRF2JHda4Jg1UjVL4jZmEFDEICvD3aEZW
	X/+7oEVh43bBzRZ1MGUr9xmXdeZllEHHIZ7WyCb3ZEga8hqM5fsy7/mKfeE1dumqLc/iguMUC4C
	lYs+6Ly/JRkQVBUN4pWFUX8/k8fX9OdoafWfO3k0W918lBUqpnB6auJVR5Qzlxy8mRNwQwx4l7R
	SGO/sKdIjkZR46koP6Lyl3ROmfMJGoYQNVPNIb2G2YP1WkxnLOB0+17Yiuh9XCeHl3UiWqWE/2C
	FUhwtJgYPY/gLiN6cNXoC8Ui/JsyL52PjuLgPFnFFBxBxOd9GWg6QJ78mNiosPLw/h+ABTYhPTL
	h96ArhkCkzLZe7F2IKbu0HNadNMykAkRXTJ3H06gYhUU7USFHEZ/+nJcSVQe34s6GGCS1v5kzjM
	+/2fg3qaW0jVqhQcTT3sBOSwdIc13KbjUDUKedv/ZUNJNkpJ9x1+50/tMZ2qtgLNy6Y5RNw0gV
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343816085a.44.1798222636956;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343810185a.44.1798222636480;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5af6b5226sm1930836e87.4.2026.12.25.10.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:14 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <wlxorady6gxruwvfnbxw4qosoyuaphnjbyaprl5gtxskgsfazh@gfwiiorcj37b>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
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
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX8CuxXMoBMkQj
 6Pvjv/61wwoUCxRJSwUdbNS6IpFtfeShE4LyBhCP2z8wkUtp2F93gkLNe4qPXh96oXQpRERpuJ6
 GjF0oJUbNzG2JLExfb/k96bDSFcjbZM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXwhlPB42CaKvu
 cbajKjEujsEPEDbmtIyyzUHgM1FQU44Jni8fu7b3uLDk3pveLfZZWwEgRuLaIX9KOUhsLTCMkF7
 /4BlSCzGCtEkmbNPNxSgOzblGwgZplkZqrPqYpk5JtulXn5EneqwjDa+rUP7TgZG7WJHRwEH/4Y
 2GQyPKmbPQ2JFYbSdc/pF5XReP9R74Q39yzixWQd/DOlJUnAzy+jlxVjZdnD/j2pRJUpee93Nc0
 tiubCx1HdNgy0u8CfNjcYQvM/0b3LYC5Oq3gmwXTyzMIbGislKXiShV8UsomgQ+Xvdpy4ioh3a+
 QMOq3BpLx2Pb2mWBHAUDAVIQQeDiV9vz7NBF73pDwQhSIockWAP/y7NZ8SKSnqNJI6d10LyrYMc
 x185tIobZX2mtZkg/ZHUjH25Ve9tTK6MeEQQXhFcDwX330GEDJHSUEy0DpX1J8QIy02dmsixhdJ
 2PHH4lswdRSD1d2P2KQ==
X-Proofpoint-GUID: 9tIWIP1NhskspUEoarNjhhfkb_TzkEfE
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2eb32d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=XvO8aFJbgqLWlLhfcPgA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 9tIWIP1NhskspUEoarNjhhfkb_TzkEfE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:07AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> > but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> > corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> > scales the rail, the top corner can ask for more than the regulator
> > allows.
> > 
> > Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> This belongs in pro.dtsi instead

SG is another name for pro. I'll check if it should be squashed.

-- 
With best wishes
Dmitry
