Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640182;
	b=V78S+ADLx/bMwPbesbgZUoPBvasO8AbKIJyi2+Nv1s0g4lTQnlzGFJ6hq1NcvUyEESB0
	 ED8KtrhvPHzXPOPFUwuQNcN0q3xU6AHoh9IMHXthWPk3WGexdV3kVHkgRpOwwwhfV2U/a
	 otCIuBJ+hiTqfkNWnIf9Ky4/sJl6nmZCV6QS0s3X+7ln13xhVdHN5NYZ6T9X3SUV+9rav
	 Eiatyzys/cJ0FVBmBtA+EFstjBVsEW0nTyVjiV8Iu9RQPgF+itfXGO0qmIfJdu3ggmkdK
	 WzeQqsJ4rdnoAyNNk+NLS7w5MFbzVIeKIa1X8UVQeJmTS6h/B9QURhCLsWxnrnZC3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
	b=VvjFFJX10COGerJdNdjMBhd5npNCsOFN5xoYjNyJmYMF5mBsD5ZTATyfrF0drkF0ELSO
	 axS5t0vJ77l9KlkH7ahWRBDg1B8YMahiNzeassB9eKGlXx0ATT6qzt0rYy727JryzU6VL
	 k8yEXrnx/2r1ZaUXatjyW5nfuTyalMq/xWfRZX6dEX9ammNBoxbaTZWgYaPV8MyeVCz32
	 hhlYY523tebXmqmAbOQThy9E4aZLEiYd5jWcgW173DpGUcS7IHKmYX6n4gsikhJ4GONXA
	 r/7SyJuv0214x/bmDyjW8g9B58vpg+dCAWvzt9mfN64KFSvzeDt68aP5r28Yn410xSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQh66bkZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Enh/XBv5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AA3606A31D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 10:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQh66bkZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Enh/XBv5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ75c3048152
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 10:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=; b=fQh66bkZ1P8oE7EA
	8xvE1q+FE5gj+pXrr1Tg/C4V+LHNHQhDQP0VOjMMzkzH5ESwv6K13arnR9sJnb2x
	H02EzOTMNVjhRqv7SnO6vb3+uq8LE6p/dhH8+ieCxk68KCm6jFJ79rGSkRo+lIDq
	9OeQUxNtl2dvDWCoveydnLm4gtkE4mPUbGUGOMKufjgrrxsDJK9Xu0W3hBgrbWdn
	mRcERvPjAW3729OGvRjXL+diqT/LRTDqntW/go8NS8TPKPcSo1HQedb6c+ueZL+C
	ofEbbz+Uf7ss/3go2IE4+vRj+MjeZJWoRSUL2II1L73Ng7WpAKZPP0RazrWfD4Hn
	R/zxfw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtq4pr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:43:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso6758601cf.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 02:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640181; x=1797244981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=Enh/XBv5xMMEsokBiDX8UaRe/GppMXjZh1C7NpBpkPa74AQ1d5WL9Uh87ziGqYY/4V
         yjahbo4mXk/zentFrvKU70AxRfLSoP/pmornpGbF4StC7LFyGhC/V914AViKPb9GIX6Q
         WuNy35ZCyZd6otJug2jpg36kBLfF34dk9awKWyRCEyzAs0E3tlTwKTX+G4Vu+naOAS/K
         n0mtW8dAOuclZRsgGlsvQLUOU+yovGto0PrlL5OcjAaPzOcWUi9nF86WUFatANVVycDw
         j63ju3Qrf86WYimhQhJ7FrKsjBwJGWN5fbTB8BMMP/+C6zbelbuzn6o7mLP2VrbRLngC
         Gcfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640181; x=1797244981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=CxLCpKaB4RaM6mO6CHAqtYdM2Q9VmO2KWSR4SLLWSGPWZjlokpnluy/0kHdVuSFKO0
         XBu+IsWYbzytj74FXHTLUzUGGwvhwazhAxZp9GZ5FbTfE/bTcpbDNpIUn4OaF5rfXnF6
         iHyYUFpWqBaOMyjfPVzZw2M2+9FdgLo4uJ62z4YaZ+5Zdl7h8UZXQ1tmCukXPdL6nVgd
         jIb7/3cUuU4lkBQrViPKru8hVuiGEQXHh47O9zslTp/6epW4+HDsHiLTOSof9+jvfKwU
         PPl7W2lmE/A5gKlmJHY54Ynq/y5VVxwMMcqPq6a4IGTOzvJiOrbkTSHC64Fd38r53GIS
         /PZA==
X-Forwarded-Encrypted: i=1; AL+hErFO2/m4s5D092WCeVaJhFEkp7ldvX4VlQHemuZXRf/qwXdkuqT7xyWdGsmN0NsZvlFNU3IH29nYz9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9P04wQIeagT0ZUaY/lPEL7TbxuSugK1/smmKqDWOm7M08hZPSu
	QjeyOSxAVcB9XIb36eh7/undsvGa6KcJmYkJnn3sy5VdmliAft+Vq9zuMGgRP4TpoHybP01Omm9
	RhaF+og3xIib483GzNTpVfV8k8mg7VFybs1+0Sj6hh7o/h8ahytPSD2BVIvoQsT8=
X-Gm-Gg: AZFdTZd5y7g2eIL+r3QJx2bQ/1808oJPk/l83XDdB1s3EprITxBly3AjZfINhP4/fpx
	Fn336+54Uy8JAgM7q30EiSFmgzW6V9GKgBivh2AKfzqsMbfju2K9HJytN0v26Yv5CIhP3fmnIp6
	3CtyZxLyKRPKcjFgUe3iCceA3jbJkOwpz4s/Z1n88v/Q7I4xatyqufsql3w0l2rnLeksgmhhJw7
	wK0VZKv8NCicq/vtlsujmnUhVaWYOoxmguYQhSMOp7jhIsKvOokeSW7hl7Rwcy0GvI/wvdnt7q7
	Fkf2KpP/xEUMUPFR5I/1h2HgijocRIKU/9CJqJaX0ia1/RlBu3Kn6FAQJ8L5OisvKc6ET6n5vDe
	OkfmAb1nCjzvGHHwCA/x5qpj7QX7V8rt4teIlTiPZ3bUbCbgTMGx60UYnPox2sw3o5NQK8w==
X-Received: by 2002:ac8:1193:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e464b28edmr112724121cf.4.1796640180426;
        Mon, 07 Dec 2026 02:43:00 -0800 (PST)
X-Received: by 2002:ac8:1193:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e464b28edmr112723891cf.4.1796640179947;
        Mon, 07 Dec 2026 02:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.42.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:59 -0800 (PST)
Message-ID: <5942b3ee-3607-42cb-b34e-947f884c147a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:57 +0100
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
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
 camcc
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXzarLlSygGbf/
 3FPMsobYVkEzzTcyc8VfXprIqFQPdq4llJCCDD5QPGZ0Ro88SowhRgHpH1u5fdxkzYJHtKeXiXn
 M6zuOjneS7tdW4wT10IdG/NCmipW3umUonZV5fOOcZJ1wMT+yIpf2kFfH8+k9C/nCeUtAz46WFu
 b2+77fojxWe3LDLsrosBG7YVtbsTQe7M74M1DYGu7dlzYaxZqJQ5ZAo+98bW2/uvT7sRT+s8Y4G
 2M8Nxs+o0qr3ss+MtEOYXC/5nXzILPuxQ9Cc3FQh+a7xJH/ZyvUWG5+jHMcDTe2ktTS1YHMIisM
 t6aHqbfbwbwlXI8PobjsN3YWlIJkxR5EdWwwynHqloTcenXjHZ6RvYhvt7qEiuyqSs2whi/DZ/e
 OhBHE9a9czC7fE+ZgeeKVuMXxXWIe1y6H2wZrUHx0VG4IoslvVjMvK9Fx8JkwlOfFpe/ly249Ou
 zAsjh9cTtFLR5A+cEHQ==
X-Proofpoint-GUID: vcO79eavUAfU1TuwZ0z1XWslyQoz-KBN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX9sMbR4nL8BBo
 4Vxr6tMdqORy9x4u3x9wxX1UBCzdX3nFIU5E6CIZ44JObj33BqXTO94STPCUjspEh3yl5G3kTHE
 7Klj6M6X+xDFpxUK278nhJehOdHVYfA=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b168db5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: vcO79eavUAfU1TuwZ0z1XWslyQoz-KBN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
