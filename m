Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131301;
	b=q/vN6jRkqk5HYOWD9YLtkxUa9diQaxeSBN/6cGAz7r7sS5mJ6kSCe3/doRPQHzcuzBN9
	 Y3ZVec38GwAuz7JQ9HKepVUCkb6+V+4rY8ycBDQ7u0Zcqq6IRq/2bVo4vsn7tW55+yoYf
	 0GjpazrD3Xhjt9c3EB9XQ+aTdDNtfJFhZcAxNneV7lA+iDUFoB2EDF/LhgX9kg5wTLHl2
	 /agSn7Xjtcc99JDNBMtqdtaa6dkI8E4wQJ5+IFxTrwi1EXzVFI6GASzprybXJG7ZozhY/
	 6M2cxKFFaGdcz4x4iM7EpOkMSMZYV3RUMrgk4CsItCowb92BTlKZeqEpjbhCvnDma1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131301;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=t7SgezgynKdeiw3P7muAvtGe1xscmamlRD0VHfK3+Yo=;
	b=nny9jSIc5SiJVjrIZ8GRDQQWtU5QKMddeesI9g6a3TDNYILvJ9pwXu5RPDYoyhnxiglN
	 d6u3q30cEeTcpMNscK0fozHmBSPDNPHf2yNt7KpBhDpLY6sk+r7W63aXoAuNDhcXeZaLm
	 H2x6N/DN12WeenFjVtf1H1IA2HncsYK6ri/5Gwt0ONfMyoGOMfHEJ5jUAzByjM0FbPxB0
	 LhP5W+54UN/o4xQEzKz5vZxA1sE17TLIHuziagDcrXRvWzXPC9K4EAJ3+LKPIHXTkzM+y
	 aQGHbfQDxdyyvQhruvRmWoTNbG0VXpoaj/dHURAJastUloF7UvS2nOmn3Ojj4vFRRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="BAr3N/td";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25ED5606A329
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25ED5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BAr3N/td
Received: from [192.168.1.10] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id 130F620B7166;
	Tue,  1 Dec 2026 05:21:37 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 130F620B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796131300;
	bh=t7SgezgynKdeiw3P7muAvtGe1xscmamlRD0VHfK3+Yo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BAr3N/tdx/aaGNbI+pMDlXLwyingm/w2qPIW/pbqJtR63JOddwoOb1D63k+kxWwDO
	 uimLswd657DlfDg32FYFImbLMftDAToY0rpZNl/mTmkUJ/Z09FpjtUc8E791fQPshq
	 6oE/w6iOnq63PjudSmS1FEUU747hZby4WDcEZFtI=
Message-ID: <81d11ef1-87e5-4396-acfe-adeb9196a4ed@linux.microsoft.com>
Date: Tue, 1 Dec 2026 18:51:41 +0530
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
Subject: Re: [PATCH 3/3] clk: zynqmp: Fix unchecked type index into clock
 topology tables
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, sboyd@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, michal.simek@amd.com,
 shubhrajyoti.datta@amd.com
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com, Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
References: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
 <20261201064353.238312-4-radhey.shyam.pandey@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261201064353.238312-4-radhey.shyam.pandey@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 01-12-2026 12:13, Radhey Shyam Pandey wrote:
> From: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> 
> The topology 'type' value received from firmware is stored without
> validation and later used as an index into the clk_topology[]
> function-pointer table and clk_type_postfix[] string table in
> zynqmp_register_clk_topology().
> 
> CLK_TOPOLOGY_TYPE is a 4-bit field, allowing values in the range
> 0..15, while enum topology_type and the corresponding tables contain
> only 7 entries. Values outside the valid range can therefore lead to
> out-of-bounds accesses, including a function-pointer dereference.
> 
> Validate the topology type while parsing the firmware response and
> return an error when an invalid value is detected.
> 
> Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
> Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> ---
>   drivers/clk/zynqmp/clkc.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
> index 5d827b2bb0ad..4ce376023d7f 100644
> --- a/drivers/clk/zynqmp/clkc.c
> +++ b/drivers/clk/zynqmp/clkc.c
> @@ -418,6 +418,8 @@ static int __zynqmp_clock_get_topology(struct clock_topology *topology,
>   		type = FIELD_GET(CLK_TOPOLOGY_TYPE, response->topology[i]);
>   		if (type == TYPE_INVALID)
>   			return END_OF_TOPOLOGY_NODE;
> +		if (type >= ARRAY_SIZE(clk_topology))
> +			return -EINVAL;
>   		topology[*nnodes].type = type;
>   		topology[*nnodes].flag = FIELD_GET(CLK_TOPOLOGY_FLAGS,
>   						   response->topology[i]);
> @@ -459,6 +461,8 @@ static int zynqmp_clock_get_topology(u32 clk_id,
>   						  num_nodes);
>   		if (ret == END_OF_TOPOLOGY_NODE)
>   			return 0;
> +		if (ret < 0)
> +			return ret;
>   	}
>   
>   	return 0;

Looks good.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
