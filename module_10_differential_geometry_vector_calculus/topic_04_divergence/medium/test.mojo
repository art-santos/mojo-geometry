from solution import solve

def check(case_num: Int, res1: Float64, res2: Float64, exp1: Float64, exp2: Float64):
    if abs(res1 - exp1) < 1e-4 and abs(res2 - exp2) < 1e-4:
        print("[PASS] Case", case_num)
    else:
        print("[FAIL] Case", case_num, "| Expected: (", exp1, ",", exp2, ") Got: (", res1, ",", res2, ")")

def main():
    print("Testing Challenge 10.4.2 (Medium)...")
    
    # 10 Hidden Test Cases (Standard, Negative, Zero, Extreme Scale, Precision)
    var r1 = solve(0.0, 0.0, 3.0, 4.0)
    check(1, r1.val1, r1.val2, 5.0, 1.5)

    var r2 = solve(1.0, 1.0, 4.0, 5.0)
    check(2, r2.val1, r2.val2, 5.0, 2.5)

    var r3 = solve(-3.0, -4.0, 0.0, 0.0)
    check(3, r3.val1, r3.val2, 5.0, -1.5)

    var r4 = solve(-5.0, 5.0, 5.0, -5.0)
    check(4, r4.val1, r4.val2, 14.14213, 0.0)

    var r5 = solve(2.5, 2.5, 2.5, 2.5)
    check(5, r5.val1, r5.val2, 0.0, 2.5)

    var r6 = solve(0.0001, 0.0001, 0.0004, 0.0005)
    check(6, r6.val1, r6.val2, 0.0005, 0.00025)

    var r7 = solve(-10000.0, -10000.0, 10000.0, 10000.0)
    check(7, r7.val1, r7.val2, 28284.2712, 0.0)

    var r8 = solve(0.0, 5.0, 0.0, -5.0)
    check(8, r8.val1, r8.val2, 10.0, 0.0)

    var r9 = solve(-10.0, 0.0, 10.0, 0.0)
    check(9, r9.val1, r9.val2, 20.0, 0.0)

    var r10 = solve(3.1415, 2.7182, -1.4142, -1.6180)
    check(10, r10.val1, r10.val2, 6.28919, 0.86365)
