Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585014;
	b=hJUYLLKVZIhkJmpqXfg/wuY4xuHH6JFzwy4L3s5pkVD6++o05fEk/kWa76kGwRVG7bFu
	 EKDkofVlIgDG6TaWJIYpyqhQgqW0QMvHWceASHvQNGpPj0Ijnxn/XyPfZEW1TxxoJYQ6q
	 fgS1a/2w5pXxwsfTKc9g3FR6T/zX77aEMOEz1fy9LfblwItYz/1FopbfI+2t8O9H0zRh8
	 OEhC4WwY69L16GLWLn4tue4NRciV9IMnLaXT9mx40IXLMie+ukl5GeFAMoQsYPu+doA+n
	 VnvZ1YEGnYigjBg3QDl9R7W5Qyx7bTBMarrPji4ZcMAnbna+3FYFUy5ykqu3cZtmx5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
	b=vMJV2c+Hvx2tZHUaGvUVkoxAcM674oPwDc3ZFKNm2PdtTZ763bW1WImv1A87FjeyX5DF
	 wI8TTQ4t9jqjVv8KCU2IqM2GTchBBDAwKdG/T46hAFk5SUK5HLIai9uqH5JkM/X2qGhWk
	 1uZxTpv+nyFLudaO7zeBTo36alECaHjulnSZJkpcUgsJeu6ILU7huAVI4CkRFKaRXgemW
	 NAxIiO28m++hd9R+NGuMU5k4IpLo31g/rLRLqtqtiR/fNoQyu/ermAN5pcccfWe8mwK2a
	 t9ibi5FbX/MseKM/S2O+8o/RORaoZ6aEjuAoHyRZB5xdxlZHnNxt7wBA72HzrYDrTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9kL5L1C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhSF539Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F06606A32F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F06606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9kL5L1C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhSF539Z
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvaZ1844574
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j83JJbB6ObSTNPoEE3JjMCiD
	XgyXW6zrL+MLvjiTQ78=; b=J9kL5L1C+tToo2fmnsebAnX/CtUCqhOm+3z9uld5
	OY1+sT6QMtXvol2ZKPVnan1MihyBXm3MF2C6IlZJO3PCawfMYq4v87UbBJLkJPhi
	qMX3r66vZTqwiK1oDeFggPLTj8/U9x+1uVJfaBZeo3Y9w4vGdouFEoAmPR8MSBLv
	dAklRgm00KBNVCOYsSA3RabSV5A0xEGNZm49B5YnPTtRE44dQGzWEpJvLcegwN7J
	QV3fdxI/4x+22xPzd+lYUSCa3v+VvmQy69YOxdKwhyszRIhwhpaN7gB2CKT6U6Yi
	K7hXfcQ7DdZKMmBNQRqQloU8ShIgCFYeM92dwv66UM3Lsw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0p8y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:10:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so332955685a.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 01:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585012; x=1798189812; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
        b=XhSF539ZFvqDCldwlv3QtXQuaVvHAuGjOoMnGSV2MvUbB5ZgaPqpO3ybfOEgBqcsvX
         9cftCoGv9JeIFe6oQNMbpMRGpnkXl38Mj8NfPDqHakGlbKFV5WlPGjjO2H/YDv4ZSdGE
         H+ELUNVCTRgFbKpK/r/RPykDYkJerG/Z52cVFcqlQtTwHOAknCOTBVJRufFhEnSm+lYs
         7lmojYmlIzco35GyItEC57+IDyfVvBvQ3M6Gi7iZWlmCJ5zdsb5bq7ag+xqtqqOAVNwM
         QJLsHvrY472J2MUEvnQ1LdiF2O5eq8PiJ/DqqI0zS+FJ3+0Kig9dn/pzeZQN6NzfybcX
         ogzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585012; x=1798189812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
        b=e/2CMTs8Eujl4/rfqaFjMiANeXwGFYrV4W9stjeSD2BuL88W5PL03VSuSvD3T33rML
         +7Bx1V9GepKGNBvFFFEhF1Q0fDZfPc145tYV73VprH0gzZ1D7w8xiEWjR9kccwNMmJ/5
         gBjNzPKs7vA5LlgbdS3VSDfD3mQ5aAJrtDJHIRauD7Ik/OTiqPlXP2bf+Jb4DGQQUWlt
         QFOrroJFSv6M1udKmlrFL1UeK1IpY8GVZ/2Ln08sfvu9pf08NXLNV7pbqsCufnKviXII
         fOxyU80rcBjQWALlf3pCPvuYgsQ55zcZE5cdNctxYpSkqTAdbBK0M9UWbMYJ2pCdny2o
         G+0w==
X-Forwarded-Encrypted: i=1; AL+hErGNF6uuu/osSltd3Kcvv0kHwtdcr5Vcf0JS5S6UQr2fOdaxuWvdGdked8DDq4iX30xO6fj43udQ69c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFihngdp1UHLOXdKSOggKfGPDeGSrxDJcZFJfabvggSz3xVuxL
	Z7uQMdqMVmbg6r7cO1vUtTZegl122hSekLJbar2lVM21DLuN3P/K995EnNjG85IfC6fng+9CXP0
	fQc2omO9DkAUYu2dsokfeqgzUpqcKP8O+KDM/JHRKu/aNCcsgVd2caO0CM80Kh8o=
X-Gm-Gg: AZFdTZf+O4MaKMpcWBNZHkldGqW0wbxk1+eTlW2ytMAml/xYd2O5poCZbbk1YFKXKKS
	eX9N8hLH3SgIUjGB+5bqCU7W2EdoskeRWSUnrm5eN+cxZeUUp5UrbCwoMYXKQAK25Q1H6vlz2/r
	geALCobR5KZtyYBkBulyWK6eTju5UJ5EmfykJILvq6MHlaWaDO2k6TGVGpQ+pxD9IHGiFYxxMOV
	bN++1vFctp/BEu6spFeTjzZDknBGLeL7Bibl/P2P84e0rJz7o0S/u5LVjG2nNCIbSU9UK6f8VsK
	ZFs3KYm63MPNsc4jn90u586ASdB2MqgY9NdiXTApOb0SGvlL8EFZKKHgF1EJxAt25zBaAdIiOvd
	4iaCM+afM/HthZK/uJbtzFZvQZ0omydPChdQXgWn1R3ewPGYOYGas893DH/KWNFw5ZS3h5QoyIf
	U=
X-Received: by 2002:a05:620a:1a1b:b0:947:7857:bb73 with SMTP id af79cd13be357-9504e48e14emr314675785a.63.1797585011527;
        Fri, 18 Dec 2026 01:10:11 -0800 (PST)
X-Received: by 2002:a05:620a:1a1b:b0:947:7857:bb73 with SMTP id af79cd13be357-9504e48e14emr314669085a.63.1797585010807;
        Fri, 18 Dec 2026 01:10:10 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm31476195e9.0.2026.12.18.01.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:10:09 -0800 (PST)
Date: Fri, 18 Dec 2026 11:10:07 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
Message-ID: <ywr7eu4cgjsfstjijkjpcn25reuv3jf2gfgi5uezhkimyurzsb@uktylbovbuo7>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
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
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
X-Proofpoint-GUID: 892_ACU59oSMn_QQQOnHJ29KuWOVaosb
X-Proofpoint-ORIG-GUID: 892_ACU59oSMn_QQQOnHJ29KuWOVaosb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX9Uptw14yGfSo
 Lg0P0QXxvMyYnYc0AKVCAkUrJg3wXruC8GKATBZwA1R4Uv2OIAKYZCnhyqvl2F/DOWG/q8q/B08
 +B5SVSyeI46BIDSqosVF3xqM0B/51Qd+R4qfWhrffXSNPXUI30KfnuxqkRHt73xhSgmA6bRrMS2
 G+JyHHKbvxOZeehxgx6g51/gUAv5zvBO0DxBwG2Hv4v8DbKYgl+yuq8Sj/326g+7lmrIy7j92T6
 cWrXQfgvHntVBhhGYKqOuYgfj8cK3tOX/Xb9xZkQygUOotrasqndyG8aIaKXdE0TJa85t7QzhP9
 84k/7H3btvEBVTIKJCUJgM8M1to2GpYs0MlrxLuK0AzqYsxNwHV0nAj0F+MhsGmaGTmciR3iWWE
 3ruCnI+CcHSxQA9Ko2grICmymZ4WydozLRYocKGCMxVxyvs+qjILm2cMTxeTgzRlRrYkhctquuq
 32XhfypTJVfEsTWQSKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX+YEqI0Zpz6RM
 JBBSfr/TDz6yNkqPywoED/bJotR12rqOvO5A+esvqmotkpojubyJak6DKLFXMWrzM1gESqnre/p
 DEq3KfZ21jRQ3y0xu/SW0pCjZ57jflE=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f874 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ldRzbze1mITh1Iw104YA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

On 26-12-18 08:43:46, Aditya Choudhury wrote:
> Add support for the global clock controller found on Camano (e.g. SM7550)
> based devices.
> 
> The PCIe GDSCs are not verified, as the only Camano device available for
> testing has no PCIe.

Values are correct, according to internal doc. So you can drop this line
from the commit message.

> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

With the above line dropped, it looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
