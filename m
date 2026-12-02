Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196677;
	b=fjHetqVZGd32QmivVo4sSR7Wfwc+DBzscS0r7EwNx/C73qgmgP65vUVbchHgVfUX9h1b
	 OUjbrKeIMVcSogDqxxczoWG4hiHOv+GrpBCAlb8NH6UOf6wOLLhqGyPOqi/N0+tObiN51
	 EEiFEm7OarYQgKOXZLwZr9X1zNrRC/vffDuKMJmGdb8uhj1QF908GYVwODMf7Ur7xiaEX
	 nv2FO6HMYXYr9CIq5Y++iC+1+8MsbxWO4ZUJHXnx3VwadaXyDvSQ5Ggj3fIk8XYJcBdZl
	 ZElcupbyrxhHEHTN4Nn1Y1/mVM0HG0K5zBNSV3yTdlkUjIQouXND17QWdychoNbkoYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
	b=pM4ZusrG8yWUPp/hjEpebrD4TWJTb/oeCU2h/jKC1peXEEEwngBLeSXoCtYY3z+Jh7dr
	 NEETjE8hKqAmgSEXtUEA1LFj71mgcF9e0t1wgAB05BQyo6QhYgufRsqcCABBtHeUCVEKG
	 zVoKetaevaHLZQHujYekfB0ZpWq+vFoLTUqDXuYS+Q8/8zJnVUETLQLpxFnRc4z9iNtdw
	 Ilgeq/raq0UhjmLKifqWg5tMVIWwWaEyQbgULFHonrd3zxzAf/Sqy0pwIindFM9KdZgj6
	 hYi4gL91VbiYz4y4aKVLa6p4BBNRhV3JK78HmKxGtZVojH0R4zuDNNL8VdSCz9BCs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUUv3xJL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDB9606A329
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 07:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDB9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUUv3xJL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCSF1566376
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 07:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=; b=RzFnsW95R0Q9yZ42
	T2clCEKOfH/X0o7rDe/wrwn4IX6f5YC0m4kahn5Bf4nUd7S+pvu3yILYCdYgOjh8
	CFhB85gGmsdpxgQ09V6+Nl/Pzo8kxgd3wWmJsCqODd/CUM7vmQqezw+o+zvfHJ5D
	BY0m3/PeML//tASfNGKiHjdBHgwEewsY3U7OTpUhoG3aQ22b3M/YYQqp5t2CbYRJ
	YR27VJa9zxpVpr49Y+K9r33EFBr8BWgfyiTc+TmpMLL4JSpktRN6C1fWdTgzper8
	8aeJ+5ba5cNp3AFm6X7T2zrkmoVCvN/8B3AR4hq09wqecGAguhuWron+oeV8bGhT
	KMcIdQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8aaaj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:31:15 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so137883555ad.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 23:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196675; x=1796801475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=XUUv3xJL6RrRpHqCyN1RBbGw0MmVh5jPMn78pzH2i4lJX6BGOpXt3LET+0qQ7xg67s
         PvhOlG2l4uhQOsiqfBq+3UsH/C+lrwlC7DOZshKqh3EF+DE6xxE2QmNBWuigLBBFtYfV
         lJU16Qkq01n5O6YENsl88zrGUdfSd8WLmvKnpG+W0i35VU5I71yCGmNAJ+xDHEYQFTJl
         U0SpuqQzw0IEMSL8XZJsPqxoErQpdFSHSEgsyT/dfkuvdk9uNCw+UpxrpFNKS7+rMawx
         mbAIB418Ex6uWPpIKP/ZT3ez3Y9M9qCm7iNIc+MJ2zmZxy9q0TmKO/jGSfB7E7EdGDE5
         EYZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196675; x=1796801475;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=kdVVYSaIWo2H1NclijsRqG5ynacfonwPI501buynncHQ28whrnsUqpn7teFvgEB1tY
         FqBnb3qRUvYHtaQ3JKRT41V/uHGK+huIWjM2MV48jhGy+MCZatGTFi0aqzq/mwevfihV
         Qu1SqxdcvjQh70iDGqmwHbVSjTztE32SVlM4IiPtUmNER14osLXXzMyV1puLgWmepigi
         eXmK8wf/Lm2BRKhDp1ybAQiRpm36cTB2OiZMxGpVnwTmmsuAIAZ00ATNE2yScjps7Hi0
         vHcAnpYClpOZLqW8IZpsp/Cm04aVyUKc63bnvrGrUO1FgwBxWw/bE4wvz0SPhRdhI+w6
         ODaQ==
X-Forwarded-Encrypted: i=1; AL+hErF6zVMp6oJL9auitUKceNOAWEhVS42pWP7+s4TjTZZ6D3o/h9jfQ/R6ibJI9xTx72cnDJ/jtrAny+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W3/sZ5JTulJPjGzyCgc8EZe5eDXCzLrQXxeobzfjPJ1/2NsDn
	cfTlGVQyRpIjcFkBmDSk9AXZN6F6Vf0HDblkAa9F3/WmbqOswryW095PGHEie7NcJxOOwWteyUc
	35yP7qeqGUajpRbzNCLP5LyJ2JLC+WYQXU4UYJyWcc77d35eKQGs1LJN+WUeuRe4=
X-Gm-Gg: AZFdTZc6FyF2lh6t9irKEFZF3ViaQG9Ub7IImwffMTQO5qFbS6xNh1tFnXkCGVK5Its
	TQtmclXfg6HMw7FXj9tNnvdX9jkXxgWGk2Ban7zNGtgaJgJhNrDKPWPY9n5B2VaN4+LwyG1vQeY
	YEMT5WalByWH5NyVbiM4hx57zwZZDUl5bS2Q8b3KYoBiFdsqwmpSYu7eqaT1pdABZyAoBN7DZpL
	Pph/Zaguf1TPmb3GW3J5ErgvVfcSJ55Wn+SGp5hsgpRD63DCTJdjCoaIMwKf9jB1Kvgo+Ot+N2J
	gfLBbgmgnisfAVNK0on3RT8gja0dtW8MQGqZOHquJyDFNBMRS3wIm1/hVU5nGv0O/1ZfVi40rqM
	Hj8Iynd/8PIgelhtytwSpPxibzB1U+fHGZzUfQeBk/QXyKi8kgdOZLaUFo/g1ZLS8IbHJ+7xI6w
	==
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595605ad.12.1796196674495;
        Tue, 01 Dec 2026 23:31:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595215ad.12.1796196673889;
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm139476345ad.0.2026.12.01.23.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Message-ID: <c5c97731-4ee4-4f54-bb99-8fcf055ed30e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:05 +0530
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
Subject: Re: [PATCH 2/8] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX5mXLzQNfpF6H
 6YnVrw335NnmREPE5MNKk+fJD0QL0nBUAVqHqLS0H+xp61V6xtQPEi6UF7x43EMGjrAACO0o8iQ
 2bm+/Ss+RwHmN1vd+nbNeLT/8I/G608=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fc943 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 6GSODt2xuEOAxJMqsUWN0OER6AU_tVHq
X-Proofpoint-GUID: 6GSODt2xuEOAxJMqsUWN0OER6AU_tVHq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX9zDjkv2eYnUm
 TqGwu8eC0oSlrMeY9q9z+0/vJno/ApmF9SqLDXZ4jBXOHr/T+VOicYZ08Z+9BU+7sEiPE/k8nzX
 it1OPfoEyGYcLu3eBb9LcAc/RobHTeQ+MXFdp33jW55gkiArI87XYco2+fnPYL2P2+OdN10U6bB
 6fvJwe7wbdMrvnJqpPQtI3UdXtxqFmtXv7e2pchF2Viys6n9cig6L0c+SpBUIhGNOXB3iWqybLn
 jtSRkAwe+vmQ0oogDeGkWFge4vjzjj8eQ2JDlxFaK8K4Vuz6L1zU/8mnOHiOmkud/iS0D4DtdYV
 SfdnOxzwQMe3oH3JeU2Av8Vwi8Y/OUWnDDYNOlX8vS8bDm80jzxlOdmZrEUwc06UlWlYpACqkTa
 XAS64XbeA1m9NpCkKqDC9BJj7gmsGswlewRvBjiFAbEBFNJVSOJsn1sIZGHJ2iRuCMsxuCQmJX2
 YdWEteIMr3qK0EJEU3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020029



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-glymur.c | 46 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 36 insertions(+), 10 deletions(-)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das

