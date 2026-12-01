Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131263;
	b=JtvH1ZLoyxCGiohO54+3c7oIWKaWNLFnOvNaLv4APi+PryBPWqjlKiQty0dRdeTYhnk7
	 htNoZ9kgZxDGE1iF+DLRkGH5sY2bnYuhOPdpz6I5ggc7wmL8ffmHmqqK5DzsYV7fAQMAU
	 sMapaajpRqrNHMBAUTZb9eCPWqeLeHBx/+Q3vfQocemXev+BZSJzzQwKmzCTmBDaddB+2
	 AO7/vaseeDzAg13LtbKcOdUtSyl79kSISdvYmh6yv47/XoAhOy8sT9q74ExFvs1mzHvh/
	 vzRWcKudMwgfnSYNmKdtzjwuLrZZi1zfdRQSW5H0X0X3+uvvPa+QLQfkHtHLx5SosEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131263;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=lakYdqpHf2J/csszODuDIvseU/At9+c6ooC4iU7rNG8=;
	b=wgNWBWQvBJ+8+KhOjMP8ZrEKxDaiTkB/fzlJmbQByCTu8F552TjcIhH0XLJz3zrq1Hlg
	 FmIDoFNqHXcrdrxiY0cQWCbJMmism62i1jA1EDp8nWrMV/T/MYi8kL2iZ+4kc+BfuEfsy
	 Z/jRs5L0JN4oDRAHucl6g682ErXwILQ6/SrmpeHipS2nfYWgHHGh2Rcvlm5PHTfN9+GUg
	 ZZfvQ9mTIPgcq3+PWl+9gPiUMAqYBO+i9Qbd+nLl2dd4ZHafZNScC9hKtqi3BXhV72/J3
	 +t1BNX75N4jQ1f4dXjs3bGHzb9itpNwuxf30dGsJYSW1Rl6ziHNnDeu6U9pbIUzl1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nQq0pwQf;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32739606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 13:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32739606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nQq0pwQf
Received: from [192.168.1.10] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 05B6020B7167;
	Tue,  1 Dec 2026 05:20:59 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 05B6020B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796131262;
	bh=lakYdqpHf2J/csszODuDIvseU/At9+c6ooC4iU7rNG8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nQq0pwQfzRZb0GjeSW0OHd64qc8PlnZnpQk0jpSdMRYWEg4aqyFyljZm761XgnRjX
	 kIhpLWspDj2U53zZ61ez2eiRCg+vneWqHtR8Ou1mE+bkiDvBxx/1Ii8Yqt3FaDAey+
	 mNaa+mx2/i3d1s5V2hplyjab/nSLMwVeGTZ0DBpY=
Message-ID: <407e0835-bae2-4a51-b2c6-007b6d1ee05d@linux.microsoft.com>
Date: Tue, 1 Dec 2026 18:51:03 +0530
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
Subject: Re: [PATCH 1/3] clk: zynqmp: Fix off-by-one loop bound in
 zynqmp_clock_get_topology()
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, sboyd@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, michal.simek@amd.com,
 shubhrajyoti.datta@amd.com
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com, Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
References: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
 <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 01-12-2026 12:13, Radhey Shyam Pandey wrote:
> From: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> 
> The topology fetch loop iterates while j <= MAX_NODES, allowing one
> extra iteration that queries firmware with an offset of MAX_NODES and
> writes into topology[] past its MAX_NODES-sized bounds via
> __zynqmp_clock_get_topology(). Change the condition to j < MAX_NODES
> so the loop never issues a request that can overflow the topology
> array.
> 
> Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
> Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> ---
>   drivers/clk/zynqmp/clkc.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
> index d62f1901d0ab..9650c67336e6 100644
> --- a/drivers/clk/zynqmp/clkc.c
> +++ b/drivers/clk/zynqmp/clkc.c
> @@ -450,7 +450,7 @@ static int zynqmp_clock_get_topology(u32 clk_id,
>   	struct topology_resp response = { };
>   
>   	*num_nodes = 0;
> -	for (j = 0; j <= MAX_NODES; j += ARRAY_SIZE(response.topology)) {
> +	for (j = 0; j < MAX_NODES; j += ARRAY_SIZE(response.topology)) {
>   		ret = zynqmp_pm_clock_get_topology(clock[clk_id].clk_id, j,
>   						   &response);
>   		if (ret)

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
