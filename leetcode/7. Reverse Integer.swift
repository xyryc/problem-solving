class Solution {
    func reverse(_ x: Int) -> Int {
        var x = x
        var rev = 0
        let maxV = Int(Int32.max), minV = Int(Int32.min)
        while x != 0 {
            let digit = x % 10
            x /= 10
            if rev > maxV / 10 || (rev == maxV / 10 && digit > 7) { return 0 }
            if rev < minV / 10 || (rev == minV / 10 && digit < -8) { return 0 }
            rev = rev * 10 + digit
        }
        return rev
    }
}