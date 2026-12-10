import DkLaw.Basic
import DkLaw.D.A20200011529
import DkLaw.D.B20240122605

namespace DkLaw.C.B20240129005
open DkLaw

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"§ 10", "A20200011529", "20", 0⟩, ⟨"§ 11, stk. 1", "A20200011529", "10", 1⟩, ⟨"§ 11, stk. 2", "A20200011529", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 2⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

def extRefs_B20240122605_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "B20240122605", "4", 1⟩, ⟨"§ 5, stk. 4", "B20240122605", "20", 0⟩, ⟨"§ 5, stk. 4", "B20240122605", "34", 0⟩, ⟨"§ 5, stk. 4", "B20240122605", "60", 0⟩]
def expectedExtFaults_B20240122605_0 : List ParaFault := [⟨"§ 5, stk. 4", "B20240122605 § 60", "missing_para"⟩]
theorem ext_verified_B20240122605_0 : checkExtParaRefsTo DkLaw.D.B20240122605.law extRefs_B20240122605_0 = expectedExtFaults_B20240122605_0 := by decide +kernel

end DkLaw.C.B20240129005
