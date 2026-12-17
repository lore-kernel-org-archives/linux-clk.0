Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514966;
	b=sSYGO6jZ2hI1GXRN9brkKmPw/2/ZxYCygTxArCQM2/7T9SiePpeZrN26LRBqI3qyMnYU
	 UhJEh/O2hD8kRbAmcyHvz3Ww5Sjit0VMdOlSZU4MCuE9mbG1ysxupNEXsxhSq7XAjB+it
	 F7phbyI92rkfMsFwWDH+yD2PnX/B85VpSDBBmy2GcAMD91onxwRA78VR+j9fC4GUg6xyZ
	 dsvi5tqdyOMqAHU1+xZk7C+EX0mXfxXi+uzZ/phOO7OCFp8V8ovUFFBo0RKZwsZ8h47F6
	 ZFIHaSdIvqqvZi21p4bh9JM4kt+Hr3ZMdhekYA+u/NWA4ifhBD+7P9oT7VidbtEqKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
	b=d/TErVyKlyvXbH9J4oo7+9Vf8D+3U2TfgaAZBjKecpfqkoYswmCdsrhuyAofDur9p816
	 kCAxVIUCK7I1vwwnTFLfaAlSjD6grOxn7LDeO0tmRAj3w2aTN59pPc4IcuyyJA8ANG8UC
	 NLy3FY/LsRWcApoIvAYjf3BkyqLhiOUI1PrBMBAkc/ZBxTYlWOpdJjanmOgsm/4lN/8ht
	 dhxPjnakCqU3UU/fz4yeyNhWJVZl47UQ65KGXWnvABd9sSzr0IVnyekoeRCC/zjqc0M4s
	 E5YnswzxfGnYrnaH04lIhP8CsIgA83lfgDv9iJOyO1zh7wiCXJIrgl+hL9w7JjNcavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DE0606A69A
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DE0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTpe2375799
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RxMFFpDzQD70AQmAjgMJhxvh
	m1ruQgREkw3LCeaZxl0=; b=lmSvJOAR++2MWXqzIdxkSGKgyura/it3xv2VXKAw
	TmxCygyGunPPrWcn0IFfMa2pVPnj4FdmVm+rc4DUqmLDt6orOUBoILP5c6xMewXX
	Tjxe+ULbct2FMmWeF9FcI0Ul7G2xmyesL03gUT449IrW3CdsZM9IatmTyGAt6jpr
	PcgxMLUBT/e3/UWz16hvbatZfkMfmMQ6QoJKI6izpumq+zyAqCmTecdS1IKpjYe2
	aD7EpVBh04ubQ8FMZd7XXnLo6R2nO2DLzleBSxR5/S40EzI5gfXpZq1qrSQIzt02
	7wb39dFIXJjvlCrdt8m2s0dmPYFQD2kT4iQCr5/+srLKIg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjv2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso35816137.2
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514955; x=1798119755; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=f6JEMGz9GG1eGmKzLTTnFv4VtZJgi8B+XH7AFG4pWt9+yDcN1qsgrG1KoTMfOKh6pw
         IBlnJjxZmmqPS7EKCgrxREUOIXx9iv4WUtmxV2u6LzcgGWHsCFj7rVpMxg11LFtsJyFR
         zqNvEa4jqfJ+d0sR+/LJoT/0FBiFaMOKHQQO6lxeLJjfxBv+qVsBvoEWgLFaHHqWCD2a
         SOZVGgRvH63EmqwJKcvC4byme+bN8NJRIjUZbOH9qQxG1AQhNnpgiFMQNDx7PaSeOd5g
         oa/10cch6ypc3QevjYcY4C1cKMM8PUYrF5nsjPvQwlQ91POBz60y8yXrPBiRCrxnk9R9
         1qsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514955; x=1798119755;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=t3lTe9YlLd2FulKrP3aqzFWck0VeLbIdsmZFN9AxoO6MRhnDlLJwzOOpR2hmSlxaQa
         wFhLYpQdKwJ1EyIEduj4pV5Gplt4uB7nGzai/Qb3cdlLCe9WhWeQPiO0Ee5iyoXgPW52
         OOF95QFzexBDJbI3KGffkng3kA/4gDpCTabM2LJ/6cXb9GI7f8Bv5fkHScbu85spEAB8
         U/c69GxVzzqRqYomW69xOYzNkj+rq0eSVTPZio2Jc+Hq/t3+6NzVxytIO06B8oXwPjxR
         5gKN+tRsQDVGiP0safm8cjMhqrFCSdfLcORApFZe/CFGx4NAheZS1YRWwsU70xzvV80b
         a0XQ==
X-Forwarded-Encrypted: i=1; AL+hErHBies92MZDwOWGQ5wccWMGH6KqQbCSpsbRv+SXH2ySWjifQfAbcfyT10r0WIZpbPMk/PSgq5fTUN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFamchE0G6bJbd3HdcppmhAlOU59I/ggqjLkbWnMrGCvf378M7s
	1EStA3qi4vU4kvuz7FxeljKitFPnnB9FJOC797zRXXpM1y1J3Y/B71Gy45uCFK8NjdJn6ASuPr+
	R3w2N9EwO6sgDmoeOeVk6o33H6CTSC336X/QuHWrhL+XuBu7UdFXlJwDU9Rjq4fZxud7irIE=
X-Gm-Gg: AZFdTZejo+LqU0Mu35WMJrZlMW/iUFKdR3eI83GD+gV6nMNyAzCK68tWC96rkeKUpPZ
	ENF843ujEnbsPHU7z1ZIWvnQ8FjJzBB6NuS6lxWZv3KdL9L0S/ChdkOY4KQ78uzzzK9154kH8hT
	16R8seUPpJ7k6NphNCxH6MHQHimW7tzkaKIoF+5+2g2cgEandd0KH1UcJH1+iSG1UcpR/ue8TV7
	YJv6K3wEOXMUpQZLIH0JEVHVIlPJbh/Pmmew+aBGoeMGz4QyvZkFGF9TisfnqrBMQUXEJRlit0y
	GYyEzICRFHfm/5Qr45xrDp5ql47TZvEn8QBYNM8du48HcvzaHiH/su07iUgQBj0jgWQH/WQN56A
	KdaBii9Wpm6gC63GnoGw7jT5Z69+8Mme8CPwnewPPMB8JbEatZTRLXbvolEss6FAqn9BVa4bRsS
	TD
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466719137.36.1797514954906;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466708137.36.1797514954337;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm291146985e9.4.2026.12.17.05.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:33 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/12] clk: qcom: dispcc0/1-nord: Add support for Seca
Message-ID: <homkktwonlrmrqmdqxznvnbrlptobpdlgrcluy4pcm6dlyqyw5@b5st6ae5rtut>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/nmmnza61msm
 OKiU559q+hjhMUerQwju90FMehMIKqyE33gdQJ7X+mnEpc0NwzwUBme7L5xPaIHMVl2clWu5lBe
 i5gfE/hzw7bRn9LvJO51VVJj9bma1q4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+9LqYdWXXjy+
 J4UHTePhUpaU0uQMSF+wQNGj4uS75mZRsOJZfLl+Utr9n+wrWRA7aCh5K48xJDPdLqnsHzbojSG
 ciFSvfNC3dZf5EhXC9BJ5I6wi+iCsHYQPlsvGoEsD+gNqJedrEA0FEVgnNgbjoGNBaqedfLOmXp
 wdkfyfPB2L3c0oFKO/8LKIi5c43jNyMKaQvX91HlwUNG8BlMrJMOAvMjbPK2EVV1MDMAwvWWgj9
 tbAgO8aj2wVXGwP6r0Q/xiStpXmioNqki9/Cx4/YcEgv6WxbIpGYehA4zpilH6WLxq/baFuz+YN
 V0njpLKAq6UqJgIg96e/iL2H0eblKhjVYVzXBnOsxImidYUV1CGrw5+7NNkXpugNFn5oZEM+iy1
 4AkVSXmKyDjlQl1VBd2J1XS3RnnLUd5jFmaAYA6tb3h+5zRU1I4I/DZKLxfF8lm0M2RIuRwmbDO
 3jlVU7vbQUah2YJ4uhg==
X-Proofpoint-ORIG-GUID: CPrIKaV7yozqRiykKBynnBTVcuE2vT92
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23e6cc cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ED2ItMzxKs9l_-SZtz0A:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: CPrIKaV7yozqRiykKBynnBTVcuE2vT92
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:06, Taniya Das wrote:
> The Seca SoC carries the same two display clock controllers as Qualcomm
> Nord, with an identical register layout and clock topology. Reuse the Nord
> display clock controller drivers for Seca by adding the Seca
> compatibles to their match tables, and extend the Kconfig help text to
> mention Seca.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
