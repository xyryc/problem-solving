class Solution {
public:
    vector<int> toggleLightBulbs(vector<int>& bulbs) {
        vector<bool> lit(101, false);
        for (int b : bulbs) lit[b] = !lit[b];
        vector<int> ans;
        for (int i = 1; i <= 100; i++) {
            if (lit[i]) ans.push_back(i);
        }
        return ans;
    }
};