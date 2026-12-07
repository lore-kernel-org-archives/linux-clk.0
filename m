Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640187;
	b=rGPkY54yPA0H5GeiytusDYz3ycVfJo+96aOmtlJagBdSrfBeYRZ4AEcI9semfjJ3fxz0
	 3zDg7LZzJbpselliPEuTVM7xLRo3D7Ojm5CQ+KJD1ccYommSmB8lopaVq4CVCxwdUVk0N
	 kEo5pr/O5HfuOKq3jATrQyjk2gA+jxEd8+E6bNb2a92jHAWVjap/Vl+Q/fO2aIYbLgs2B
	 kfhhlbtYUg8DIHZIxyDCICYF7CQDU79Ct2PG+KcLTfTLIVXKMRod2Mv490Uvy0As6kl9P
	 cOQvJJHvKbjjKBFmboAXZsKzdEYZlc2w3aw0oV2tsvmA3srU2ByzvluH3WNv9b58cyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
	b=XHr+7o34uC3sKNa+zqcdU/ysuMsYu2PtDux63aLP0GNIZJR5n5J01fX8QZgDHkcSzI3n
	 38dhx7XKnKlUqPRvCVFSxtDnyfkX7wwoFj1KSnPHba6GTjjG1z+7Ft0DlNg/E4iujJguk
	 8D0j8hdtxjDnKLNbrZ4Rdn3+IwK98h0sa7aa7lQYmlbVuTujWufBeCLCeSr3ZpM/OsFbk
	 go7v0FQRlc8H3g/zps93Qy326XG9hfICc5j8/WUqIr0ljH3H8UvEsHeyOAphAUNqYYPap
	 f4uyxF8t8i7oeZdDVtCFT4lzuYA0zXoZrGsrGSiX1r0UzfL795K+GdawAx3RzPMv9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KHj6S/fd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ffKbn/0G";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8A6606A31F
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 10:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHj6S/fd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffKbn/0G
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqcf1527211
	for <linux-clk@vger.kernel.org>; Mon, 7 Dec 2026 10:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=; b=KHj6S/fdDfMsAHjw
	COdjbi4ocJX0kucIyDSEJiI3Oayf8cV1/v5iFreRA82RvtMso+hXvCe+wTG49tQ2
	vDxAtL2Dbe4gWDa+uni0eqRe/cynUXcHgQlq+HqFMl237uuDQW35yNO2+D4YoIRB
	a66mfbGgefxL/i1UARk4W5tuUEhrbtu266YrJ5q2Ad2Wxrz9TMCV2I7pvEYv7g6Y
	skn6FtFw08jYsOBzJ46KZZ77aPwEj/Lvx7Pf6gn6EG4Hwj59om0cn2HN1saAgLMS
	osdLo0rV537BMShYNsHRuf6l1t4EsmXQrqjcjtjUP6hv/fUpb3kWUhTfpOANrbCI
	nzYfxw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg4h4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 10:43:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso6758751cf.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 02:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640185; x=1797244985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=ffKbn/0GsOSQ/1JESGK9WeTxl19zw5k7PLL8+7fcLknVLRCtMfzaV2TMYqBWkffg6r
         95NRECYNXQMZcj2Fw5XxhqsQNnh4itfW2NEYOwwjSkRf9Wo2zgipekhcxFJx2bXrML1h
         cXB1s63QBnPLYo7hi1YIlLO7C07+5VVjqM6C7kvuDbBRvy3FMhhPLLW2d13+fK1v4+M8
         eyVbq1j9AyWYae7J9JcXIp9PXCEXhDP661a2LBmBi0zFICbplDuCVCg3ccT/Kjo2u/JW
         eh7iPywJEo2AOz++iyxLcI1jMldqH1hiqtjIEH21RI4M5Pwdm5fnqJGphmQAkGN79jXZ
         J7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640185; x=1797244985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=EL8SIE5rMqYkcSoPpEpPGS+LaC0tdEFWloTi0SkTmYyJW1exL7ZRkv7NgiqZEDEiEm
         IjZQlvnodwmJTVJ8z4txqI+rnLq2+Tl3AUNVDL8EdiZruuPxDLria0PvzfNzbJn22XNE
         XsUHX/zLkWhBqyDH+J5yetRuy5+aQSWPMdBSuU4h/hxLwENnvKOnEGJDHlM4ni+qLMOj
         mOhxEkZXiLk9paUtp+APwGLTy16622OjWzNFTwa8Pdq+cJNBzii7xQKg6V3tVRpJTxZs
         HQOy2k25pxeqOsZK+mMbEpOthIhWEobi5rzspW6qw8/dvpVXyYhwAa8Vv10FZxqJbFMg
         bBqQ==
X-Forwarded-Encrypted: i=1; AL+hErHhnKesO05tH6Cdrecnn/8Ut2fH9bdJFkkEvElAX5GHm+8vlLt2OIxMwHb7KWkfjq7XaqP3rA/9iG4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xodbCKTRekyVWTCwfTB4JBhB78+jRwmOicv1FKB2lvCD+TwmL
	qkyKSKWwB9rPSOyoSeWMaUWABl3GSp12mXCmT0wT6pqOkeCEd6AsMgOGmmld/+zYq/DAK2PltKk
	2KIUK5tDlXfb9RShtfdoeN38Rv/LQY6jvTPkzSuVLHBRGELuJ5w9W28qar4JoYHw=
X-Gm-Gg: AZFdTZfBfVZniA0TEE4Xi+uu4KfThBmM6Fp+ZirD5buBD7D7hg/dWV0SHopA7RuVRYL
	Kjc7EPdYoubHYVjnKugA3ZtY8reyzDQcNVmjl1TiSqYWINqGdJsahhT0W+0vpkYEDNCHYL2FQ14
	qA4a1thTw72CYi61Z6RLcf7EBg/okwYnR/IM8Ptbi1qI4IDvY1CamhPJiIRmEMPZXbgizjzMjoI
	kUXzMDFR2X6Qeq5o+V7atSyl+TNzuY2VCzuOHokREV5LZUgUje+bV2XdB3X8UyhDfYNN0Rmoqoi
	sl6iWWG54wDEOlXgVocjOerpZb5bUUA94t9xxYc21ta8jpK0loPllCq535mbOjU6SScmrdc7qdu
	vwMnqT36w42AZSLSVtm31zaul2+EgMA6F7W/WGrhrN+t95fwCfUTfwX9xXmkd3Kt3KeNyIQ==
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110747711cf.0.1796640184919;
        Mon, 07 Dec 2026 02:43:04 -0800 (PST)
X-Received: by 2002:ac8:67d1:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e45ebae5bmr110747421cf.0.1796640184392;
        Mon, 07 Dec 2026 02:43:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.43.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:43:03 -0800 (PST)
Message-ID: <0ef2f152-076e-41cf-98eb-7c705e2a23e6@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:43:02 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to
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
 <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX2Le35QCzEY4K
 9KBm5ZVPgC+JAvOuPmme85MSxVT8AUNPfjNUWi6WBfQFaf+50eyPyLB+lESo5bC6yBI64g38+rc
 MFmAHcsYEWRJYryRGXjJP1UVXkPK8+M=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b168dba cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: l826gW7xS0IzECXskbCPBr-DPCk7LQYG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX6laXTRf38ICz
 VHFbF2/WscVwzGdGmfxfBkM8cnXypVssPEdI3f298H5DN5RPHBPi+AMKO+FG+9sR3JLD2YVLHY8
 NxBevWLLB7xoydOn4aE/EhAPbflkqhtZ/1duY8SWVS7H2gCmf42CmOfwWw+Mk4/UTsbzglW3IGn
 bUX3lNilzENX1vPNYlxz7UkW7CfLHMQd/UCttRE7x9XAYtFe8ISr164L3wPGOpjClcV0+PM7Y8I
 Lc2RJ/aMZ3q1SEyZtlmCGwD8Yrgzjef7thIOpI43xJ31pbjhwxbB2sVDCKL+C4ciaM9RXJWSisG
 hgNA/jMr79Soh2ZXUyj5vHYF8J1URXRASUUnDXkUa+SA2d3PUAWjQn0KxDNvvvmuX+FizCZuyMa
 v212z6S2qHVusPuR7YxpgVLPrd3ZiZKRyFDbkWPR0ndP7Sl6nAjZyKuWHRImSTkNr5sREUvqG3b
 nACKEKo9VvXp/EyizaQ==
X-Proofpoint-GUID: l826gW7xS0IzECXskbCPBr-DPCk7LQYG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
