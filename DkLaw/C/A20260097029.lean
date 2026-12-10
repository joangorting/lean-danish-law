import DkLaw.Basic
import DkLaw.D.A20200086930
import DkLaw.D.A20210112229
import DkLaw.D.A20210128429
import DkLaw.D.A20230118129
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.A20240165130
import DkLaw.D.A20250001729
import DkLaw.D.A20250105929
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260089629
import DkLaw.D.A20260095329
import DkLaw.D.A20260097529
import DkLaw.D.A20260097629
import DkLaw.D.A20260098229
import DkLaw.D.A20260102429
import DkLaw.D.B20240175505

namespace DkLaw.C.A20260097029
open DkLaw

def extRefs_A20200086930_0 : List ExtParaRef := [⟨"§ 56 a, stk. 4", "A20200086930", "4", 0⟩, ⟨"§ 56 a, stk. 4", "A20200086930", "6", 0⟩]
def expectedExtFaults_A20200086930_0 : List ParaFault := []
theorem ext_verified_A20200086930_0 : checkExtParaRefsTo DkLaw.D.A20200086930.law extRefs_A20200086930_0 = expectedExtFaults_A20200086930_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 36, stk. 1", "A20210112229", "16", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 29, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 29, stk. 1", "A20210128429", "8 a", 1⟩, ⟨"§ 29, stk. 1", "A20210128429", "8 a", 2⟩, ⟨"§ 32 a, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 32 a, stk. 1", "A20210128429", "8 a", 1⟩, ⟨"§ 32 a, stk. 1", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 29, stk. 3", "A20230118129", "5", 0⟩, ⟨"§ 29, stk. 3", "A20230118129", "8", 0⟩, ⟨"§ 32 a, stk. 2", "A20230118129", "5", 0⟩, ⟨"§ 32 a, stk. 2", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20240025429", "15 a", 0⟩, ⟨"§ 19, stk. 1", "A20240025429", "15 a", 0⟩, ⟨"§ 19, stk. 2", "A20240025429", "13", 0⟩, ⟨"§ 19, stk. 2", "A20240025429", "15", 0⟩, ⟨"§ 26 c, stk. 2", "A20240025429", "13", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := [⟨"§ 18, stk. 2", "A20240025429 § 15 a", "missing_para"⟩, ⟨"§ 19, stk. 1", "A20240025429 § 15 a", "missing_para"⟩]
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20240028029", "44", 1⟩, ⟨"§ 26 l, stk. 3", "A20240028029", "126", 0⟩, ⟨"§ 26 l, stk. 3", "A20240028029", "136", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 32 i, stk. 2", "A20240046029", "85", 0⟩, ⟨"§ 32 i, stk. 2", "A20240046029", "86", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 14 b, stk. 4", "A20240124329", "22 e", 0⟩, ⟨"§ 32 g, stk. 2", "A20240124329", "2", 0⟩, ⟨"§ 32 i, stk. 3", "A20240124329", "10 a", 0⟩, ⟨"§ 32 i, stk. 3", "A20240124329", "12 a", 0⟩, ⟨"§ 32 i, stk. 3", "A20240124329", "29 a", 0⟩, ⟨"§ 32 i, stk. 4", "A20240124329", "2", 0⟩, ⟨"§ 39 c, stk. 1", "A20240124329", "10 a", 0⟩, ⟨"§ 39 c, stk. 1", "A20240124329", "12 a", 0⟩, ⟨"§ 39 c, stk. 1", "A20240124329", "29 a", 0⟩, ⟨"§ 39 c, stk. 2", "A20240124329", "16", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 33, stk. 8", "A20240165130", "47", 0⟩, ⟨"§ 38 a, stk. 1", "A20240165130", "24", 2⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 32 i, stk. 3", "A20250001729", "2 a", 0⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 32 i, stk. 2", "A20250105929", "9", 0⟩, ⟨"§ 32 i, stk. 2", "A20250105929", "11", 1⟩, ⟨"§ 32 i, stk. 2", "A20250105929", "59", 1⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 34, stk. 2", "A20250129429", "16", 1⟩, ⟨"§ 34, stk. 2", "A20250129429", "69", 0⟩, ⟨"§ 34, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 45, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 45, stk. 1", "A20250129429", "16", 1⟩, ⟨"§ 45, stk. 1", "A20250129429", "69", 0⟩, ⟨"§ 45, stk. 4", "A20250129429", "16", 1⟩, ⟨"§ 45, stk. 4", "A20250129429", "69", 0⟩, ⟨"§ 45, stk. 4", "A20250129429", "68", 0⟩, ⟨"§ 46 c, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 46 c, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 46 c, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 46 c, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 46 c, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 46 c, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 46 d, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 46 d, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 46 d, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 46 d, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 46 d, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 46 d, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 46 e, stk. 3", "A20250129429", "101 a", 1⟩, ⟨"§ 46 e, stk. 3", "A20250129429", "114 c", 3⟩, ⟨"§ 46 e, stk. 3", "A20250129429", "114 d", 0⟩, ⟨"§ 46 e, stk. 3", "A20250129429", "114 e", 0⟩, ⟨"§ 46 e, stk. 3", "A20250129429", "114 g", 0⟩, ⟨"§ 46 e, stk. 3", "A20250129429", "114 j", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "81 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "98", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "99", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "100", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "101", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "102", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "104", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "108", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "109", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 b", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 c", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 c", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 c", 3⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 c", 4⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 c", 5⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 d", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "110 f", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "114 j", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "125 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "180", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "183", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "183", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "183 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "191", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "192 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "192 b", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "192 b", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "192 b", 3⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "210", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "210", 3⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "218", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "219", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "220", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "222", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "224", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "226", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "227", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "231", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "232", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "235", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "235 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "241 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "244", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "245", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "249", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "252", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "261", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "262 a", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "262 b", 0⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "288", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "289", 1⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "290", 2⟩, ⟨"§ 46 f, stk. 1", "A20250129429", "290 a", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "81 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "98", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "99", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "100", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "101", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "102", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "104", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "108", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "109", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 b", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 c", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 c", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 c", 3⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 c", 4⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 c", 5⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 d", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "110 f", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "114 j", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "125 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "180", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "183", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "183", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "183 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "191", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "192 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "192 b", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "192 b", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "192 b", 3⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "210", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "210", 3⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "218", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "219", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 46 f, stk. 1", "A20250129429 § 241 a", "missing_para"⟩, ⟨"§ 46 f, stk. 1", "A20250129429 § 249, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129429_1 : List ExtParaRef := [⟨"§ 46 h, stk. 1", "A20250129429", "220", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "222", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "224", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "226", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "227", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "231", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "232", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "235", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "235 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "241 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "244", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "245", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "249", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "252", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "261", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "262 a", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "262 b", 0⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "288", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "289", 1⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "290", 2⟩, ⟨"§ 46 h, stk. 1", "A20250129429", "290 a", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "81 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "98", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "99", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "100", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "101", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "102", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "104", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "108", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "109", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 b", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 c", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 c", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 c", 3⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 c", 4⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 c", 5⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 d", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "110 f", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "114 j", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "125 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "180", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "183", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "183", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "183 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "191", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "192 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "192 b", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "192 b", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "192 b", 3⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "210", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "210", 3⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "216", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "218", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "219", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "220", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "222", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "224", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "226", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "227", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "231", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "232", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "235", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "235 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "237", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "241 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "244", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "245", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "246", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "249", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "252", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "261", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "262 a", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "262 b", 0⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "288", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "289", 1⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "290", 2⟩, ⟨"§ 46 h, stk. 2", "A20250129429", "290 a", 2⟩]
def expectedExtFaults_A20250129429_1 : List ParaFault := [⟨"§ 46 h, stk. 1", "A20250129429 § 241 a", "missing_para"⟩, ⟨"§ 46 h, stk. 1", "A20250129429 § 249, stk. 2", "stk_out_of_range"⟩, ⟨"§ 46 h, stk. 2", "A20250129429 § 241 a", "missing_para"⟩, ⟨"§ 46 h, stk. 2", "A20250129429 § 249, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250129429_1 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_1 = expectedExtFaults_A20250129429_1 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 46 g, stk. 1", "A20250129829", "757", 0⟩, ⟨"§ 46 g, stk. 2", "A20250129829", "757", 0⟩, ⟨"§ 46 g, stk. 4", "A20250129829", "757", 0⟩, ⟨"§ 46 g, stk. 5", "A20250129829", "757", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 33, stk. 8", "A20260020729", "5", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 33, stk. 8", "A20260064129", "107", 2⟩, ⟨"§ 33, stk. 8", "A20260064129", "108", 0⟩, ⟨"§ 33, stk. 8", "A20260064129", "110", 0⟩, ⟨"§ 46, stk. 6", "A20260064129", "107", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 26 s, stk. 2", "A20260064229", "87", 0⟩, ⟨"§ 26 s, stk. 2", "A20260064229", "88", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260068029", "5", 0⟩, ⟨"§ 50, stk. 3", "A20260068029", "64 a", 0⟩, ⟨"§ 53", "A20260068029", "9 c", 0⟩, ⟨"§ 56 a, stk. 5", "A20260068029", "5", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 26 v, stk. 3", "A20260079329", "27 a", 0⟩, ⟨"§ 29, stk. 4", "A20260079329", "85 a", 0⟩, ⟨"§ 31, stk. 3", "A20260079329", "17", 0⟩, ⟨"§ 31, stk. 3", "A20260079329", "18", 0⟩, ⟨"§ 32 a, stk. 3", "A20260079329", "85 a", 0⟩, ⟨"§ 32 c, stk. 2", "A20260079329", "17", 0⟩, ⟨"§ 32 c, stk. 2", "A20260079329", "18", 0⟩, ⟨"§ 46 d, stk. 1", "A20260079329", "17", 0⟩, ⟨"§ 46 d, stk. 1", "A20260079329", "18", 0⟩, ⟨"§ 46 f, stk. 1", "A20260079329", "17", 0⟩, ⟨"§ 46 f, stk. 1", "A20260079329", "18", 0⟩, ⟨"§ 46 g, stk. 1", "A20260079329", "16", 2⟩, ⟨"§ 48 a, stk. 3", "A20260079329", "17", 0⟩, ⟨"§ 48 a, stk. 3", "A20260079329", "18", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 26 l, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 26 s, stk. 3", "A20260080829", "53", 12⟩, ⟨"§ 26 s, stk. 4", "A20260080829", "41", 1⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 14 a, stk. 2", "A20260089629", "60", 2⟩, ⟨"§ 14 a, stk. 2", "A20260089629", "64", 2⟩, ⟨"§ 14 a, stk. 3", "A20260089629", "64 b", 0⟩, ⟨"§ 14 a, stk. 3", "A20260089629", "66", 0⟩, ⟨"§ 14 a, stk. 3", "A20260089629", "69", 0⟩, ⟨"§ 14 a, stk. 3", "A20260089629", "71", 0⟩, ⟨"§ 14 a, stk. 3", "A20260089629", "72", 0⟩, ⟨"§ 45, stk. 5", "A20260089629", "91", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 2, stk. 2", "A20260095329", "8", 0⟩, ⟨"§ 3 a, stk. 2", "A20260095329", "9 b", 0⟩, ⟨"§ 3 a, stk. 2", "A20260095329", "9 c", 1⟩, ⟨"§ 3 a, stk. 2", "A20260095329", "9 c", 0⟩, ⟨"§ 3 a, stk. 2", "A20260095329", "7", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 52, stk. 3", "A20260097529", "25", 0⟩, ⟨"§ 62 a", "A20260097529", "22", 0⟩, ⟨"§ 62 a", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 33 a, stk. 1", "A20260097629", "2 a", 0⟩, ⟨"§ 33 d, stk. 1", "A20260097629", "17 r", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 34, stk. 2", "A20260098229", "78", 0⟩, ⟨"§ 45, stk. 1", "A20260098229", "78", 0⟩, ⟨"§ 45, stk. 2", "A20260098229", "78", 0⟩, ⟨"§ 45, stk. 2", "A20260098229", "46", 2⟩, ⟨"§ 45, stk. 4", "A20260098229", "78", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 46 b, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 46 b, stk. 3", "A20260102429", "2", 1⟩, ⟨"§ 46 c, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 46 d, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 46 e, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 46 e, stk. 3", "A20260102429", "2 b", 1⟩, ⟨"§ 46 f, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 46 h, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 46 h, stk. 2", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

def extRefs_B20240175505_0 : List ExtParaRef := [⟨"§ 26 m, stk. 1", "B20240175505", "1", 0⟩]
def expectedExtFaults_B20240175505_0 : List ParaFault := []
theorem ext_verified_B20240175505_0 : checkExtParaRefsTo DkLaw.D.B20240175505.law extRefs_B20240175505_0 = expectedExtFaults_B20240175505_0 := by decide +kernel

end DkLaw.C.A20260097029
