import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20190127029
import DkLaw.D.A20240165130
import DkLaw.D.A20250129429
import DkLaw.D.A20260011829
import DkLaw.D.A20260040229
import DkLaw.D.A20260064129
import DkLaw.D.A20260095329

namespace DkLaw.C.B20260058905
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 39", "A20170041030", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20170041030", "16", 4⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 2", "A20190127029", "2 a", 1⟩, ⟨"Indledning (hjemmel)", "A20190127029", "2 a", 3⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := []
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20240165130", "9", 2⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20250129429", "79 a", 0⟩, ⟨"§ 11, stk. 3", "A20250129429", "79 c", 0⟩, ⟨"§ 11, stk. 3", "A20250129429", "79 e", 0⟩, ⟨"§ 11, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 11, stk. 3", "A20250129429", "70", 0⟩, ⟨"§ 11, stk. 5", "A20250129429", "68", 0⟩, ⟨"§ 11, stk. 5", "A20250129429", "70", 0⟩, ⟨"§ 12, stk. 2", "A20250129429", "74 a", 0⟩, ⟨"§ 12, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 12, stk. 2", "A20250129429", "70", 0⟩, ⟨"§ 23, stk. 1", "A20250129429", "78", 0⟩, ⟨"§ 23, stk. 3", "A20250129429", "74 a", 0⟩, ⟨"§ 23, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 23, stk. 3", "A20250129429", "70", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "119", 1⟩, ⟨"§ 26, stk. 1", "A20250129429", "119", 2⟩, ⟨"§ 26, stk. 1", "A20250129429", "120", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "123", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "191", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "216", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "223", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "231", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "232", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "241", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "244", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "249", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "252", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "260", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "266", 0⟩, ⟨"§ 26, stk. 1", "A20250129429", "288", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "101 a", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "114", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "114 j", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "128", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "136", 2⟩, ⟨"§ 32, stk. 1", "A20250129429", "136", 3⟩, ⟨"§ 32, stk. 1", "A20250129429", "216", 2⟩, ⟨"§ 32, stk. 1", "A20250129429", "222", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "222", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "224", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "225", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "223", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "235", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20260011829", "86 a", 1⟩, ⟨"§ 14, stk. 2", "A20260011829", "125", 2⟩, ⟨"§ 24", "A20260011829", "125", 2⟩, ⟨"§ 26, stk. 1", "A20260011829", "53", 0⟩, ⟨"§ 26, stk. 1", "A20260011829", "54", 0⟩, ⟨"§ 26, stk. 1", "A20260011829", "117 a", 0⟩, ⟨"§ 26, stk. 1", "A20260011829", "125", 2⟩, ⟨"§ 26, stk. 2", "A20260011829", "86 a", 1⟩, ⟨"§ 26, stk. 2", "A20260011829", "86 a", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20260040229", "135", 6⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 23, stk. 1", "A20260064129", "85", 0⟩, ⟨"§ 23, stk. 1", "A20260064129", "45", 0⟩, ⟨"§ 23, stk. 1", "A20260064129", "52", 0⟩, ⟨"§ 23, stk. 1", "A20260064129", "54", 0⟩, ⟨"§ 23, stk. 1", "A20260064129", "68 b", 0⟩, ⟨"§ 23, stk. 1", "A20260064129", "76", 0⟩, ⟨"§ 23, stk. 1", "A20260064129", "97", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 23, stk. 1", "A20260064129 § 45", "missing_para"⟩, ⟨"§ 23, stk. 1", "A20260064129 § 52", "missing_para"⟩, ⟨"§ 23, stk. 1", "A20260064129 § 54", "missing_para"⟩, ⟨"§ 23, stk. 1", "A20260064129 § 68 b", "missing_para"⟩, ⟨"§ 23, stk. 1", "A20260064129 § 76", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20260095329", "9 a", 18⟩, ⟨"§ 22, stk. 2", "A20260095329", "9 a", 19⟩, ⟨"§ 22, stk. 2", "A20260095329", "9 a", 20⟩, ⟨"§ 22, stk. 2", "A20260095329", "9 a", 21⟩, ⟨"§ 22, stk. 2", "A20260095329", "9 a", 22⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20260058905
