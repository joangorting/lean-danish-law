import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20220120329

namespace DkLaw.C.A20170002329
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 18 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 18 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 18 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 18 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20220120329", "4", 0⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

end DkLaw.C.A20170002329
