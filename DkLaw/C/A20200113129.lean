import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20230105029
import DkLaw.D.A20250129829

namespace DkLaw.C.A20200113129
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 23 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 23 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 23 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 23 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20230105029", "5 a", 1⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 24", "A20250129829", "159", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20200113129
