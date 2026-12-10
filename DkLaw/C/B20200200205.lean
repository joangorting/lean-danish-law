import DkLaw.Basic
import DkLaw.D.A20200086930
import DkLaw.D.A20260040229

namespace DkLaw.C.B20200200205
open DkLaw

def extRefs_A20200086930_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200086930", "11", 0⟩, ⟨"§ 10", "A20200086930", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20200086930", "13", 0⟩]
def expectedExtFaults_A20200086930_0 : List ParaFault := []
theorem ext_verified_A20200086930_0 : checkExtParaRefsTo DkLaw.D.A20200086930.law extRefs_A20200086930_0 = expectedExtFaults_A20200086930_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260040229", "76 a", 0⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20200200205
