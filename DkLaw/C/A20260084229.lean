import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20180069030
import DkLaw.D.A20190112129
import DkLaw.D.A20240043529
import DkLaw.D.A20240092329
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260011829
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.A20260084229
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 91, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 91, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 94, stk. 1", "A20160171530", "21", 2⟩, ⟨"§ 94, stk. 1", "A20160171530", "21", 3⟩, ⟨"§ 94, stk. 1", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20180069030_0 : List ExtParaRef := [⟨"§ 48, stk. 1", "A20180069030", "11", 1⟩]
def expectedExtFaults_A20180069030_0 : List ParaFault := []
theorem ext_verified_A20180069030_0 : checkExtParaRefsTo DkLaw.D.A20180069030.law extRefs_A20180069030_0 = expectedExtFaults_A20180069030_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 70 a", "A20190112129", "10", 0⟩, ⟨"§ 70 b", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 26 a, stk. 3", "A20240043529", "99", 0⟩, ⟨"§ 26 a, stk. 3", "A20240043529", "102", 0⟩, ⟨"§ 60", "A20240043529", "99", 0⟩, ⟨"§ 60", "A20240043529", "102", 0⟩, ⟨"§ 61, stk. 1", "A20240043529", "105", 0⟩, ⟨"§ 61, stk. 1", "A20240043529", "106", 0⟩, ⟨"§ 61, stk. 2", "A20240043529", "103", 0⟩, ⟨"§ 61, stk. 2", "A20240043529", "104", 0⟩, ⟨"§ 61, stk. 2", "A20240043529", "107", 0⟩, ⟨"§ 61, stk. 2", "A20240043529", "122", 0⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "103", 0⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "104", 0⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "113", 0⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "119", 2⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "119", 3⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "119", 4⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "120", 0⟩, ⟨"§ 64 e, stk. 2", "A20240043529", "121", 0⟩, ⟨"§ 64 e, stk. 3", "A20240043529", "105", 0⟩, ⟨"§ 64 e, stk. 3", "A20240043529", "106", 0⟩, ⟨"§ 64 e, stk. 3", "A20240043529", "103", 0⟩, ⟨"§ 64 e, stk. 3", "A20240043529", "104", 0⟩, ⟨"§ 64 e, stk. 3", "A20240043529", "107", 0⟩, ⟨"§ 64 e, stk. 3", "A20240043529", "122", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 73 a", "A20240092329", "7", 0⟩, ⟨"§ 73 a", "A20240092329", "11", 0⟩, ⟨"§ 73 h, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 21 c, stk. 1", "A20240114929", "11 a", 1⟩, ⟨"§ 22, stk. 1", "A20240114929", "20", 0⟩, ⟨"§ 22, stk. 1", "A20240114929", "20", 1⟩, ⟨"§ 23, stk. 1", "A20240114929", "20", 0⟩, ⟨"§ 23, stk. 1", "A20240114929", "20", 1⟩, ⟨"§ 24, stk. 2", "A20240114929", "20", 0⟩, ⟨"§ 24 a, stk. 1", "A20240114929", "13 e", 0⟩, ⟨"§ 24 a, stk. 1", "A20240114929", "11 a", 1⟩, ⟨"§ 24 a, stk. 1", "A20240114929", "13 f", 0⟩, ⟨"§ 24 a, stk. 2", "A20240114929", "13 d", 0⟩, ⟨"§ 26 a, stk. 1", "A20240114929", "13", 0⟩, ⟨"§ 26 a, stk. 1", "A20240114929", "13 a", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 28, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 29", "A20250026529", "2", 1⟩, ⟨"§ 30, stk. 7", "A20250026529", "2", 1⟩, ⟨"§ 32, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 32, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 32 a, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 32 b, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 32 b, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 32 b, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 32 b, stk. 5", "A20250026529", "2", 1⟩, ⟨"§ 32 b, stk. 7", "A20250026529", "2", 1⟩, ⟨"§ 32 c", "A20250026529", "2", 1⟩, ⟨"§ 58, stk. 4", "A20250026529", "2", 1⟩, ⟨"§ 66, stk. 4", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 40 a", "A20250129429", "79", 0⟩, ⟨"§ 40 a", "A20250129429", "196", 0⟩, ⟨"§ 110, stk. 11", "A20250129429", "152", 0⟩, ⟨"§ 110, stk. 11", "A20250129429", "152 d", 0⟩, ⟨"§ 110 b, stk. 1", "A20250129429", "196", 0⟩, ⟨"§ 110 b, stk. 3", "A20250129429", "79", 3⟩, ⟨"§ 110 b, stk. 3", "A20250129429", "79", 4⟩, ⟨"§ 110 c, stk. 8", "A20250129429", "50", 3⟩, ⟨"§ 111 a, stk. 5", "A20250129429", "76", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 110 d, stk. 2", "A20250129829", "834", 1⟩, ⟨"§ 110 d, stk. 2", "A20250129829", "752", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 111 b, stk. 1", "A20260011829", "65", 0⟩, ⟨"§ 111 b, stk. 1", "A20260011829", "15 b", 4⟩, ⟨"§ 111 b, stk. 1", "A20260011829", "15 b", 8⟩, ⟨"§ 111 b, stk. 1", "A20260011829", "15 g", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 111 b, stk. 1", "A20260011829 § 15 b", "missing_para"⟩, ⟨"§ 111 b, stk. 1", "A20260011829 § 15 b", "missing_para"⟩, ⟨"§ 111 b, stk. 1", "A20260011829 § 15 g", "missing_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 45 i", "A20260046529", "2 b", 3⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 45 i", "A20260054429", "4 a", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20260084229
