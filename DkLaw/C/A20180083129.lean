import DkLaw.Basic
import DkLaw.D.A20190092829
import DkLaw.D.A20210006429
import DkLaw.D.A20210112229
import DkLaw.D.A20220034130
import DkLaw.D.A20230033929
import DkLaw.D.A20240028029
import DkLaw.D.A20240100629
import DkLaw.D.A20250099529
import DkLaw.D.A20250129429
import DkLaw.D.A20260001329
import DkLaw.D.A20260020729
import DkLaw.D.A20260024229
import DkLaw.D.A20260045329
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260087029
import DkLaw.D.A20260089629
import DkLaw.D.B20230121605

namespace DkLaw.C.A20180083129
open DkLaw

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 25, stk. 3", "A20190092829", "4", 3⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "39", 0⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "40", 0⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "64", 0⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "68", 0⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "69", 0⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "70", 0⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "77", 0⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "87", 1⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "87", 2⟩, ⟨"§ 26 c, stk. 6", "A20190092829", "87", 3⟩, ⟨"§ 26 g, stk. 5", "A20190092829", "4", 3⟩, ⟨"§ 26 g, stk. 5", "A20190092829", "85", 3⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := []
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 27 i, stk. 3", "A20210006429", "14 a", 0⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 14 b, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 14 e, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 14 f, stk. 1", "A20210112229", "5", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 26 f, stk. 4", "A20220034130", "26", 2⟩, ⟨"§ 26 f, stk. 4", "A20220034130", "62 a", 0⟩, ⟨"§ 26 f, stk. 4", "A20220034130", "82", 0⟩, ⟨"§ 26 f, stk. 4", "A20220034130", "84", 0⟩, ⟨"§ 26 f, stk. 4", "A20220034130", "86", 0⟩, ⟨"§ 26 h, stk. 4", "A20220034130", "80", 0⟩, ⟨"§ 26 h, stk. 8", "A20220034130", "62 a", 0⟩, ⟨"§ 26 h, stk. 8", "A20220034130", "80", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := [⟨"§ 26 f, stk. 4", "A20220034130 § 62 a", "missing_para"⟩, ⟨"§ 26 h, stk. 8", "A20220034130 § 62 a", "missing_para"⟩]
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 27 b", "A20230033929", "39", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 9 d, stk. 1", "A20240028029", "73 a", 0⟩, ⟨"§ 9 e, stk. 1", "A20240028029", "2", 0⟩, ⟨"§ 9 e, stk. 1", "A20240028029", "96 c", 0⟩, ⟨"§ 30, stk. 2", "A20240028029", "50", 0⟩, ⟨"§ 30 b, stk. 1", "A20240028029", "2", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 9 d, stk. 1", "A20240028029 § 73 a", "missing_para"⟩, ⟨"§ 9 e, stk. 1", "A20240028029 § 96 c", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240100629_0 : List ExtParaRef := [⟨"§ 14 b, stk. 3", "A20240100629", "3", 0⟩, ⟨"§ 14 b, stk. 3", "A20240100629", "7", 0⟩, ⟨"§ 14 b, stk. 3", "A20240100629", "21", 0⟩, ⟨"§ 14 b, stk. 3", "A20240100629", "24", 0⟩, ⟨"§ 14 c, stk. 1", "A20240100629", "17", 0⟩, ⟨"§ 14 c, stk. 2", "A20240100629", "3", 0⟩, ⟨"§ 14 c, stk. 2", "A20240100629", "7", 0⟩, ⟨"§ 14 c, stk. 2", "A20240100629", "21", 0⟩, ⟨"§ 14 c, stk. 2", "A20240100629", "24", 0⟩]
def expectedExtFaults_A20240100629_0 : List ParaFault := []
theorem ext_verified_A20240100629_0 : checkExtParaRefsTo DkLaw.D.A20240100629.law extRefs_A20240100629_0 = expectedExtFaults_A20240100629_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 9 a, stk. 4", "A20250099529", "24 h", 2⟩, ⟨"§ 9 a, stk. 4", "A20250099529", "24 h", 3⟩, ⟨"§ 9 a, stk. 4", "A20250099529", "24 h", 4⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10, stk. 15", "A20250129429", "74 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 24, stk. 3", "A20260020729", "58 c", 0⟩, ⟨"§ 25, stk. 1", "A20260020729", "63", 0⟩, ⟨"§ 25, stk. 2", "A20260020729", "63", 0⟩, ⟨"§ 26, stk. 1", "A20260020729", "51 b", 1⟩, ⟨"§ 26 a, stk. 1", "A20260020729", "149 a", 0⟩, ⟨"§ 26 b, stk. 1", "A20260020729", "101 a", 0⟩, ⟨"§ 26 f, stk. 1", "A20260020729", "63", 0⟩, ⟨"§ 26 h, stk. 1", "A20260020729", "62 a", 0⟩, ⟨"§ 26 i, stk. 1", "A20260020729", "59", 11⟩, ⟨"§ 26 i, stk. 2", "A20260020729", "59", 12⟩, ⟨"§ 26 j, stk. 1", "A20260020729", "27", 0⟩, ⟨"§ 26 j, stk. 1", "A20260020729", "37", 1⟩, ⟨"§ 26 j, stk. 3", "A20260020729", "28", 4⟩, ⟨"§ 26 j, stk. 4", "A20260020729", "91", 0⟩, ⟨"§ 26 j, stk. 4", "A20260020729", "91 a", 0⟩, ⟨"§ 27, stk. 1", "A20260020729", "3", 2⟩, ⟨"§ 27, stk. 1", "A20260020729", "3", 5⟩, ⟨"§ 27, stk. 1", "A20260020729", "3", 6⟩, ⟨"§ 27, stk. 2", "A20260020729", "3", 2⟩, ⟨"§ 27, stk. 2", "A20260020729", "3", 5⟩, ⟨"§ 27, stk. 2", "A20260020729", "3", 6⟩, ⟨"§ 27, stk. 3", "A20260020729", "115", 1⟩, ⟨"§ 27, stk. 3", "A20260020729", "115", 5⟩, ⟨"§ 27, stk. 3", "A20260020729", "3", 2⟩, ⟨"§ 27, stk. 3", "A20260020729", "3", 4⟩, ⟨"§ 27, stk. 3", "A20260020729", "51 a", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20260024229", "5", 0⟩, ⟨"§ 27 k, stk. 1", "A20260024229", "2", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 29 c, stk. 1", "A20260045329", "20", 0⟩, ⟨"§ 29 c, stk. 1", "A20260045329", "20", 4⟩, ⟨"§ 29 c, stk. 2", "A20260045329", "20", 0⟩, ⟨"§ 30, stk. 1", "A20260045329", "17", 0⟩, ⟨"§ 30, stk. 1", "A20260045329", "23 b", 7⟩, ⟨"§ 30, stk. 1", "A20260045329", "48", 1⟩, ⟨"§ 30, stk. 2", "A20260045329", "23 b", 7⟩, ⟨"§ 30, stk. 2", "A20260045329", "48", 1⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := [⟨"§ 30, stk. 1", "A20260045329 § 23 b, stk. 7", "stk_out_of_range"⟩, ⟨"§ 30, stk. 2", "A20260045329 § 23 b, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 9 b, stk. 1", "A20260064129", "109", 0⟩, ⟨"§ 9 e, stk. 2", "A20260064129", "85", 0⟩, ⟨"§ 9 e, stk. 2", "A20260064129", "107", 0⟩, ⟨"§ 10, stk. 2", "A20260064129", "48", 0⟩, ⟨"§ 10, stk. 2", "A20260064129", "50", 0⟩, ⟨"§ 10, stk. 2", "A20260064129", "54", 2⟩, ⟨"§ 10, stk. 2", "A20260064129", "140", 1⟩, ⟨"§ 10, stk. 2", "A20260064129", "140", 3⟩, ⟨"§ 10, stk. 2", "A20260064129", "140", 4⟩, ⟨"§ 10, stk. 2", "A20260064129", "140", 5⟩, ⟨"§ 10, stk. 2", "A20260064129", "140", 6⟩, ⟨"§ 10, stk. 2", "A20260064129", "140", 7⟩, ⟨"§ 10, stk. 2", "A20260064129", "155 b", 2⟩, ⟨"§ 10, stk. 3", "A20260064129", "50 b", 0⟩, ⟨"§ 10, stk. 3", "A20260064129", "52", 2⟩, ⟨"§ 10, stk. 5", "A20260064129", "70", 4⟩, ⟨"§ 10, stk. 6", "A20260064129", "58", 0⟩, ⟨"§ 10, stk. 6", "A20260064129", "68 a", 0⟩, ⟨"§ 10, stk. 6", "A20260064129", "68 e", 0⟩, ⟨"§ 10, stk. 6", "A20260064129", "76", 0⟩, ⟨"§ 10, stk. 6", "A20260064129", "76 a", 0⟩, ⟨"§ 10, stk. 10", "A20260064129", "68", 0⟩, ⟨"§ 10, stk. 12", "A20260064129", "76 a", 0⟩, ⟨"§ 10, stk. 14", "A20260064129", "66", 0⟩, ⟨"§ 10, stk. 14", "A20260064129", "101", 0⟩, ⟨"§ 10, stk. 15", "A20260064129", "54 a", 0⟩, ⟨"§ 10, stk. 16", "A20260064129", "166", 0⟩, ⟨"§ 11, stk. 2", "A20260064129", "140", 0⟩, ⟨"§ 11, stk. 3", "A20260064129", "70", 4⟩, ⟨"§ 11, stk. 4", "A20260064129", "70", 1⟩, ⟨"§ 11, stk. 5", "A20260064129", "166", 0⟩, ⟨"§ 12, stk. 1", "A20260064129", "131", 0⟩, ⟨"§ 12, stk. 3", "A20260064129", "124", 0⟩, ⟨"§ 12, stk. 3", "A20260064129", "124 a", 0⟩, ⟨"§ 12, stk. 3", "A20260064129", "129", 5⟩, ⟨"§ 12, stk. 3", "A20260064129", "131", 0⟩, ⟨"§ 12, stk. 3", "A20260064129", "137", 0⟩, ⟨"§ 13, stk. 1", "A20260064129", "124 a", 0⟩, ⟨"§ 13, stk. 2", "A20260064129", "137", 1⟩, ⟨"§ 14, stk. 1", "A20260064129", "124 a", 0⟩, ⟨"§ 14, stk. 2", "A20260064129", "137", 1⟩, ⟨"§ 14 a, stk. 1", "A20260064129", "95", 3⟩, ⟨"§ 14 b, stk. 3", "A20260064129", "124", 0⟩, ⟨"§ 14 b, stk. 3", "A20260064129", "130", 0⟩, ⟨"§ 14 b, stk. 3", "A20260064129", "133", 0⟩, ⟨"§ 14 b, stk. 3", "A20260064129", "136", 0⟩, ⟨"§ 14 b, stk. 3", "A20260064129", "141", 0⟩, ⟨"§ 14 c, stk. 1", "A20260064129", "44", 0⟩, ⟨"§ 14 c, stk. 1", "A20260064129", "84", 0⟩, ⟨"§ 14 c, stk. 1", "A20260064129", "52", 3⟩, ⟨"§ 14 c, stk. 1", "A20260064129", "66", 1⟩, ⟨"§ 14 c, stk. 2", "A20260064129", "140", 0⟩, ⟨"§ 14 d, stk. 1", "A20260064129", "124 a", 0⟩, ⟨"§ 14 d, stk. 2", "A20260064129", "137", 1⟩, ⟨"§ 14 e, stk. 1", "A20260064129", "124 a", 0⟩, ⟨"§ 14 e, stk. 2", "A20260064129", "137", 1⟩, ⟨"§ 14 f, stk. 1", "A20260064129", "124 a", 0⟩, ⟨"§ 14 f, stk. 2", "A20260064129", "137", 1⟩, ⟨"§ 15, stk. 1", "A20260064129", "85", 0⟩, ⟨"§ 15, stk. 2", "A20260064129", "85", 0⟩, ⟨"§ 22", "A20260064129", "85", 0⟩, ⟨"§ 25, stk. 2", "A20260064129", "107", 0⟩, ⟨"§ 25, stk. 2", "A20260064129", "110", 0⟩, ⟨"§ 26 f, stk. 3", "A20260064129", "107", 0⟩, ⟨"§ 26 f, stk. 3", "A20260064129", "110", 0⟩, ⟨"§ 28, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 28, stk. 1", "A20260064129", "88", 0⟩, ⟨"§ 28, stk. 1", "A20260064129", "90", 0⟩, ⟨"§ 28, stk. 3", "A20260064129", "85", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 10, stk. 2", "A20260064129 § 48", "missing_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 50", "missing_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 54", "missing_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 155 b", "repealed_para"⟩, ⟨"§ 10, stk. 3", "A20260064129 § 50 b", "missing_para"⟩, ⟨"§ 10, stk. 3", "A20260064129 § 52", "missing_para"⟩, ⟨"§ 10, stk. 5", "A20260064129 § 70", "missing_para"⟩, ⟨"§ 10, stk. 6", "A20260064129 § 58", "missing_para"⟩, ⟨"§ 10, stk. 6", "A20260064129 § 68 a", "missing_para"⟩, ⟨"§ 10, stk. 6", "A20260064129 § 68 e", "missing_para"⟩, ⟨"§ 10, stk. 6", "A20260064129 § 76", "missing_para"⟩, ⟨"§ 10, stk. 6", "A20260064129 § 76 a", "missing_para"⟩, ⟨"§ 10, stk. 10", "A20260064129 § 68", "missing_para"⟩, ⟨"§ 10, stk. 12", "A20260064129 § 76 a", "missing_para"⟩, ⟨"§ 10, stk. 14", "A20260064129 § 66", "missing_para"⟩, ⟨"§ 10, stk. 15", "A20260064129 § 54 a", "missing_para"⟩, ⟨"§ 11, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 11, stk. 3", "A20260064129 § 70", "missing_para"⟩, ⟨"§ 11, stk. 4", "A20260064129 § 70", "missing_para"⟩, ⟨"§ 12, stk. 3", "A20260064129 § 129, stk. 5", "stk_out_of_range"⟩, ⟨"§ 12, stk. 3", "A20260064129 § 137", "repealed_para"⟩, ⟨"§ 13, stk. 2", "A20260064129 § 137", "repealed_para"⟩, ⟨"§ 14, stk. 2", "A20260064129 § 137", "repealed_para"⟩, ⟨"§ 14 c, stk. 1", "A20260064129 § 44", "missing_para"⟩, ⟨"§ 14 c, stk. 1", "A20260064129 § 52", "missing_para"⟩, ⟨"§ 14 c, stk. 1", "A20260064129 § 66", "missing_para"⟩, ⟨"§ 14 c, stk. 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 14 d, stk. 2", "A20260064129 § 137", "repealed_para"⟩, ⟨"§ 14 e, stk. 2", "A20260064129 § 137", "repealed_para"⟩, ⟨"§ 14 f, stk. 2", "A20260064129 § 137", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "A20260068029", "9", 0⟩, ⟨"§ 12, stk. 4", "A20260068029", "9 b", 0⟩, ⟨"§ 13, stk. 3", "A20260068029", "9", 2⟩, ⟨"§ 13, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 14, stk. 3", "A20260068029", "9", 2⟩, ⟨"§ 14, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 14 b, stk. 4", "A20260068029", "9", 2⟩, ⟨"§ 14 b, stk. 4", "A20260068029", "9", 0⟩, ⟨"§ 14 c, stk. 3", "A20260068029", "9", 2⟩, ⟨"§ 14 c, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 14 d, stk. 3", "A20260068029", "9", 2⟩, ⟨"§ 14 d, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 14 e, stk. 3", "A20260068029", "9", 2⟩, ⟨"§ 14 e, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 14 f, stk. 3", "A20260068029", "9", 2⟩, ⟨"§ 14 f, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 15, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 24, stk. 2", "A20260068029", "9", 1⟩, ⟨"§ 24, stk. 2", "A20260068029", "9", 7⟩, ⟨"§ 24, stk. 3", "A20260068029", "66", 0⟩, ⟨"§ 26 h, stk. 7", "A20260068029", "57", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 9", "A20260079329", "65", 0⟩, ⟨"§ 9", "A20260079329", "67", 0⟩, ⟨"§ 9 d, stk. 1", "A20260079329", "74 c", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 9", "A20260079329 § 65", "missing_para"⟩, ⟨"§ 9", "A20260079329 § 67", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 29 a, stk. 1", "A20260087029", "17", 1⟩, ⟨"§ 29 a, stk. 1", "A20260087029", "25", 0⟩, ⟨"§ 29 a, stk. 1", "A20260087029", "25 a", 1⟩, ⟨"§ 29 a, stk. 1", "A20260087029", "25 a", 5⟩, ⟨"§ 29 b", "A20260087029", "28", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 27 a", "A20260089629", "138", 0⟩, ⟨"§ 27 d", "A20260089629", "79", 0⟩, ⟨"§ 27 g", "A20260089629", "86", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20230121605_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "B20230121605", "73", 0⟩]
def expectedExtFaults_B20230121605_0 : List ParaFault := []
theorem ext_verified_B20230121605_0 : checkExtParaRefsTo DkLaw.D.B20230121605.law extRefs_B20230121605_0 = expectedExtFaults_B20230121605_0 := by decide +kernel

end DkLaw.C.A20180083129
