import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240006329

namespace DkLaw.C.B20130008205
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 14", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240006329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240006329", "10", 1⟩, ⟨"§ 4, stk. 1", "A20240006329", "15", 3⟩, ⟨"§ 4, stk. 1", "A20240006329", "19", 0⟩, ⟨"§ 7, stk. 2", "A20240006329", "11", 0⟩, ⟨"§ 8, stk. 2", "A20240006329", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20240006329", "10", 5⟩]
def expectedExtFaults_A20240006329_0 : List ParaFault := []
theorem ext_verified_A20240006329_0 : checkExtParaRefsTo DkLaw.D.A20240006329.law extRefs_A20240006329_0 = expectedExtFaults_A20240006329_0 := by decide +kernel

end DkLaw.C.B20130008205
