Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994015;
	b=2zr4j1WqzOPbH7eCEnsPGMrYVhhMltMTaBgZSJD8114DoSGUpdCsQJu0+JTdrvPMV963
	 yEkQfYNJh5ue44r/NYfzVA4XNBMVkEg4e2IqgIuABeRgXrPO2Uz/s21BwW/alH3efGonE
	 lSs21bfMjT7CmwZMAB+Pr6h/wQR9YhZKhA8VjNQLnj/UQ0nMdORm/1vBV0UvIN+vrGUdW
	 7+Y/jh3ZOf1Po9wD4fgmpIWwS9qLzzaL9s/2P8Rs8YMElvWXQfARvvejYCHZOAYOac6xA
	 GUze/vhf70XzzGSs4k01VZ1ZSf0hcFZq8tMQ3HuFK9jkG9U3ogrbT9PovalrFSrGiTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
	b=4FoVxXdSc0WSF0cvQ9UyxgPS3X/CReXKl/jRADzrN2KDpDGcTpm2vcdVnUkafHOne4IW
	 +2OFwMZq5j1wmt0HeTvPHI7mM+FsutcC2rnIP1QnnlYNf8i0FcMaU6fFvM3dLkkWo/8Gd
	 v6PMjlEV8TGJjgAB/z0A/N7LaLrJl1gV9dTwHm6K+TIxtD7cVttGCLWXY9U1C/5+LYmOA
	 etVOvb8+J3ZejtEdQ/8xEk6loCZNY9qSNg27XbqiXXfdq1BtV4jhzymgSePZHsW6EkzVh
	 Bqwii8Ph9YQ+9rPgzPXyJCRD5tPERII3X/FQpqpRetCxjaS2GbcIPIvMMbVDVDco7Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxkyGmHB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3810B606A32E
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3810B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxkyGmHB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCgl074219
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yU1RuYheJ+2iWw4kvpHS/lls
	WvbpYQuUGQNLHSlqTDQ=; b=TixmDXY8a6u/Pm7xL/JMnYHWpztqTAyfl1mpkHXZ
	jCo3iBNYY5DNjY+k9qMPktw7sMxpGnx7sTQfRE7lnncr58fFkpbGP0ICQV1y9ZSN
	cwhRJa0DXmq1k+5e9j9a/fjG0KXzYUdngIKGYrIkIKrmRc+yF+37eIenXsXJw25O
	hXtRoZcsgHv6rMtyqQLaR0KZjSoFJ3yR6vyYlXR1N0HsTJRFSToB2Qw2bZGeB5ut
	E+11CCCvr3eehiuKPVM4PbPyAgx9vMOKOaKBNc/jaiLgz6Ex8pfGW00FeYv4+Zlj
	D5cVP2B/skZBOFf9pmHxHkrFWbgws963zKSrr5Ba6jqKPA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91by5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:00:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363763b556so12929451cf.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994013; x=1797598813; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=hxkyGmHBUqDLL4a2mbAyvLt/KgcnHVK1Xz1HnzYIyf7b2ZbJBb8pTqZqCpo2rhPtpf
         WryLW2KYpJqYVc5frrnbKh42Q5Jfg2oJ1GyBElRrJCj0aLcESFyhaIn8EN9F5yyGLDGp
         7cvgZKYUHW9gSsxDpBKktIvxJkJyrp5ZLzglze6XKBWUPji0lFWmkHyxHB0lwniSh4iX
         RBwtsuQau7fYOuLbX3tGMQPV4WcGvxyuRir3TKBnhGupTmwdA8vmYrxsIiTGfQWooebn
         QrF72SvRyMbOffbRnfI38ZwfU5qu9z3jEWZsDYd/D/GVF8TEAky0FhZgpzmV/zf8RC57
         2Xxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994013; x=1797598813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=aJ15WSg+FJy2NQQN6DbLVZ3kkdw2EfpZmwONn0zr2jVI39wEJ9TmG9EVP6pU08noft
         djPD6SAsEh9C51346Wnp0om6YC0YpFVCpiCU3gABmCw5fMtChNPme2o9PR5O8ponbz4p
         cDMCfKApLZl/KTfLFbCg/fMFxo6gBieMZD+pTS7HJNYD8G9JTMsrhIdB+I6anIew2loA
         BlToyyPENVmXkZRXGEFxe0Zi//fOgOBNUn5YjN2T3Eo7fYK04pAIEWSrj8Sgpp800dGG
         lbv+eaz2nigr75cnNS8dH0KQiuHsnN0B+g2tzFuftVXuXXvh4ltp/OT6GkEUPMorx99T
         kLVg==
X-Forwarded-Encrypted: i=1; AL+hErFxKU5Jkqup/mb1mrNr7Uuv+mE5Uqff8Q0K2TfdS2jlr1g27lLXesYzfbN2WpblDxou2kv5DizyYRQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z92ZLKduelmQUQw4yloAzkPFpieYp1lW+X1JJKzLaY4irKgaASr
	Q+hPKjn+iY9EKxqHi134ibQiNDEV7897jSlxVjEj0KqIAx0OHqSSZIAecqCqWXz4Y5K+vR9/+p0
	+PR9IsvRgsjlSJWrkA/lN8LtQtdcFboExA87+VBdzkoRjjBDsaXqyXG2r9RCpOSA=
X-Gm-Gg: AZFdTZcYU61JaR/eDer2EE+TJx1IuXwPCs+uk0KWW5p5rHFR8VllNzbTVDKPX+Hqsny
	BLb61kjSKwh0IH9h13ypdl6p/au0yn/4uBCAasSuevD7jY5U/66i0pc6LJijXGJHHzOXaM6VnxC
	5lv4IOBkg5b3FeIXCVm2LUo2UOTGM3NDF5Epwmdd/LOtWJOmnmjzfKmXLz52i304WLyUV1lf+wN
	9pgZ83yZCqU+wQaJWH0KY7IxXXhChbGG/05rq4nUuMibbH6zeZBqBeOMPuiGifM7+GdbvTpFOj2
	l9L/qdvmkXKfP22IE1lBOPXR0WHdbh03dahnIQNu8ghIkr/oXjs+vcEtTJLKCchYqdtyXT6sQEf
	8FdOUSAiTUS326G4LPbvzPqHUYu2uS0rZeK3kHi4ZdywB9urXZweMJbqwNsbUBawalSYa9L+BoA
	==
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41363091cf.28.1796994012963;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41362131cf.28.1796994012165;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm50479195e9.2.2026.12.11.05.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:11 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:09 +0200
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
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
Message-ID: <tqi2xv2udhnlmbxzi47ioruaj4rxb47ztdo5a27qnoghxr2yij@2j5vomokcz7z>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6wJensCvKhIv
 cilZdKAGJg+ue7xMVvpg+o2mWRlvceFUswdXE7wr8uHijqqkpv7oiKFT9KLpcE5SXrDhOmxUKwV
 LcoTnqolwqbrqpBgl/tAw8ttIRBOkgs=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf3dd cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=dEph2ci-mBKv4lsaEXkA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: HugrecwFrsqbHA9yrN0o2u-6UmhW0rGb
X-Proofpoint-ORIG-GUID: HugrecwFrsqbHA9yrN0o2u-6UmhW0rGb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9KSUq+4p4pY0
 7/tvrXAbyrVQVAYSpDt55X6ST/UAf4hbBZaksNYgwOURu0dH1CEnH0vTrYJYCFu8xYnGLnzd/2m
 cJS5VQT3qOPD9EUOV/nyT5tAupDxhB5H+EtLPyFA8yNxm0gRoWVnNHTyVUun58PKlvZzVSbqw1t
 QeqhgR98ML5bDo97kfZ/FWKLeEIeOg/a7lKRrReKfIowhArQuq3+HkReLJA8ftk0LSp0kKwe8dG
 qmE5150DLAmxetNY4LjHMNLd3P0ZiVqH9dYtbNaTSuzQH/ejx6pDwbaP0l5V+588dwuT2cBWeKS
 m6Wm5G/rgxAhyxEChDWVp0yRcwqvjIRWy3FjuIgLdutL3OmGtWWjSxDsdXcbgR8+3+NyikLv6oH
 SpPR435eHBHLzXgU6nv56XYP0ZjWEjPX3PtSw2xSiQN9W4Gid76DwqEHNRHLEV4afQfzY8hO0pQ
 xuaMmYtsoCra/YoasUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:56, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
