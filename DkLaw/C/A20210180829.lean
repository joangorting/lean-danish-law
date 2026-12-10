import DkLaw.Basic
import DkLaw.D.A20190077429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20210180829
open DkLaw

def extRefs_A20190077429_0 : List ExtParaRef := [⟨"§ 57", "A20190077429", "26", 1⟩]
def expectedExtFaults_A20190077429_0 : List ParaFault := []
theorem ext_verified_A20190077429_0 : checkExtParaRefsTo DkLaw.D.A20190077429.law extRefs_A20190077429_0 = expectedExtFaults_A20190077429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 40, stk. 2", "A20250129829", "334", 5⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20210180829
