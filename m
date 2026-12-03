Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309425;
	b=PV+Xn0vQOJWmbCJ8ROcFrij23ydLl8FiBcqtGE3UGGQ7tSvTLN4Ou9b0ydI6ThtnLwPN
	 jroyQ5km4rsLE710AegUyIj6I7DDYoG53fVRyWgzxPzbW/LzZFG8Kzrfi0RYtCnmFvP0E
	 bOlp33yKkF+N1KAtS/Rg/zphPna6xG7K7kDFVjL4elDXAfQkaksFEuq3VxJkQJfdrSIsk
	 RG6lNYNSa9WI7hhON5L1PK5QwXow4PNOzRioEcldhUVl7Hz6+QkNs1QLdcCARKyGdIBHv
	 Sxe8F82LBeov8gTDUiRo+lwwNrGPCu5L2uKHG+LXQf9iRf3oqyjh22hhuDTJtWD+wYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
	b=CZ5k9vKrMlXj3EQCI0Ksm+XY32nUcOlfh4kZMZU53ZIEDCTBkCYXJlGlwuYVdm/OOwz7
	 O9BW+gM4pRcJhxzUUQvuKEQ4SetquEyDktyrn7WiodDr/H3jLqGEn3wWfDIRecnYtwXL6
	 RnOfQk2iCT7dmbpKAcu6DoJBhnodXSBJrADNISbUJyVqkXIh0SuJ4gCxpkg1e2ofMlXnJ
	 gxIwlBTEgubkEwiS9Mi9hLHyio4NY/Ic2YBMnoagNmVAjiKZ3tLmxGpqi1WjXio74CJge
	 BPhXAryDoORBcnCwyzvvTItdCI/q6M10Bzow1bkNm1UDmGuMiluY9tDRwx8JtedgD5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ABA606A334
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 14:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ABA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYEk93279653
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 14:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7MCTlJ4gnW6mTE2vkhovlgFw
	DPnaE9yXJK6BOpICo1I=; b=ROZfC2Nvcu6ifIwQANKe7eO2q/82j1meAXeNgH3S
	6TGA2uCGjg3tNrwKBBPuUg05e50C+atgsFW1P7sYCUQNAOCQyQ/pdhKyr/7qkBiU
	dRYKiUND5MRLFWPQD2JO99U3wYpgCvkl6dOKbb4A2S7IHcZViEuFCneibNli05+g
	vMsiM8mjSn2j/0yqss6JYhXl6V7LFSbpBIOFORASk9M4i2cjdW6qqaUmAJkwjvOZ
	//EJImbNx4wUpSn/3+sV0m3OFlV07GUggqrAyLXiV5JwyohO1kY8ODp9IzKzXDVv
	i9j7yuecflO66WSIBAZzkh7depP73zFHjadXpzmGIYlybw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gaajb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 14:50:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so1774296385a.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 06:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309422; x=1796914222; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=iazWbq8VPcHnnf4cmKono30rWL5grKPV6QS9RgH+jUU6tYgZ1d/0Nciv3oxqVZYvwJ
         07JAtl5SRSmBeBnlMbg+x/64xXjU+O/iOi1lpJsI+pcLT1D7syeEmqmREaE5VJrGcDn7
         kVPnblVwxQKm1mTuuqU/MddEe3ddzv5ldLOWjrz212FkT1pqhX5Jj7+81QcpdqtkK0m3
         3BlwGGuU3eLU6TEz607ol/mXZi/3/BUuX0RIPF1DoPc/ErVcGsWVyyHZjkU+sVeRj9Wq
         LKPgaWMYhx4Wml6zdlT+bb6/BjxrVM1koLX+gcuaERARszElkLfPPQG/M8Xmj/IqKw6Z
         j53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309422; x=1796914222;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=EiU7iAWxu1UnDaCvQkUx0LEqghyLc9eCX47/GepIUEuAwr5zKKI0RE6EgpnNlBRD4+
         oFeSSJV9KbdZckNDy4tgm7B2GpCiPf8t0mKOVBwa9TdYpDBZ6UUaNJmx9iasuiq/5NlS
         kZl5j/DmPkr3KTrSNUgLHxgmcBVrxG48SNWhHaYbogZSXvz7J6Em1f72qjK7V8PO86L/
         XnB9JuZpbq/4qexIoh/b377CWSGffbmRNR1IwoBfAFPO9vjyptLn4qAPec4zdMNQUq8M
         FXLG0crozuI2ERZgbhcyw2Dy6V8/wBINXtJCJ/wr4W+Zfq+VJdlkSFddQp9ySTBLxcfB
         sFtQ==
X-Forwarded-Encrypted: i=1; AL+hErE6rRzW1lBREGPdriL2WYYj752plCyO845BiXtf/slbsTJ9MGIuu57wTCOmYgBpDJycCBWbyQB5oOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ravW8kb0+lhfrwZhRATO51ben6ys6L5wRr4KjExeCGdeNz99n
	Vg1NTk0N7IPhKdF8ddUHXNayoDAUx6rFg8KwVE9LfWMS4Vde7O+cHbZUAEHPB972I1UiDHXK6s3
	D87Pd2SVISDwqWKR7UfaX4e5SbErJqsnhLeIaQTIphNvJOELxstt3F8q0D8JbkTQ=
X-Gm-Gg: AZFdTZflEjfR+uioXcA7xlTnqNnM7jzOD6/+DsEpQk3xFAXzRSb3RViiQGEaeWttgR4
	55V1+KXOkJMHN4NtnOMRKbdJMFH2Nw+Wsic7sJf1zQByUO0AKSPG5Jg/Jij61iNFnpt7vNJ7TlQ
	GcLfzzIWH010d2kYcL+FbhSSqexnxav1q0jqyvsVNE90hDgwKd1yvW1yQ47PNxZky5Ym9n1QXYt
	yubNVsmwXUiWM2jv5/DoBdaq95TzCNoHLtfwZTsvcSNXXH+pqSOKa8ZEzIbKJjrQ6UcRS/cbyYt
	DSV0dV7w5rbiVcpmxWgGgpjYxozQixL4AU8pNWQVeuqwh12iAk+nBXKCFP/l9M/Ti1ZJ2QzCaMk
	mVHVjgAwVkCG3i37cPreolc9G9gWF19KJvtyRokR/wzUM+lwZne44X8OXVyUAez0=
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327800285a.38.1796309422134;
        Thu, 03 Dec 2026 06:50:22 -0800 (PST)
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327794485a.38.1796309421505;
        Thu, 03 Dec 2026 06:50:21 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm83121765e9.13.2026.12.03.06.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:50:20 -0800 (PST)
Date: Thu, 3 Dec 2026 16:50:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 4/6] clk: qcom: add the TCSR Clock Controller for Seca
Message-ID: <k2oitcreotncfitecb5i2mt6tr7obvigu4scolrrhbpwszd5mh@xyaftnbc3mni>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: mIjhbibaDSUB88UVRnVN5jIjRY7hk1Kz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX4uxFivBR7BV7
 dTIOTD3OTzf6ntBepdE/9xE8Ik6QC4oMcdJ7uQpJGl9wFltFRIKTFbK+hjQIsHoVuoXfLdVVf3b
 fgERItdtU+XW4onnNmS/jL0kpNNEh/Ddybw7XOflflMB4xSXKBFLG/9k95UG0twGL6DfJd3cbRy
 1RmQiQ7c5nwIscBBY1pNcQWquoCxX/PSIKRVVG9loYCcqu+caAgKsyBiZDnFhwO+Lfj61ER7uqj
 cfTHBDSUaK8urua0g4sRBPuEABdNg6tkzxIB+WEcv3QLKgd58DXePSzSD99EjlIVCEcpWL3hKuE
 PESXNpQBMlWMEhBOtrhnIRXYcA5FfwZiWvihqJSZbPZ0D7LtR0oO6yg/VP8cBixEywSKCBggPhi
 6DrVVlJyz3ItSHfkORBP05KOcZvKC6a8IBYvFh5mVrDxO+flEH+74mzp9eg/ndhckJ9K9FyuW6u
 tjVyx0UeFqxna8X9JRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX+wcu+SlwhIEK
 iOqZGwEUPfqretHlcQ8i9umBndQcQ08gtJhGbN86vWaXbOgebkJB/Ya86Hd2CuJAAoQYWzFTMuh
 pvLHVOTgGVAbFU580AZ2uF124m8kNjA=
X-Proofpoint-GUID: mIjhbibaDSUB88UVRnVN5jIjRY7hk1Kz
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1181af cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=3wNm4r6N62S4i1lhR1kA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-27 12:41:33, Bartosz Golaszewski wrote:
> Add the driver for the Top Control and Status Register Clock Controller
> on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
