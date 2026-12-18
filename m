Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582761;
	b=U5y/Pyfj1wXE8sxvJYmG9ne2oNWtPtod6R1HRsDJNCZ8Wv4X/NgKSfvGUeYlYafpL6Co
	 4FCaGGae+KT/UUYCUGtEO8CM2QM7winxGmRZ7BqxCsRiXyECkwUtoAZjKPIBOmYyRC6nx
	 0w2igFClUQBk2PQJ/SrDIjXoqCPMfOovXqvJH7Xt3FaiHU8mU7KOvuK85+TdFkkTaWpLm
	 TbitMLjbseNkvJI6181+3HHpjd9JPt0b4dVdIeOojcK6r+rDLjJdoOJvwftwQpGDzw+nh
	 hIH7vKcuwAd4STlwrNJ2nVvbtRpnIRAKra1xF1LtrBAUk/d3Yixb9HJdtsMhgoM0/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QV7e6wp04ZxK6mVBMebZ8zC9YLE6cW2yFrSfAMo7qfc=;
	b=s7c5BLCzFS9wT8ITUIZtjZGTjYtc9zdtYw8HVXzLZdVaGAnxuoxg4pNHTgh9XgkmQJnB
	 NTpTwLBLtBHqjy6lrmeXABw5SvX3jh+67UwYNhbNHo+AaqOkLBM+97QfFUXNfS8pnQjdb
	 oSPHMTTNVTpPlOmVsMJOt/lmLRQa3j/US+1UhIJMwDlY6QxPFgWAbtn4KDhkj9Xwh/8D+
	 TajQIjDsZl+AN5mFTjQwUOdM9gpCpg0KhJ+UEIm4WZjjPumfME6OjCSqLPJrtvWCVYzYx
	 3IcjWpoi8ggfczFNKvlTcmacet2xwe8ZfNlDQciI9sV/I0aGo8lG2NPQ6yTMpuVBDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="I5yeB/+7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mr2fc5Rc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128AE606A32F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5yeB/+7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mr2fc5Rc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psts3125017
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:32:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QV7e6wp04ZxK6mVBMebZ8zC9
	YLE6cW2yFrSfAMo7qfc=; b=I5yeB/+76doXNk/t0NKnlHHEcjxR27nHYPuJrPcS
	BsssjxF3xmtJaBIO0GYCZZ05IlOmokSEAxMced2FsJa+vdSnpF6PNnAQw/FtyORB
	1FhWur/cDrX5lX6VBOw/BfEjP9gZqoSajPJx5MHOCo96X9Pev+IBoMm/Lxm3TJ0h
	IUQI0zE9Iafj3szuBCHaN/QRMaHsm7q0VrL/OjGMtzNDZL/40rV4DYM1/e/FjJlc
	NIJ48IHlSXtcFMDLTkDTlwgfsh+ujdS+h2zYmKW/piefbe4ZsjuI7pc5nW/glPH+
	ndKZWp3n0xUVv1F6+fi6+ELtbjiEYPdSGaZ/Rli6lVQCQw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8gaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:32:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cf0da7f56so402410285a.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 00:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582759; x=1798187559; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QV7e6wp04ZxK6mVBMebZ8zC9YLE6cW2yFrSfAMo7qfc=;
        b=Mr2fc5RcQbcUo1s3V2DXwZ4mIkQ8X6CBGxGtBud6waTm/iP/272VSsn6hPmjQzy7EG
         7VYrG73u/AAwE2BC0K/T8Bfx3sJpnXmJ2LImm0jN/MdE/arKi5T9IPrnU19c2kM5BNuH
         ENt71KfEDsncMuNVs/QLkIpIOeunlj5qZHFI+g7tpn72VsL3auzfCZf3hz9cVzTYJ6qH
         +Z7P2XnOrQlKNOXKh8Lj/rcraUL6ZaO5ZGEKvnQW2tl0v5ya/5C6j6oF26sfrecELcbt
         DHqi3xahzqCYsBhiFLJlb0aX9L2zw6nXzP0vYR4bHxXH9YF21Imz0ydfn7VhCFjLkW2v
         AAZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582759; x=1798187559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QV7e6wp04ZxK6mVBMebZ8zC9YLE6cW2yFrSfAMo7qfc=;
        b=O8yzsjCcUN+iwfb1Ajdl2NlVc3lni3NGrqdwJfHdJ7ayHOL16MKQdAJAt5tt3fHJkh
         9CyxZJKhc1DW6n6R4zSASi2pNKjbYoEU12rv7PBlCLXnjum8/HdEiSVdIDbB4OMPOm19
         D3cI3JtG7pULZWipLMeSSy6/4zdPIur4jvPs84Nf97Gy2Jkdv0b9CrAt78vKbSjqoWEc
         PVLZRPZKww20JsXslCTSQ1B7oA/JM8sIMYmNS58/KfBsEcMCHhvirygH0gajAFP+hb2f
         VPgVCX/DmtqwsYeo0TzeFZjRq+QBaxQllOTPIWg7IrWhuWeUDAwqU+UMK6Ak6fYpqAZp
         Bleg==
X-Forwarded-Encrypted: i=1; AL+hErGa+X8uFifr3Z/njjQ67s/dlckyxs+YYvPZM4pgUdRBA/W5wgEXc6wVeIVKyGgw/op2uwAdb6rX0wU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhJOon8EQZRk6zYfFyeAYJYOzntEamPw1gooXw9YJWlem31wvN
	PIiI1qkMZtDa5xbcAaXxA067hoHOvHK+lQelJO7n9vKkuDJKRI7XrHP0bwVB4uybazIFE8G66xH
	jzkBXqVUUgExqDMEYRLGFbENkg7YDntoRmRTQ9/2Fkl9hwzbVVNnrntlenn1tIDk=
X-Gm-Gg: AZFdTZcTCR+1iJ7Z4J18W7uV3U6qRAmEDQ56/u1KIRSp6qYwKOTFK/XdpuS9dRHi7Y4
	ey8iEQxELcokG3+O+CzuB/UEQtj1OQ9knrJ03b4O4rc2BIO/6Q51RFdYqZD1MgVacrgl7Iw7scY
	77gWoqhCOnKzr65ChKLfZ3uXYj3bhiOPRmqC4+jxkqkc24vwCJ2qGWRUKyxYygpESM2ljP3SF9C
	O9f8V0enl8v8UQVyOrC3GdbS9ttvGPSzZRaXWJ47/XfYcZNXI2091//LvB0RidxtcgnUjgfvHDX
	C/L3nLiHz33tubFQ5YVZkOYE//yCySzEkvmVUzRZpkWu/Sb56RxDcZM+gQuJhPzvr5e/qN1HW1Z
	zKsoNTI1qg9uz/ANmkfEUwTAnQKONaLciCz3zy3IcdVCiO/4d1DY6McDR4v3tunkcEdh/EL6JIJ
	k=
X-Received: by 2002:a05:620a:4543:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9504e4914fbmr308619785a.68.1797582759092;
        Fri, 18 Dec 2026 00:32:39 -0800 (PST)
X-Received: by 2002:a05:620a:4543:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9504e4914fbmr308617085a.68.1797582758467;
        Fri, 18 Dec 2026 00:32:38 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm17934132f8f.52.2026.12.18.00.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:37 -0800 (PST)
Date: Fri, 18 Dec 2026 10:32:36 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: qcom: gcc-msm8939: fix the 3.072 MHz I2S clock
Message-ID: <zradsjdgaun5iso6yhsonfpjp2qj5qr7zrjgpah2hjdulkgwcg@fntme2q3dva5>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
 <20261218-fix-msm8916-i2s-v1-2-7bdff80d3d1a@oss.qualcomm.com>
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
In-Reply-To: <20261218-fix-msm8916-i2s-v1-2-7bdff80d3d1a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0h9I/x4Mb8YW
 JBumonItpq3BI/dPnVH7pe0s3oeZyknQAafz+PYgTqLQ1KaYzYm0hhfFFldisRCZKHojFI92u8G
 BgMuWsf2WohJPv1dE2nsWZol5JNjMU2/EJ/TC3qe0uMF6G9rHIeSANyW5uCwF3rCTMPiHTbVGsV
 +MXH6eB0GoChycMxLcJF2LvvxO/NSKoQwQW/wA/+x80oYA6eBgruAWCue04fMf8R71XK/bf9+Q6
 7asb+Lkr3RJnucIv1q0sTB/J1uj2TOvim22xSaAyjnt3Ozydm/MLEz3QmDDAPAsgDUmRv5r/2+U
 OO+kjnGwdgMddlLAS/dGAcxHD8uVyNvg83R7+bEJJNoAjDPG8rcztAr7StAjrPR1bhg7oBVsWM3
 Q6kvAGds0SvQ5KYANJIKf/2eR/QBCbsz5XEujhq6Hh1bPeST4ZmEltMNg4OehWEg3r2m1aXExp7
 JSQqLzm0C1hPZAozO6A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24efa8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DLSoS8EheyRipQ1zfRUA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: yJBeDBhnbD5xTZhlUSLlMrMKdXt2-zUA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxz4KET0XilZr
 O8aGB8kP/B8HL0BLJGG30t10u3Dq85QFJekybkUcqhmxIzIZhTXe/Rmv/FtQEixORvjPztZVSOe
 oDApXtqNZPuq46yr/XqksgmP1AvvzAQ=
X-Proofpoint-GUID: yJBeDBhnbD5xTZhlUSLlMrMKdXt2-zUA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-18 04:59:37, Dmitry Baryshkov wrote:
> The table has the same M/N = 4/5 for 3.072 MHz as the one of MSM8916.
> That is too close to 1 for the MND counter: there is no suitable D, and
> on MSM8916 the clock runs at 2.304 MHz.
> 
> Use M/N = 4/25 without the pre-divider, which gives the same rate.
> 
> Fixes: 1664014e4679 ("clk: qcom: gcc-msm8939: Add MSM8939 Generic Clock Controller")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
