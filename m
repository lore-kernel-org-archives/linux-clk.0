Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415347;
	b=bVBbnYaFNFDkDRrS1Xdms3qwI3MDpcz1OSK28R9zYy11JyfjNiJguFypa3UECRKgag/D
	 F1kyAIaDsg9RpcQM4MQsaBkHFUZq+z9m3hDr6vJMlurxblKNftcQIcoalw/uheo3oi7Mv
	 FRTDdSksgNyePwE+xivuRYaKq6sq56qyVmjOzQ52rf78LJTv5mK7fV3iLk4saDnmaRfQT
	 haftjUultDylIyJKRoyPEf3G0f0uhHB5m28Z9Huaug2rE9+us2Rgv8CZIDkvm7WM6MSv4
	 HYi3P9AaUNcL/aFX/ez6UID88H5KCWEKbzidVdwmOBVB7lPpAMskmrymu83nNTHRNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
	b=k/+poA/WwHO0PF2IbRwJtxzX/0Nyv+UTvbyri9QNsYCAc7vAOhM5kqGuVmyVaqs+1OMm
	 JvLZ4Np+0faEsYmqQiZREW2xUYrhtHZ+sKWYsGxOqf+17DiEa3470DEiebf4nj/QidoHd
	 9se6hcRcIVUf+cXB6I3IIYuFy32NOxYcTvJ50O9tuPngj+SiOdYEqJCToxHdrr8QyPn8/
	 10JW5W9bsn/YwA5lQj7NAW0VwPJpl833dOaf1x2aMsQy2zW2Pv25Qlvpu6ELFk0Rjbd52
	 KVbwvKQ9g7NY6jTHdq3RH1OsH/cOG4scFbhmJpCAkvG++I8DvPzl6Ky/xnHmCZQT52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8C9606A31F
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7Wc1859964
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=; b=KAbEcECDGhhgWbnD
	+wSbRAKgXARX1UdNdNa8JR0iJ82V5Lx+pSd1HUKXPGJTp/Kh4J4YtJfZY4UOs0y7
	Tqb+Fd5P4XaoJIB6UPljToGPLwBaEBMVPgN1jXKB+5XqW94g574YarVbP5CAoxJS
	gpc0Cd1awahJCzlRqgmmSVMKtN8KryVP9aHSLFfnjzsC5Tkvo1wl4078k/GRqIbS
	kJpJGNYX3ZpoOoX9mBnEwSeZ7gMtREGEJPpTmmwbt/tfCIcVM5AmupoyTMjyKM2f
	WhgWX80KPuWBtDH4QSw+1IpcmLaZZKNrkWo824Wby7qDij032pFVi+QQ4uq6lZQI
	pqESWQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53353-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f039dba81eso16786e0c.1
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415346; x=1798020146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=AQeWxnyf1N9YtAyzaHcds1KoYetRGsQ+AA8MR7EHcqRCNeKbt0NJeuhAdOS3qSmc0K
         wgLFn5LwVCKxRGyA1eFWohJ7H5yAof1/CRhnQiWT9HCHRu/v4Sxtj7jVIu6dd1SrDpmn
         YPdwmfOioqWKq0JcdVBQ/OzlasNbaePJGyhvJOGAaLBcmC6OADLjBxh785GXvCzJoLh0
         uTz7dRpUS1MFyE+16pxpnnzDUvhBwRpdZncsSemtSxtAr65G0imBzQaA8xFAsnQgjMfA
         pSByvqFUoOp539EN/GxXjQ3/eXfgNXUjQ1HS55FLndgAkg8BBdaVPJoGVlEspTgIFC8j
         FFvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415346; x=1798020146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=sF507QdoNxFw/kGIdrQiF+g0gWWr5vvCqNqgopXIckamQ3wYD73ErFJ03EpDeHrzpa
         QKnH1JkyPYdTe3Apmk6N53nXHPFX9YjCBqMWlSSnqgkLEh89oC9ON/hl6hFOMbcC8Xky
         H5SR5xjctEXOzTck7mkZ6nXq17Tu+fc/vRP0+x2P7uNtYLRFDHK2INfbn58iL7sDpuCd
         oGIQZGpXQfySORBXHbPAE3a5GDNw4OP80FqB8S8t8qZ/xxfWMs2UHvsrqDn9LH+JzvGR
         hq4N08t7hQhBkv4m3PzXqtfKUrmJnBEqqt8Xh2FoQicKxCyp+uqA5dtgw7WW1c0MQOW6
         J3WA==
X-Forwarded-Encrypted: i=1; AL+hErEZ1c9DeRH9czjqWO5PB7TtULO/szyk9X8SOYVTyZIPX8bo4N81xTKokRsD2TdwFwJpc5ML0j8Tsr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFhvW0dSqG2T+VdTzzXF5Zb1HZ0cS2Jw0riyiI+cFavBeNBcE6
	rzVNHjVhD3SI7qJ4as+JD+rc1MOpSK+W0y6oprXQ+xXxQGbgiQdD6B4PfGIIaZjQFaxqReMtFAA
	1DXILRV3+slY+hdXM6SYbbMSPEmy1o4os7+cY6HzSWtkdVlyF4E+eufsftZlBv6k=
X-Gm-Gg: AZFdTZfElb8omUgWKiVfrwl1dZLfidnjAoXOLJjPAWFTxR0L6brFIyTnMCAX9uR8Gmj
	eOQk3CPCKxf0bpXfcVMirG0slQvoLdilHXi+YDzB98+yP65EzkejFLc7gJbRk5UJP/mpILCS95J
	K8tlilrQIHHslK/ZcIRomj94GWPfXDa6g/0mVs6q4BdiASCh2mrEQIswj4yI8fAoSscxRUxW3vU
	bT4p9QJQmxxJIP+58yGx3ipfsD0AVmImKX4FMZbfm+i1qo9/WWQr6/2Zc3xzSbS9ucGPnloMpFd
	MGuFzREtjdlRlS2TJH+qe6aPvNJ8hpo5niqedKjIO8rknw7i3Jz8h4cmad44abPPv1FZ5tlLBpc
	rnOZB1YrDkh3n5yE8YaQK72M0L4Si/E5jivE4+soWRmtTnr1Xb2P1AvRAnCWHCNi+e0T+ui+8OW
	qVjIZTSA==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234748e0c.3.1797415345746;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234722e0c.3.1797415345264;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm65203166b.61.2026.12.16.02.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:24 -0800 (PST)
Message-ID: <7b957238-05da-42ba-831f-85abbf09cdf3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:19 +0100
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
Subject: Re: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rNuB2jcJHxTuqd5Z10jWjuQZCBP6ZHFM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXwYnsmrJXGAxv
 at6wvWBxqSR6xURKAulN5CG4YJ7zpl4F5AH8yTCiDAzpczHUx9bbBYf1OpcZD2BcEdQj3sgqiN9
 Nmm0MMH7fOcv5lI3xQEZLuogx1vOojY=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2261b2 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=q-W_fpxK4JZfnsOTfVgA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX4v11vFqKuXpg
 IdFYA1YC+1EY3tJrLlNAc+zBDayGn3DeNzBv8hVz9lb+Sbka/yqB/Z757Xz/uY1sHqZAVqkAAwj
 YfLwsBRepiulEDqL/v8bbovXUS2Eay4gNxiKmOpguOC+KnbgSSAna4A5jcBxhQMP726P5FyBSqi
 zU7NtrG/rz1P5vLcUocGiRlebhdxiYCVaWW43gc0JjqJwzqAcbX9i+vuX3rphuYS+QbfTQ7W0bx
 AngbzAxgdPKmIuS4FXqJ7GSDaGv2YsyhLsdL+55fP0YbX/ADyAnmtqtLCNZeUIXYtQBOF6Xz+di
 7u5iC2v61GDu8UEBFX1n9SglTtVppoLzY8C2ud+9zYLMIpuXVorewIfXTCJ25tG//BBUGcF+Uz5
 v1gVEeGo2w4SgjBkc3IoBja57EGF/pzeTzvPnOCdBSXgKisZPbwmp+ebuYY5m+VrwHGOnBc1HYo
 RP6YmqTPrhyMbEFg9dA==
X-Proofpoint-ORIG-GUID: rNuB2jcJHxTuqd5Z10jWjuQZCBP6ZHFM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The MSM8974 HSIC USB host - a third Chipidea controller with a
> dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> described, leaving boards with HSIC-attached hubs or modems without
> upstream support.
> 
> Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> inside the ulpi subnode. The controller requires the VDDCX corner at
> nominal or above while operating, as voted by the vendor HSIC host
> driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
> up to the CX rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
