Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994066;
	b=l74XAgEkuAatRbqxSYm6tG3VV8x4mljAgnMxXQfEbM0N8c5uvZkxkmRbRF+m18UlBQvs
	 3zrrlYhoDS23g0FC/qgr5HjCE5pkxT3z5oAO4u8/NSC6FylnRqwgmS2M4nd1T6lwo5Sco
	 Gm87Wa9SsW1FylyCoBWIRYY4MQUTijpQNbSOUQP0a9wuadBvEq56uCxSpRyrZMut3QxI6
	 s7WTJyhB299bgDGLXoOg/gTeb40DqCTfMVLxmxV7Au5BOos7aVED0HK+9XB+r8qTo29Ss
	 LT4iMYYETG+7u1+9FHZ9yP7vk9tIUazB5NO/B6zgwAB06wvwan9e7sQQbMeNjJh9ypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
	b=xsdwG1ysPoy5eaTgLwkdYRdTyOb5vnll/nsUZVRZF5iw8waF7FM24j9y7nF3nhW/Tueh
	 6ZtjHdqty+rpKcbBG1kdqj1wNjOJjHdIY2f9XFraHWmVlZZkauH5Bmd1T+p/2vwjg9OII
	 575ksBuWIwUpcylOLNRga1AQ25u8Np/FUrB1UZfb1EQWPz/S757BO0DGVBhvuXcGJpbap
	 gGePnwotjrY5p+F8lioQv4HBPXsGCKXPf0wNZH9adJa4CLA+9PhgbdIhQvHPXc9tm5MF2
	 jm+25AeXOPI/rXPWi6oGtssnWEHMuLRUwDnTcfkvVe6bsS0+thsT9YPKqcz0E4j+VwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382FA606A32D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pObk3882587
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=E76nSlUkZYoK3Ur2VqxRaVj7
	e3ZVa6mmyii7fBajMGM=; b=JiMVA3ubqTf9TxcOzFcZoFTtDsAtsndfvODYTXoo
	jRHLvUHRTHQEHenEGdKGjnRYeuPWD696ruVv3RKrz/9OMKorbp0N7vgqzFGKuyfB
	7IcvVA0Ib/ZUDPzETt6wFWMHLhjS385nWXHnLVByyjLszSjQhGR8YqFmcyWNBIhC
	0ht+58VwJUM/9riTUdNFoxVdfrAC2/MhKWXrsIaWRMAL87iXD39Oi+YPKqzg/0Ad
	U3q5aa5BslQrgOnfo4FdLxRv0ULYV/wWa5TJ648ka7e3hm33esM3mB9orl3e8r8D
	3VgO13QB1RmDNtKAFszIt45ffOZWR9iFZkfv4n1V3823pw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1cby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so11837851cf.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994063; x=1797598863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=Yeh45ORioS8hcdSf0TL1pKkYOPrN6gspLa3/+yq2Txz/uk72UmvrsB9S/OProf14h7
         ZwH8RMnvjCZqgYP7S8OTq5yrXRiO91v1IX+gXugyhzcQOURMr1fhB1wRxclBS9osW//b
         lwOytJNqtJEGoaJSiAxXyC09rRI3OGCHFqcl70tCmfw5VyRnvoegCAQFcVJvGf+wHe7O
         vQVVyQu8Y2F+IaP6IENN1c4tIohLVxdkg0ba4Q6MWQXhrDhOaRrtFQToTUyjK6iWkT+5
         n6uh4nq5rTgJg/jtUy72USEvra/nlTOyc6nxOMUx3hbHgcKUp+E0Zn5a+UlEAPUwHCRd
         /Ymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994063; x=1797598863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=NPy6KTBXVQ04HZ53C4pvtkAveTVkROXy/oEIWJXBHXQshIu41mOhtYCsFXgSUuJCwU
         pcyXaCSIubFlfyTvdaasT0NBtOKugtaPKajF2HMbjNXz1TwH0CMd9xaTdlBVCFuWm25a
         4/Tum08XjnT1ZVIScuVPNWeg23PFLvUa+g0/rtgmJAIkLEqXe3A/c3gaoELwjwj6+EHD
         IbAQ4NWPr9QQ/lGJlcBuHXDi5g6Y1zyuVkQxQP7m6IBtaB7EbSjddhiiH0aq4NLXr7Ds
         kE6QlAStOZSoGkZi4yCAgPMC5ynMal48F1NO3VPQYfUHYyDJtSTEo3Hb302r6/YYxqkQ
         yH/A==
X-Forwarded-Encrypted: i=1; AL+hErFiQZJrPj2uMIKPOZLJvCPspu+S4pD4MM7XIlCoSQb85A3ycqfvB0N/+zKTpDJ7mvK+/rPa1ZXBuIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oleMrgbIOB4Cs+ukWcNiz3E7joU+5I8SgL8WHUc7Q8vw9cNZA
	bmT96tM/bYr8zVYNgSppdc66+Kjk0QopI9lOPRNftYF+hZLHJn+NGXBtvIcUX7MtvPb+GYETryB
	dneyRn6O6lI6I3DPTPL0EXY9kYhB19hhAKew+ThoQdEpRATLNOMmcZlOQQQNr3mU=
X-Gm-Gg: AZFdTZdMQPCbcR5CVffB+GAsRImYs/AfaylZ+K+VILl7azzW/ncHitTxZJfn5IiFXU/
	sTGGGa1Hcw8JieUwaODUYNMb9smXiTp1bFxV2Yuw/N3P2zMvjPzY8tro3JAIY8KyGRHTb0VNJLC
	3fIgSk2krDAXtztE24ooRqU9bImEv3igzdeMCIJ63olx86ljDgU6ztZ5QPokvN7QvGcZWRvN0yc
	yFXb4FT/Z3LTAUgXAe80r1Bem3rz7loVNRu9i2es6BtfqjZDDQmCIYCie8tITOpCDk0iRh/CU5y
	Va+U1F/8364kGGE/BPVA6c0TbYj8fINTXdyoojGMG7mCzQ28A/qXrqDcKdQkwww/4XzjwU70tyd
	zHSVIMHMcZavn42+YdUUXmCoclGW4pUE5ucVM3L9iT5wei43STjziDu1YDawPRqjf2bhUuczi1w
	==
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45670571cf.17.1796994063166;
        Fri, 11 Dec 2026 05:01:03 -0800 (PST)
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45669671cf.17.1796994062486;
        Fri, 11 Dec 2026 05:01:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm54001105e9.1.2026.12.11.05.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:01:01 -0800 (PST)
Date: Fri, 11 Dec 2026 15:01:00 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <wnpdr4ciefgwrf4dgfv6wsvyfes7ebksrdjx37u7fdk4phum7c@hw7ync7c57i3>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: sZMvjmCAP7-vbUxg00bjeuRCVfCcbLcf
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bf410 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX7BOg9/V3TBxU
 7SpkdCtya4uEUCj/V5UKCxNkReLTQkho2GsHCVnO7UwJG0OQo/+OxON1gjubzqu1NyQIcA9R1N1
 oNhHyZXfIpBU4I1WJ8MYJl0zMzHTS42r76d9NlnQj7y9zOQukR/tX7PpjZcxC76p9521ggQg7nf
 gDTr7xZgO4ooQHtQPhFS8HyHTD21SFzO4iArBb1aiOWYp9Wv6UR9iy0lNeJHAh4NUqbazqvGODo
 qXY6hcl8ULLeXna5Bx0W83C+MKmtBdqj9rvWrtOvh5JEDggvdf3ZGM6PJTPODgdkG0d8cAvBJV0
 FXsRY25uI9owjsC3/MYfQspo0t4ZR9hw2fs+xpv0aMXwOUskCZkREnNUxbDvILR8UVtemNgOSGI
 Cw9LY9T6Fh0B2CLANf8GtOsa+xPg8sst60rm9FObaVgB6ESN0/5gzqRED/CA1eJCcgkT6cbpqYC
 jCKVO8m5huWkb/l544A==
X-Proofpoint-ORIG-GUID: sZMvjmCAP7-vbUxg00bjeuRCVfCcbLcf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXwC0ZMD8jl3WE
 PDGNshhF4R7WBtyYWwLbjONwTlojw2ODcgvrwMBxH9gbftc3CVWuUXbPIBfdA0TGWYgh2O0BYsN
 LZpfNfZ3+27vuQi2XSNUCJw+TZ9i87Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051

On 26-12-08 09:15:53, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
