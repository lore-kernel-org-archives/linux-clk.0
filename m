Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798917;
	b=I+E7o4Hpy9LPvM5atK7MdGj1yi61H/+ZdzLeYv9UKI78BAkSpInqX/xixTfdBOvsrXTu
	 HHc2CzA/f9prcgmUS59a4KwMq7YMx5yVGMuW5P7oDF6LSXh4rMej/3i/ic9y22aq1seeP
	 Q/Zahjj0G4iTp3SN3HIxVA9DuwG9AYvQyRTilQFsZaTTJnIUhG2sps4/jNCg2QTbw8znm
	 NYobbaIrZucCNoGUW3IDsZKTxmLUkz9Jmdys11brX76j7t+Slyulghx77Q4tu0Woi62V4
	 VXWr28UXoo2GXcSX1nVL/gyWVkFmXzNWexfqmMby16ULyuuPB9OZOcXq9LY+zmpqQNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
	b=G/oX9Gs8mYqGvYbp75DBpiCGpH9ZvOgq15d8clcg5vYK1zveJRpWpfSjWrl5yM9hNjaE
	 szgxUOLSG0heioOoGtTTtyKY330HjOMmGbdoxNdXnZscm85UrDGut9eI588l0vgMi007+
	 kjaNpK1Wk2sQd4saG9F/1W8NCRSTa9wwBkFSucJbpxMZoPp/aaFvZoKfstic1v2ve3Oag
	 HkKx0RpLPW5XOVY/u6q5MOU3auUmdsXdZxa5ofNwBWom3/TKj7FfanG2Qdrp7TXz/fOyN
	 WkhNdaCZfsFrXldKCPmTcXFfW+plZEOCovxj5iEqH4GzkNuJjeiSawR8DZYR+D/NkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NMzBn/u6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4110E606A338
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 06:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4110E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMzBn/u6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xTUq1092539
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 06:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=; b=NMzBn/u6tBJNq0qL
	k1kZ2me6X9f+ffoAdrPhnS5gZZrhnWTOj/0eQujVyqhYH3QlV+Delx8pg+0u+j4w
	MhJXeFFV0OHs9Yt49q6ftzyFvmhjRZZKEmWeCf4uwaphXTcxfsOdrNJIOLLs6NUk
	Hic9wZtu/JIPIdXb2bT3D+D3I5ui5QDZJavnJIQYTkzBVI/01FpMh9+EQL/g6Gtn
	hvEfJwKpXzKpmVX9Om8GUjihUE0BiahqL4WDyIc4zWYYR7fa6DscdWFByEN33qQ/
	NzIY6wo0FOWnDwABbGCUl9orflBtScGdDXPoZftywu6C+6kCsuHGAz7Ksk32LwtJ
	A+Zw1g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgw6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:48:36 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso673760b3a.3
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 22:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796798915; x=1797403715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=HKEIOTeMSH+M/VZ3LN5P0viJJ/4IrTXPHrqsuc+Ukn5hDldfMx4z9JbzFR8rWZS68i
         WxF34Go2Yw8tgiAMBeSVaHDP1B8PVymJhZpeob7hjl9RlomS4H557ocxyW3mUOoRnOwD
         7jUH4OJ8ESasj+iF/iDIZntVL2/YVLD8i3oT8n4WHcbg+2MFtOlcM8ca6UV8FbN8Nem3
         LPyLMrAzdJEEVcBnqW/v19Jnv0ahneXpb2SvHVjsQ1XHtUGv3loZhGTszNfZbj526I6f
         6/0erPOymKAI25g1CzybQKzqA1ZZodxvctuH49x7Ezaa2L4t1yEnH3oeSGyG8o8ukF1l
         cwYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798915; x=1797403715;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=tt5xrADOG9iNRwzSXKHWgnHpDwRt0Y9gN+gkfCM8YDHUjdQvoZGtSvvs8h+fEeHis4
         5Pqu7OKWcX/vaepMIv3gHbPio0sEuXRbgkjVIedd2XoxBGSKJzAqkvCVIQUVQFPVhMny
         SJYuC2Lcxd0wR4rlDav1EIgPZXLg3kC9Z1XrrANSw0dx0tc65EVCX0HU8ww8ZAufRg6l
         RdbudurHF0Er0oLRzWefkkEKoSPu83DXlFIRhztoDnHcNWZLNPchDi58NsGJWkGl7a3n
         HHsDMYalDhTD1c7L7iAkqLtTbIVQzeVnmq3UBCIg4yEjrjrqpfDzymB9folgB0cvo9SN
         heCQ==
X-Forwarded-Encrypted: i=1; AL+hErH+p8CcMny9j+qn7Voj8MzYHaLfS+KaHzTTMTsDjf0FQbVLCk8UuMzRErrli5HvtcBfBx4akJ7ET7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc2hjpVps3q9UZRNCjYcq4TIIqLHLGD0k2JK42+dqTcznc1VKS
	ILE3aNsO1TUAHVt+P9EUakXz4GtXYcxYgrKp3heexLYumC+sL94bA4oxMOHb86gNCfTZrAsYSNY
	19SDn2NuQOGXCntbxqGWWdRQXbcgCd8EwSALy4eS18GsR9c3pAGpoulCY50dpzNk=
X-Gm-Gg: AZFdTZfZPcl6tVZItzKjBOUfriP54BCq4WaQG961rZaSaug84mxqdSIg5D1hoklPaSl
	4TTWUgGceoa+ILI/QRW+wgXpJmWObtiOTSFBZKD/ICYFe3JJwoWwcKRkBxncqDrqEGzYgdCGrzJ
	yF6sEeQZ2LtnuXFbc11Xtmsy5vDs088MbZ3qOsyTalsfDttd0q59VYBaj02ZvfMH5/nMQwYyjJA
	3JjvT6IilykUmIaSkyYgsILUCoH9vlxP26fZdVzUcImIQS9ISb0QFgQ/4YI4mqAt0Yn12Qz7D0f
	VNFSxJiJQoZakas/crPP7Fru9yllIq64bf1NTXYPjojQEu9eOd1syX3JZQ3IjfYMrD3GWk5RyrC
	wvA67ZyTjJbQEbZfcbB5WYLuBUIxoq6ZiVDQBd0fq9peO30AJuYAPJSvNpqlxyZDVIoj2TpsL/J
	sJHAqNXy4Y9AU24CCYA8LaqFyWFsHl0SzGUA==
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023841b3a.23.1796798914824;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023810b3a.23.1796798914358;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm1029507b3a.48.2026.12.08.22.48.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:48:33 -0800 (PST)
Message-ID: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 07:48:25 +0100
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
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: nTf0PX1GhVI5ORppg-hMP84ZrDqPg9w2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX6r7TCFbS2sTt
 ltZ9s5jqWeAHy6RA7x1A23pKNos2st8oc5QUG/KiijsLoaS5/tNbHZlyR4o+SAHxEFBkHx6aDkd
 kdR14MRYz9CwP7zVciswlZIxs5vfKs4=
X-Proofpoint-GUID: nTf0PX1GhVI5ORppg-hMP84ZrDqPg9w2
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18f9c4 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=JAnspNoV8rqVRTSscsYA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX3Z1zQv/h0hQi
 uDJuqzUi+071gpLOrbSMh/1UG2NxkCRbJas6NqIeOyKlVPs6sxUDueP1yuRV/O1NzZYu/O6X3mV
 O/zzwFPczDeGvb6JR4vpDUfQHCXdS8zSBuE1zN+RBTS4oavbYTi76B1YKxPzhmN/quZPFIbVxWV
 fDUK48kFX3mDEW8UT70L92Pu6EnDU8DQbvLSH0g7VlLbJzMDpzT8c1Wd6Iu/PKieZKUPVm7BQPp
 Pgk4wA5PdybsSq8lQ5lhm3fdNNcnimcta4RoT6TyRtT5ZmX+OMDcc5dqOC1GK59btWF+2JwmToO
 fG+NcgFtvvO+vGpmRHhZAGWhOmMuWMCUK/4FSjJd4b3is4g26o0tgSlE0nOCSpe05z9Ro2qUS7Z
 AH0489/mXQiSMGEYB3LZpxLTwTKFllOnz8DYWCZHX1+5lA+kxWKDssy9wULEZEvRZ+MesDEZy2Q
 34lFEcEMQ8bsyZKXjtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090023

On 09/12/2026 05:44, Taniya Das wrote:
> Are you trying with the latest build combinations? The policy is
> updated on the latest builds, so please give it a try.
> 


This was reported as of next, so it is latest build, unless you meant
patches merged after that next release?

Best regards,
Krzysztof
