# proxy
#
# PROXY_SERVER 由 ~/.zshenv 提供（本机专属，dotfiles 不覆盖），这里只消费不设默认值。
# 旧变量名 PROXY_SERVE 仍兼容。
if [[ -z $PROXY_SERVER && -n $PROXY_SERVE ]]; then
	export PROXY_SERVER=$PROXY_SERVE
fi

vpnon() {
	if [[ -z $PROXY_SERVER ]]; then
		print -u2 'vpnon: PROXY_SERVER 未设置，请在 ~/.zshenv 中定义（格式如 http://127.0.0.1:port）'
		return 1
	fi
	export ALL_PROXY=$PROXY_SERVER http_proxy=$PROXY_SERVER https_proxy=$PROXY_SERVER
	print "proxy on: $PROXY_SERVER"
}

vpnoff() {
	unset ALL_PROXY http_proxy https_proxy
	print 'proxy off'
}

PROXY_TEST_ADDR="www.google.com"
alias vpntest='curl -m 3 -s -o /dev/null $PROXY_TEST_ADDR \
	-w "%{http_code} %{time_connect}" | \
	awk "{printf \"$PROXY_TEST_ADDR: Code:%-4d Delay:%.2fms\",\$1,(\$2*1000)}"| \
	xargs -I {} echo "{}"'
