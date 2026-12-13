#include <iostream>
#include <algorithm>
#include <queue>

#define NODE second
#define COST first

using namespace std;

int n, m;
vector<pair<int, int>> adj[1000004];
bool chk[100004];

int main(){
    ios::sync_with_stdio(0);
    cin.tie(0);

    cin >> n >> m;

    int s, e, c;

    for(int i = 0; i < m; i++){
        cin >> s >> e >> c;
        adj[s].push_back({c, e});
        adj[e].push_back({c, s});
    }

    priority_queue<pair<int,int>, 
                vector<pair<int, int>>, 
                greater<pair<int, int>>> pq;

    long long ans = 0;
    int cnt = 0;
    int mx = 0;
    chk[1] = true;

    for(auto nxt: adj[1]){
        pq.push(nxt);
    }

    while(cnt < n-1){
        auto cur = pq.top();
        pq.pop();
        
        if(chk[cur.NODE]) continue;

        ans += cur.COST;
        chk[cur.NODE] = true;
        mx = max(mx,cur.COST);
        cnt++;

        for(auto nxt: adj[cur.NODE]){
            if(chk[nxt.NODE]) continue;
            pq.push(nxt);
        }
    }

    ans -= mx;

    cout << ans;



    return 0;
}