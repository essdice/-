
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
#define endl '\n'
string a, b;
ll lena,lenb;
ll num, fi;


void func(ll l)
{
	for(int i=0;i<lena;++i)
	{
		if(a[i]!=b[l+i])return;
	}
	if(b[lena+l]==' ')
	{
		num++;
		if(num==1)
		{
			fi=l;
		}
	}
}

void solve()
{
	cin >> a;
	getchar();
	transform(a.begin(), a.end(), a.begin(), ::tolower);
	getline(cin, b);

	b = ' ' + b + ' ';
	transform(b.begin(), b.end(), b.begin(), ::tolower);
	lena=a.size();
	lenb=b.size();

	for (int i = 1; i < lenb; ++i)
	{
		if(b[i-1]==' '&&b[i]!=' ')
		{
			func(i);
		}
	}
	
	if(num==0)
	{
		cout<<-1;
	}
	else
	{
		cout<<num<<' '<<fi-1;
	}
}
int main()
{
	// ios::sync_with_stdio(0), cin.tie(0), cout.tie(0);
	// int T = 1;
	// cin>>T;
	solve();
}